vim.keymap.set('n', '<leader>rr', function()
	Open_term 'cargo run'
end, { desc = '[R]un main.py with uv' })
