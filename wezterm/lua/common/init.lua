local config = {}

require("lua.common.hook")

local ui = require("lua.common.ui")
local bindings = require("lua.common.bindings")

deep_merge(config, ui)
deep_merge(config, bindings)

return config
