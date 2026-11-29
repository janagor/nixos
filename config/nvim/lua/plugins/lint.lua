-- Extra static analysis via nvim-lint.
-- Linters run only when the matching executable is available.
return {
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        nix = { "statix", "deadnix" },
        sh = { "shellcheck" },
        bash = { "shellcheck" },
        yaml = { "yamllint", "actionlint" },
        lua = { "selene" },
        cmake = { "cmakelint" },
        dockerfile = { "hadolint" },
        markdown = { "markdownlint" },
      },
      linters = {
        -- Only lint GitHub Actions workflows with actionlint.
        actionlint = {
          condition = function(ctx)
            return ctx.filename:match("%.github/workflows/") ~= nil
          end,
        },
        -- Prefer an explicit selene.toml when present.
        selene = {
          condition = function(ctx)
            return vim.fs.find({ "selene.toml", "selene.yml" }, { path = ctx.filename, upward = true })[1] ~= nil
          end,
        },
      },
    },
  },
}
