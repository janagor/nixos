-- Editor utilities inspired by external Neovim workflows,
-- adapted to LazyVim (fzf-lua + blink.cmp already present).
return {
  -- Function signatures via blink.cmp (instead of lsp_signature.nvim).
  {
    "saghen/blink.cmp",
    opts = {
      signature = {
        enabled = true,
      },
    },
  },

  -- Proximity-based file search (<leader>fP).
  -- Requires: cargo install proximity-sort
  {
    "ibhagwan/fzf-lua",
    keys = {
      {
        "<leader>fP",
        function()
          local opts = {}
          opts.cmd = "fd --color=never --hidden --type f --type l --exclude .git"
          local file = vim.fn.expand("%")
          if file ~= "" and vim.fn.executable("proximity-sort") == 1 then
            opts.cmd = opts.cmd .. (" | proximity-sort %s"):format(vim.fn.shellescape(file))
            opts.fzf_opts = {
              ["--scheme"] = "path",
              ["--tiebreak"] = "index",
            }
          end
          require("fzf-lua").files(opts)
        end,
        desc = "Find Files (proximity)",
      },
    },
  },

  -- Lightweight YAML buffer helpers (optional; LazyVim yaml extra covers LSP).
  {
    "cuducos/yaml.nvim",
    ft = { "yaml" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
    },
  },

  -- Enhanced % matching for language constructs.
  {
    "andymass/vim-matchup",
    event = "LazyFile",
    opts = {
      matchparen = { offscreen = { method = "popup" } },
    },
    config = function(_, opts)
      vim.g.matchup_matchparen_offscreen = opts.matchparen.offscreen
    end,
  },

  -- :DevTools — quick inventory of analysis binaries and active LSP clients.
  {
    "LazyVim/LazyVim",
    opts = function()
      vim.api.nvim_create_user_command("DevTools", function()
        local tools = {
          "clangd",
          "clang-tidy",
          "include-what-you-use",
          "rust-analyzer",
          "cargo",
          "clippy",
          "pyright",
          "ruff",
          "nil",
          "statix",
          "deadnix",
          "bash-language-server",
          "shellcheck",
          "texlab",
          "yaml-language-server",
          "yamllint",
          "actionlint",
          "cmakelint",
          "hadolint",
          "selene",
          "markdownlint",
          "proximity-sort",
        }

        local lines = { "Development tools", string.rep("─", 40) }
        for _, name in ipairs(tools) do
          local ok = vim.fn.executable(name) == 1
          -- Clippy ships as clippy-driver / `cargo clippy`, not a bare `clippy` binary.
          if name == "clippy" then
            ok = vim.fn.executable("clippy-driver") == 1
          end
          lines[#lines + 1] = string.format("  %-24s %s", name, ok and "✓" or "✗")
        end

        lines[#lines + 1] = ""
        lines[#lines + 1] = "Active LSP clients"
        lines[#lines + 1] = string.rep("─", 40)
        local clients = vim.lsp.get_clients({ bufnr = 0 })
        if #clients == 0 then
          lines[#lines + 1] = "  (none on current buffer)"
        else
          for _, client in ipairs(clients) do
            lines[#lines + 1] = string.format("  %s", client.name)
          end
        end

        vim.notify(table.concat(lines, "\n"), vim.log.levels.INFO, { title = "DevTools" })
      end, { desc = "Show analysis tools and LSP clients" })
    end,
  },
}
