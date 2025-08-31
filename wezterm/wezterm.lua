local wezterm = require("wezterm")

local config = wezterm.config_builder()

function _G.deep_merge(dst, src)
	for k, v in pairs(src) do
		if type(v) == "table" and type(dst[k]) == "table" then
			_G.deep_merge(dst[k], v)
		else
			dst[k] = v
		end
	end
	return dst
end

local common_cfg = require("lua.common")
deep_merge(config, common_cfg)

local ok, private_cfg = pcall(require, "lua.private")
if ok then
	deep_merge(config, private_cfg)
end

return config
