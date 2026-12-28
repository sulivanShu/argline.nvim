local display = require("argline.display")
local pickers = require("argline.pickers")

local M = {}

function M.open_arg(item, target)
    vim.api.nvim_win_call(target, function()
        vim.cmd.argedit(vim.fn.fnameescape(item))
        vim.cmd.argdedupe()
        display.pretty_args()
    end)
end

function M.move_arg(forward)
    assert(type(forward) == "boolean", "forward must be a boolean")

    local current = vim.fn.argidx()
    local args = vim.fn.argv()
    local count = #args

    if count < 2 or current < 0 or current >= count then
        return
    end

    if forward then
        if current == count - 1 then
            table.remove(args)
            vim.api.nvim_cmd({
                cmd = "argadd",
                args = args,
                magic = { file = false, bar = false },
            }, {})
            vim.api.nvim_cmd({
                cmd = "argdelete",
                range = { 1, count - 1 },
            }, {})
        else
            vim.api.nvim_cmd({
                cmd = "argadd",
                args = { args[current + 2] },
                range = { current },
                magic = { file = false, bar = false },
            }, {})
            vim.api.nvim_cmd({
                cmd = "argdelete",
                range = { current + 3 },
            }, {})
        end
    else
        if current == 0 then
            table.remove(args, 1)
            vim.api.nvim_cmd({
                cmd = "argadd",
                args = args,
                range = { 0 },
                magic = { file = false, bar = false },
            }, {})
            vim.api.nvim_cmd({
                cmd = "argdelete",
                range = { count + 1, 2 * count - 1 },
            }, {})
        else
            vim.api.nvim_cmd({
                cmd = "argadd",
                args = { args[current] },
                magic = { file = false, bar = false },
            }, {})
            vim.api.nvim_cmd({
                cmd = "argdelete",
                range = { current },
            }, {})
        end
    end

    display.pretty_args()
end

function M.add_file_to_arglist(directory, picker)
    local target = vim.api.nvim_get_current_win()
    local on_select = function(item)
        M.open_arg(item, target)
    end
    pickers.select(directory, on_select, picker)
end

function M.empty_arglist()
    if vim.fn.argc() == 0 then
        vim.notify("Nothing in the arglist", vim.log.levels.INFO)
        return true
    end
    return false
end

function M.go_to_next_arg(forward)
    if M.empty_arglist() then
        return
    end
    local i = vim.fn.argidx()
    local last = vim.fn.argc() - 1
    if forward then
        vim.cmd(i < last and "next" or "first")
    else
        vim.cmd(i > 0 and "previous" or "last")
    end
    display.clean_previous_message()
    display.pretty_args()
end

function M.remove_arg()
    local tab = vim.api.nvim_get_current_tabpage()
    local ok, removed = pcall(vim.api.nvim_tabpage_get_var, tab, "removed_args")
    if not ok then
        removed = {}
    end
    if vim.fn.argc() > 1 then
        local name = vim.fn.bufname()
        table.insert(removed, name)
        vim.cmd.argdelete(name)
        M.go_to_next_arg(false)
        vim.api.nvim_tabpage_set_var(tab, "removed_args", removed)
    else
        vim.notify("Last arg, type ZZ to close the window", vim.log.levels.INFO)
    end
end

function M.restore_arg()
    local tab = vim.api.nvim_get_current_tabpage()
    local ok, removed = pcall(vim.api.nvim_tabpage_get_var, tab, "removed_args")
    if not ok or #removed == 0 then
        return
    end
    local last = removed[#removed]
    vim.cmd.argedit(last)
    table.remove(removed)
    vim.api.nvim_tabpage_set_var(tab, "removed_args", removed)
    vim.cmd.argdedupe()
    display.pretty_args()
end

function M.args_or_empty()
    if M.empty_arglist() then
        return
    end
    display.pretty_args()
end

return M
