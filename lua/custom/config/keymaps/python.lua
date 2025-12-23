vim.keymap.set('n', '<leader>rr', function()
  Open_term 'uv run main.py'
end, { desc = '[R]un main.py with uv' })

vim.keymap.set('n', '<leader>rp', function()
  Open_term 'python3 main.py'
end, { desc = 'Run main.py with [P]ython3' })

vim.keymap.set('n', '<leader>rc', function()
  Open_term 'uv clean'
end, { desc = '[C]ean uv' })
