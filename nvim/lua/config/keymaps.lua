vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

-- Window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to bottom window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to top window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Resize windows
map("n", "<C-Up>", ":resize +2<CR>", { silent = true, desc = "Resize window up" })
map("n", "<C-Down>", ":resize -2<CR>", { silent = true, desc = "Resize window down" })
map("n", "<C-Left>", ":vertical resize -2<CR>", { silent = true, desc = "Resize window left" })
map("n", "<C-Right>", ":vertical resize +2<CR>", { silent = true, desc = "Resize window right" })

-- Buffer navigation
map("n", "<S-h>",   ":bprevious<CR>", { silent = true, desc = "Previous buffer" })
map("n", "<S-l>",   ":bnext<CR>",     { silent = true, desc = "Next buffer" })
map("n", "<Tab>",   ":bnext<CR>",     { silent = true, desc = "Next buffer" })
map("n", "<S-Tab>", ":bprevious<CR>", { silent = true, desc = "Previous buffer" })
map("n", "<leader>bd", ":bdelete<CR>", { silent = true, desc = "Delete buffer" })
map("n", "<leader>bD", ":bdelete!<CR>", { silent = true, desc = "Force delete buffer" })

-- Better indenting in visual mode
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Move lines up/down
map("n", "<A-j>", ":m .+1<CR>==", { silent = true, desc = "Move line down" })
map("n", "<A-k>", ":m .-2<CR>==", { silent = true, desc = "Move line up" })
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { silent = true, desc = "Move selection down" })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { silent = true, desc = "Move selection up" })

-- Clear search highlights
map("n", "<leader>nh", ":nohl<CR>", { silent = true, desc = "Clear search highlights" })

-- Save / quit
map("n", "<leader>w", ":w<CR>", { desc = "Save file" })
map("n", "<leader>W", ":wa<CR>", { desc = "Save all files" })
map("n", "<leader>q", ":q<CR>", { desc = "Quit" })
map("n", "<leader>Q", ":qa!<CR>", { desc = "Force quit all" })

-- Select all
map("n", "<C-a>", "gg<S-v>G", { desc = "Select all" })

-- Paste without clobbering clipboard
map("v", "p", '"_dP', { desc = "Paste without overwriting register" })

-- Delete without yanking
map({ "n", "v" }, "<leader>d", '"_d', { desc = "Delete without yank" })

-- Split windows
map("n", "<leader>sv", ":vsplit<CR>", { silent = true, desc = "Split vertical" })
map("n", "<leader>sh", ":split<CR>", { silent = true, desc = "Split horizontal" })
map("n", "<leader>se", "<C-w>=", { desc = "Equal splits" })
map("n", "<leader>sx", ":close<CR>", { silent = true, desc = "Close split" })

-- Quickfix
map("n", "<leader>co", ":copen<CR>", { silent = true, desc = "Open quickfix" })
map("n", "<leader>cc", ":cclose<CR>", { silent = true, desc = "Close quickfix" })
map("n", "]q", ":cnext<CR>", { silent = true, desc = "Next quickfix" })
map("n", "[q", ":cprev<CR>", { silent = true, desc = "Prev quickfix" })

-- Fix backspace in command mode (kitty terminal)
map("c", "<BS>", "<C-h>", { noremap = true })

-- Terminal
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })
map("n", "<leader>tt", ":terminal<CR>", { desc = "Open terminal" })

-- Better up/down on wrapped lines
map({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })

-- Keep cursor centered on search
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Keep cursor centered on page up/down
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
