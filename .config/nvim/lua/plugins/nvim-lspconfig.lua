return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      lua_ls = { mason = false },
      stylua = { mason = false },
      clangd = { mason = false },
    },
  },
}
