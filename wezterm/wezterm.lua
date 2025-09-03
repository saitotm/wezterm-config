local wezterm = require("wezterm")
local utils = require("lua.common.utils")

local config = wezterm.config_builder()

local common_cfg = require("lua.common")
utils.deep_merge(config, common_cfg)

local ok, private_cfg = pcall(require, "lua.private")
if ok then
	utils.deep_merge(config, private_cfg)
end

return config
