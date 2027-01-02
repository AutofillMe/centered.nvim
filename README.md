# centered.nvim
Typewriter-style scrolling for Neovim.
Keeps your cursor vertically centered in the viewport - lightweight, fast, and zero dependencies.

Built for modern versions of Neovim (0.12+).

## Why?
I started using [ThePrimeagen](https://github.com/theprimeagen)'s keymaps for `<C-d>`, `<C-u>`, `n/N`, etc.

```lua
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")
-- ...
-- etc
```

I wanted more.  I wanted everything everywhere all at once.  However, since most
 of the plugins that did this were out of date and buggy, I decided to make it myself.

## Features
- Keeps the cursor vertically centered.
- Mouse-aware scrolling.
- Configurable filetype exclusions.
- Toggle, enable and disable commands.
- Lua API for programmatic control.

## Install

### Using `vim.pack`

```lua
vim.pack.add { "https://github.com/AutofillMe/centered.nvim" }
require("centered").setup {
    -- Your opts here or blank for default
}

```

### Using [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
    "AutofillMe/centered.nvim",
    event = "VeryLazy",
    opts = {
        -- Your opts here or blank for default
    }
}

```

## Options
By default:

```lua
{
    -- Set it to false to start disabled by default
    enable = true,
    -- Uses vim.notify to show ON/OFF
    notify = true,
    -- To find the filetype, open a file and run the command:
    -- :set filetype? (or :set ft?)
    -- Setting this replaces the default list
    skip_ft = { "TelescopePrompt", "NvimTree", "lazy", "mason", "help" },
    -- Default keymaps, change as needed
    keymaps = {
        toggle = "<leader>tc",
        enable = false,
        disable = false,
    },
}
```

## API
By default this plugin ships with the following keybind:
```lua
vim.keymap.set("n", "<leader>tc", "<cmd>Centered toggle<CR>", { desc = "Toggle Centered" })
```

In the background, it also wraps `<LeftMouse>`, `<LeftDrag>`, and `<LeftRelease>` to facilitate the mouse-aware no-scroll behavior.

Along with the following functions:

Commands:
```lua
:Centered toggle
:Centered enable
:Centered disable
:Centered status
```

Lua:
```lua
require("centered").toggle()
require("centered").enable()
require("centered").disable()
require("centered").is_enabled()
require("centered").center()
```

Run `:checkhealth centered` to verify your setup.

## Credits
Based on work by [Mak Arnautovic](https://github.com/arnamak)'s plugin [stay-centered.nvim](https://github.com/arnamak/stay-centered.nvim)

## AI Disclaimer
AI assistants were used to generate the helpdoc and checkhealth files, and used to help find bugs and optimize performance.

Otherwise, all code is handwritten by me.
