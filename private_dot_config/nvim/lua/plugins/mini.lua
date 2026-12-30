return {
  { -- Collection of various small independent plugins/modules
    'echasnovski/mini.nvim',
    config = function()
      require('mini.ai').setup { n_lines = 500 }

      require('mini.surround').setup {
        mappings = {
          add = 'ysa',
          delete = 'ysd',
          find = 'ysf',
          find_left = 'ysF',
          highlight = 'ysh',
          replace = 'ysr',
          update_n_lines = 'ysn',
          suffix_last = 'l',
          suffix_next = 'n',
        },
      }
    end,
  },
}
