return {
  {
    'sindrets/diffview.nvim',
    config = function()
      local diffview = require 'diffview'

      vim.keymap.set('n', '<leader>gd', diffview.open, { desc = 'Open [G]it [D]iff view' })
      vim.keymap.set('n', '<leader>gL', diffview.file_history, { desc = 'Open [G]it [L]og' })
      vim.keymap.set('n', '<leader>gl', function()
        local path = vim.fn.expand '%:p'

        if vim.bo.filetype == 'oil' then
          path = require('oil').get_current_dir() or ''
        end

        if path ~= '' then
          vim.cmd('DiffviewFileHistory ' .. vim.fn.fnameescape(path))
        end
      end, { desc = 'Open current buffer [G]it [l]og' })

      diffview.setup {
        view = {
          merge_tool = {
            layout = 'diff3_mixed',
          },
        },
      }
    end,
  },
}
