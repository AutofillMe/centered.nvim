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
end

function M.setup(opts)
    M.config = vim.tbl_deep_extend("force", H.load_defaults(), opts or {})
    M.config.mouse_active = false

    H.skip_ft = {}
    for _, ft in ipairs(M.config.skip_ft or {}) do
        H.skip_ft[ft] = true
    end

    local function stay_centered(ev)
        if not H.should_center() then
            return
        elseif M.config.mouse_active then
            return
        end

        local cursor = vim.api.nvim_win_get_cursor(0)
        local line = cursor[1]

        if line == vim.b.last_line then
            return
        end

        if vim.api.nvim_win_get_config(0).relative ~= "" then
            return
        end

        vim.b.last_line = line
        vim.cmd.normal({ "zz", bang = true })

        if ev.event == "CursorMovedI" then
            vim.api.nvim_win_set_cursor(0, cursor)
        end
    end

    local stayCenter = vim.api.nvim_create_augroup("StayCentered", { clear = true })

    vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
        group = stayCenter,
        callback = stay_centered,
    })
    vim.api.nvim_create_autocmd("BufEnter", {
        group = stayCenter,
        callback = function(ev)
            vim.schedule(function()
                if H.should_center() and vim.api.nvim_win_get_config(0).relative == "" then
                    vim.b[ev.buf].last_line = vim.api.nvim_win_get_cursor(0)[1]
                    vim.cmd.normal({ "zz", bang = true })
                end
            end)
        end,
    })

    vim.api.nvim_create_user_command("Centered", function(opt)
        local cmds = {
            ENABLE = "enable",
            DISABLE = "disable",
            TOGGLE = "toggle",
            STATUS = "status",
        }
        local command = opt.args:lower()

        if command == cmds.ENABLE then
            M.enable()
        elseif command == cmds.DISABLE then
            M.disable()
        elseif command == cmds.TOGGLE then
            M.toggle()
        elseif command == cmds.STATUS then
            vim.notify("centered.nvim is " .. (M.config.enable and "ON" or "OFF"))
        else
            vim.notify("Usage: Centered enable|disable|toggle|status", vim.log.levels.ERROR)
        end
    end, {
        nargs = 1,
        complete = function()
            return { "enable", "disable", "toggle", "status" }
        end,
        desc = "Control centered.nvim",
    })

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

    vim.keymap.set({ "n", "v" }, "<LeftDrag>", function()
        M.config.mouse_active = true
        return "<LeftDrag>"
    end, { expr = true, replace_keycodes = true, desc = "centered.nvim helper" })
    vim.keymap.set({ "n", "v" }, "<LeftRelease>", function()
        M.config.mouse_active = false
        return "<LeftRelease>"
    end, { expr = true, replace_keycodes = true, desc = "centered.nvim helper" })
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

function M.is_enabled()
    return M.config.enable
end

function M.center()
    if H.should_center() then
        local cursor = vim.api.nvim_win_get_cursor(0)
        local line = cursor[1]

        vim.b.last_line = line
        vim.cmd "norm! zz"

        if vim.api.nvim_get_mode().mode == "i" then
            vim.api.nvim_win_set_cursor(0, cursor)
        end
    end
end

return M
