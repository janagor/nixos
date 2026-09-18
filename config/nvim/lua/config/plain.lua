-- Global plain mode (not tied to zen-mode).
-- Defaults live in lua/config/options.lua → vim.g.plain

local M = {}
local group = vim.api.nvim_create_augroup("PlainMode", { clear = true })

local function opts()
  local o = vim.g.plain or {}
  return {
    enable = o.enable ~= false,
    syntax = o.syntax == true,
    lint = o.lint == true,
  }
end

local function each_loaded_buf(fn)
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_loaded(buf) then
      fn(buf)
    end
  end
end

local function apply_buf(buf)
  if not vim.api.nvim_buf_is_valid(buf) then
    return
  end
  local o = opts()

  if not o.lint then
    vim.diagnostic.enable(false, { bufnr = buf })
    for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf })) do
      vim.lsp.buf_detach_client(buf, client.id)
    end
  end

  if not o.syntax then
    pcall(vim.treesitter.stop, buf)
  end
end

local function restore_buf(buf)
  if not vim.api.nvim_buf_is_valid(buf) then
    return
  end
  local o = opts()

  if not o.lint then
    vim.diagnostic.enable(true, { bufnr = buf })
  end

  if not o.syntax then
    pcall(vim.treesitter.start, buf)
  end
end

function M.enter()
  if vim.g.plain_mode then
    return
  end
  vim.g.plain_mode = true
  local o = opts()

  if not o.lint then
    vim.diagnostic.enable(false)
    vim.g.autoformat = false
    pcall(vim.cmd, "ConformDisable!")

    local names = {}
    local seen = {}
    for _, client in ipairs(vim.lsp.get_clients()) do
      if not seen[client.name] then
        seen[client.name] = true
        names[#names + 1] = client.name
        pcall(vim.lsp.enable, client.name, false)
      end
    end
    vim.g.plain_lsp = names
  end

  if not o.syntax then
    pcall(vim.cmd, "syntax off")
  end

  each_loaded_buf(apply_buf)

  vim.api.nvim_clear_autocmds({ group = group })
  vim.api.nvim_create_autocmd({ "BufWinEnter", "FileType", "LspAttach" }, {
    group = group,
    callback = function(ev)
      if vim.g.plain_mode then
        apply_buf(ev.buf)
      end
    end,
  })
end

function M.leave()
  if not vim.g.plain_mode then
    return
  end
  vim.g.plain_mode = false
  vim.api.nvim_clear_autocmds({ group = group })
  local o = opts()

  if not o.lint then
    vim.diagnostic.enable(true)
    vim.g.autoformat = false -- keep your options.lua default
    pcall(vim.cmd, "ConformEnable")

    local names = vim.g.plain_lsp or {}
    vim.g.plain_lsp = nil
    for _, name in ipairs(names) do
      pcall(vim.lsp.enable, name, true)
    end
    vim.schedule(function()
      each_loaded_buf(function(buf)
        vim.api.nvim_exec_autocmds("FileType", { buffer = buf, modeline = false })
      end)
    end)
  end

  if not o.syntax then
    pcall(vim.cmd, "syntax on")
  end

  each_loaded_buf(restore_buf)
end

function M.toggle()
  if vim.g.plain_mode then
    M.leave()
  else
    M.enter()
  end
end

function M.enabled()
  return vim.g.plain_mode == true
end

-- LazyVim loads this module from autocmds.lua on VeryLazy.
if opts().enable then
  vim.schedule(M.enter)
end

return M
