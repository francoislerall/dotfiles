return {
  { -- Autoformat
    'stevearc/conform.nvim',
    keys = {
      {
        '<leader>f',
        function()
          require('conform').format { async = true, lsp_format = 'fallback' }
        end,
        mode = '',
        desc = '[F]ormat buffer',
      },
    },
    opts = {
      notify_on_error = true,
      formatters_by_ft = {
        lua = { 'stylua' },
        python = { 'isort', 'black' },
        sh = { 'beautysh' },
        zsh = { 'beautysh' },
        go = { 'gofmt' },
        yaml = { 'prettierd', 'prettier' },
        markdown = { 'prettierd', 'prettier' },
        html = { 'prettierd', 'prettier' },
        json = { 'prettierd', 'prettier' },
        jsonc = { 'prettierd', 'prettier' },

        javascript = { 'prettierd', 'prettier', 'biome-organize-imports' },
        javascriptreact = { 'prettierd', 'prettier', 'biome-organize-imports' },
        typescript = { 'prettierd', 'prettier', 'biome-organize-imports' },
        typescriptreact = { 'prettierd', 'prettier', 'biome-organize-imports' },
      },
    },
  },
}
