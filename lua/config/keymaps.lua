-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- <leader>cw (Clean Whitespace) --
vim.keymap.set("n", "<leader>cw", "<cmd>%s/\\s\\+$//e<cr>", { desc = "Clean Whitespace" })

-- <leader>r (Compile & Run C++) --
vim.keymap.set("n", "<leader>r", function()
  vim.cmd("w")

  local file = vim.fn.expand("%:r") -- A from A.cpp
  local output = "main"

  vim.fn.system("g++ -std=c++17 -O2 -pipe " .. file .. ".cpp -o " .. output)

  local input_file = nil

  if vim.fn.filereadable(file .. ".in") == 1 then
    input_file = file .. ".in"
  elseif vim.fn.filereadable("input.txt") == 1 then
    input_file = "input.txt"
  end

  local cmd = "./" .. output
  if input_file then
    cmd = cmd .. " < " .. input_file
  end

  vim.cmd("vsplit | terminal " .. cmd)
end, { desc = "Compile & Run (CF smart input)" })
