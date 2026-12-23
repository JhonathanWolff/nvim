-- do return end

vim.pack.add({
    "https://github.com/stevearc/oil.nvim",
})

require("oil").setup({
    view_options = {
        show_hidden = true,
    },
    columns = { "icon" },
    keymaps = {
        ["<C-p>"] = { "actions.preview", opts = { vertical = true, split = "botright" } },
        ["<BS>"] = { "actions.parent", mode = "n" },
    },
})
