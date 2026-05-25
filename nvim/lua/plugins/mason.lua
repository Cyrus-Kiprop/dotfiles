return {
  {
    "williamboman/mason.nvim",
    cmd = "Mason",
    keys = { { "<leader>cm", ":Mason<CR>", desc = "Mason" } },
    build = ":MasonUpdate",
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = {
        "stylua",
        "prettier",
        "eslint_d",
        "shellcheck",
        "rubocop",
        "haml-lint",
        "hadolint",
        "markdownlint",
        "markdown-toc",
      },
    },
  },
}
