return {
    -- Set it to false to start disabled by default
    enable = true,
    -- Uses vim.notify to show ON/OFF
    notify = true,
    -- To find the filetype, open a file and run the command:
    -- :set filetype? (or :set ft?)
    skip_ft = { "TelescopePrompt", "nvim-tree", "lazy", "mason", "help" },
    -- Default keymaps, change as needed
    keymaps = {
        toggle = "<leader>tc",
        enable = false,
        disable = false,
    },
}
