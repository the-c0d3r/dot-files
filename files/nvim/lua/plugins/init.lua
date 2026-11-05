return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre", -- format on save
    opts = require "configs.conform",
  },

  -- lsp for syntax highlight
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  -- installed by :MasonInstallAll
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        "ansible-language-server",
        "bash-language-server",
        "clangd",
        "dockerfile-language-server",
        "html-lsp",
        "json-lsp",
        "lua-language-server",
        "python-lsp-server",
        "stylua",
        "yaml-language-server",
        -- shell
        "shfmt",
        "shellcheck",
      },
    },
  },
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = {
        "bash",
        "c",
        "cpp",
        "css",
        "html",
        "javascript",
        "json",
        "lua",
        "markdown",
        "markdown_inline",
        "python",
        "vim",
        "yaml",
      },
    },
  },

  -- smooth scrolling
  {
    "karb94/neoscroll.nvim",
    lazy = false,
    config = function()
      require("neoscroll").setup()
    end,
  },

  -- show marks
  {
    "chentoast/marks.nvim",
    lazy = false,
    config = function()
      require("marks").setup()
    end,
  },

  -- cursorline highlight, highlight same keywords as cursor
  {
    "RRethy/vim-illuminate",
    event = "BufReadPost",
    config = function()
      require("illuminate").configure {}
    end,
  },

  -- diff view
  {
    "sindrets/diffview.nvim",
    dependencies = "nvim-lua/plenary.nvim",
    cmd = {
      "DiffviewOpen",
      "DiffviewFileHistory",
      "DiffviewClose",
      "DiffviewToggleFiles",
      "DiffviewFocusFiles",
      "DiffviewRefresh",
    },
    config = function()
      require("diffview").setup()
    end,
  },

  -- auto session
  {
    "rmagatti/auto-session",
    lazy = false,
    config = function()
      require("auto-session").setup {
        log_level = "error",
        auto_session_suppress_dirs = { "~/Downloads", "/" },
      }
    end,
  },

  -- show lsp signature while typing functions and arguments
  {
    "ray-x/lsp_signature.nvim",
    lazy = false,
    config = function()
      require("lsp_signature").setup {
        floating_window_above_cur_line = false,
      }
    end,
  },

  -- highlights for TODO: and stuff
  {
    "folke/todo-comments.nvim",
    lazy = false,
    dependencies = "nvim-lua/plenary.nvim",
    config = function()
      require("todo-comments").setup {}
    end,
  },

  -- context
  {
    "nvim-treesitter/nvim-treesitter-context",
    lazy = false,
    dependencies = "nvim-treesitter/nvim-treesitter",
    config = function()
      require("treesitter-context").setup {}
    end,
  },

  -- rename
  {
    "smjonas/inc-rename.nvim",
    lazy = false,
    config = function()
      require("inc_rename").setup {}
    end,
  },

  -- lazygit
  {
    "kdheepak/lazygit.nvim",
    lazy = false,
  },

  -- hex editor
  {
    "RaafatTurki/hex.nvim",
    lazy = false,
    config = function()
      require("hex").setup()
    end,
  },

  -- file management
  {
    "stevearc/oil.nvim",
    lazy = false,
    config = function()
      require("oil").setup()
    end,
  },

  -- refactoring
  {
    "Wansmer/sibling-swap.nvim",
    lazy = false,
    dependencies = { "nvim-treesitter" },
    config = function()
      require("sibling-swap").setup()
    end,
  },

  -- annotation, doxygen generator
  {
    "danymat/neogen",
    lazy = false,
    dependencies = "nvim-treesitter/nvim-treesitter",
    config = true,
  },

  -- smooth cursor
  {
    "sphamba/smear-cursor.nvim",
    lazy = false,
    opts = {
      -- Smear cursor when switching buffers or windows.
      smear_between_buffers = true,

      -- Smear cursor when moving within line or to neighbor lines.
      -- Use `min_horizontal_distance_smear` and `min_vertical_distance_smear` for finer control
      smear_between_neighbor_lines = true,

      -- Draw the smear in buffer space instead of screen space when scrolling
      scroll_buffer_space = true,

      -- Set to `true` if your font supports legacy computing symbols (block unicode symbols).
      -- Smears and particles will look a lot less blocky.
      legacy_computing_symbols_support = false,

      -- Smear cursor in insert mode.
      -- See also `vertical_bar_cursor_insert_mode` and `distance_stop_animating_vertical_bar`.
      smear_insert_mode = true,
    },
  },

  -- nvchad's new UI framework
  {
    "nvchad/volt",
    lazy = true,
  },
  -- UI based color picker
  {
    "nvchad/minty",
    lazy = true,
  },
  -- UI based menu
  {
    "nvchad/menu",
    lazy = true,
  },
}
