require("nvchad.configs.lspconfig").defaults()

-- enable default servers
local servers = {
  "html",
  "cssls",
  "pyright",
  "gopls",
  "rust_analyzer",
  "jdtls",
  "clangd",
  "tsserver",
}

vim.lsp.enable(servers)
