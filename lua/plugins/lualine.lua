-- do return end

vim.pack.add({
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/nvim-lualine/lualine.nvim",
})

require("lualine").setup({
    sections = {
        lualine_a = {
            {
                "mode",
                fmt = function(str)
                    return str
                end,
            },
        },
        lualine_c = {
            {
                "filename",
                path = 1, -- Caminho relativo (recomendado)
                file_status = true,
                shorting_target = 40,
                symbols = {
                    modified = "🟡", -- Text to show when the file is modified.
                    readonly = "[-]", -- Text to show when the file is non-modifiable or readonly.
                    unnamed = "[No Name]", -- Text to show for unnamed buffers.
                    newfile = "[New]", -- Text to show for newly created file before first write
                },
            },
        },
    },
})
