local utils = require("lua.common.utils")

local config = {}

require("lua.common.hook")

local bindings = require("lua.common.bindings")
local options = require("lua.common.options")
local ui = require("lua.common.ui")

utils.deep_merge(config, bindings)
utils.deep_merge(config, options)
utils.deep_merge(config, ui)

return config
