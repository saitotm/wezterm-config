local config = {}

require("lua.common.hook")

local ui = require("lua.common.ui")

deep_merge(config, ui)

return config
