-- ---------------------------------------------------------------------------
-- ElixirLS configuration.
-- ---------------------------------------------------------------------------
local util = require("util")

---@type vim.lsp.Config
return {
  cmd = util.mason_cmd("elixir-ls"),
  filetypes = { "elixir", "eelixir", "heex", "surface" },
  root_markers = { "mix.exs" },
  settings = {
    elixirLS = {
      dialyzerEnabled = false,
      fetchDeps = false,
      enableTestLenses = false,
      suggestSpecs = false,
    },
  },
  on_attach = function(client, buf)
    -- Loaded by after/ftplugin/elixir.lua
    local elixirls = require("elixir.elixirls")
    local cmd = vim.api.nvim_buf_create_user_command

    cmd(buf, "ElixirFromPipe", elixirls.from_pipe(client), {})
    cmd(buf, "ElixirToPipe", elixirls.to_pipe(client), {})
    cmd(buf, "ElixirExpandMacro", elixirls.expand_macro(client), { range = true })

    vim.keymap.set("v", "gm", ":ElixirExpandMacro<cr>", { buffer = buf })
  end,
}
