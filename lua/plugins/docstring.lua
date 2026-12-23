-- do return end

vim.pack.add({
    "https://github.com/heavenshell/vim-pydocstring",
})

vim.g.pydocstring_formatter = "google"
vim.g.pydocstring_doq_path = vim.fn.exepath("doq")
