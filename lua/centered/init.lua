local M = {}
local H = {
    skip_ft = {},
}

function H.load_defaults()
    return require "centered.default"
end

function H.should_center()
    return M.config.enable
        and vim.bo.buftype == ""
        and not H.skip_ft[vim.bo.filetype]
        and vim.api.nvim_win_get_config(0).relative == ""
end

function M.setup(opts)
    M.config = vim.tbl_deep_extend("force", H.load_defaults(), opts or {})

    H.skip_ft = {}
    for _, ft in ipairs(M.config.skip_ft or {}) do
        H.skip_ft[ft] = true
    end

    local function stay_centered(insert_mode)
        if not H.should_center() then
            return
        end

        local cursor = vim.api.nvim_win_get_cursor(0)
        local line = cursor[1]

        if line == vim.b.last_line then
            return
        end

        vim.b.last_line = line
        vim.cmd "norm! zz"

        if insert_mode then
            vim.api.nvim_win_set_cursor(0, cursor)
        end
    end

    local stayCenter = vim.api.nvim_create_augroup("StayCentered", { clear = true })

    vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
        group = stayCenter,
        callback = function(ev)
            stay_centered(ev.event == "CursorMovedI")
        end,
    })
    vim.api.nvim_create_autocmd("BufEnter", {
        group = stayCenter,
        callback = function(ev)
            if M.config.enable and vim.bo[ev.buf].buftype == "" then
                vim.b[ev.buf].last_line = vim.api.nvim_win_get_cursor(0)[1]
            end
        end,
    })

    vim.api.nvim_create_user_command("CenteredToggle", M.toggle, { desc = "Toggle Centered" })
    vim.api.nvim_create_user_command("CenteredEnable", M.enable, { desc = "Enable Centered" })
    vim.api.nvim_create_user_command("CenteredDisable", M.disable, { desc = "Disable Centered" })

    local km = M.config.keymaps or {}
    if km.toggle then
        vim.keymap.set("n", km.toggle, M.toggle, { desc = "Toggle Centered" })
    end
    if km.enable then
        vim.keymap.set("n", km.enable, M.enable, { desc = "Enable Centered" })
    end
    if km.disable then
        vim.keymap.set("n", km.disable, M.disable, { desc = "Disable Centered" })
    end
end

function M.enable()
    M.config.enable = true

    if H.should_center() then
        vim.b.last_line = vim.api.nvim_win_get_cursor(0)[1]
        vim.cmd "norm! zz"
    end

    if M.config.notify then
        vim.notify "Centered: ON"
    end
end

function M.disable()
    M.config.enable = false

    if M.config.notify then
        vim.notify "Centered: OFF"
    end
end

function M.toggle()
    if M.config.enable then
        M.disable()
    else
        M.enable()
    end
end

return M
