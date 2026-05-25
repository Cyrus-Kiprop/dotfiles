return {
  -- Statusline
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = {
        theme = "tokyonight",
        globalstatus = true,
        disabled_filetypes = { statusline = { "dashboard", "lazy", "neo-tree" } },
        component_separators = { left = "", right = "" },
        section_separators = { left = "", right = "" },
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch", "diff", "diagnostics" },
        lualine_c = {
          { "filename", path = 1 },
          {
            function()
              local recording_register = vim.fn.reg_recording()
              if recording_register == "" then return "" end
              return "Recording @" .. recording_register
            end,
            color = { fg = "#ff9e64" },
          },
        },
        lualine_x = {
          {
            function()
              local msg = "No Active LSP"
              local buf_ft = vim.api.nvim_get_option_value("filetype", { buf = 0 })
              local clients = vim.lsp.get_clients({ bufnr = 0 })
              if next(clients) == nil then return msg end
              local client_names = {}
              for _, client in ipairs(clients) do
                table.insert(client_names, client.name)
              end
              return "LSP: " .. table.concat(client_names, ", ")
            end,
            icon = "󰄭 ",
            color = { fg = "#7aa2f7" },
          },
          {
            "encoding",
            fmt = string.upper,
            cond = function()
              return vim.opt.fileencoding:get() ~= "utf-8"
            end,
          },
          {
            "fileformat",
            symbols = { unix = "LF", dos = "CRLF", mac = "CR" },
            cond = function()
              return vim.opt.fileformat:get() ~= "unix"
            end,
          },
          "filetype",
        },
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
    },
  },

  -- Buffer tabs
  {
    "akinsho/bufferline.nvim",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
      { "<leader>bp", "<cmd>BufferLineTogglePin<cr>", desc = "Pin buffer" },
      { "<leader>bP", "<cmd>BufferLineGroupClose ungrouped<cr>", desc = "Close unpinned buffers" },
    },
    opts = {
      options = {
        diagnostics = "nvim_lsp",
        always_show_bufferline = false,
        diagnostics_indicator = function(_, _, diag)
          local icons = { error = " ", warning = " " }
          local ret = (diag.error and icons.error .. diag.error .. " " or "")
            .. (diag.warning and icons.warning .. diag.warning or "")
          return vim.trim(ret)
        end,
        offsets = {
          {
            filetype = "neo-tree",
            text = "File Explorer",
            highlight = "Directory",
            text_align = "left",
          },
        },
      },
    },
  },

  -- File explorer
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
      {
        "s1n7ax/nvim-window-picker",
        version = "2.*",
        opts = {
          filter_rules = {
            include_current_win = false,
            autoselect_one = true,
            bo = {
              filetype = { "neo-tree", "neo-tree-popup", "notify" },
              buftype = { "terminal", "quickfix" },
            },
          },
        },
      },
    },
    cmd = "Neotree",
    keys = {
      { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle file explorer" },
      { "<leader>o", "<cmd>Neotree focus<cr>", desc = "Focus file explorer" },
    },
    opts = {
      filesystem = {
        bind_to_cwd = true,
        cwd_target = { sidebar = "tab", current = "window" },
        follow_current_file = { enabled = true },
        use_libuv_file_watcher = true,
        filtered_items = {
          visible = false,
          hide_dotfiles = false,
          hide_gitignored = true,
        },
      },
      window = {
        mappings = {
          ["<space>"] = "none",
          ["<CR>"] = function(state)
            local node = state.tree:get_node()
            if node.type == "directory" then
              state.commands["toggle_node"](state)
            else
              state.commands["open_with_window_picker"](state)
            end
          end,
          ["l"]       = "toggle_node",
          ["h"]       = "close_node",
          ["<BS>"]    = "navigate_up",
          ["."]       = "set_root",
          ["w"]       = "open_with_window_picker",
          ["s"]       = "split_with_window_picker",
          ["v"]       = "vsplit_with_window_picker",
        },
      },
      default_component_configs = {
        indent = { with_expanders = true },
      },
    },
  },

  -- Which-key
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "classic",
      plugins = { spelling = true },
      spec = {
        { "<leader>f",  group = "Find/Telescope" },
        { "<leader>g",  group = "Git" },
        { "<leader>l",  group = "LSP" },
        { "<leader>s",  group = "Search & Replace" },
        { "<leader>x",  group = "Diagnostics" },
        { "<leader>b",  group = "Buffer" },
        { "<leader>c",  group = "Code" },
        { "<leader>r",  group = "Rename" },
        { "<leader>t",  group = "Toggle" },
        { "<leader>gh", group = "Git hunks" },
      },
    },
    config = function(_, opts)
      local wk = require("which-key")
      wk.setup(opts)
    end,
  },

  -- Notifications
  {
    "rcarriga/nvim-notify",
    opts = {
      timeout = 3000,
      render = "compact",
      max_height = function() return math.floor(vim.o.lines * 0.75) end,
      max_width = function() return math.floor(vim.o.columns * 0.75) end,
    },
    config = function(_, opts)
      local notify = require("notify")
      notify.setup(opts)
      vim.notify = notify
    end,
  },

  -- Startup dashboard
  {
    "nvimdev/dashboard-nvim",
    event = "VimEnter",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      theme = "doom",
      config = {
        header = {
          "",
          "  ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗",
          "  ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║",
          "  ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║",
          "  ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║",
          "  ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║",
          "  ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝",
          "",
        },
        center = {
          { action = "Telescope find_files",  desc = " Find file",    icon = " ", key = "f" },
          { action = "ene | startinsert",     desc = " New file",     icon = " ", key = "n" },
          { action = "Telescope oldfiles",    desc = " Recent files", icon = " ", key = "r" },
          { action = "Telescope live_grep",   desc = " Find text",    icon = " ", key = "g" },
          { action = "Lazy",                  desc = " Plugins",      icon = "󰒲 ", key = "l" },
          { action = "Mason",                 desc = " LSP servers",  icon = " ", key = "m" },
          { action = "qa",                    desc = " Quit",         icon = " ", key = "q" },
        },
        footer = function()
          local stats = require("lazy").stats()
          return { "⚡ " .. stats.count .. " plugins loaded in " .. stats.startuptime .. "ms" }
        end,
      },
    },
  },
}
