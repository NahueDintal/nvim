return {
  {
    "neovim/nvim-lspconfig",
    config = function()
      vim.lsp.config("bashls", {
        cmd = { vim.fn.expand("~/.cargo/bin/bashls") },
        filetypes = { "sh", "bash" },
        root_markers = { ".git" },
      })
      vim.lsp.enable("bashls")
    end,
  },
}
