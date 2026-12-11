-- Variable
local set = vim.opt
vim.g.mapleader = " "

if vim.loader then
  vim.loader.enable()
end

vim.g.netrw_bufsettings = 'noma nomod nu nobl nowrap ro'

-- Keymaps
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
vim.keymap.set('t', '<Esc>', [[<C-\><C-n>]], { desc = 'Exit terminal mode' })

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")


vim.keymap.set("n", "<leader>st", function()
    vim.cmd.vnew()
	vim.cmd.term()
	vim.cmd.wincmd("J")
	vim.api.nvim_win_set_height(0,15)
 end)

vim.g.netrw_liststyle = 1

-- Editor Options
vim.opt.clipboard = "unnamedplus"

vim.opt.cursorline = true
vim.opt.cursorlineopt = "number"

vim.api.nvim_set_hl(0, "CursorLineNr", {
    fg = "#ffaa00",
    bold = true,
})

vim.opt.number = true
vim.opt.relativenumber = true

-- vim.opt.wrap = true
-- vim.opt.linebreak = true
vim.opt.numberwidth = 5
vim.opt.statuscolumn = "%s%=%{v:relnum?v:relnum:v:lnum} "

-- Setting Indeting to 4 spaces from 8
vim.opt.tabstop = 4
vim.opt.softtabstop = 4 
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = true
vim.opt.wrap = false

vim.opt.hlsearch = true
vim.opt.incsearch = true

vim.opt.termguicolors = true
vim.opt.updatetime = 250
vim.opt.syntax = "on"

-- vim.opt.notermguicolors = true
-- vim.opt.colorcolumn = "80"
