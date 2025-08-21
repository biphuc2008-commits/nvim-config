---@type ChadrcConfig
local M = {}

M.ui = { theme = 'catppuccin' }
M.plugins = "custom.plugins"
M.mappings = require("custom.mappings")

-- 👇 gọi file compile C++ vừa tạo
require("custom.compile_cpp")

return M
