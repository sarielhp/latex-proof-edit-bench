# frozen_string_literal: true

require 'minitest/autorun'
require 'rbconfig'
require_relative '../lib/duel'

class BenchTest < Minitest::Test
  CLI = File.join(Trial::ROOT, 'bench.rb')
  CASES = File.join(Trial::ROOT, 'cases')
  RUNNERS = %w[codex claude opencode agy].freeze
  # Stand-ins exercise stdin, argv and result decoding through real subprocesses.
  FAKE = <<~'STUB'
    #!/usr/bin/env ruby
    require 'json'
    runner = File.basename($PROGRAM_NAME)
    prompt = %w[opencode agy].include?(runner) ? ARGV.last : $stdin.read
    abort 'wrong model' unless ARGV.include?(ENV.fetch('EXPECT_MODEL', 'unused')) || !ENV.key?('EXPECT_MODEL')
    if prompt.start_with?('Grade without tools')
      text = JSON.generate(math: 4, structure: 4, clarity: 2, reason: 'The integer combination equals one.')
    else
      abort 'missing input' unless prompt.include?('% BEGIN EDIT')
      abort 'private rubric in input' if prompt.include?('coefficients and sign')
      text = "\\begin{proof}\nEvery common divisor divides $3v_n-2u_n=1$.\n\\end{proof}"
    end
    case runner
    when 'codex' then File.write(ARGV.fetch(ARGV.index('-o') + 1), text)
    when 'claude' then puts JSON.generate(result: text, is_error: false, modelUsage: { 'test-only' => {} })
    when 'opencode' then puts JSON.generate(type: 'text', part: { text: text })
    when 'agy' then puts text
    end
  STUB

  def cli(env, *, code: 0)
    out, status = Open3.capture2e(env, RbConfig.ruby, CLI, *)
    assert_equal code, status.exitstatus, out
    out
  end

  def fake_env(dir)
    RUNNERS.each do |runner|
      file = File.join(dir, runner)
      File.write(file, FAKE)
      File.chmod(0o700, file)
    end
    { 'PATH' => [dir, ENV.fetch('PATH')].join(File::PATH_SEPARATOR), 'OPENCODE_BIN' => File.join(dir, 'opencode') }
  end

  def test_all_adapters_grader_reports_and_duel
    ProjectTmp.mktmpdir('integration') do |dir|
      env = fake_env(dir)
      path = File.join(dir, 'trial')
      engines = 'neon-high,astra-high,opus-high,ds-1017'
      cli(env, 'init', path, '--engines', engines, '--cases', 'bezout')
      cli(env, 'run', path)
      trial = Trial.new(path)
      jobs = trial.plan.fetch('jobs')
      assert(jobs.all? { |job| trial.gate(job) == 'ok' })
      assert_equal 4, Dir.glob(File.join(path, 'review', '*', 'paper.pdf')).size
      assert_includes cli(env, 'report', path), 'pending'
      assert_empty cli(env, 'run', path)
      cli(env, 'judge', path, '--grader', 'opus-medium')
      report = cli(env, 'report', path, '--grader', 'opus-medium')
      assert_includes report, "1/1\t10.00"
      assert_includes report, '0 wins / 1 ties / 0 losses'
      duel = ['duel', path, '--pair', 'neon-high,astra-high', '--grader', 'opus-medium']
      assert_includes cli(env, *duel), "awaiting ballot\t1"
      ballot = Dir.glob(File.join(path, 'duels', '*', 'ballot.json')).fetch(0)
      File.write(ballot, JSON.generate(winner: 'tie', reason: 'Same mathematical argument.'))
      assert_includes cli(env, *duel), "tie\t1"
    end
  end

  def test_retry_and_correctness_gate
    ProjectTmp.mktmpdir('retry') do |dir|
      env = fake_env(dir)
      path = File.join(dir, 'trial')
      cli(env, 'init', path, '--engines', 'astra-high', '--cases', 'sampling', '--reps', '2')
      prompt = File.join(path, 'suite', 'cases', 'sampling', 'prompt.txt')
      expected = File.read(prompt)
      File.unlink(prompt)
      cli(env.merge('EXPECT_MODEL' => 'incorrect-id'), 'run', path, code: 2)
      assert_equal expected, File.read(prompt)
      trial = Trial.new(path)
      job = trial.plan.fetch('jobs').first
      assert_nil trial.gate(job)
      assert_nil Report.outcome(trial, job, 'human').first
      cli(env, 'run', path)
      assert_empty Dir.glob(File.join(path, 'private', '*', 'error.txt'))
      grade = { math: 3, structure: 4, clarity: 2, reason: 'The conflict ratio is missing.' }
      trial.write_json(trial.grade_path(job, 'human'), grade)
      assert_equal [0, 'math gap'], Report.outcome(trial, job, 'human')
      assert_empty cli(env, 'run', path)
      assert_equal 3, trial.read(trial.grade_path(job, 'human')).fetch('math')
      assert_includes cli(env, 'report', path), 'pending'
    end
  end

  def test_runner_failure_details
    ProjectTmp.mktmpdir('runner-errors') do |dir|
      File.write(File.join(dir, 'claude.log'), "API connection failed: EAI_AGAIN\n")
      assert_equal 'claude timed out after 15s (DNS resolution failed)', Model.failure_detail('claude', dir, 124, 15)
      path = File.join(dir, 'XDG_DATA_HOME/opencode/log')
      FileUtils.mkdir_p(path)
      File.write(File.join(path, 'opencode.log'), 'Error: EPERM: operation not permitted, listen')
      assert_equal 'opencode exited with status 1 (local listener denied)', Model.failure_detail('opencode', dir, 1, 15)
    end
  end

  def test_opencode_effort_reaches_the_selected_route
    ProjectTmp.mktmpdir('variants') do |dir|
      lumen = %w[opencode litellm/lumen/glm-5.3 high]
      ember = %w[opencode opencode-go/muse-ember-1.1-free max]
      assert_includes Model.command(lumen), 'litellm/lumen/glm-5.3#high'
      config = JSON.parse(Model.runtime_env(lumen, dir).fetch('OPENCODE_CONFIG_CONTENT'))
      variant = config.dig('providers', 'litellm', 'models', 'lumen/glm-5.3', 'variants').fetch(0)
      assert_equal({ 'id' => 'high', 'body' => { 'reasoning_effort' => 'high' } }, variant)
      assert_nil config.dig('providers', 'litellm', 'models', 'lumen/glm-5.3', 'limit')
      capped = ['opencode', 'litellm/lumen/qwen4-35b-a3b', 'high', 262_144]
      env = Model.runtime_env(capped, dir)
      route = JSON.parse(env.fetch('OPENCODE_CONFIG_CONTENT')).dig('providers', 'litellm', 'models', 'lumen/qwen4-35b-a3b')
      assert_equal 262_144, route.dig('limit', 'output')
      assert_equal 'max_tokens', route.dig('compatibility', 'maxTokensField')
      assert_equal({ 'reasoning_effort' => 'high', 'max_tokens' => 262_144 }, route.fetch('variants').first.fetch('body'))
      assert_raises(ArgumentError) { Model.runtime_env([*lumen, 0], dir) }
      assert_includes Model.command(ember), 'opencode-go/muse-ember-1.1-free#max'
      assert_nil JSON.parse(Model.runtime_env(ember, dir).fetch('OPENCODE_CONFIG_CONTENT'))['providers']
    end
  end

  def test_tex_failures_and_context
    paper = Paper.new(File.join(CASES, 'active-faces'))
    assert_equal 'format', paper.check('See previous argument.')
    assert_equal 'latex', paper.check('\begin{proof}\unknownmacro\end{proof}')
    assert_equal 'references', paper.check('\begin{proof}Apply \ref{missing}.\end{proof}')
    assert_equal 'format', paper.check('\begin{proof}\end{document}\end{proof}')
    assert_equal paper.reference.strip, paper.normalize("\x60\x60\x60latex\n#{paper.reference}\x60\x60\x60")
    wrapped = "Here is the proof.\n\x60\x60\x60latex\n#{paper.reference}\x60\x60\x60\nA note after the proof."
    assert_equal paper.reference.strip, paper.normalize(wrapped)
    assert_equal 'ok', paper.check(wrapped)
    assert_equal 'format', paper.check(paper.normalize("#{paper.reference}\nAlternatively:\n#{paper.reference}"))
    assert_equal 'latex', paper.check(paper.normalize('Before. \begin{proof}\unknownmacro\end{proof} After.'))
    assert_equal 'ok', paper.check(paper.reference.strip)
  end

  def test_control_calibration_detects_a_grader_accepting_the_false_proof
    ProjectTmp.mktmpdir('calibration-test') do |dir|
      path = File.join(dir, 'trial')
      cli({}, 'init', path, '--engines', 'control-negative,control-reference,control-draft', '--cases', 'sampling')
      cli({}, 'run', path)
      trial = Trial.new(path)
      grades = { 'control-negative' => [2, 3], 'control-reference' => [4, 4], 'control-draft' => [4, 0] }
      trial.plan.fetch('jobs').each do |job|
        math, structure = grades.fetch(job.fetch('engine'))
        trial.write_json(trial.grade_path(job, 'human'), { math: math, structure: structure, clarity: 2, reason: 'Test fixture.' })
      end
      assert_includes cli({}, 'report', path), '3/3 expected outcomes'
      job = trial.plan.fetch('jobs').find { |j| j.fetch('engine') == 'control-negative' }
      trial.write_json(trial.grade_path(job, 'human'), { math: 4, structure: 4, clarity: 2, reason: 'Simulated mistaken verdict.' })
      assert_includes cli({}, 'report', path), 'sampling negative: pass'
    end
  end

  def test_grader_rejects_out_of_range_or_fractional_scores
    trial = Trial.allocate
    grade = { 'math' => 4, 'structure' => 3, 'clarity' => 2, 'reason' => 'Checked endpoints.' }
    trial.validate_grade!(grade)
    assert_raises(ArgumentError) { trial.validate_grade!(grade.merge('math' => 3.5)) }
    assert_raises(ArgumentError) { trial.validate_grade!(grade.merge('structure' => 5)) }
    assert_raises(ArgumentError) { trial.validate_grade!(grade.merge('reason' => ' ')) }
  end

  def test_mechanical_repair_preserves_the_submission_and_deducts_once
    ProjectTmp.mktmpdir('repair-test') do |dir|
      path = File.join(dir, 'trial')
      cli({}, 'init', path, '--engines', 'control-reference', '--cases', 'bezout')
      trial = Trial.new(path)
      job = trial.plan.fetch('jobs').first
      id = job.fetch('id')
      correct = trial.paper(job).reference.strip
      broken = correct.sub('\\end{proof}', '}\\end{proof}')
      raw = { 'text' => "Editor note\n#{broken}", 'metadata' => {} }
      trial.write_json("private/#{id}/submission.json", raw)
      cli({}, 'run', path)
      assert_equal 'latex', trial.gate(job)
      file = File.join(dir, 'correct.tex')
      File.write(file, correct)
      cli({}, 'repair', path, '--submission', id, '--proof', file, '--reason', 'Remove a stray closing brace.')
      assert_equal raw, trial.read('private', id, 'submission.json')
      assert_equal broken, File.read(File.join(path, 'review', id, 'submitted.tex')).strip
      assert_equal correct, File.read(File.join(path, 'review', id, 'proof.tex')).strip
      grade = { math: 4, structure: 4, clarity: 2, reason: 'The certificate is complete.' }
      trial.write_json(trial.grade_path(job, 'human'), grade)
      assert_equal [9.5, 'pass'], Report.outcome(trial, job, 'human')
      cli({}, 'run', path)
      assert_equal [9.5, 'pass'], Report.outcome(trial, job, 'human')
      trial.write_json(trial.grade_path(job, 'human'), grade.merge(math: 3))
      assert_equal [0, 'math gap'], Report.outcome(trial, job, 'human')
    end
  end
end
