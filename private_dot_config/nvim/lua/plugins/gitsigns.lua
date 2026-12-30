return {
  {
    'lewis6991/gitsigns.nvim',
    opts = {
      current_line_blame = true,

      on_attach = function(bufnr)
        local gitsigns = require 'gitsigns'

        local function map(mode, l, r, opts)
          opts = opts or {}
          opts.buffer = bufnr
          vim.keymap.set(mode, l, r, opts)
        end

        map('n', ']c', function()
          if vim.wo.diff then
            vim.cmd.normal { ']c', bang = true }
          else
            gitsigns.nav_hunk 'next'
          end
        end, { desc = 'Jump to next [c]hange' })

        map('n', '[c', function()
          if vim.wo.diff then
            vim.cmd.normal { '[c', bang = true }
          else
            gitsigns.nav_hunk 'prev'
          end
        end, { desc = 'Jump to previous [c]hange' })

        map('v', '<leader>hs', function()
          gitsigns.stage_hunk { vim.fn.line '.', vim.fn.line 'v' }
        end, { desc = '[s]tage hunk' })
        map('v', '<leader>hr', function()
          gitsigns.reset_hunk { vim.fn.line '.', vim.fn.line 'v' }
        end, { desc = '[r]eset hunk' })
        map('n', '<leader>hs', gitsigns.stage_hunk, { desc = '[s]tage hunk' })
        map('n', '<leader>hr', gitsigns.reset_hunk, { desc = '[r]eset hunk' })
        map('n', '<leader>hS', gitsigns.stage_buffer, { desc = '[S]tage buffer' })
        map('n', '<leader>hR', gitsigns.reset_buffer, { desc = '[R]eset buffer' })
        map('n', '<leader>hp', gitsigns.preview_hunk_inline, { desc = '[p]review hunk' })
        map('n', '<leader>hb', gitsigns.blame_line, { desc = '[b]lame line' })
        map('n', '<leader>hd', gitsigns.diffthis, { desc = '[d]iff against index' })
        map('n', '<leader>hD', function()
          gitsigns.diffthis '~'
        end, { desc = '[D]iff against worktree' })
        map('n', '<leader>hQ', function()
          gitsigns.setqflist 'all'
        end, { desc = '[Q]uickfix list of repository' })
        map('n', '<leader>hq', gitsigns.setqflist, { desc = '[q]uickfix list' })

        map('n', '<leader>tb', gitsigns.toggle_current_line_blame, { desc = '[T]oggle git show [b]lame line' })
        map('n', '<leader>tw', gitsigns.toggle_word_diff, { desc = '[T]oggle git show [w]ord diff' })
      end,
    },
  },
}
