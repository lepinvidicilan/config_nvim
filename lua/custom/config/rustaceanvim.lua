local on_attach = vim.lsp.config.on_attach
local capabilities = vim.lsp.config.capabilities

local options = {
    server = {
        on_attach = on_attach,
        capabilities = capabilities,
    },
}
return options
