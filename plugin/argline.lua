-- Commands and mappings for argline.nvim

local argline = require("argline")

local function get_direction(opts)
    assert(opts.args == "next" or opts.args == "previous", "Expected 'next' or 'previous'")
    return opts.args == "next"
end

-- Commands

vim.api.nvim_create_user_command("ArglineNewTab", argline.new_tab, {
    desc = "Create a new tab with an empty local arglist",
})

vim.api.nvim_create_user_command("ArglineTabNext", argline.next_tab, {
    desc = "Next tab",
})

vim.api.nvim_create_user_command("ArglineTabPrevious", argline.previous_tab, {
    desc = "Previous tab",
})

vim.api.nvim_create_user_command("ArglineMoveTab", function(opts)
    argline.move_tab(get_direction(opts))
end, {
    nargs = 1,
    complete = function()
        return { "next", "previous" }
    end,
    desc = "Move current tab",
})

vim.api.nvim_create_user_command("ArglineMoveArg", function(opts)
    argline.move_arg(get_direction(opts))
end, {
    nargs = 1,
    complete = function()
        return { "next", "previous" }
    end,
    desc = "Move current argument",
})

vim.api.nvim_create_user_command("Argline", argline.args_or_empty, {
    desc = "Display the arglist",
})

vim.api.nvim_create_user_command("ArglineAdd", function()
    argline.add_file_to_arglist(vim.fn.getcwd())
end, {
    desc = "Add files to the arglist",
})

vim.api.nvim_create_user_command("ArglineNext", function()
    argline.go_to_next_arg(true)
end, {
    desc = "Go to the next argument",
})

vim.api.nvim_create_user_command("ArglinePrev", function()
    argline.go_to_next_arg(false)
end, {
    desc = "Go to the previous argument",
})

vim.api.nvim_create_user_command("ArglineRemove", argline.remove_arg, {
    desc = "Remove the current argument",
})

vim.api.nvim_create_user_command("ArglineRestore", argline.restore_arg, {
    desc = "Restore the last removed argument",
})

-- mappings

vim.keymap.set("n", "<Plug>(ArglineNewTab)", argline.new_tab, {
    desc = "Create a new tab with an empty local arglist",
})

vim.keymap.set("n", "<Plug>(ArglineMoveTabNext)", function()
    argline.move_tab(true)
end, {
    desc = "Move current tab forward",
})

vim.keymap.set("n", "<Plug>(ArglineMoveTabPrevious)", function()
    argline.move_tab(false)
end, {
    desc = "Move current tab backward",
})

vim.keymap.set("n", "<Plug>(ArglineMoveArgNext)", function()
    argline.move_arg(true)
end, {
    desc = "Move current argument forward",
})

vim.keymap.set("n", "<Plug>(ArglineMoveArgPrevious)", function()
    argline.move_arg(false)
end, {
    desc = "Move current argument backward",
})

vim.keymap.set("n", "<Plug>(Argline)", argline.args_or_empty, {
    desc = "Display the arglist",
})

vim.keymap.set("n", "<Plug>(ArglineTabNext)", argline.next_tab, {
    desc = "Display the arglist",
})

vim.keymap.set("n", "<Plug>(ArglineTabPrevious)", argline.previous_tab, {
    desc = "Display the arglist",
})

vim.keymap.set("n", "<Plug>(ArglineAdd)", function()
    argline.add_file_to_arglist(vim.fn.getcwd())
end, {
    desc = "Add files to the arglist",
})

vim.keymap.set("n", "<Plug>(ArglineNext)", function()
    argline.go_to_next_arg(true)
end, {
    desc = "Go to the next argument",
})

vim.keymap.set("n", "<Plug>(ArglinePrev)", function()
    argline.go_to_next_arg(false)
end, {
    desc = "Go to the previous argument",
})

vim.keymap.set("n", "<Plug>(ArglineRemove)", argline.remove_arg, {
    desc = "Remove the current argument",
})

vim.keymap.set("n", "<Plug>(ArglineRestore)", argline.restore_arg, {
    desc = "Restore the last removed argument",
})
