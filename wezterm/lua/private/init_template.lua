local utils = require("lua.common.utils")

local config = {}

require("lua.private.hook")

local ui = require("lua.private.ui")
local bindings = require("lua.private.bindings")

utils.deep_merge(config, ui)
utils.deep_merge(config, bindings)

return config
