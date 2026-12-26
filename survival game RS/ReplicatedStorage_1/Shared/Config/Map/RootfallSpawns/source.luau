local v1 = require("./HollowmereSpawns")
local v2 = table.clone(v1)
v2.shoreStep = 6
v2.centreZone = "plaza"
v2.zones = {
	"stacks",
	"heights",
	"market",
	"lagoon",
	"temple",
	"rootworks",
	"station",
	"gardens"
}
local v3 = {}
for v4 = 290, 480, 15 do
	table.insert(v3, {
		["x"] = nil,
		["z"] = -202,
		["r"] = 18,
		["x"] = v4
	})
end
v2.exclude = v3
return v2