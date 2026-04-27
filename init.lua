local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "

-- Enable the clangd config we just created
vim.lsp.enable('clangd')
vim.lsp.enable('typescript')

-- Global LSP settings (shared across all servers)
vim.lsp.config('*', {
  root_markers = { '.git' },
  on_attach = function(client, bufnr)
    -- Custom keymaps or settings on attach
    -- (Note: 0.11+ already has many grn, gra, grr defaults)
  end,
})

require("lazy").setup({
	{ import = "plugins" }
})

require("config")
