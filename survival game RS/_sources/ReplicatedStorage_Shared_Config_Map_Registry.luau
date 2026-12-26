local v_u_1 = {
	{
		["id"] = "hollowmere",
		["name"] = "HOLLOWMERE",
		["config"] = nil,
		["weight"] = 1,
		["live"] = true,
		["meshGroup"] = nil,
		["scale"] = 1,
		["config"] = require("./Hollowmere")
	},
	{
		["id"] = "rootfall",
		["name"] = "ROOTFALL",
		["config"] = nil,
		["weight"] = 1,
		["rookieWeight"] = 3,
		["live"] = true,
		["meshGroup"] = "Rootfall",
		["scale"] = 1,
		["config"] = require("./Rootfall")
	},
	{
		["id"] = "dustwater",
		["name"] = "DUSTWATER",
		["config"] = nil,
		["weight"] = 1,
		["live"] = true,
		["meshGroup"] = "Dustwater",
		["scale"] = 1,
		["config"] = require("./Dustwater")
	},
	{
		["id"] = "hoarfell",
		["name"] = "ICY PEAKS",
		["config"] = nil,
		["weight"] = 1,
		["boost"] = nil,
		["live"] = true,
		["meshGroup"] = "Hoarfell",
		["scale"] = 1,
		["config"] = require("./Hoarfell"),
		["boost"] = {
			["weight"] = 3,
			["untilAt"] = 1798245000
		}
	}
}
return table.freeze({
	["defs"] = nil,
	["default"] = "hollowmere",
	["sandbox"] = "hoarfell",
	["defs"] = v_u_1,
	["find"] = function(p2) -- name: find
		-- upvalues: (copy) v_u_1
		for _, v3 in v_u_1 do
			if v3.id ~= p2 then
				continue
			end
			return v3
		end
		return nil
	end
})