local M = {}

function M.check()
    vim.health.start "centered.nvim"

    if vim.fn.has "nvim-0.12" == 1 then
        vim.health.ok "Neovim >= 0.12"
    else
        vim.health.error(
            "Neovim 0.12+ is required",
            "Upgrade Neovim to 0.12 or newer"
        )
    end

    if require("centered").config then
        vim.health.ok 'require("centered").setup() was called'
    else
        vim.health.warn(
            'require("centered").setup() has not been called',
            'Add require("centered").setup() to your init.lua'
        )
    end
end

return M
