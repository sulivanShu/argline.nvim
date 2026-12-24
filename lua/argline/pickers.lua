local M = {}

function M.minipick(directory, on_select)
    local MiniPick = require("mini.pick")
    MiniPick.builtin.files(nil, {
        source = {
            cwd = vim.fn.expand(directory),
            choose = on_select,
        },
    })
end

function M.telescope(directory, on_select)
    local actions = require("telescope.actions")
    local state = require("telescope.actions.state")
    require("telescope.builtin").find_files({
        cwd = directory,
        attach_mappings = function(prompt_bufnr)
            actions.select_default:replace(function()
                local entry = state.get_selected_entry()
                actions.close(prompt_bufnr)
                if entry then
                    vim.schedule(function()
                        on_select(entry.filename)
                    end)
                end
            end)
            return true
        end,
    })
end

function M.fzf_lua(directory, on_select)
    require("fzf-lua").files({
        cwd = directory,
        actions = {
            ["default"] = function(selected)
                if selected and selected[1] then
                    on_select(selected[1])
                end
            end,
        },
    })
end

function M.snacks(directory, on_select)
    Snacks.picker.files({
        cwd = directory,
        confirm = function(picker, item)
            picker:close()
            if item then
                on_select(item.file)
            end
        end,
    })
end

function M.ui_select(directory, on_select)
    local files = vim.fs.find(function()
        return true
    end, {
        path = vim.fs.normalize(directory),
        type = "file",
        limit = 10000,
    })

    vim.ui.select(files, {
        prompt = "Select a file:",
    }, function(choice)
        if choice then
            on_select(choice)
        end
    end)
end

local available_pickers = {
    { name = "snacks", fn = M.snacks },
    { name = "mini.pick", fn = M.minipick },
    { name = "telescope", fn = M.telescope },
    { name = "fzf-lua", fn = M.fzf_lua },
}

function M.select(directory, on_select, picker)
    if picker then
        picker(directory, on_select)
        return
    end

    for _, candidate in ipairs(available_pickers) do
        local ok = pcall(require, candidate.name)
        if ok then
            candidate.fn(directory, on_select)
            return
        end
    end

    M.ui_select(directory, on_select)
end

return M
