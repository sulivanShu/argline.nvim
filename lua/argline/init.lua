local arglist = require("argline.arglist")
local display = require("argline.display")

return {
    new_tab = arglist.new_tab,
    next_tab = arglist.next_tab,
    previous_tab = arglist.previous_tab,
    add_file_to_arglist = arglist.add_file_to_arglist,
    go_to_next_arg = arglist.go_to_next_arg,
    remove_arg = arglist.remove_arg,
    restore_arg = arglist.restore_arg,
    args_or_empty = arglist.args_or_empty,
    pretty_args = display.pretty_args,
}
