return {
  "nvimtools/none-ls.nvim",
  event = {
    "BufReadPre",
    "BufNewFile",
  },
  dependencies = {
    "mason.nvim",
  },
  opts = function()
    local nls = require("null-ls")
    return {
      root_dir = require("null-ls.utils").root_pattern(".git"),
      sources = {
        nls.builtins.formatting.autopep8,
        nls.builtins.formatting.stylua,
        nls.builtins.formatting.eslint_d,
        nls.builtins.formatting.prettier.with({
          filetypes = {
            "html",
          },
        }),
        nls.builtins.formatting.clang_format.with({
          filetypes = {
            "javascript",
          },
        }),
        -- nls.builtins.diagnostics.flake8,
      },
    }
  end,
}
