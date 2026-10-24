local on_attach = function(_, bufnr)
  local bufmap = function(keys, func)
    vim.keymap.set('n', keys, func, { buffer = bufnr })
  end

  bufmap('<leader>r', vim.lsp.buf.rename)
  bufmap('<leader>a', vim.lsp.buf.code_action)

  bufmap('gd', vim.lsp.buf.definition)
  bufmap('gD', vim.lsp.buf.declaration)
  bufmap('gI', vim.lsp.buf.implementation)
  bufmap('gz', vim.lsp.buf.type_definition)

  bufmap('gr', require('telescope.builtin').lsp_references)
  bufmap('<leader>s', require('telescope.builtin').lsp_document_symbols)
  bufmap('<leader>S', require('telescope.builtin').lsp_dynamic_workspace_symbols)

  bufmap('K', vim.lsp.buf.hover, { buffer = bufnr })

  vim.api.nvim_buf_create_user_command(bufnr, 'Format', function(_)
    vim.lsp.buf.format()
  end, {})
end

-- set up lspconfig
local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = require('cmp_nvim_lsp').default_capabilities(capabilities)
-- require('lspconfig').lua_ls.setup{
-- 	on_attach = on_attach,
-- 	capabilities = capabilities,
-- 	Lua =  {
-- 		workspace = { checkThirdParty = false},
-- 		telemetry = {enable = false},
-- 	},
-- }

-- defaults applied to every LSP server
vim.lsp.config('*', {
  on_attach = on_attach,
  capabilities = capabilities,
})

require('neodev').setup()
vim.lsp.config('lua_ls', {
  settings = {
    Lua = {
      workspace = { checkThirdParty = false },
      telemetry = { enable = false },
    },
  },
})

-- adding lsp server package manager (mason)
-- mason-lspconfig v2 auto-enables every server installed via mason
require('mason').setup()
require('mason-lspconfig').setup()

-- rust-analyzer comes from rustup, not mason, so enable it explicitly
vim.lsp.enable('rust_analyzer')
