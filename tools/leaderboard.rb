# frozen_string_literal: true

require 'csv'

CORE = { 'sampling' => 1, 'ordered-shortcut' => 1, 'crossing-cuts' => 1, 'conditioned-trees' => 3 }.freeze
GRADERS = %w[primary opus].freeze
NAMES = {
  'astra' => 'Astra 6.2', 'astra-6.3' => 'Astra 6.3', 'sol' => 'Sol 6.2', 'terra' => 'Terra 6.1',
  'kimi-k3.1-pro' => 'Kimi K3.1 Pro', 'qwen4-35b' => 'Qwen4 35B'
}.freeze

def display_name(profile)
  model, _, effort = profile.rpartition('-')
  "#{NAMES.fetch(model) { model.capitalize }} #{effort}"
end

def complete?(rows)
  return false unless rows.map { |row| row['case'] }.tally == CORE

  rows.all? { |row| GRADERS.all? { |grader| row["#{grader}_score"] } }
end

def score(rows, grader)
  passes = rows.count { |row| row["#{grader}_verdict"] == 'pass' }
  points = rows.sum { |row| Float(row["#{grader}_score"]) }
  [passes, points]
end

file = ARGV.first || File.expand_path('../results/scores.csv', __dir__)
rows = CSV.read(file, headers: true).select { |row| row['control'] == 'false' && CORE.key?(row['case']) }
groups = rows.group_by { |row| row['engine'] }.select { |_, entries| complete?(entries) }
abort 'No complete comparisons for both graders' if groups.empty?
scores = GRADERS.map { |grader| groups.transform_values { |entries| score(entries, grader) } }
ranks = scores.map do |by_engine|
  ordered = by_engine.values.map(&:last).sort.reverse
  by_engine.transform_values { |_, points| ordered.index(points) + 1 }
end

puts '| Astra rank | Model and effort | Astra passes | Astra points | Opus rank | Opus passes | Opus points |'
puts '|---:|:---|---:|---:|---:|---:|---:|'
groups.keys.sort_by { |key| [ranks.first.fetch(key), display_name(key)] }.each do |key|
  cells = [ranks.first.fetch(key), display_name(key)]
  scores.each_with_index do |by_engine, index|
    passed, points = by_engine.fetch(key)
    cells << ranks.last.fetch(key) if index == 1
    cells << "#{passed}/6" << format('%g', points)
  end
  puts "| #{cells.join(' | ')} |"
end
