return {
  -- Configure LSP servers
  {
    "neovim/nvim-lspconfig",
    opts = {
      inlay_hints = { enabled = false },
      servers = {
        -- This tells nvim-lspconfig to attach the glsl_analyzer binary
        glsl_analyzer = {},
      },
    },
  },

  -- Configure Mason with the updated registry package name
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "glsl_analyzer" })
    end,
  },
}
