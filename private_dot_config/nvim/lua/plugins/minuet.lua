-- AI autocompletion backed by DeepSeek's fill-in-the-middle (FIM) API.
-- The API key is read from $DEEPSEEK_API_KEY, or from the key file below.
local key_file = vim.fs.joinpath(vim.fn.expand '~/.config/deepseek', 'api_key')

local cached_key

local function deepseek_key()
  local env = vim.env.DEEPSEEK_API_KEY
  if env and env ~= '' then
    return env
  end
  if cached_key then
    return cached_key
  end

  local ok, lines = pcall(vim.fn.readfile, key_file)
  if ok and lines[1] and vim.trim(lines[1]) ~= '' then
    cached_key = vim.trim(lines[1])
    return cached_key
  end

  if not vim.g.minuet_missing_key_notified then
    vim.g.minuet_missing_key_notified = true
    vim.schedule(function()
      vim.notify(
        ('Minuet: no DeepSeek API key. Set $DEEPSEEK_API_KEY or write it to %s'):format(key_file),
        vim.log.levels.WARN
      )
    end)
  end
  return ''
end

return {
  'milanglacier/minuet-ai.nvim',
  main = 'minuet',
  opts = {
    provider = 'openai_fim_compatible',
    -- One request per trigger keeps latency and cost down.
    n_completions = 1,
    -- Don't burn requests while there is no key configured.
    enable_predicates = {
      function()
        return deepseek_key() ~= ''
      end,
    },
    virtualtext = {
      auto_trigger_ft = { '*' },
      auto_trigger_ignore_ft = { 'gitcommit', 'help', 'oil', 'qf', 'TelescopePrompt' },
      keymap = {
        -- Accept the whole suggestion.
        accept = '<C-j>',
        -- Accept one line / the next word / n lines.
        accept_line = '<C-l>',
        accept_word = false,
        accept_n_lines = false,
        -- Cycle suggestions, or manually trigger a completion.
        prev = '<A-[>',
        next = '<A-]>',
        dismiss = '<A-e>',
      },
    },
    provider_options = {
      openai_fim_compatible = {
        api_key = deepseek_key,
        name = 'DeepSeek',
        model = 'deepseek-v4-flash',
        end_point = 'https://api.deepseek.com/beta/completions',
        optional = {
          max_tokens = 256,
          top_p = 0.9,
        },
      },
    },
  },
}
