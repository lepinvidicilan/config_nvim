vim.keymap.set('n', '<leader>rb', function()
  Open_term 'bash gradlew build'
end, { desc = '[B]uild Gradle' })

vim.keymap.set('n', '<leader>rr', function()
  Open_term 'bash gradlew runClient'
end, { desc = '[R]un Minecraft Client' })
