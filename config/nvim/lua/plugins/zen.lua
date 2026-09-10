return {
  -- Prefer folke/zen-mode over Snacks zen for this keymap.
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
      window = {
        backdrop = 1,
        width = 120
        options = {
          signcolumn = "no",
          number = false,
          relativenumber = false,
          cursorline = false,
          foldcolumn = "0",
          list = false,
        },
      },
      plugins = {
        options = {
          enabled = true,
          laststatus = 0,
        },
        twilight = { enabled = false },
        gitsigns = { enabled = true },
        todo = { enabled = true },
      },
      on_open = function()
        local buf = vim.api.nvim_get_current_buf()
        vim.b[buf]._zen_plain = true

        vim.diagnostic.enable(false, { bufnr = buf })

        local names = {}
        for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf })) do
          names[#names + 1] = client.name
          vim.lsp.buf_detach_client(buf, client.id)
        end
        vim.b[buf]._zen_lsp = names

        vim.b[buf].autoformat = false
        pcall(vim.cmd, "ConformDisable!")

        pcall(vim.treesitter.stop, buf)
        pcall(vim.cmd, "syntax off")
        vim.opt_local.spell = false
      end,
      on_close = function()
        local buf = vim.api.nvim_get_current_buf()
        if not vim.b[buf]._zen_plain then
          return
        end
        vim.b[buf]._zen_plain = nil

        vim.diagnostic.enable(true, { bufnr = buf })

        -- LazyVim / nvim 0.11+ has no :LspStart; re-fire FileType to reattach.
        vim.schedule(function()
          if not vim.api.nvim_buf_is_valid(buf) then
            return
          end
          for _, name in ipairs(vim.b[buf]._zen_lsp or {}) do
            pcall(vim.lsp.enable, name)
          end
          vim.b[buf]._zen_lsp = nil
          vim.api.nvim_exec_autocmds("FileType", { buffer = buf, modeline = false })
        end)

        vim.b[buf].autoformat = nil
        pcall(vim.cmd, "ConformEnable")

        pcall(vim.treesitter.start, buf)
        pcall(vim.cmd, "syntax on")
      end,
    },
    keys = {
      {
        "<leader>uz",
        "<cmd>ZenMode<cr>",
        desc = "Toggle Zen Mode (plain)",
      },
    },
  },
}
