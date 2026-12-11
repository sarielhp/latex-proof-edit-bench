# frozen_string_literal: true

require 'digest'
require_relative 'report'

module Duel
  module_function

  def compare(trial, pair, grader)
    jobs = trial.plan.fetch('jobs')
    models = jobs.map { |j| j.fetch('engine') }.uniq
    unless pair.uniq.size == 2 && (pair - models).empty? && pair.size == 2
      raise ArgumentError,
            'provide two distinct scheduled engines with --pair A,B'
    end

    counts = Hash.new(0)
    groups = jobs.select { |j| pair.include?(j.fetch('engine')) }.group_by { |j| j.values_at('case', 'rep') }
    groups.each_value do |matched|
      unless matched.all? { |job| Report.outcome(trial, job, grader).last == 'pass' }
        counts['ineligible or pending'] += 1
        next
      end
      # Independent random trial IDs determine which candidate appears first.
      left, right = matched.sort_by { |j| j.fetch('id') }
      dir = 'duels/' + Digest::SHA256.hexdigest([grader, left.fetch('id'), right.fetch('id')].join('/'))[0, 16]
      ballot = File.join(dir, 'ballot.json')
      prepare(trial, dir, left, right) unless File.file?(File.join(trial.path, ballot))
      vote = trial.read(ballot)
      winner = resolve(vote, left, right)
      counts[winner] += 1
    end
    puts "Blind preferences on matched passing edits (eligibility grader #{grader}):"
    (pair + ['tie', 'awaiting ballot', 'ineligible or pending']).each { |k| puts "#{k}\t#{counts[k]}" }
  end

  def prepare(trial, dir, left, right)
    item = trial.paper(left)
    trial.write("#{dir}/source.tex", item.manuscript)
    trial.write("#{dir}/brief.txt", item.brief)
    { 'A' => left, 'B' => right }.each do |letter, job|
      trial.write("#{dir}/#{letter}.tex", File.read(File.join(trial.path, 'review', job.fetch('id'), 'proof.tex')))
    end
    trial.write_json("#{dir}/ballot.json", { winner: nil, reason: '' })
  end

  def resolve(vote, left, right)
    return 'awaiting ballot' if vote.fetch('winner').nil?

    choices = { 'A' => left.fetch('engine'), 'B' => right.fetch('engine'), 'tie' => 'tie' }
    raise ArgumentError, 'give the decisive reason in the ballot' if vote.fetch('reason').to_s.strip.empty?

    choices.fetch(vote.fetch('winner'))
  end
end
