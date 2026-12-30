return {
  {
    'nvim-treesitter/nvim-treesitter',
    version = 'main',

    config = function()
      local treesitter = require 'nvim-treesitter'

      treesitter.setup()

      treesitter.install {
        'bash',
        'c',
        'diff',
        'html',
        'lua',
        'luadoc',
        'markdown',
        'markdown_inline',
        'query',
        'vim',
        'vimdoc',
      }

      local available = {}
      for _, lang in ipairs(treesitter.get_available()) do
        available[lang] = true
      end

      vim.api.nvim_create_autocmd('FileType', {
        callback = function(args)
          local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)

          if lang and available[lang] then
            treesitter.install { lang }
          end
        end,
      })
    end,
  },
}
