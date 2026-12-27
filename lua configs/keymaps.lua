-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- Map CapsLock to drop to Normal Mode (Escape) from Insert and Visual modes
vim.keymap.set("i", "<CapsLock>", "<Esc>", { desc = "Exit insert mode" })
vim.keymap.set("v", "<CapsLock>", "<Esc>", { desc = "Exit visual mode" })
