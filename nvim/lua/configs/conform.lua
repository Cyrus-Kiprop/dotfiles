local eslint_configs = {
  ".eslintrc", ".eslintrc.js", ".eslintrc.cjs",
  ".eslintrc.json", ".eslintrc.yaml", ".eslintrc.yml",
  "eslint.config.js", "eslint.config.mjs", "eslint.config.cjs",
}

return {
  formatters_by_ft = {
    lua             = { "stylua" },
    ruby            = { "rubocop" },
    -- eslint_d when project has an eslint config, prettier otherwise
    javascript      = { "eslint_d", "prettier", stop_after_first = true },
    typescript      = { "eslint_d", "prettier", stop_after_first = true },
    javascriptreact = { "eslint_d", "prettier", stop_after_first = true },
    typescriptreact = { "eslint_d", "prettier", stop_after_first = true },
    html            = { "prettier" },
    css             = { "prettier" },
    scss            = { "prettier" },
    json            = { "prettier" },
    yaml            = { "prettier" },
    markdown        = { "prettier" },
    sh              = { "shfmt" },
    bash            = { "shfmt" },
    zsh             = { "shfmt" },
    haml            = { "haml_lint" },
    dockerfile      = {},
    ["_"]           = { "trim_whitespace" },
  },
  formatters = {
    eslint_d = {
      condition = function(_, ctx)
        return vim.fs.find(eslint_configs, { path = ctx.filename, upward = true })[1] ~= nil
      end,
    },
    haml_lint = {
      command = "haml-lint",
      args = { "--auto-correct", "$FILENAME" },
      stdin = false,
    },
  },
  format_on_save = {
    timeout_ms = 3000,
    lsp_fallback = true,
  },
}
