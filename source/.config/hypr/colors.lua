local M = {}

M.accent     = "#FF9A3E"
M.background = "#101419"
M.surface    = "#1f2328"
M.surface2   = "#2a3038"
M.container  = "#2a3a45"
M.secondary  = "#FFB87A"
M.text       = "#cdd6f4"
M.dim        = "#FF9A3E"
M.border     = "#FF9A3E"
M.error      = "#f2b8b5"
M.shadow     = "#000000"

M.opacity = {
    border  = 0.19,
    dim     = 0.38,
    bright  = 0.9,
    surface = 0.8,
}

function M.rgba(hex, alpha)
    local r = tonumber(hex:sub(2, 3), 16)
    local g = tonumber(hex:sub(4, 5), 16)
    local b = tonumber(hex:sub(6, 7), 16)
    local a = alpha or 1
    return string.format("rgba(%d, %d, %d, %.2f)", r, g, b, a)
end

function M.active_border(angle)
    return {
        colors = { M.accent, M.secondary },
        angle  = angle or 45,
    }
end

return M
