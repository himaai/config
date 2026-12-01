-- Settings

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4 
vim.opt.softtabstop = 4 
vim.opt.smarttab = true
vim.opt.cursorline = true
vim.opt.termguicolors = true

-- Plugins

vim.pack.add({
  "https://github.com/blazkowolf/gruber-darker.nvim",
  "https://github.com/nvim-mini/mini.pick",
  "https://github.com/nvim-mini/mini.jump2d"
})

pick = require("mini.pick")
pick.setup({
  source = {
    show = pick.default_show,
  },
}) 

require("mini.jump2d").setup()

vim.cmd.colorscheme("gruber-darker")

