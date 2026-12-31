-- Elixir specific tooling. The LSP itself is configured in lsp/elixirls.lua.
--
-- This file runs for every elixir buffer, but the setup is global, so only run
-- it once.
if vim.g.elixir_tools_configured then
  return
end
vim.g.elixir_tools_configured = true

vim.pack.add({
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/elixir-tools/elixir-tools.nvim",
})

require("elixir").setup({
  nextls = { enable = false },
  elixirls = { enable = false }, -- configured in lsp/elixirls.lua
  projectionist = { enable = true },
})

-- nvim-dap is only loaded for projects with a .vscode/launch.json
-- (see plugin/nvim-dap.lua), so skip this when it is not available.
local has_dap, dap = pcall(require, "dap")
if has_dap then
  dap.adapters.mix_task = {
    type = "executable",
    command = "elixir-ls-debugger",
    args = {},
  }

  dap.configurations.elixir = {
    {
      type = "mix_task",
      name = "mix test",
      task = "test",
      taskArgs = { "--trace" },
      request = "launch",
      startApps = true, -- for Phoenix projects
      projectDir = "${workspaceFolder}",
      requireFiles = {
        "test/**/test_helper.exs",
        "test/**/*_test.exs",
      },
    }
  }
end
