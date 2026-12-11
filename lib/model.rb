# frozen_string_literal: true

require 'json'
require 'open3'
require_relative '../tools/tmp_space'

ProjectTmp.project = 'proofbench'

module Model
  LISTENER_DENIED = /EPERM: operation not permitted, listen|listen tcp.*operation not permitted/

  module_function

  def command(spec)
    runner, model, effort = spec
    case runner
    when 'codex'
      ['codex', '-a', 'never', 'exec', '--ignore-user-config', '--ephemeral', '--skip-git-repo-check',
       '--disable', 'shell_tool', '--disable', 'unified_exec', '--disable', 'plugins', '-c', 'web_search="disabled"',
       '-s', 'read-only', '-m', model, '-c', "model_reasoning_effort=#{effort.to_json}", '-o', 'last.txt', '-']
    when 'claude'
      ['claude', '-p', '--model', model, '--tools', '', '--safe-mode', '--strict-mcp-config', '--no-session-persistence',
       '--disable-slash-commands', '--output-format', 'json'] + effort_args(effort)
    when 'agy'
      ['agy', '--model', model, '--mode', 'plan', '--sandbox', '--disable-slash-commands', '--output-format', 'text',
       *effort_args(effort), '-p']
    when 'opencode'
      selector = effort ? "#{model}##{effort}" : model
      [opencode, '--standalone', 'run', '-m', selector, '--format', 'json']
    else
      raise ArgumentError, "Unknown runner #{runner.inspect}"
    end
  end

  def effort_args(effort)
    effort ? ['--effort', effort] : []
  end

  def opencode
    local = File.expand_path('~/.opencode/bin/opencode')
    ENV.fetch('OPENCODE_BIN') { File.executable?(local) ? local : 'opencode' }
  end

  def call(spec, prompt, seconds)
    ProjectTmp.mktmpdir('model') do |dir|
      runner = spec.first
      env = runtime_env(spec, dir)
      cmd = command(spec)
      cmd.insert(1, '--log-file', File.join(dir, 'agy.log')) if runner == 'agy'
      cmd.push('--debug-file', File.join(dir, 'claude.log')) if runner == 'claude' && ENV['CODEX_SANDBOX_NETWORK_DISABLED'] == '1'
      cmd << prompt if %w[agy opencode].include?(runner)
      input = %w[agy opencode].include?(runner) ? '' : prompt
      stdout, stderr, status = Open3.capture3(env, 'timeout', '-k', '5s', "#{seconds}s", *cmd, stdin_data: input, chdir: dir)
      unless status.success?
        diagnostic = (stderr + stdout).strip
        details = failure_detail(runner, dir, status.exitstatus, seconds)
        raise IOError, [details, diagnostic[-2000..] || diagnostic].reject(&:empty?).join("\n")
      end

      answer = extract(spec.first, stdout, dir)
      raise IOError, 'runner returned no final answer' if answer.strip.empty?

      if block_given?
        meta = { executable: cmd.first }
        meta[:reported_models] = JSON.parse(stdout).fetch('modelUsage', {}).keys if spec.first == 'claude'
        yield meta
      end
      answer
    end
  end

  def runtime_env(spec, dir)
    runner, model, effort = spec
    env = { 'TMPDIR' => dir, 'NO_COLOR' => '1' }
    if runner == 'opencode'
      config = { permissions: [{ action: '*', resource: '*', effect: 'deny' }] }
      if effort && model.start_with?('litellm/lumen/')
        provider, route = model.split('/', 2)
        variant = { id: effort, body: { reasoning_effort: effort } }
        model_config = { variants: [variant] }
        if (budget = spec[3])
          raise ArgumentError, 'output budget must be a positive integer' unless budget.is_a?(Integer) && budget.positive?

          model_config[:limit] = { output: budget }
          model_config[:compatibility] = { maxTokensField: 'max_tokens' }
          variant[:body][:max_tokens] = budget
        end
        config[:providers] = { provider => { models: { route => model_config } } }
      end
      env['OPENCODE_CONFIG_CONTENT'] = JSON.generate(config)
      data = ENV.fetch('XDG_DATA_HOME', File.expand_path('~/.local/share'))
      logs = File.join(data, 'opencode', 'log')
      if File.directory?(logs) && !File.writable?(logs)
        %w[XDG_DATA_HOME XDG_CACHE_HOME XDG_STATE_HOME].each { |key| env[key] = File.join(dir, key) }
      end
    end
    env
  end

  def failure_detail(runner, dir, code, seconds)
    message = code == 124 ? "#{runner} timed out after #{seconds}s" : "#{runner} exited with status #{code}"
    logs = case runner
           when 'opencode' then Dir.glob(File.join(dir, 'XDG_DATA_HOME/opencode/log/*.log'))
           when 'claude', 'agy' then [File.join(dir, "#{runner}.log")]
           else []
           end
    logs.each do |path|
      next unless File.file?(path)

      File.foreach(path) do |line|
        return "#{message} (DNS resolution failed)" if line.match?(/\b(?:EAI_AGAIN|ENOTFOUND)\b/)
        return "#{message} (local listener denied)" if line.match?(LISTENER_DENIED)
      end
    end
    message
  end

  def extract(runner, raw, dir)
    return File.read(File.join(dir, 'last.txt')) if runner == 'codex'
    return opencode_text(raw) if runner == 'opencode'
    return raw if runner == 'agy'

    result = JSON.parse(raw)
    raise IOError, result['result'].to_s if result['is_error'] || result['error']

    answer = result['result'] || result['response']
    raise IOError, "missing text in runner result (keys #{result.keys.join(', ')})" unless answer.is_a?(String)

    answer
  end

  def opencode_text(raw)
    events = raw.lines.reject { |line| line.strip.empty? }.map { |line| JSON.parse(line) }
    error = events.find { |event| event['type'] == 'error' }
    raise IOError, error['error'].to_s if error

    events.filter_map { |event| event.dig('part', 'text') if event['type'] == 'text' }.join("\n")
  end
end
