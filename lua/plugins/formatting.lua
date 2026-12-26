return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      -- This maps your .frag and .vert files to clang-format
      glsl = { "clang_format" },
      cpp = { "clang_format" },
    },
    formatters = {
      clang_format = {
        -- This trick forces clang-format to treat the GLSL code as C++ 
        -- internal to the formatter, without confusing Neovim's LSP.
        prepend_args = { "-assume-filename=main.cpp" },
      },
    },
  },
}
