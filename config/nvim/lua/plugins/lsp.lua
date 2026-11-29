return {
  -- Prefer rust-analyzer via lspconfig over LazyVim's rustaceanvim.
  { "mrcjkb/rustaceanvim", enabled = false },

  {
    "neovim/nvim-lspconfig",
    opts = {
      -- Show diagnostic source in floats; keep inlay hints off by default
      -- (toggle with <leader>uh).
      diagnostics = {
        float = { source = true },
      },
      inlay_hints = {
        enabled = false,
      },
      servers = {
        clangd = {
          -- Use Nix flake/shell clangd, not Mason.
          mason = false,
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
            "--function-arg-placeholders",
            "--fallback-style=llvm",
            "--query-driver=/nix/store/**/*clang*,/nix/store/**/*g++*,/nix/store/**/*gcc*",
          },
        },

        -- rust-analyzer configuration (via lspconfig, not rustaceanvim).
        -- Requires `rustup component add rust-analyzer` (already covered by rustup).
        rust_analyzer = {
          enabled = true,
          mason = false,
          settings = {
            ["rust-analyzer"] = {
              cargo = {
                features = "all",
              },
              checkOnSave = {
                enable = true,
              },
              check = {
                command = "clippy",
              },
              imports = {
                group = {
                  enable = false,
                },
              },
              completion = {
                postfix = {
                  enable = false,
                },
              },
            },
          },
        },

        -- Enabled when the executable is on PATH (Nix shell / home packages).
        bashls = { mason = false },
        texlab = { mason = false },
        yamlls = { mason = false },
        nil_ls = { mason = false },
      },
    },
  },
}
