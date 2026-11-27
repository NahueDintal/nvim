-- ~/.config/nvim/lua/plugins/bash.lua
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bashls = {
          -- Usa la ruta absoluta al binario instalado por Cargo
          cmd = { vim.fn.expand("~/.cargo/bin/bashls") },
          filetypes = { "sh", "bash" },
          root_markers = { ".git" },
          settings = {
            bashIde = {
              -- Opcional: apunta a shellcheck y shfmt
              -- shellcheckPath = "/usr/bin/shellcheck",
              -- shfmt = { path = "/usr/bin/shfmt" },
            },
          },
        },
      },
    },
  },
}
