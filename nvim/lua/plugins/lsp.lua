return {
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      { "williamboman/mason-lspconfig.nvim", dependencies = { "williamboman/mason.nvim" } },
    },
    config = function()
      local lspconfig = require("lspconfig")
      local mason_lspconfig = require("mason-lspconfig")
      local lsp = require("configs.lspconfig")

      lsp.defaults()

      require("mason").setup()
      mason_lspconfig.setup()

      local servers = {
        "lua_ls", "vtsls", "pyright", "rust_analyzer",
        "html", "cssls", "jsonls", "bashls",
        "dockerls", "docker_compose_language_service",
        "yamlls", "ruby_lsp",
      }

      for _, server_name in ipairs(servers) do
        lspconfig[server_name].setup(vim.tbl_deep_extend("force", {
          capabilities = lsp.capabilities,
          on_attach = lsp.on_attach,
        }, lsp.servers[server_name] or {}))
      end
    end,
  },
}
