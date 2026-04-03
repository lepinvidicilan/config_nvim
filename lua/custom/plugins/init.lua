-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information

return {
  {
    'catppuccin/nvim',
    name = 'catppuccin',
    priority = 1000,
  },
  {
    'cordx56/rustowl',
    version = '*', -- Latest stable version
    build = 'cargo binstall rustowl',
    lazy = false,  -- This plugin is already lazy
    opts = {
      auto_enable = false,
      idle_time = 300,
      highlight_style = 'underline',
      colors = {
        outlive = '#ff0000', -- Bright red for errors
      },
      client = {
        on_attach = function(_, buffer)
          vim.keymap.set('n', '<leader>ro', function()
            require('rustowl').toggle(buffer)
          end, { buffer = buffer, desc = 'Toggle RustOwl' })

          vim.keymap.set('n', '<leader>re', function()
            require('rustowl').enable(buffer)
          end, { buffer = buffer, desc = 'Enable RustOwl' })

          vim.keymap.set('n', '<leader>rd', function()
            require('rustowl').disable(buffer)
          end, { buffer = buffer, desc = 'Disable RustOwl' })
        end,
      },
    },
  },
  {
    'lervag/vimtex',
    lazy = false,
    init = function()
      vim.g.vimtex_view_method = 'general'
      vim.g.vimtex_format_enabled = true
    end,
  },

  { 'https://gitlab.com/HiPhish/rainbow-delimiters.nvim' },
  -- {
  --   'dlyongemallo/valgrind.nvim',
  --   config = true,
  --   dependencies = {
  --     {
  --       'vhyrro/luarocks.nvim',
  --       opts = {
  --         rocks = { 'xml2lua' },
  --       },
  --     },
  --   },
  -- },
  {
    'wassup05/fortran.nvim',
    lazy = true,
    -- load the plugin when `ft` is fortran
    ft = { 'fortran' },
    opts = {
      -- all your configuration options go here
      server_opts = {
        enabled = true,
        path = 'fortls',
        args = {
          '--notify_init',
          '--lowercase_intrinsics',
          '--hover_signature',
          '--hover_language=fortran',
          '--use_signature_help',
          '--enable_code_actions',
        },
        filetypes = { 'fortran' },
        settings = {},
      },

      fpm_opts = {
        enabled = true,
        path = 'fpm',
        args = {
          -- fpm args go here exactly as you would pass them to fpm
        },
        terminal = true,
      },

      formatter_opts = {
        enabled = true,
        path = 'fprettify',
        format_on_save = true,
        args = {
          -- fpretiffy args go here exactly as you would pass them to fprettify
        },
      },
    },
  },
  { 'ThePrimeagen/vim-be-good' },
  {
    'nvimtools/none-ls.nvim',
    dependencies = {
      'nvimtools/none-ls-extras.nvim',
      'jayp0521/mason-null-ls.nvim', -- ensure dependencies are installed
    },
    config = function()
      local null_ls = require 'null-ls'
      local formatting = null_ls.builtins.formatting   -- to setup formatters
      local diagnostics = null_ls.builtins.diagnostics -- to setup linters

      -- list of formatters & linters for mason to install
      require('mason-null-ls').setup {
        ensure_installed = {
          'checkmake',
          'prettier', -- ts/js formatter
          'eslint_d', -- ts/js linter
          'shfmt',
          'clangd',
          'clang-format',
          'ltex-ls-plus',
          -- 'stylua',   -- lua formatter; Already installed via Mason
          'ruff', -- Python linter and formatter; Already installed via Mason
          'jdtls',
        },
        -- auto-install configured formatters & linters (with null-ls)
        automatic_installation = true,
      }

      local sources = {
        diagnostics.checkmake,
        require('none-ls.formatting.ruff').with { extra_args = { '--extend-select', 'I' } },
        require 'none-ls.formatting.ruff_format',
        formatting.prettier.with { filetypes = { 'html', 'json', 'yaml', 'markdown' } },
        formatting.latexindent,
        formatting.stylua,
        formatting.shfmt.with { args = { '-i', '4' } },
        formatting.terraform_fmt,
        formatting.clang_format,
        null_ls.builtins.formatting.google_java_format,
        null_ls.builtins.diagnostics.checkstyle.with { extra_args = { '-c', '/google_checks.xml' } },
      }

      local augroup = vim.api.nvim_create_augroup('LspFormatting', {})
      null_ls.setup {
        -- debug = true, -- Enable debug mode. Inspect logs with :NullLsLog.
        sources = sources,
        -- you can reuse a shared lspconfig on_attach callback here
        on_attach = function(client, bufnr)
          if client.supports_method 'textDocument/formatting' then
            vim.api.nvim_clear_autocmds { group = augroup, buffer = bufnr }
            vim.api.nvim_create_autocmd('BufWritePre', {
              group = augroup,
              buffer = bufnr,
              callback = function()
                vim.lsp.buf.format { async = false }
              end,
            })
          end
        end,
      }
    end,
  },
  {
    'rust-lang/rust.vim',
    ft = 'rust',
    init = function()
      vim.g.rustfmt_autosave = 1
    end,
  },
  {
    'mrcjkb/rustaceanvim',
    version = '^6', -- Recommended
    lazy = false,   -- This plugin is already lazy,
    ft = 'rust',
    dependencies = 'neovim/nvim-lspconfig',
    tools = {},
    -- LSP configuration
    server = {
      on_attach = function(client, bufnr)
        local on_attach = vim.lsp.config.on_attach
        -- you can also put keymaps in here
        return on_attach
      end,
      capabilities = vim.lsp.config.capabilities,
      default_settings = {
        -- rust-analyzer language server configuration
        ['rust-analyzer'] = {},
      },
    },
    -- DAP configuration
    dap = {
      adapter = function()
        local extension_path = vim.env.HOME .. '/.vscode_oss/extensions/vadimcn.vscode-lldb-1.10.0/'
        local codelldb_path = extension_path .. 'adapter/codelldb'
        local liblldb_path = extension_path .. 'lldb/lib/liblldb'
        return cfg.get_codelldb_adapter(codelldb_path, liblldb_path)
      end,
    },
  },
  {
    'chrisgrieser/nvim-lsp-endhints',
    event = 'LspAttach',
    opts = {}, -- required, even if empty
  },
  {
    'saecki/crates.nvim',
    dependencies = 'hrsh7th/nvim-cmp',
    ft = { 'rust', 'toml' },
    config = function(_, opts)
      local crates = require 'crates'
      crates.setup(opts)
      crates.show()
    end,
  },
}
