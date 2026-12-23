vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name, kind, path = ev.data.spec.name, ev.data.kind, ev.data.path
        if kind == "delete" then
            return
        end

        local function run(cmd)
            local res = vim.system(cmd, { cwd = path }):wait()
            if res.code ~= 0 then
                vim.notify(name .. ": " .. (res.stderr or "build failed"), vim.log.levels.ERROR)
            end
        end

        if name == "telescope-fzf-native.nvim" then
            run({ "make" })
        elseif name == "vim-pydocstring" then
            run({ "pip", "install", "doq" })
        elseif name == "nvim-treesitter" and kind == "update" then
            if not ev.data.active then
                vim.cmd.packadd(name)
            end
            vim.cmd("TSUpdate")
        end
    end,
})

require("plugins.theme")

-- Carrega todos os plugins da pasta so ignora este init
for _, file in ipairs(vim.fn.glob(vim.fn.stdpath("config") .. "/lua/plugins/*.lua", false, true)) do
    local name = vim.fn.fnamemodify(file, ":t:r")
    if name ~= "init" then
        local ok, err = pcall(require, "plugins." .. name)
        if not ok then
            vim.notify("plugins." .. name .. ": " .. err, vim.log.levels.ERROR)
        end
    end
end

local function names()
    return vim.tbl_map(function(p)
        return p.spec.name
    end, vim.pack.get(nil, { info = false }))
end

vim.api.nvim_create_user_command("UpdateAllPack", function()
    vim.pack.update()
end, { desc = "Atualizar todos os pacotes" })

vim.api.nvim_create_user_command("UpdatePack", function(opts)
    if opts.args ~= "" then
        return vim.pack.update(opts.fargs)
    end
    vim.ui.select(names(), { prompt = "Atualizar pacote" }, function(name)
        if name then
            vim.pack.update({ name })
        end
    end)
end, {
    nargs = "*",
    desc = "Atualizar pacote",
    complete = function(lead)
        return vim.tbl_filter(function(n)
            return vim.startswith(n, lead)
        end, names())
    end,
})
