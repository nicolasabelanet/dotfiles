return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      lua = {
        "stylua",
      },
      javascript = {
        "eslint_d",
        "clang_format",
      },
      html = {
        "prettierd",
      },
      python = {
        "ruff_fix",
        "ruff_format",
      },
    },
  },
}
