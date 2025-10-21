-- Lua LSP
vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" },
      },
      workspace = {
        library = vim.api.nvim_get_runtime_file("", true),
        checkThirdParty = false,
      },
      telemetry = {
        enable = false,
      },
    },
  },
})

-- TypeScript
vim.lsp.config("ts_ls", {})

-- Ruby LSP (no rubocop or formatting)
-- vim.lsp.config("ruby_lsp", {
--   init_options = {
--     enabledFeatures = {
--       documentFormatting = false,
--       diagnostics = false,
--     },
--   },
-- })

-- Uncomment if needed:
-- vim.lsp.config("gopls", {})
-- vim.lsp.config("pyright", {})
-- vim.lsp.config("rust_analyzer", {})

-- Enable configured LSP servers
vim.lsp.enable({ "lua_ls", "ts_ls" })
