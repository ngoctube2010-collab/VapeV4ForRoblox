local v1 = require("./HollowmereSpawns")
local v2 = {}
for _, v3 in require("./HoarfellSleds").runs do
	local v4 = v3.half + v3.blend + 4
	for v5 = 1, #v3.xs - 1 do
		local v6 = v3.xs[v5 + 1] - v3.xs[v5]
		local v7 = v3.zs[v5 + 1] - v3.zs[v5]
		local v8 = v6 * v6 + v7 * v7
		local v9 = math.sqrt(v8) / 24
		local v10 = math.ceil(v9)
		local v11 = math.max(1, v10)
		for v12 = 0, v11 - 1 do
			local v13 = v12 / v11
			local v14 = {
				["x"] = v3.xs[v5] + v6 * v13,
				["z"] = v3.zs[v5] + v7 * v13,
				["r"] = v4
			}
			table.insert(v2, v14)
		end
	end
	local v15 = {
		["x"] = v3.xs[#v3.xs],
		["z"] = v3.zs[#v3.zs],
		["r"] = v4
	}
	table.insert(v2, v15)
end
local v16 = table.clone(v1)
v16.shoreStep = 6
v16.centreZone = "basin"
v16.zones = {
	"runs",
	"teeth",
	"array",
	"pinewall",
	"kestrel",
	"deepwood",
	"glass",
	"drifts"
}
v16.exclude = v2
return v16