-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.spell = false

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "glsl" },
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.expandtab = true
  end,
})

vim.g.autoformat = false

-- Force Neovim to use 4-space indentations globally
-- vim.opt.tabstop = 4       -- Number of spaces a <Tab> counts for
-- vim.opt.shiftwidth = 4    -- Number of spaces used for each step of auto-indent
-- vim.opt.softtabstop = 4   -- Number of spaces a <Tab> counts for while editing
-- vim.opt.expandtab = true  -- Convert tabs to spaces
