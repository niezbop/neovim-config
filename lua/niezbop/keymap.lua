vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("n", "<leader>pv", vim.cmd.Ex, { desc = "[P]roject [V]iew" })
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>")

vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostic [Q]uickfix list" })

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
-- vim.keymap.set("n", "<C-h>", "<C-w><C-h>", { desc = "Move focus to the left window" })
-- vim.keymap.set("n", "<C-l>", "<C-w><C-l>", { desc = "Move focus to the right window" })
-- vim.keymap.set("n", "<C-j>", "<C-w><C-j>", { desc = "Move focus to the lower window" })
-- vim.keymap.set("n", "<C-k>", "<C-w><C-k>", { desc = "Move focus to the upper window" })

vim.keymap.set("n", "<S-h>", vim.cmd.bprevious, { desc = "Previous buffer" })
vim.keymap.set("n", "<S-l>", vim.cmd.bnext, { desc = "Next buffer" })

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move highlighted line down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move highlighted line up" })

-- Keep functionality of J but don't move cursor when doing so
vim.keymap.set("n", "J", "mzJ`z")

-- Git
vim.keymap.set("n", "<leader>gs", vim.cmd.Git, { desc = "[G]it [S]tatus" })

-- Simpler copy/paste
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], { desc = "[Y]ank highlighted text in clipboard" })
vim.keymap.set("n", "<leader>Y", [["+Y]], { desc = "[Y]ank highlighted line in clipboard" })

-- Colorizer
vim.keymap.set("n", "<leader>ca", vim.cmd.ColorizerAttachToBuffer, { desc = "[C]olorizer: [A]ttach to buffer" })
vim.keymap.set("n", "<leader>cd", vim.cmd.ColorizerDetachFromBuffer, { desc = "[C]olorizer: [D]etach from buffer" })

-- TMUX session switcher (replicates Zsh <C-f> behavior)
vim.keymap.set({ "n", "v", "t" }, "<C-f>", function()
  vim.fn.system("tmux display-popup -E tmux-sessionizer")
end, { desc = "TMUX session switcher" })
