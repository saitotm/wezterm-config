local utils = require("lua.common.utils")

local config = {}

local ui = require("lua.private.ui")

utils.deep_merge(config, ui)

return config
