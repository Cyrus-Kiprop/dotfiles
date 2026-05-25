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
      local mason = require("mason")
      local mason_lspconfig = require("mason-lspconfig")
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      mason.setup()

      local on_attach = function(_, bufnr)
        local map = function(keys, func, desc)
          vim.keymap.set("n", keys, func, { buffer = bufnr, desc = "LSP: " .. desc })
        end

        local b = require("telescope.builtin")

        map("gd", b.lsp_definitions, "Go to definition")
        map("gr", b.lsp_references, "Go to references")
        map("gI", b.lsp_implementations, "Go to implementation")
        map("gy", b.lsp_type_definitions, "Go to type definition")
        map("gD", vim.lsp.buf.declaration, "Go to declaration")

        map("K", vim.lsp.buf.hover, "Hover docs")
        map("<leader>k", vim.lsp.buf.signature_help, "Signature help")

        map("<leader>ca", vim.lsp.buf.code_action, "Code action")
        map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")

        map("<leader>lD", b.lsp_document_symbols, "Document symbols")
        map("<leader>lw", b.lsp_dynamic_workspace_symbols, "Workspace symbols")

        map("[d", vim.diagnostic.goto_prev, "Previous diagnostic")
        map("]d", vim.diagnostic.goto_next, "Next diagnostic")
        map("<leader>e", vim.diagnostic.open_float, "Show diagnostic float")
        map("<leader>dl", vim.diagnostic.setloclist, "Diagnostic list")

        if vim.lsp.inlay_hint then
          map("<leader>ti", function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
          end, "Toggle inlay hints")
        end
      end

      -- Diagnostic UI
      vim.diagnostic.config({
        virtual_text = { prefix = "●" },
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
        float = { border = "rounded", source = true },
      })

      local signs = { Error = " ", Warn = " ", Hint = "󰠠 ", Info = " " }
      for type, icon in pairs(signs) do
        local hl = "DiagnosticSign" .. type
        vim.fn.sign_define(hl, { text = icon, texthl = hl, numhl = "" })
      end

      -- Default server settings
      local server_configs = {
        lua_ls = {
          settings = {
            Lua = {
              runtime = { version = "LuaJIT" },
              workspace = {
                checkThirdParty = false,
                library = {
                  vim.env.VIMRUNTIME,
                  "${3rd}/luv/library",
                },
              },
              telemetry = { enable = false },
              diagnostics = { globals = { "vim" } },
            },
          },
        },
        ruby_lsp = {
          settings = {
            rubyLsp = {
              formatter = "none", -- Handled by conform.nvim
            },
          },
        },
        vtsls = {
          settings = {
            typescript = {
              updateImportsOnFileMove = { enabled = "always" },
              inlayHints = {
                parameterNames = { enabled = "all" },
                parameterTypes = { enabled = true },
                variableTypes = { enabled = true },
                propertyDeclarationTypes = { enabled = true },
                functionLikeReturnTypes = { enabled = true },
                enumMemberValues = { enabled = true },
              },
            },
            javascript = {
              updateImportsOnFileMove = { enabled = "always" },
              inlayHints = {
                parameterNames = { enabled = "all" },
                parameterTypes = { enabled = true },
                variableTypes = { enabled = true },
                propertyDeclarationTypes = { enabled = true },
                functionLikeReturnTypes = { enabled = true },
                enumMemberValues = { enabled = true },
              },
            },
            vtsls = {
              enableMoveToFileCodeAction = true,
              autoUseWorkspaceTsdk = true,
              experimental = {
                completion = {
                  enableServerSidePolyfills = true,
                },
              },
            },
          },
        },
      }

      mason_lspconfig.setup({
        ensure_installed = {
          "lua_ls",
          "vtsls",
          "pyright",
          "rust_analyzer",
          "html",
          "cssls",
          "jsonls",
          "bashls",
          "dockerls",
          "docker_compose_language_service",
          "yamlls",
          "ruby_lsp",
        },
        automatic_installation = true,
      })

      if mason_lspconfig.setup_handlers then
        mason_lspconfig.setup_handlers({
          function(server_name)
            local opts = vim.tbl_deep_extend("force", {
              capabilities = capabilities,
              on_attach = on_attach,
            }, server_configs[server_name] or {})

            lspconfig[server_name].setup(opts)
          end,
        })
      else
        vim.notify("mason-lspconfig: setup_handlers is nil", vim.log.levels.ERROR)
      end
    end,
  },
}
