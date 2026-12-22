local conform = require("conform")

conform.setup({
  formatters_by_ft = {
    -- javascript = { "oxlint",  },
    -- typescript = { "oxlint",  },
    -- javascriptreact = { "oxlint",  },
    -- typescriptreact = { "oxlint",  },
    -- json = { "oxlint",  },
    -- jsonc = { "oxlint",  },
    -- css = { "oxlint",  },
    -- astro = { "oxlint", "biome" },
    javascript = { "oxlint", "oxfmt" },
    javascriptreact = { "oxlint", "oxfmt" },
    typescript = { "oxlint", "oxfmt" },
    typescriptreact = { "oxlint", "oxfmt" },
    astro = { "oxlint", "oxfmt" },
    json = { "oxfmt" },
    jsonc = { "oxfmt" },
    css = { "oxfmt" },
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
