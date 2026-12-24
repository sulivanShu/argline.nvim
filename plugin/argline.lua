-- Commands and mappings for argline.nvim

local argline = require("argline")

-- Commands

vim.api.nvim_create_user_command("Argline", argline.args_or_empty, {
    desc = "Display the arglist",
})

vim.api.nvim_create_user_command("ArglineTabNext", argline.next_tab, {
    desc = "Next tab",
})

vim.api.nvim_create_user_command("ArglineTabPrevious", argline.previous_tab, {
    desc = "Previous tab",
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

vim.api.nvim_create_user_command("ArglineNewTab", argline.new_tab, {
    desc = "Create a new tab with an empty local arglist",
})

-- mappings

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

vim.keymap.set("n", "<Plug>(ArglineNewTab)", argline.new_tab, {
    desc = "Create a new tab with an empty local arglist",
})
