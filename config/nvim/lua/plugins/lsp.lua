return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        clangd = {
          -- 1. THIS IS VITAL: Tells Mason to NOT install clangd, 
          -- forcing Neovim to use your Nix flake/shell clangd instead.
          mason = false, 
          cmd = {
            "clangd",
            "--background-index",
            "--clang-tidy",
            "--header-insertion=iwyu",
            "--completion-style=detailed",
            "--function-arg-placeholders",
            "--fallback-style=llvm",
            -- 2. Your working Nix paths:
            "--query-driver=/nix/store/**/*clang*,/nix/store/**/*g++*,/nix/store/**/*gcc*"
          }
        }
      }
    }
  }
}
