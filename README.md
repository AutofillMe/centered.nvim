# centered.nvim
Typewriter-style scrolling for Neovim.
Keeps your cursor vertically centered in the viewport across Normal and Insert modes - lightweight, fast, and zero dependencies.

Built for modern Neovim (0.12+).

# Install
Using `vim.pack`

```lua
vim.pack.add { "https://github.com/AutofillMe/centered.nvim" }
require("centered").setup {
    -- Your opts here or blank for default
}

```

Using [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
    "AutofillMe/centered.nvim",
    event = "VeryLazy",
    opts = {
        -- Your opts here or blank for default
    }
}

```

# Options
By default:

```lua
{
    enable = true,
    notify = true,
    skip_ft = { "TelescopePrompt", "nvim-tree", "lazy", "mason", "help" },
    keymaps = {
        toggle = "<leader>tc",
        enable = false,
        disable = false,
    }
}
```

# Usage
Commands:
* `:CenteredToggle`
* `:CenteredEnable`
* `:CenteredDisable`

Lua API:
```lua
require("centered").toggle()
require("centered").enable()
require("centered").disable()
```

Run `:checkhealth centered` to verify your setup.

# Credits
Based on work by [Mak Arnautovic](https://github.com/arnamak)'s plugin [stay-centered.nvim](https://github.com/arnamak/stay-centered.nvim)
