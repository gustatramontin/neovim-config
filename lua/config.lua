vim.cmd("colorscheme retrobox")

local o = vim.opt
local map = vim.keymap.set

o.relativenumber = true
o.cursorline = true
o.splitbelow = true
o.splitright= true

o.swapfile = false

vim.schedule(function()
	o.clipboard = "unnamedplus"
	o.undofile = true
end)

-- replace tabs to spaces
o.tabstop = 2
o.softtabstop = 2
o.shiftwidth = 2
o.expandtab = true
-- Optional: enable smart indentation based on syntax
o.autoindent = true 
o.smartindent = true


o.ignorecase = true
o.smartcase = true
o.lazyredraw = false

o.termguicolors = true

map('i', '<C- >', '<Esc>')
map('t', '<C-x>', '<C-\\><C-n>')

map('i', '<A-j>', '<Esc>lji')
map('i', '<A-k>', '<Esc>lki')
map('i', '<A-l>', '<Esc>lli')
map('i', '<A-h>', '<Esc>lhi')

map('n', '<Tab>', 'gt')
map('n', '<S-Tab>', 'gT')

map('n', '<Leader>e', '<cmd> Lexplore <CR>')
--map('n', '<Esc>', '<cmd>nohlsearch<CR>')
map('n', '<Esc>', function() 
  vim.cmd("nohlsearch")
  require('notify').dismiss() 
end)

map('n', '<Leader>y', '<cmd>%y<CR>')
