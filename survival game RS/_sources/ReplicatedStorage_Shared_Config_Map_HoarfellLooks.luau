local v1 = require("./Looks")
local v2 = table.freeze
local v3 = {
	["tints"] = table.freeze({
		["snow"] = v1.tints.snow
	})
}
return v2(v3)