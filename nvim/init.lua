
------------------------------------------------------------
-- BASIC OPTIONS
------------------------------------------------------------
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.env.COLORTERM = "truecolor"
vim.opt.number         = true
vim.opt.relativenumber = true
vim.opt.termguicolors  = true
vim.opt.cursorline     = true
vim.opt.splitbelow     = true
vim.opt.splitright     = true
vim.opt.clipboard      = "unnamedplus"
vim.opt.signcolumn     = "yes"
vim.opt.scrolloff      = 8

-- >>> SWAP FILE FIX <<<
vim.opt.swapfile = false        -- no more swap file conflicts
vim.opt.backup   = false
vim.opt.undofile = true         -- persistent undo across sessions (better than swap)
vim.opt.undodir  = vim.fn.stdpath("data") .. "/undo"


-- Force nvim's terminal to use fish
vim.opt.shell = "/opt/homebrew/bin/fish"
vim.opt.termguicolors = true
------------------------------------------------------------
-- BOOTSTRAP LAZY.NVIM
------------------------------------------------------------
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

------------------------------------------------------------
-- LOAD PLUGINS (each file in lua/plugins/ is auto-loaded)
------------------------------------------------------------
require("lazy").setup("plugins")
local builtin = require('telescope.builtin')
vim.keymap.set('n', '<C-l>', builtin.find_files, { desc = 'Telescope find files' })
vim.keymap.set('n', '<C-f>', builtin.live_grep, { desc = 'Telescope live grep' })

vim.o.cmdheight = 0
require("vim._core.ui2").enable({})
------------------------------------------------------------
-- KEYMAPS (Ctrl+a prefix, tmux-style)
------------------------------------------------------------
local map = vim.keymap.set



-- Ctrl+a then o/p → cycle buffer tabs
map("n", "<C-s>o", "<cmd>BufferLineCyclePrev<cr>", { desc = "Previous buffer tab" })
map("n", "<C-s>p", "<cmd>BufferLineCycleNext<cr>", { desc = "Next buffer tab" })

-- Ctrl+a then k/l → create splits
map("n", "<C-s>k", "<cmd>split<cr>",  { desc = "Horizontal split" })
map("n", "<C-s>l", "<cmd>vsplit<cr>", { desc = "Vertical split" })

-- Ctrl+a then n → new empty tab, m → close current tab
map("n", "<C-s>m", "<cmd>enew<cr>",     { desc = "New empty buffer tab" })
map("n", "<C-s>n", "<cmd>bdelete<cr>",  { desc = "Close current buffer tab" })

-- Ctrl+a then arrow keys → move between splits
map("n", "<C-s><Left>",  "<C-w>h", { desc = "Move to left split" })
map("n", "<C-s><Down>",  "<C-w>j", { desc = "Move to lower split" })
map("n", "<C-s><Up>",    "<C-w>k", { desc = "Move to upper split" })
map("n", "<C-s><Right>", "<C-w>l", { desc = "Move to right split" })

-- Ctrl+a then c → close current split
map("n", "<C-s>c", "<cmd>close<cr>", { desc = "Close current split" })


-- -- Other keymaps to make my like easi er
local keymap = vim.api.nvim_set_keymap
local default_opts = { noremap = true, silent = true }
local expr_opts = { noremap = true, expr = true, silent = true }

-- Better escape using jk in insert and terminal mode
keymap("i", "jk", "<ESC>", default_opts)
keymap("t", "jk", "<C-\\><C-n>", default_opts)
keymap("v", "p", '"_dP', default_opts)
keymap("n", "<ESC>", ":nohlsearch<Bar>:echo<CR>", default_opts)
keymap("x", "K", ":move '<-2<CR>gv-gv", default_opts)
keymap("x", "J", ":move '>+1<CR>gv-gv", default_opts)




-- CodeCompanion kemaps

vim.keymap.set("n", "<leader>ac", "<cmd>CodeCompanionChat Toggle<cr>")
vim.keymap.set("v", "<leader>ac", "<cmd>CodeCompanionChat Add<cr>")
vim.keymap.set({"n", "v"}, "<leader>ai", "<cmd>CodeCompanion<cr>")
vim.keymap.set("n", "<leader>aa", "<cmd>CodeCompanionActions<cr>")


vim.opt.signcolumn = "no"    -- only show it when there's a sign to display


