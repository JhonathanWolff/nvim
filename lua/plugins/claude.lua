-- do return end

vim.pack.add({
    "https://github.com/folke/which-key.nvim",
    "https://github.com/folke/snacks.nvim",
    "https://github.com/coder/claudecode.nvim",
})

local function nav(dir)
    vim.cmd.stopinsert()
    vim.schedule(function()
        vim.cmd("TmuxNavigate" .. dir)
    end)
end

require("claudecode").setup({
    terminal_cmd = "caveman claude",
    terminal = {
        snacks_win_opts = {
            keys = {
                nav_h = {
                    "<C-h>",
                    function()
                        nav("Left")
                    end,
                    mode = "t",
                },
                nav_j = {
                    "<C-j>",
                    function()
                        nav("Down")
                    end,
                    mode = "t",
                },
                nav_k = {
                    "<C-k>",
                    function()
                        nav("Up")
                    end,
                    mode = "t",
                },
                nav_l = {
                    "<C-l>",
                    function()
                        nav("Right")
                    end,
                    mode = "t",
                },
            },
        },
    },
})

for _, k in ipairs({
    { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Toggle Claude" },
    { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
    { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Resume Claude" },
    { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Continue Claude" },
    { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
    { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Add current buffer" },
    { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Send to Claude" },
    -- Diff management
    { "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept diff" },
    { "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Deny diff" },
}) do
    vim.keymap.set(k.mode or "n", k[1], k[2], { desc = k.desc })
end
require("which-key").add({ { "<leader>a", group = "AI/Claude Code" } })

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw", "snacks_picker_list" },
    callback = function(ev)
        vim.keymap.set("n", "<leader>as", "<cmd>ClaudeCodeTreeAdd<cr>", { buffer = ev.buf, desc = "Add file" })
    end,
})
