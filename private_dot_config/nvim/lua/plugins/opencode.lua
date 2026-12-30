return {
  'nickjvandyke/opencode.nvim',
  config = function()
    ---@type opencode.Opts
    vim.g.opencode_opts = {
      -- The defaults are a good starting point; see
      -- https://github.com/nickjvandyke/opencode.nvim/blob/main/lua/opencode/config.lua
      -- for every available option.
    }

    local opencode = require 'opencode'

    vim.keymap.set({ 'n', 'x' }, '<leader>oa', function()
      opencode.ask '@this: '
    end, { desc = '[O]penCode [A]sk...' })

    vim.keymap.set({ 'n', 'x' }, '<leader>os', function()
      opencode.select()
    end, { desc = '[O]penCode [S]elect' })

    vim.keymap.set({ 'n', 'x' }, '<leader>og', function()
      return opencode.operator '@this'
    end, { desc = '[O]penCode send ran[g]e', expr = true })

    vim.keymap.set('n', '<leader>ogg', function()
      return opencode.operator '@this' .. '_'
    end, { desc = '[O]penCode send line', expr = true })
  end,
}
