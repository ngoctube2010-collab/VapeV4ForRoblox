local v1 = game:GetService("ReplicatedStorage")
require(v1.Shared.Sets.Blockers)
local v2 = {
	["RockStack"] = {
		["except"] = {
			["Moss"] = true
		}
	}
}
return {
	["specs"] = v2
}