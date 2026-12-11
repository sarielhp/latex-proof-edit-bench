# frozen_string_literal: true

require 'open3'
require 'pathname'

REPO = 'https://github.com/sarielhp/latex-proof-edit-bench'
PAGES = {
  'README.md' => ['index.html', 'Overview'],
  'ranking.md' => ['ranking.html', 'Rankings'],
  'TESTS.md' => ['tests.html', 'Tests'],
  'MODELS.md' => ['models.html', 'Models'],
  'opus-grading.md' => ['reviews.html', 'Reviews'],
  'GUIDE.md' => ['guide.html', 'Run tests'],
  'CONTRIBUTING.md' => ['cases.html', 'Add a case'],
  'results/README.md' => ['data.html', 'Data']
}.freeze

def destination(source, link)
  return link if link.start_with?('#', 'https://', 'http://')

  file, anchor = link.split('#', 2)
  path = Pathname.new(source).dirname.join(file).cleanpath.to_s
  raise "Missing #{path} in #{source}" unless File.exist?(path)

  return [PAGES.fetch(path).first, anchor].compact.join('#') if PAGES.key?(path)

  type = if File.directory?(path)
           'tree'
         elsif path.end_with?('.csv', '.zip')
           'raw'
         else
           'blob'
         end
  "#{REPO}/#{type}/main/#{path}"
end

def content(source)
  markdown = File.read(source)
  if source == 'README.md'
    markdown = markdown.split('<!-- overview -->', 2).fetch(1)
  elsif source == 'ranking.md'
    markdown.sub!('# Proof-editing ranking', '# Model rankings')
  end
  format = source == 'ranking.md' ? 'gfm-tex_math_dollars' : 'gfm'
  html, status = Open3.capture2('pandoc', '-f', format, '-t', 'html5', '--wrap=none', '--math-method=mathml', stdin_data: markdown)
  raise "Pandoc failed for #{source}" unless status.success?

  html.gsub!(/href="([^"]+)"/) { %(href="#{destination(source, Regexp.last_match(1))}") }
  html.gsub!('<table>', '<div class="scroll" tabindex="0"><table>')
  html.gsub!('</table>', '</table></div>')
  if source == 'ranking.md'
    html.sub!('<div class="scroll"', <<~HTML.chomp)
      <div hidden id="sorting">
        <label for="grader">Sort by</label>
        <select id="grader"><option value="astra">Astra rank</option><option value="opus">Opus rank</option></select>
        <a href="#how-far-the-ranking-reaches">All 28 settings ↓</a>
      </div>
      <div id="ranking" class="scroll"
    HTML
  end
  html
end

def hero
  <<~HTML
    <section class="hero">
      <div>
        <h1>LaTeX Proof Editing Benchmark</h1>
        <p>Which AI models can reliably rewrite mathematical proofs, and where do they fail?</p>
        <a class="button" href="ranking.html">Ranked by Astra</a>
        <a class="button" href="ranking.html?grader=opus#sorting">Ranked by Opus</a>
      </div>
      <aside>
        <div class="label">A proof edit &nbsp; / &nbsp; <span>Bézout identity</span></div>
        <p>For <i>u</i> = 21<i>n</i> + 4 and <i>v</i> = 14<i>n</i> + 3, prove that gcd(<i>u</i>, <i>v</i>) = 1.</p>
        <p class="draft">First consider parity. Next rule out seven. Finally consider all other primes…</p>
        <p class="edit"><i>Proof.</i> Every common divisor divides</p>
        <div class="math">3<i>v</i> − 2<i>u</i> = 1. &nbsp; □</div>
      </aside>
    </section>
    <div class="facts"><a href="tests.html">13 tests</a> &nbsp; · &nbsp; <a href="models.html">18 models</a> &nbsp; · &nbsp; 179 graded submissions</div>
  HTML
end

Dir.chdir(File.expand_path('..', __dir__))
PAGES.each do |source, (file, title)|
  nav = PAGES.values.map do |page, label|
    active = page == file ? ' aria-current="page"' : ''
    %(<a href="#{page}"#{active}>#{label}</a>)
  end
  File.write(File.join('docs', file), <<~HTML)
    <!doctype html>
    <html lang="en">
    <head>
      <meta charset="utf-8">
      <meta name="viewport" content="width=device-width,initial-scale=1">
      <title>#{title} · LaTeX Proof Editing Benchmark</title>
      <meta name="color-scheme" content="dark">
      <link href="style.css?theme=dark" rel="stylesheet">
      <script src="site.js?sort=grader" defer></script>
    </head>
    <body>
      <header><nav>#{nav.join(' ')} <a href="#{REPO}">GitHub ↗</a></nav></header>
      <main>
        #{hero if source == 'README.md'}<article>#{content(source)}</article>
      </main>
      <footer>LaTeX Proof Editing Benchmark &nbsp; · &nbsp; <a href="#{REPO}/blob/main/#{source}">Source on GitHub</a></footer>
    </body>
    </html>
  HTML
end
