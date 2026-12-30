-- Collection of QoL utilities. Enabling `input` and `picker` also upgrades
-- opencode.nvim's `ask()` and `select()` to their snacks-powered variants.
return {
  {
    'folke/snacks.nvim',
    opts = {
      input = { enabled = true },
      picker = { enabled = true },
    },
  },
}
