local M = {}

function M.pretty_args()
    vim.api.nvim_set_hl(0, "CurrentArg", { reverse = true })
    local chunks = {}
    for i = 0, vim.fn.argc() - 1 do
        if i > 0 then
            table.insert(chunks, { " " })
        end
        table.insert(chunks, { vim.fn.argv(i), i == vim.fn.argidx() and "CurrentArg" or "Normal" })
    end
    vim.api.nvim_echo(chunks, false, {})
end

function M.clean_previous_message()
    vim.api.nvim_echo({ { "" } }, false, {})
end

return M
