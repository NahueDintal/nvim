-- ~/.config/nvim/lua/plugins/bash.lua
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        bashls = {
          -- Solo le decimos dónde está el binario de Rust
          cmd = { vim.fn.expand("~/.cargo/bin/bashls") },
          -- Y qué tipos de archivo maneja
          filetypes = { "sh", "bash" },
          -- ¡Nada de root_dir ni root_markers! 
          -- LazyVim ya sabe que debe buscar el .git por defecto.
        },
      },
    },
  },
}
