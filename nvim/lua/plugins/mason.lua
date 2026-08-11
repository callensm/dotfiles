-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- Customize Mason

---@type LazySpec
return {
  -- use mason-tool-installer for automatically installing Mason packages
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    -- overrides `require("mason-tool-installer").setup(...)`
    opts = {
      -- Make sure to use the names found in `:Mason`
      ensure_installed = {
        -- Language servers
        "bash-language-server",
        "docker-language-server",
        "elixir-ls",
        "gh-actions-language-server",
        "gopls",
        "helm-ls",
        "json-lsp",
        "lua-language-server",
        "marksman",
        "postgres-language-server",
        "rust-analyzer",
        "terraform-ls",
        "typescript-language-server",

        -- Formatters
        "oxfmt",
        "shfmt",
        "stylua",
        "taplo",
        "tflint",

        -- Utilities
        "tfsec",
        "tree-sitter-cli",
      },
    },
  },
}
