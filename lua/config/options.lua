-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
vim.opt.scrolloff = 10
vim.opt.spell = false
vim.opt.spelllang = { "en", "fr" }
vim.opt.colorcolumn = "80"
vim.lsp.log.set_level("ERROR")
vim.g.snacks_animate = false
vim.opt.mouse = ""
vim.filetype.add({
  extension = {
    sage = "python",
  },
})
vim.opt.exrc = true
