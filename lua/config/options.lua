-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Only options that differ from LazyVim's defaults are set here.
local opt = vim.opt

-- indentation: 4 spaces
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4

opt.scrolloff = 10
opt.sidescrolloff = 10
opt.colorcolumn = "100"
opt.autowrite = false -- LazyVim enables this; keep explicit saves
opt.iskeyword:append("-") -- treat foo-bar as one word
opt.path:append("**") -- :find searches subdirectories
opt.synmaxcol = 300

-- block cursor in insert mode too
opt.guicursor =
    "n-v-c:block,i-ci-ve:block,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175"

-- keep using the existing undo history location
local undodir = vim.fn.expand("~/.vim/undodir")
vim.fn.mkdir(undodir, "p")
opt.undodir = undodir
