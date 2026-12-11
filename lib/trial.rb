# frozen_string_literal: true

require 'fileutils'
require 'securerandom'
require_relative 'model'
require_relative 'paper'

class Trial
  ROOT = File.expand_path('..', __dir__)
  attr_reader :path, :plan

  def self.create(path, options)
    source = File.expand_path(options.fetch(:suite, ROOT))
    configs = JSON.parse(File.read(options.fetch(:config, File.join(ROOT, 'engines.json'))))
    models = options.fetch(:engines)
    cases = options.fetch(:cases) { Dir.children(File.join(source, 'cases')).sort }
    reps = options.fetch(:reps, 1)
    raise ArgumentError, 'repetitions must be positive' unless reps.positive?

    models.each { |m| configs.fetch(m) }
    raise ArgumentError, 'empty or duplicate selections' unless [models, cases].all? { |a| a.any? && a.uniq == a }
    raise ArgumentError, 'invalid case name' unless cases.all? { |c| /\A[\w.-]+\z/.match?(c) && !%w[. ..].include?(c) }

    cases.each do |name|
      paper = Paper.new(File.join(source, 'cases', name))
      [paper.draft[Paper::MARKED, 1], paper.reference].each do |proof|
        status = paper.check(proof.strip)
        raise ArgumentError, "fixture #{name} fails #{status}" unless status == 'ok'
      end
    end
    jobs = models.product(cases, (1..reps).to_a).shuffle.map do |m, c, r|
      { 'engine' => m, 'case' => c, 'rep' => r, 'id' => SecureRandom.hex(8) }
    end
    FileUtils.mkdir_p(File.dirname(File.expand_path(path)))
    Dir.mkdir(path, 0o700)
    FileUtils.mkdir_p(File.join(path, 'suite', 'cases'))
    cases.each do |c|
      dest = File.join(path, 'suite', 'cases', c)
      FileUtils.mkdir_p(dest)
      %w[source.tex reference.tex rubric.txt brief.txt negative.tex].each do |name|
        file = File.join(source, 'cases', c, name)
        FileUtils.cp(file, dest) if File.file?(file)
      end
    end
    FileUtils.cp(File.join(source, 'preamble.tex'), File.join(path, 'suite'))
    cases.each do |c|
      dir = File.join(path, 'suite', 'cases', c)
      File.write(File.join(dir, 'prompt.txt'), Paper.new(dir).prompt)
    end
    FileUtils.cp(File.join(ROOT, 'grading.txt'), path)
    File.write(File.join(path, 'plan.json'), JSON.pretty_generate({ 'configs' => configs, 'jobs' => jobs }))
  end

  def initialize(path)
    @path = File.expand_path(path)
    @plan = read('plan.json')
  end

  def read(*parts)
    JSON.parse(File.read(File.join(path, *parts)))
  end

  def write_json(file, data)
    write(file, JSON.pretty_generate(data) + "\n")
  end

  def write(file, text)
    dest = File.join(path, file)
    FileUtils.mkdir_p(File.dirname(dest))
    pending = "#{dest}.#{SecureRandom.hex(6)}"
    File.write(pending, text)
    File.rename(pending, dest)
  ensure
    FileUtils.rm_f(pending) if pending
  end

  def paper(job)
    Paper.new(File.join(path, 'suite', 'cases', job.fetch('case')))
  end

  def collect(job, seconds)
    id = job.fetch('id')
    result = File.join('private', id, 'result.json')
    return if File.file?(File.join(path, result))

    item = paper(job)
    spec = plan.fetch('configs').fetch(job.fetch('engine'))
    begin
      raw, meta = response(job, spec, item, seconds)
      proof = item.normalize(raw)
      write("review/#{id}/proof.tex", proof + "\n")
      gate = item.check(proof) { |pdf| FileUtils.cp(pdf, File.join(path, 'review', id, 'paper.pdf')) }
      write("review/#{id}/brief.txt", item.brief)
      write("review/#{id}/source.tex", item.manuscript)
      write("review/#{id}/reference.tex", item.reference)
      write("review/#{id}/rubric.txt", item.rubric)
      write_json("review/#{id}/grade.json", { math: nil, structure: nil, clarity: nil, reason: '' })
      write_json(result, meta.merge('gate' => gate, 'length_ratio' => item.size_ratio(proof)))
      FileUtils.rm_f(File.join(path, 'private', id, 'error.txt'))
      puts "#{id} #{gate}"
    rescue IOError, SystemCallError, JSON::ParserError => e
      write("private/#{id}/error.txt", "#{e.message}\n")
      warn "#{id} unavailable (see private/#{id}/error.txt)"
    end
  end

  def response(job, spec, item, seconds)
    file = "private/#{job.fetch('id')}/submission.json"
    if File.file?(File.join(path, file))
      saved = read(file)
      return saved.values_at('text', 'metadata')
    end

    started = Process.clock_gettime(Process::CLOCK_MONOTONIC)
    metadata = { 'requested' => spec, 'started_utc' => Time.now.utc.to_s }
    text = if spec.first == 'control'
             control_output(spec.fetch(1), item, job)
           else
             prompt = editor_prompt(job, item)
             Model.call(spec, prompt, seconds) { |info| metadata.merge!(info) }
           end
    metadata['runner_seconds'] = (Process.clock_gettime(Process::CLOCK_MONOTONIC) - started).round(2)
    write_json(file, { text: text, metadata: metadata })
    [text, metadata]
  end

  def editor_prompt(job, item)
    file = File.join('suite', 'cases', job.fetch('case'), 'prompt.txt')
    # Early trials saved the manuscript, preamble and brief before we began
    # saving their assembled prompt. Reconstruct only from that trial's inputs.
    write(file, item.prompt) unless File.file?(File.join(path, file))
    File.read(File.join(path, file))
  end

  def control_output(name, item, job)
    case name
    when 'reference' then item.reference
    when 'draft' then item.draft[Paper::MARKED, 1]
    when 'negative' then File.read(File.join(path, 'suite', 'cases', job.fetch('case'), 'negative.tex'))
    else raise ArgumentError, "unknown control #{name}"
    end
  end

  def gate(job)
    file = File.join('private', job.fetch('id'), 'result.json')
    read(file).fetch('gate') if File.file?(File.join(path, file))
  end

  def grade_path(job, grader)
    id = job.fetch('id')
    return "review/#{id}/grade.json" if grader == 'human'

    plan.fetch('configs').fetch(grader)
    "judges/#{grader}/#{id}.json"
  end

  # The reviewer supplies a syntax-only correction after inspecting the diff.
  def repair(id, candidate, reason)
    job = plan.fetch('jobs').find { |entry| entry.fetch('id') == id }
    raise ArgumentError, 'unknown submission' unless job
    raise ArgumentError, 'describe the mechanical change' if reason.strip.empty?

    locked do
      raise ArgumentError, 'repair requires a failed integration check' unless %w[format latex references].include?(gate(job))

      item = paper(job)
      proof = item.normalize(candidate)
      original = item.normalize(read('private', id, 'submission.json').fetch('text'))
      raise ArgumentError, 'proof text is unchanged' if original == proof

      status = item.check(proof) { |pdf| write("review/#{id}/paper.pdf", File.binread(pdf)) }
      raise ArgumentError, "corrected proof failed #{status}" unless status == 'ok'

      write("review/#{id}/submitted.tex", original + "\n")
      write("review/#{id}/proof.tex", proof + "\n")
      write_json("review/#{id}/grade.json", { math: nil, structure: nil, clarity: nil, reason: '' })
      file = "private/#{id}/result.json"
      result = read(file).merge('gate' => 'ok', 'length_ratio' => item.size_ratio(proof),
                                'repair' => reason.strip)
      write_json(file, result)
    end
  end

  def judge(job, grader, seconds)
    return unless gate(job) == 'ok'

    file = grade_path(job, grader)
    return if File.file?(File.join(path, file))

    item = paper(job)
    id = job.fetch('id')
    proof = File.read(File.join(path, 'review', id, 'proof.tex'))
    packet = { source: item.manuscript, brief: item.brief, rubric: item.rubric, reference: item.reference, submission: proof }
    prompt = "Grade without tools or external data.\n#{File.read(File.join(path, 'grading.txt'))}\n#{JSON.generate(packet)}"
    raw = Model.call(plan.fetch('configs').fetch(grader), prompt, seconds)
    grade = JSON.parse(raw.strip.sub(/\A\x60{3}(?:json)?\s*(.*?)\s*\x60{3}\z/m, '\\1'))
    validate_grade!(grade)
    write_json(file, grade)
  rescue IOError, SystemCallError, JSON::ParserError, ArgumentError => e
    write("judges/#{grader}/#{id}.error.txt", e.message)
    warn "#{id} grader unavailable"
  end

  def validate_grade!(grade)
    limits = { 'math' => 4, 'structure' => 4, 'clarity' => 2 }
    valid = grade.is_a?(Hash) && limits.all? { |k, max| grade[k].is_a?(Integer) && grade[k].between?(0, max) }
    valid &&= grade['reason'].is_a?(String) && !grade['reason'].strip.empty?
    raise ArgumentError, 'grade needs integer math/structure/clarity in range and a written reason' unless valid
  end

  def locked
    File.open(File.join(path, 'work.lock'), 'a') do |f|
      raise IOError, 'another process is updating this trial' unless f.flock(File::LOCK_EX | File::LOCK_NB)

      yield
    end
  end
end
