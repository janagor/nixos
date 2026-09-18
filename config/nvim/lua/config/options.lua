-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.g.autoformat = false
vim.o.exrc = true

-- Global plain mode defaults (see lua/config/plain.lua)
vim.g.plain = {
  enable = true, -- start Neovim in plain mode
  syntax = false, -- treesitter + legacy syntax highlighting
  lint = false, -- diagnostics / linters (+ disable LSP)
}
