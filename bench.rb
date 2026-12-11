#!/usr/bin/env ruby
# frozen_string_literal: true

require 'optparse'
require_relative 'lib/duel'

action = ARGV.shift
options = { seconds: 600, grader: 'human' }
parser = OptionParser.new do |p|
  p.banner = 'ruby bench.rb init|run|repair|judge|report|duel DIR [options]'
  p.on('--submission ID', 'repair: anonymous submission ID') { |v| options[:submission] = v }
  p.on('--proof FILE', 'repair: mechanically corrected LaTeX') { |v| options[:proof] = v }
  p.on('--reason TEXT', 'repair: describe the syntax change') { |v| options[:reason] = v }
  p.on('--engines LIST', Array, 'init: comma-separated keys from engines.json') { |v| options[:engines] = v }
  p.on('--pair A,B', Array, 'duel: two scheduled engines') { |v| options[:pair] = v }
  p.on('--cases LIST', Array, 'init: comma-separated case directories') { |v| options[:cases] = v }
  p.on('--reps N', Integer, 'init: attempts per engine per case') { |v| options[:reps] = v }
  p.on('--suite DIR', 'init: suite containing preamble.tex and cases/') { |v| options[:suite] = v }
  p.on('--config FILE', 'init: engine mapping to snapshot') { |v| options[:config] = v }
  p.on('--only ENGINE', 'run: restrict to one scheduled engine') { |v| options[:only] = v }
  p.on('--grader ENGINE', 'judge/report: grader key; report defaults to human') { |v| options[:grader] = v }
  p.on('--seconds N', Integer, 'runner timeout per call') { |v| options[:seconds] = v }
end

begin
  if %w[-h --help].include?(action)
    puts parser
    exit
  end
  parser.parse!
  abort parser.to_s unless ARGV.size == 1 && %w[init run repair judge report duel].include?(action)
  dir = ARGV.fetch(0)
  raise ArgumentError, 'timeout must be positive' unless options.fetch(:seconds).positive?

  if action == 'init'
    raise ArgumentError, 'specify --engines' unless options[:engines]

    Trial.create(dir, options)
    puts "Created #{dir}"
    exit
  end
  trial = Trial.new(dir)
  grader = options.fetch(:grader)
  jobs = trial.plan.fetch('jobs')
  trial.plan.fetch('configs').fetch(grader) unless grader == 'human'
  case action
  when 'repair'
    raise ArgumentError, 'repair needs --submission, --proof and --reason' unless options.values_at(:submission, :proof, :reason).all?

    trial.repair(options[:submission], File.read(options[:proof]), options[:reason])
  when 'run'
    jobs = jobs.select { |j| j.fetch('engine') == options[:only] } if options[:only]
    raise ArgumentError, 'no matching scheduled engine' if jobs.empty?

    trial.locked { jobs.each { |job| trial.collect(job, options.fetch(:seconds)) } }
    exit 2 if jobs.any? { |j| trial.gate(j).nil? }
  when 'judge'
    raise ArgumentError, 'choose a model with --grader; human grades are entered in review/' if grader == 'human'

    trial.locked { jobs.each { |job| trial.judge(job, grader, options.fetch(:seconds)) } }
    exit 2 if jobs.any? { |j| Report.outcome(trial, j, grader).first.nil? }
  when 'duel'
    trial.locked { Duel.compare(trial, options.fetch(:pair), grader) }
  when 'report'
    Report.print_table(trial, grader)
  end
rescue ArgumentError, KeyError, OptionParser::ParseError, SystemCallError, IOError, JSON::ParserError => e
  abort e.message
end
