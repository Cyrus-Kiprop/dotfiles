local lint = require("lint")

lint.linters_by_ft = {
  javascript      = { "eslint_d" },
  typescript      = { "eslint_d" },
  javascriptreact = { "eslint_d" },
  typescriptreact = { "eslint_d" },
  css             = { "stylelint" },
  scss            = { "stylelint" },
  -- rubocop omitted: ruby_lsp spawns rubocop --lsp internally
  -- haml_lint not in nvim-lint registry; handled via none-ls diagnostics
  sh              = { "shellcheck" },
  bash            = { "shellcheck" },
  zsh             = { "shellcheck" },
  dockerfile      = { "hadolint" },
  markdown        = { "markdownlint" },
}

vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
  group = vim.api.nvim_create_augroup("nvim_lint", { clear = true }),
  callback = function()
    lint.try_lint()
  end,
})
