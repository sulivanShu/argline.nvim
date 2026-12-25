local M = {}

function M.pretty_args()
    vim.cmd.redraw()
    local ok, MiniIcons = pcall(require, "mini.icons")
    vim.api.nvim_set_hl(0, "CurrentArg", { reverse = true })

    local chunks = {}

    for i = 0, vim.fn.argc() - 1 do
        if i > 0 then
            table.insert(chunks, { "  " })
        end

        local filename = vim.fn.argv(i)

        if ok then
            local icon, hl = MiniIcons.get("file", filename)
            table.insert(chunks, { icon .. " ", hl })
        end

        table.insert(chunks, {
            filename,
            i == vim.fn.argidx() and "CurrentArg" or "Normal",
        })
    end

    local more = vim.o.more
    vim.o.more = false
    vim.api.nvim_echo(chunks, false, {})
    vim.o.more = more
end

function M.clean_previous_message()
    vim.api.nvim_echo({ { "" } }, false, {})
end

return M
