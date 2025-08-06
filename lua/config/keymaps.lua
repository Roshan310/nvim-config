vim.keymap.set('n', '<C-n>', ':NvimTreeToggle<CR>', { noremap = true, silent = true })
-- Visual mode delete + no yank
vim.keymap.set("x", "d", '"_d', { noremap = true, silent = true })
-- Normal mode delete + no yank
vim.keymap.set("n", "d", '"_d', { noremap = true, silent = true })
vim.keymap.set('n', '<C-B>', function()
  -- Open a horizontal split at the bottom
  vim.cmd('belowright split')
  vim.cmd('resize 12')

  -- Open terminal and run the script
  vim.cmd('terminal ./run.sh')

  -- Move cursor to the new window (which is the terminal)
  vim.cmd('startinsert')  -- Puts you in insert mode in terminal
end, { noremap = true, silent = true })

