-- do return end

vim.pack.add({
    "https://github.com/folke/which-key.nvim",
})

local which = require("which-key")
which.setup({ delay = 2000 })
which.add({
    { "zq", group = "multicursor", mode = { "n", "x" } },
    { "zqw", desc = "cursor em cada palavra", mode = { "n", "x" } },
    { "zq*", desc = "cursor em cada match da palavra", mode = { "n", "x" } },
    { "zqn", desc = "cursor em cada match da busca", mode = { "n", "x" } },
    { "zqgn", desc = "cursor em cada match da busca (seleciona)", mode = { "n", "x" } },
    { "zqj", desc = "cursor em cada linha", mode = { "n", "x" } },
    { "q=", desc = "toggle follow", mode = "n" },
    { "]C", desc = "proximo cursor", mode = "n" },
    { "[C", desc = "cursor anterior", mode = "n" },
    { "gQ", desc = "restaura multicursores", mode = "n" },
})
vim.keymap.set("n", "<leader>?", function()
    which.show({ global = false })
end, { desc = "Buffer Local Keymaps (which-key)" })
