return {
  {
    "folke/snacks.nvim",
    keys = {
      { "<leader>uz", false },
    },
  },
  {
    "folke/zen-mode.nvim",
    cmd = "ZenMode",
    opts = {
      window = { width = 1, backdrop = 1 },
      -- Plain mode is independent (default on via vim.g.plain); zen only ensures it's on.
      on_open = function()
        require("config.plain").enter()
      end,
    },
    keys = {
      { "<leader>uz", "<cmd>ZenMode<cr>", desc = "Toggle Zen Mode" },
    },
  },
}
