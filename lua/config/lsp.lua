local lspconfig = require("lspconfig")

-- Lua LSP
lspconfig.lua_ls.setup {
  settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" }, -- avoids "undefined global vim"
      },
    },
  },
}

-- C LSP
lspconfig.clangd.setup {}

