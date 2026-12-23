-- do return end

vim.pack.add({
    "https://github.com/christoomey/vim-tmux-navigator",
})

for key, dir in pairs({ h = "Left", j = "Down", k = "Up", l = "Right", ["\\"] = "Previous" }) do
    vim.keymap.set("n", "<c-" .. key .. ">", "<cmd><C-U>TmuxNavigate" .. dir .. "<cr>")
end
