---@type LazySpec
return {
  "stevearc/conform.nvim",
  opts = function(_, opts)
    local util = require "conform.util"

    local web_fts = { "javascript", "javascriptreact", "typescript", "typescriptreact", "css", "html" }
    opts.formatters_by_ft = opts.formatters_by_ft or {}
    for _, ft in ipairs(web_fts) do
      opts.formatters_by_ft[ft] = { "oxfmt", "prettier", stop_after_first = true }
    end

    opts.formatters = vim.tbl_deep_extend("force", opts.formatters or {}, {
      oxfmt = {
        command = "oxfmt",
        args = { "--stdin-filepath", "$FILENAME" },
        stdin = true,
        cwd = util.root_file { ".oxfmtrc.json" },
        require_cwd = true,
      },
      prettier = {
        cwd = util.root_file {
          ".prettierrc",
          ".prettierrc.js",
          ".prettierrc.json",
          ".prettierrc.toml",
          ".prettierrc.yaml",
          ".prettierrc.yml",
        },
        require_cwd = true,
      },
    })
  end,
}
