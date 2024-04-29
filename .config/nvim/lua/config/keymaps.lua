-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- This file is automatically loaded by lazyvim.config.init
local Util = require("lazyvim.util")

--lazygit
vim.keymap.set("n", "<leader>gg", function()
	Util.terminal({ "lazygit" }, { esc_esc = false, ctrl_hjkl = false })
end, { desc = "Lazygit (cwd)" })

vim.keymap.set("n", "<leader>gG", function()
	Util.terminal({ "lazygit" }, { cwd = Util.root(), esc_esc = false, ctrl_hjkl = false })
end, { desc = "Lazygit (root dir)" })

-- better up/down
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Move a half page screen up" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Move a half page screen down" })

-- unset shift-h/shift-l
vim.keymap.del("n", "<S-l>")
vim.keymap.del("n", "<S-h>")
