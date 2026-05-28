return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      { "williamboman/mason-lspconfig.nvim", dependencies = { "williamboman/mason.nvim" } },
    },
    config = function()
      local lsp = require("configs.lspconfig")

      lsp.defaults()

      require("mason").setup()
      require("mason-lspconfig").setup()

      -- Apply server-specific overrides
      for server, config in pairs(lsp.servers) do
        vim.lsp.config(server, config)
      end

      -- ts_ls conflicts with vtsls — disable it explicitly
      vim.lsp.enable("ts_ls", false)

      -- Enable servers (nvim-lspconfig provides their definitions)
      vim.lsp.enable({
        "lua_ls", "vtsls", "pyright", "rust_analyzer",
        "html", "cssls", "jsonls", "bashls",
        "dockerls", "docker_compose_language_service",
        "yamlls", "ruby_lsp",
      })
    end,
  },
}
