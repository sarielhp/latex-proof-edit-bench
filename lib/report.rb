# frozen_string_literal: true

require_relative 'trial'

module Report
  module_function

  def outcome(trial, job, grader)
    gate = trial.gate(job)
    unless gate
      failed = File.exist?(File.join(trial.path, 'private', job.fetch('id'), 'error.txt'))
      return [nil, failed ? 'runner unavailable' : 'not run']
    end
    return [0, gate] unless gate == 'ok'

    file = trial.grade_path(job, grader)
    return [nil, 'ungraded'] unless File.file?(File.join(trial.path, file))

    grade = trial.read(file)
    return [nil, 'ungraded'] if grade.is_a?(Hash) && grade['math'].nil?

    trial.validate_grade!(grade)
    return [0, 'math gap'] unless grade.fetch('math') == 4

    score = 4 + grade.fetch('structure') + grade.fetch('clarity')
    score -= 0.5 if trial.read('private', job.fetch('id'), 'result.json')['repair']
    pass = grade.fetch('structure') >= 3 && grade.fetch('clarity') >= 1
    [score, pass ? 'pass' : 'edit incomplete']
  end

  def print_table(trial, grader)
    groups = trial.plan.fetch('jobs').group_by { |job| job.fetch('engine') }
    scores = groups.transform_values do |jobs|
      jobs.sort_by { |j| [j.fetch('case'), j.fetch('rep')] }.to_h do |job|
        [[job.fetch('case'), job.fetch('rep')], outcome(trial, job, grader)]
      end
    end
    puts "Grader #{grader}. Each case has equal weight. A proof with a mathematical gap scores zero."
    puts "engine\tpasses/planned\tmean /10\tmissing\tmean cut on passes\tper-case mean /10"
    order = scores.sort_by do |model, rows|
      vals = rows.values
      [vals.any? { |s, _| s.nil? } ? 1 : 0, -vals.count { |_, state| state == 'pass' }, -vals.sum { |s, _| s || 0 }, model]
    end
    order.each do |model, rows|
      values = rows.values
      missing = values.count { |s, _| s.nil? }
      avg = missing.zero? ? format('%.2f', values.sum(&:first).fdiv(values.size)) : 'pending'
      cases = rows.group_by { |(c, _), _| c }.map do |c, entries|
        points = entries.map { |_, (score, _)| score }
        "#{c}=#{points.any?(nil) ? '?' : format('%.1f', points.sum.fdiv(points.size))}"
      end
      cut = mean_cut(trial, groups.fetch(model), rows)
      puts [model, "#{values.count { |_, state| state == 'pass' }}/#{values.size}", avg, missing, cut, cases.join(' ')].join("\t")
      issues = values.map(&:last).reject { |state| state == 'pass' }.tally
      puts "  #{issues.map { |state, n| "#{state}=#{n}" }.join(', ')}" unless issues.empty?
    end
    paired(scores)
    controls(trial, grader)
    difficulty(trial, scores)
  end

  def difficulty(trial, scores)
    engines = scores.keys.reject { |e| trial.plan.fetch('configs').fetch(e).first == 'control' }.sort
    return if engines.empty?

    puts 'Case calibration (passes / scheduled attempts)'
    puts ['case', *engines, 'observed outcome'].join("\t")
    cases = trial.plan.fetch('jobs').map { |j| j.fetch('case') }.uniq.sort
    cases.each do |name|
      groups = engines.map { |e| scores.fetch(e).select { |(c, _), _| c == name }.values }
      values = groups.flatten(1)
      counts = groups.map { |g| "#{g.count { |_, state| state == 'pass' }}/#{g.size}" }
      puts [name, *counts, pass_pattern(values)].join("\t")
    end
  end

  def pass_pattern(values)
    return 'incomplete' if values.any? { |points, _| points.nil? }

    passes = values.count { |_, state| state == 'pass' }
    return 'all failed' if passes.zero?
    return 'all passed' if passes == values.size

    'mixed'
  end

  def controls(trial, grader)
    jobs = trial.plan.fetch('jobs').select { |j| trial.plan.fetch('configs').fetch(j.fetch('engine')).first == 'control' }
    return if jobs.empty?

    misses = jobs.filter_map do |job|
      _, state = outcome(trial, job, grader)
      type = trial.plan.fetch('configs').fetch(job.fetch('engine')).fetch(1)
      expected = { 'reference' => ['pass'], 'draft' => ['math gap', 'edit incomplete'], 'negative' => ['math gap'] }
      "#{job.fetch('case')} #{type}: #{state}" unless expected.fetch(type).include?(state)
    end
    puts "Control checks: #{jobs.size - misses.size}/#{jobs.size} expected outcomes."
    misses.each { |message| puts "  #{message}" }
  end

  def mean_cut(trial, jobs, rows)
    ratios = jobs.filter_map do |job|
      next unless rows.fetch(job.values_at('case', 'rep')).last == 'pass'

      trial.read('private', job.fetch('id'), 'result.json')['length_ratio']
    end
    return '—' if ratios.empty?

    format('%.0f%%', 100 * (1 - ratios.sum.fdiv(ratios.size)))
  end

  def paired(scores)
    scores.keys.sort.combination(2) do |a, b|
      sums = Hash.new { |h, k| h[k] = [] }
      scores.fetch(a).each do |key, (first, _)|
        second = scores.fetch(b).fetch(key).first
        sums[key.first] << (first && second ? first - second : nil)
      end
      complete = sums.values.reject { |v| v.include?(nil) }
      next if complete.empty?

      signs = complete.map { |v| v.sum <=> 0 }
      puts "#{a} vs #{b}: #{signs.count(1)} wins / #{signs.count(0)} ties / #{signs.count(-1)} losses " \
           "on #{complete.size}/#{sums.size} fully paired cases (by mean score)."
    end
  end
end
