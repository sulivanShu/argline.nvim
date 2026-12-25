# argline.nvim

A lightweight Neovim plugin for managing argument lists.

<https://github.com/user-attachments/assets/5a5b384f-664c-4fcf-88b9-bd27dce4132a>

## Features

- Display the current argument list in a pretty manner with [mini.icons](https://nvim-mini.org/mini.nvim/readmes/mini-icons).
- Add files using your file picker.
- Automatically detect supported file pickers.
- Automatically dedupe arguments.
- Move, and navigate between arguments and tabs, with wraparound.
- Remove arguments and restore previously removed ones.
- Create new tabs with empty local argument lists.

Supported file pickers:

- [Snacks.nvim](https://github.com/folke/snacks.nvim)
- [mini.pick](https://github.com/echasnovski/mini.nvim)
- [Telescope](https://github.com/nvim-telescope/telescope.nvim)
- [fzf-lua](https://github.com/ibhagwan/fzf-lua)

## Installation

### Lazy.nvim / LazyVim

Add the following to your plugin specifications:

```lua
{
    "sulivanShu/argline.nvim",
}
```

### vim.pack (Neovim 0.12+)

Add this to your Neovim configuration:

```lua
vim.pack.add({
    "https://github.com/sulivanShu/argline.nvim",
})
```

## Configuration

argline.nvim provides `<Plug>` mappings but does not impose any default key
bindings.

You can assign your preferred keys in your `keymaps.lua` :

```lua
local function map(mode, lhs, rhs, opts)
  opts = opts or {}
  assert(rhs ~= nil, "Mapping without rhs : " .. lhs)
  vim.keymap.set(mode, lhs, rhs, opts)
end
map("n", "<M-a>", "<Plug>(ArglineAdd)", { desc = "Add file to arglist" })
map("n", "<M-b>", "<Plug>(ArglinePrev)", { desc = "Previous argument" })
map("n", "<M-B>", "<Plug>(ArglineMoveArgPrevious)", { desc = "Move current argument backward" })
map("n", "<M-c>", "<Plug>(ArglineRemove)", { desc = "Remove argument" })
map("n", "<M-C>", "<Plug>(ArglineRestore)", { desc = "Restore argument" })
map("n", "<M-f>", "<Plug>(ArglineNext)", { desc = "Next argument" })
map("n", "<M-F>", "<Plug>(ArglineMoveArgNext)", { desc = "Move current argument forward" })
map("n", "<M-j>", "<Plug>(ArglineTabNext)", { desc = "go next tab" })
map("n", "<M-J>", "<Plug>(ArglineMoveTabNext)", { desc = "Move current tab forward" })
map("n", "<M-k>", "<Plug>(ArglineTabPrevious)", { desc = "go previous tab" })
map("n", "<M-K>", "<Plug>(ArglineMoveTabPrevious)", { desc = "Move current tab backward" })
map("n", "<M-l>", "<Plug>(Argline)", { desc = "Display arglist" })
map("n", "<M-t>", "<Plug>(ArglineNewTab)", { desc = "Create a new tab with an empty local arglist" })
```
