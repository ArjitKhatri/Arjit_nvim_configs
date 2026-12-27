-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
-- -- Force Neovim to recalculate layout and redraw cleanly when full-screening / resizing
vim.api.nvim_create_autocmd("VimResized", {
  group = vim.api.nvim_create_augroup("RestoreLayoutOnResize", { clear = true }),
  callback = function()
    -- Re-equalize split windows cleanly
    vim.cmd("wincmd =")
    -- Force Neovim to redraw the entire screen buffer
    vim.cmd("redraw!")
  end,
})
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "c", "cpp" },
  callback = function()
    vim.bo.cindent = false
  end,
})

vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    vim.opt_local.listchars = { tab = "  ", trail = "·", nbsp = "␣" }
  end,
})
