vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.mouse = 'a'

vim.opt.showmode = false

vim.opt.breakindent = true

vim.opt.undofile = true

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.signcolumn = 'yes'

vim.opt.updatetime = 250

vim.opt.timeoutlen = 300

vim.opt.splitright = true
vim.opt.splitbelow = true

vim.opt.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

vim.opt.inccommand = 'split'

vim.opt.cursorline = true

vim.opt.scrolloff = 10

vim.opt.spell = true

-- Headless (devcontainer/SSH) has no X/Wayland provider; fall back to OSC 52 so
-- the `+` register reaches the host clipboard.
if vim.fn.has('clipboard') == 0 then
  vim.g.clipboard = 'osc52'
  vim.g.loaded_clipboard_provider = nil
  vim.cmd.runtime 'autoload/provider/clipboard.vim'
end
