return {
  "nvim-telescope/telescope.nvim",
  keys = {
    {
      "<leader><space>",
      LazyVim.pick("files", { root = false }),
      desc = "Grep (cwd)",
    },
    {
      "<leader>/",
      LazyVim.pick("live_grep", { root = false }),
      desc = "Find Files (cwd)",
    },
  },
}
