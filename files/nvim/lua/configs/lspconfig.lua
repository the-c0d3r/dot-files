-- load defaults i.e lua_ls
require("nvchad.configs.lspconfig").defaults()

-- servers installed via mason (plugins/init.lua)
local servers = {
  "ansiblels",
  "bashls",
  "clangd",
  -- "cssls",
  "dockerls",
  "html",
  "jsonls",
  "yamlls",
  "pylsp",
}
vim.lsp.enable(servers)
