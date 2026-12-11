# frozen_string_literal: true

require 'csv'
require_relative '../lib/report'

# Export the actual saved grades, including incomplete slots and calibration controls.
root = ARGV.shift || File.join(Trial::ROOT, 'results')
plans = Dir.glob(File.join(root, '*', 'plan.json'))
abort "No trials in #{root}" if plans.empty?
csv = CSV.new($stdout)
csv << %w[trial case engine attempt id control seconds gate repair primary_score primary_verdict opus_score opus_verdict]
plans.each do |plan|
  trial = Trial.new(File.dirname(plan))
  jobs = trial.plan.fetch('jobs').sort_by { |job| job.values_at('case', 'engine', 'rep') }
  jobs.each do |job|
    engine, name, attempt, id = job.values_at('engine', 'case', 'rep', 'id')
    control = trial.plan.fetch('configs').fetch(engine).first == 'control'
    result = trial.gate(job) ? trial.read('private', id, 'result.json') : {}
    primary = Report.outcome(trial, job, 'human')
    opus = Report.outcome(trial, job, 'opus-high')
    csv << [File.basename(trial.path), name, engine, attempt, id, control, result['runner_seconds'], result['gate'],
            result['repair'], *primary, *opus]
  end
end
