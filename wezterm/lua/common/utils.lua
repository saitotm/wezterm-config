local M = {}

local function is_array(t)
	if type(t) ~= "table" then
		return false
	end
	local n = 0
	for k, _ in pairs(t) do
		if type(k) ~= "number" or k <= 0 or k % 1 ~= 0 then
			return false
		end
		if k > n then
			n = k
		end
	end
	return n > 0
end

function M.deep_merge(dst, src)
	for k, v in pairs(src) do
		if type(v) == "table" and type(dst[k]) == "table" then
			if is_array(v) or is_array(dst[k]) then
				for _, item in ipairs(v) do
					table.insert(dst[k], 1, item)
				end
			else
				M.deep_merge(dst[k], v)
			end
		else
			dst[k] = v
		end
	end
	return dst
end

return M
