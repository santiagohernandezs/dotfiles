-- Cargar explícitamente las configuraciones de ~/.config/nvim/lsp/ para que
-- tengan prioridad sobre los defaults de nvim-lspconfig en Neovim 0.12
local lsp_dir = vim.fn.stdpath("config") .. "/lsp"
for _, file in ipairs(vim.fn.glob(lsp_dir .. "/*.lua", true, true)) do
  local name = vim.fn.fnamemodify(file, ":t:r")
  local ok, cfg = pcall(dofile, file)
  if ok and type(cfg) == "table" then
    vim.lsp.config(name, cfg)
  end
end

local servers = { "lua_ls", "rust_analyzer", "jsonls", "yamlls", "bashls", "astro", "qml-language-server",
  "dockerls", "tsgo", "vtsls", "tinymist", "terraform_lsp", "tombi", "tailwindcss", "vue_ls", "ty" }
vim.lsp.enable(servers)

-- Configuración global de diagnósticos
vim.diagnostic.config({
  virtual_text = true,
  underline = true,
  severity_sort = true,
  float = { border = "rounded" },
})
