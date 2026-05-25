return {
  {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
      {
        "<leader>lf",
        function() require("conform").format({ async = true, lsp_fallback = true }) end,
        desc = "Format file",
      },
    },
    opts = {
      formatters_by_ft = {
        lua        = { "stylua" },
        ruby       = { "rubocop" },
        javascript = { "eslint_d" },
        typescript = { "eslint_d" },
        javascriptreact = { "eslint_d" },
        typescriptreact = { "eslint_d" },
        tsx        = { "eslint_d" },
        jsx        = { "eslint_d" },
        html       = { "prettier" },
        css        = { "prettier" },
        json       = { "prettier" },
        yaml       = { "prettier" },
        markdown   = { "prettier", "markdownlint" },
        sh         = { "shellcheck" },
        bash       = { "shellcheck" },
        zsh        = { "shellcheck" },
        haml       = { "haml_lint" },
        dockerfile = { "hadolint" },
        ["*"]      = { "codespell" },
        ["_"]      = { "trim_whitespace", "trim_newlines" },
      },
      format_on_save = {
        timeout_ms = 3000,
        lsp_fallback = true,
      },
    },
  },
}
