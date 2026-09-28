-- [[ LSP Setup ]]
local servers = { "lua_ls", "rust_analyzer", "jsonls", "yamlls", "bashls", "astro", "qml-language-server",
  "dockerls", "tsgo", "tinymist", "terraform_lsp", "tombi", "tailwindcss" }
vim.lsp.enable(servers)

-- Configuración global de diagnósticos
vim.diagnostic.config({
  virtual_text = true,
  underline = true,
  severity_sort = true,
  float = { border = "rounded" },
})
