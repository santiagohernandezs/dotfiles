local conform = require("conform")

conform.setup({
  formatters_by_ft = {
    javascript = { "biome-check" },
    typescript = { "biome-check" },
    javascriptreact = { "biome-check" },
    typescriptreact = { "biome-check" },
    json = { "biome-check" },
    jsonc = { "biome-check" },
    css = { "biome-check" },
    astro = { "biome" },
    hcl = { "terraform_fmt" },
    terraform = { "terraform_fmt" },
    tf = { "terraform_fmt" },
    typst = { "typstyle" },
    ["terraform-vars"] = { "terraform_fmt" },
    tomls = { "tombi" },
    lua = { "luacheck" },
    python = { "ruff_fix", "ruff_format", "ruff_organize_imports" },
    rust = { "rustfmt", lsp_format = "fallback" },
    alloy = { "alloy" },
  },
  formatters = {
    alloy = {
      command = "grafana-alloy",
      args = { "fmt", "-" },
      stdin = true,
    },
  },
  format_on_save = {
    lsp_fallback = true,
    async = false,
    timeout_ms = 1000,
  },
})
