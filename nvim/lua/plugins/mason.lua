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
        -- LSP servers (Mason package names)
        "lua-language-server",
        "vtsls",
        "pyright",
        "rust-analyzer",
        "html-lsp",
        "css-lsp",
        "json-lsp",
        "bash-language-server",
        "dockerfile-language-server",
        "docker-compose-language-service",
        "yaml-language-server",
        "ruby-lsp",
        -- Formatters
        "stylua",
        "prettier",
        "eslint_d",
        "rubocop",
        -- Linters
        "shellcheck",
        "haml-lint",
        "hadolint",
        "markdownlint",
      },
    },
  },
}
