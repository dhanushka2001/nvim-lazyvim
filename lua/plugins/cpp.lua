return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {
          -- Your existing cmd config...
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
            "--function-arg-placeholders",
            -- "--fallback-style=file",
            -- "--fallback-style={BasedOnStyle:llvm,IndentWidth:4,NamespaceIndentation:All,IndentPPDirectives:BeforeHash}",
            -- "--fallback-style={\"BasedOnStyle\":\"llvm\",\"IndentWidth\":4,\"ColumnLimit\":120,\"AllowShortLoopsOnASingleLine\":true,\"NamespaceIndentation\":\"All\",\"IndentPPDirectives\":\"BeforeHash\"}",
            -- "--fallback-style={BasedOnStyle: llvm, IndentWidth: 4, NamespaceIndentation: All}",
            "--query-driver=/usr/bin/g++,/usr/bin/gcc",
          },
        },
      },
      -- This part ensures Neovim itself uses 4 spaces for C++
      setup = {
        clangd = function(_, opts)
          vim.api.nvim_create_autocmd("FileType", {
            pattern = { "cpp", "c", "h", "hpp" },
            callback = function()
              vim.opt_local.tabstop = 4
              vim.opt_local.shiftwidth = 4
              vim.opt_local.softtabstop = 4
              vim.opt_local.expandtab = true
            end,
          })
        end,
      },
    },
  },
}
