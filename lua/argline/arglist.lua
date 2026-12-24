local display = require("argline.display")
local pickers = require("argline.pickers")

local M = {}

function M.new_tab()
    vim.cmd.tabedit()
    vim.cmd.arglocal()
    if vim.fn.argc() > 0 then
        vim.cmd.argdelete({ "*" })
    end
    display.clean_previous_message()
end

function M.next_tab()
    vim.cmd.tabnext()
    display.pretty_args()
end

function M.previous_tab()
    vim.cmd.tabprevious()
    display.pretty_args()
end

function M.open_arg(item, target)
    vim.api.nvim_win_call(target, function()
        vim.cmd.argedit(vim.fn.fnameescape(item))
        vim.cmd.argdedupe()
        display.pretty_args()
    end)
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
    local win = vim.api.nvim_get_current_win()
    local ok, removed = pcall(vim.api.nvim_win_get_var, win, "removed_args")
    if not ok then
        removed = {}
    end
    if vim.fn.argc() > 1 then
        local name = vim.fn.bufname()
        table.insert(removed, name)
        vim.cmd.argdelete(name)
        M.go_to_next_arg(false)
        vim.api.nvim_win_set_var(win, "removed_args", removed)
    else
        vim.notify("Last arg, type ZZ to close the window", vim.log.levels.INFO)
    end
end

function M.restore_arg()
    local win = vim.api.nvim_get_current_win()
    local ok, removed = pcall(vim.api.nvim_win_get_var, win, "removed_args")
    if not ok or #removed == 0 then
        return
    end
    local last = removed[#removed]
    vim.cmd.argedit(last)
    table.remove(removed)
    vim.api.nvim_win_set_var(win, "removed_args", removed)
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
