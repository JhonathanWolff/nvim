-- do return end

vim.pack.add({
    "https://github.com/nvim-treesitter/nvim-treesitter",
})

local treesiter = require("nvim-treesitter")
treesiter.install({
    "dockerfile",
    "terraform",
    "regex",
    "csv",
    "html",
    "css",
    "go",
    "java",
    "python",
    "javascript",
    "json",
    "yaml",
    "bash",
    "zsh",
    "typescript",
    "vimdoc",
    "vim",
    "markdown",
    "latex",
}) --:wait(300000)
treesiter.setup()
-- filetype composto do compose precisa apontar pro parser yaml
vim.treesitter.language.register("yaml", "yaml.docker-compose")
