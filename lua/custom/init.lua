require 'custom.setup'

local v = vim.api

local function default_tab_indent()
  v.nvim_command 'set tabstop=4'
  v.nvim_command 'set shiftwidth=4'
  v.nvim_command 'set softtabstop=4'
  v.nvim_command 'set expandtab'
  v.nvim_command 'set smarttab'
end

vim.keymap.set('n', '<leader>di', default_tab_indent, { desc = 'Set [D]efault [I]indent Settings' })

local function print_table(table)
  local temp = ''
  for i, v in pairs(table) do
    temp = temp .. tostring(i) .. ',' .. tostring(v) .. ';'
  end
  print(temp)
end

vim.keymap.set('n', '<leader>rcu', function()
  require('crates').upgrade_all_crates()
end, { desc = 'Update all crates' })

function Open_term(cmd)
  local bufnr = v.nvim_create_buf(false, true)
  local id = v.nvim_open_win(bufnr, false, { split = 'below', width = 10, height = 20 })
  v.nvim_set_current_win(id)
  v.nvim_win_call(id, function()
    v.nvim_command('term ' .. cmd)
  end)
  v.nvim_input 'i'
  local current_mode = v.nvim_get_mode()
  for i, vals in pairs(current_mode) do
    print(i, vals)
  end
end

-- Source - https://stackoverflow.com/a
-- Posted by Bobby Oster, modified by community. See post 'Timeline' for change history
-- Retrieved 2025-11-11, License - CC BY-SA 3.0

-- Lua implementation of PHP scandir function
-- Slightly moddified
local function scandir(directory)
  local i, t, popen = 0, {}, io.popen
  local pfile = popen('ls -a "' .. directory .. '"')
  for filename in pfile:lines() do
    i = i + 1
    t[i] = filename
    if filename == 'gradlew' then
      require 'custom.config.keymaps.mc_mod'
    end
    if filename == 'pyproject.toml' then
      require 'custom.config.keymaps.python'
    end
    if filename == 'Cargo.toml' then
      require 'custom.config.keymaps.rust'
    end
  end
  pfile:close()
  return t
end

v.nvim_create_autocmd('VimEnter', {
  callback = function(event_args)
    scandir '.'
  end,
})

function detect_ft()
  local ft = v.nvim_get_option_value('filetype', {})
  print(ft == 'java')

  if ft == 'java' then
    require 'custom.config.keymaps.gradlew'
  end

  if ft == 'rust' or ft == 'rs' then
    require 'custom.config.keymaps.rust'
  end
end

vim.keymap.set('n', '<leader>i', function()
  local ft = v.nvim_get_option_value('filetype', {})
  print(ft)
end, { desc = 'get filetype info' })

vim.keymap.set('n', '<leader>rt', function()
  Open_term ''
end, { desc = '[R]un [T]erminal' })
v.nvim_command ':tnoremap <Esc> <C-\\><C-n>'

vim.lsp.config['pylsp'] = {
  settings = {
    pylsp = {
      plugins = {
        pyflakes = { enabled = false },
        pylint = { enabled = false },
        pycodestyle = { enabled = false },
        autopep8 = { enabled = false },
        yapf = { enabled = false },
        mccable = { enabled = false },
        pylsp_mypy = { enabled = false },
        pylsp_black = { enabled = false },
        pylsp_isort = { enabled = false },
      },
    },
  },
}
require('lsp-endhints').setup {
  icons = {
    type = '-> ',
    parameter = '󰏪 ',
    offspec = ' ', -- hint kind not defined in official LSP spec
    unknown = ' ', -- hint kind is nil
  },
  label = {
    truncateAtChars = 200,
    padding = 0,
    marginLeft = 1,
    sameKindSeparator = ', ',
  },
  extmark = {
    priority = 50,
  },
  autoEnableHints = true,
}

vim.g.rainbow_delimiters = {
  strategy = {
    [''] = 'rainbow-delimiters.strategy.global',
    vim = 'rainbow-delimiters.strategy.local',
  },
  query = {
    [''] = 'rainbow-delimiters',
    lua = 'rainbow-blocks',
  },
  priority = {
    [''] = 110,
    lua = 210,
  },
  highlight = {
    'RainbowDelimiterYellow',
    'RainbowDelimiterRed',
    -- 'RainbowDelimiterBlue',
    -- 'RainbowDelimiterOrange',
    -- 'RainbowDelimiterGreen',
    'RainbowDelimiterViolet',
    -- 'RainbowDelimiterCyan',
  },
}
