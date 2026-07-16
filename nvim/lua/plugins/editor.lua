return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    opts = {
      filesystem = {
        filtered_items = {
          hide_dotfiles = false,
          hide_gitignored = true,
          never_show = { ".git" },
        },
      },
    },
  },

  {
    "nvim-mini/mini.move",
    event = "VeryLazy",
    opts = {
      mappings = {
        -- Visual mode
        left = "",
        right = "",
        down = "<A-j>",
        up = "<A-k>",
        -- Normal mode
        line_left = "",
        line_right = "",
        line_up = "<A-k>",
        line_down = "<A-j>",
      },
    },
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    event = "VeryLazy",
    opts = {},
  },
}
