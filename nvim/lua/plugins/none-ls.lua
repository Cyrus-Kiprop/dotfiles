return {
  {
    "nvimtools/none-ls.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvimtools/none-ls-extras.nvim",
    },
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      local null_ls = require("null-ls")

      null_ls.setup({
        sources = {
          require("none-ls.code_actions.eslint_d"),
          -- haml_lint has no nvim-lint builtin; use none-ls diagnostics instead
          null_ls.builtins.diagnostics.haml_lint,
        },
      })
    end,
  },
}
