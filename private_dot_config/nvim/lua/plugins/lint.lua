return {
  {
    'mfussenegger/nvim-lint',
    config = function()
      local lint = require 'lint'

      lint.linters_by_ft = {
        clojure = { 'clj-kondo' },
        dockerfile = { 'hadolint' },
        inko = { 'inko' },
        janet = { 'janet' },
        json = { 'jsonlint' },
        markdown = { 'vale' },
        rst = { 'vale' },
        ruby = { 'ruby' },
        terraform = { 'tflint' },
        text = { 'vale' },
      }

      lint.linters_by_ft.clojure = nil
      lint.linters_by_ft.inko = nil
      lint.linters_by_ft.janet = nil
      lint.linters_by_ft.rst = nil
      lint.linters_by_ft.ruby = nil

      vim.api.nvim_create_autocmd({ 'BufEnter', 'BufWritePost', 'InsertLeave' }, {
        group = vim.api.nvim_create_augroup('lint', { clear = true }),
        callback = function()
          if vim.opt_local.modifiable:get() then
            lint.try_lint()
          end
        end,
      })
    end,
  },
}
