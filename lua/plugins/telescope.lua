-- do return end

vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/nvim-telescope/telescope.nvim",
    "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
})

local actions = require("telescope.actions")
require("telescope").setup({
    defaults = {
        vimgrep_arguments = {
            "rg",
            "--color=never",
            "--no-heading",
            "--with-filename",
            "--line-number",
            "--column",
            "--smart-case",
            "--no-ignore",
            "--hidden",
        },
        file_ignore_patterns = {
            "^%.git/",
            "/%.git/",
            "node_modules/",
            "__pycache__/",
            "%.pyc$",
            "^%.venv/",
            "/%.venv/",
            "^venv/",
            "/venv/",
            "%.mypy_cache/",
            "%.pytest_cache/",
            "%.ruff_cache/",
            "^dist/",
            "^build/",
            "%.egg%-info/",
            "^target/",
            "^%.next/",
            "^%.cache/",
        },
        mappings = {
            i = { -- Mappings for insert mode
                ["<M-q>"] = actions.send_to_qflist,
            },
            n = { -- Mappings for normal mode
                ["<M-q>"] = actions.send_to_qflist,
            },
        },
    },
    pickers = {
        find_files = { hidden = true, no_ignore = true },
    },
})

local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fw", builtin.live_grep, { desc = "Telescope live grep" })
vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope buffers" })
vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope help tags" })
vim.keymap.set("n", "<leader>fr", builtin.diagnostics, { desc = "Telescope all diagnostics" })
vim.keymap.set("n", "<leader>ft", "<cmd>TodoTelescope<CR>", { desc = "Open Telescope TODO List" })
