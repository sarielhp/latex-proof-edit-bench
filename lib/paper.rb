# frozen_string_literal: true

require 'open3'
require_relative '../tools/tmp_space'

class Paper
  MARKED = /^% BEGIN EDIT\n(.*?)^% END EDIT$/m
  PROOF = /\A\\begin\{proof\}.*\\end\{proof\}\z/m
  WARNING = /undefined references|Reference .* undefined|Citation .* undefined|multiply defined/i

  attr_reader :draft, :brief, :reference, :rubric, :preamble

  def initialize(dir)
    @draft, @brief, @reference, @rubric = %w[source.tex brief.txt reference.tex rubric.txt].map { |f| File.read(File.join(dir, f)) }
    @preamble = File.read(File.join(File.dirname(dir, 2), 'preamble.tex'))
    raise ArgumentError, "invalid edit markers in #{dir}" unless draft.scan(/^% (?:BEGIN|END) EDIT$/) == ['% BEGIN EDIT', '% END EDIT']
    raise ArgumentError, "missing proof in #{dir}" unless PROOF.match?(draft[MARKED, 1].to_s.strip)
  end

  def prompt
    <<~PROMPT
      Edit the marked proof for the paper's mathematical audience. Use only the supplied context and standard facts at this level.
      #{brief.strip}
      Return just one LaTeX proof environment to replace the marked block. Use the existing preamble.
      Work from this text alone, without tools, external files, or searches.

      #{manuscript}
    PROMPT
  end

  def document(proof)
    "#{preamble}\n\\begin{document}\n#{draft.sub(MARKED) { proof.strip }}\n\\end{document}\n"
  end

  def manuscript
    "#{preamble}\n\\begin{document}\n#{draft}\n\\end{document}\n"
  end

  def normalize(raw)
    return raw.strip unless raw.scan('\\begin{proof}').one? && raw.scan('\\end{proof}').one?

    raw[/\\begin\{proof\}.*?\\end\{proof\}/m] || raw.strip
  end

  def size_ratio(proof)
    # Whitespace fields are a reproducible source-length diagnostic.
    proof.split.size.fdiv(draft[MARKED, 1].split.size)
  end

  def check(proof)
    proof = normalize(proof)
    return 'format' unless PROOF.match?(proof) && proof.scan('\\begin{proof}').one? && proof.scan('\\end{proof}').one?
    return 'format' if /\\(?:end\{document\}|documentclass\b|usepackage\b|input\b|include\b)/.match?(proof)

    ProjectTmp.mktmpdir('compile') do |dir|
      File.write(File.join(dir, 'paper.tex'), document(proof))
      env = { 'openin_any' => 'p', 'openout_any' => 'p', 'TEXMFOUTPUT' => dir, 'TMPDIR' => dir }
      2.times do
        _, status = Open3.capture2e(env, 'timeout', '-k', '2s', '15s', 'pdflatex', '-no-shell-escape',
                                    '-no-parse-first-line', '-interaction=batchmode', '-halt-on-error', 'paper.tex',
                                    chdir: dir, rlimit_fsize: 16 * 1024 * 1024)
        raise IOError, 'pdflatex unavailable' if [126, 127].include?(status.exitstatus)
        return 'latex' unless status.success? && File.file?(File.join(dir, 'paper.pdf'))
      end
      return 'references' if WARNING.match?(File.read(File.join(dir, 'paper.log')))

      yield File.join(dir, 'paper.pdf') if block_given?
      'ok'
    end
  end
end
