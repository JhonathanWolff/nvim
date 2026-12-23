-- do return end

vim.pack.add({
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/mosheavni/yaml-companion.nvim",
})

vim.lsp.config("yamlls", require("yaml-companion").setup({}))
vim.lsp.enable("yamlls")
