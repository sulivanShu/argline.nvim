local display = require("argline.display")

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

return M
