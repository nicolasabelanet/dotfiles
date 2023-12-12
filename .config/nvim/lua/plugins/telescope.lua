local Util = require("lazyvim.util")

return {
  "nvim-telescope/telescope.nvim",
  keys = {
    { "<leader>/", Util.telescope("live_grep", { cwd = false }), desc = "Grep (cwd)" },
    { "<leader><space>", Util.telescope("files", { cwd = false }), desc = "Find Files (cwd)" },
  },
}
