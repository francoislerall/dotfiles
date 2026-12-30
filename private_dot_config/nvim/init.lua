vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.g.have_nerd_font = true

-- Put Mason bin on PATH so tools installed by Mason (prettier, stylua,
-- language servers, etc.) are discoverable by conform/Neovim.
vim.env.PATH = vim.fn.stdpath 'data' .. '/mason/bin:' .. vim.env.PATH

require('vim._core.ui2').enable {}

-- Treesitter parsers
vim.treesitter.language.register('tsx', 'typescriptreact')
vim.treesitter.language.register('typescript', 'typescript')

require 'config'
require('pack').setup()
