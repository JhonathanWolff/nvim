-- do return end

vim.pack.add({
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/nvim-telescope/telescope.nvim",
})

vim.opt.rtp:append(vim.fn.stdpath("config") .. "/custom_plugins")
require("YamllPickerSchema").setup({})
