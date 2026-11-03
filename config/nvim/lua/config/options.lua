-- Loaded before lazy.nvim startup, overrides lazyvim.config.options

vim.g.mapleader = " "
vim.g.python_recommended_style = 0

-- Keep my UI/completion stack instead of LazyVim's defaults
vim.g.lazyvim_picker = "telescope"
vim.g.lazyvim_cmp = "nvim-cmp"

-- Don't share the unnamed register with the system clipboard
vim.opt.clipboard = ""

vim.opt.number = true
vim.opt.relativenumber = true

-- Save undo state to a file
vim.opt.undofile = true

vim.opt.autoindent = true
vim.opt.smartindent = false
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 0
vim.opt.shiftwidth = 4

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.timeout = true
vim.opt.timeoutlen = 400

vim.opt.termguicolors = true
vim.opt.background = "dark"

vim.opt.wrap = true

-- Scrolling sensitivity
vim.opt.mousescroll = "ver:2,hor:4"

-- Show a column at 80 char
vim.opt.colorcolumn = "80"

-- Reserve some space for LSP diagnostics
vim.opt.signcolumn = "yes"

-- More frequent LSP action update
vim.opt.updatetime = 150

-- Highlight current line
vim.opt.cursorline = true

-- Enabled global statusline
vim.opt.laststatus = 3

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 8

-- Minimal number of screen lines to keep left and right of the cursor.
vim.opt.sidescrolloff = 8

vim.opt.mouse = "a"

vim.opt.completeopt = "menu,menuone,noselect"

vim.opt.list = true
vim.opt.listchars:append "space:·"
vim.opt.listchars:append "tab:-->"
