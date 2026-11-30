local options = {
  css = { "prettier" },
  html = { "prettier" },
  formatters_by_ft = {
    lua = { "stylua" },
    dart = { "dart_format" },
    python = { "ruff_format", "ruff_organize_imports" },
    rust = { "rustfmt" },
  },

  format_on_save = {
    timeout_ms = 500,
    lsp_fallback = true,
  },
}

return options
