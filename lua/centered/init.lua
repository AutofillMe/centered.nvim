local M = {}
local H = {}

function H.load_defaults()
    return require "centered.default"
end

function M.setup(opts)
    M.config = vim.tbl_deep_extend("force", H.load_defaults(), opts or {})

    local skip_ft = {}
    for _, ft in ipairs(M.config.skip_ft or {}) do
        skip_ft[ft] = true
    end

    local function stay_centered()
        if not M.config.enable or vim.bo.buftype ~= "" then
            return
        end

        if skip_ft[vim.bo.filetype] then
            return
        end

        local cursor = vim.api.nvim_win_get_cursor(0)
        local line, col = cursor[1], cursor[2]
        local last_line = vim.b.last_line or line

        if line ~= last_line then
            vim.cmd.normal { "zz", bang = true }
            vim.b.last_line = line

            if vim.api.nvim_get_mode().mode == "i" then
                vim.api.nvim_win_set_cursor(0, { line, col })
            end
        end
    end

    local stayCenter = vim.api.nvim_create_augroup("StayCentered", { clear = true })

    vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
        group = stayCenter,
        callback = stay_centered
    })
    vim.api.nvim_create_autocmd("BufEnter", {
        group = stayCenter,
        callback = function(ev)
            if vim.api.nvim_buf_is_valid(ev.buf) and vim.bo[ev.buf].buftype == "" then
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

    if M.config.notify then
        vim.notify("Centered: ON")
    end
end

function M.disable()
    M.config.enable = false

    if M.config.notify then
        vim.notify("Centered: OFF")
    end
end

function M.toggle()
    M.config.enable = not M.config.enable

    if M.config.notify then
        vim.notify("Centered: " .. (M.config.enable and "ON" or "OFF"))
    end
end

return M
