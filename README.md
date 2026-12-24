# centered.nvim
Keeps your cursor centered on the page

Written and updated for modern Neovim versions 0.12+

# Install
Using `vim.pack`

```lua
vim.pack.add { "https://github.com/AutofillMe/centered.nvim" }
require("centered").setup()

```

Using [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
    "AutofillMe/centered.nvim"
    opts = {
        -- Your opts here
    }
}

```

# Credits
Based on work by [Mak Arnautovic's](https://github.com/arnamak) plugin [stay-centered.nvim](https://github.com/arnamak/stay-centered.nvim)
