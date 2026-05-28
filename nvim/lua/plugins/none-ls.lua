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
          -- eslint_d: apply eslint fix suggestions as code actions
          require("none-ls.code_actions.eslint_d"),

          -- shellcheck: quick fixes for shell script diagnostics
          null_ls.builtins.code_actions.shellcheck,
        },
      })
    end,
  },
}
