# frozen_string_literal: true

require_relative '../lib/trial'

# Use the same paper parser and compilation checks as live submissions.
def check_case(dir)
  paper = Paper.new(dir)
  raise ArgumentError, "empty brief or rubric in #{dir}" if paper.brief.strip.empty? || paper.rubric.strip.empty?

  proofs = { 'source.tex' => paper.draft[Paper::MARKED, 1], 'reference.tex' => paper.reference }
  negative = File.join(dir, 'negative.tex')
  proofs['negative.tex'] = File.read(negative) if File.file?(negative)
  proofs.each do |file, text|
    raise ArgumentError, "expected just a proof in #{dir}/#{file}" unless Paper::PROOF.match?(text.strip)

    status = paper.check(text)
    raise ArgumentError, "#{dir}/#{file} failed #{status}" unless status == 'ok'
  end
  puts "#{File.basename(dir)} OK (#{proofs.keys.join(', ')})"
end

def new_case(root, name)
  cases = File.join(root, 'cases')
  FileUtils.mkdir_p(cases)
  preamble = File.join(root, 'preamble.tex')
  FileUtils.cp(File.join(Trial::ROOT, 'preamble.tex'), preamble) unless File.exist?(preamble)
  dest = File.join(cases, name)
  Dir.mkdir(dest)
  template = File.join(Trial::ROOT, 'cases', 'bezout')
  %w[source.tex brief.txt reference.tex negative.tex rubric.txt].each do |file|
    FileUtils.cp(File.join(template, file), dest)
  end
  puts "Created #{dest} from the Bézout example. Replace all five files before benchmarking."
end

begin
  action, name, suite = ARGV
  usage = 'ruby tools/cases.rb new NAME [SUITE] | check [NAME [SUITE]]'
  abort usage unless %w[new check].include?(action) && ARGV.size <= 3
  abort usage if action == 'new' && !name
  abort 'Invalid case name' if name && (!/\A[\w.-]+\z/.match?(name) || %w[. ..].include?(name))
  root = File.expand_path(suite || Trial::ROOT)
  if action == 'new'
    new_case(root, name)
  else
    cases = File.join(root, 'cases')
    names = name ? [name] : Dir.children(cases).sort.select { |entry| File.directory?(File.join(cases, entry)) }
    abort 'No cases to check' if names.empty?
    names.each { |entry| check_case(File.join(cases, entry)) }
  end
rescue ArgumentError, SystemCallError, IOError => e
  abort e.message
end
