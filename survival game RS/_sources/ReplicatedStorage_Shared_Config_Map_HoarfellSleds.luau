local v1 = {
	{
		["id"] = "sled:1",
		["station"] = "sled1",
		["xs"] = nil,
		["zs"] = nil,
		["ys"] = nil,
		["half"] = 7,
		["blend"] = 12,
		["xs"] = {
			-170,
			-164,
			-148,
			-153,
			-137,
			-119,
			-103,
			-94
		},
		["zs"] = {
			-362,
			-324,
			-288,
			-250,
			-212,
			-176,
			-144,
			-120
		},
		["ys"] = {
			55.6,
			51.2,
			42.4,
			32.7,
			21.1,
			11.9,
			8.3,
			8
		}
	},
	{
		["id"] = "sled:2",
		["station"] = "sled2",
		["xs"] = nil,
		["zs"] = nil,
		["ys"] = nil,
		["half"] = 7,
		["blend"] = 12,
		["xs"] = {
			0,
			8,
			-8,
			6,
			-6,
			4,
			0,
			0
		},
		["zs"] = {
			-370,
			-334,
			-296,
			-258,
			-220,
			-184,
			-152,
			-126
		},
		["ys"] = {
			55.6,
			50.5,
			44.8,
			32.8,
			20.8,
			12.4,
			8.1,
			7.9
		}
	},
	{
		["id"] = "sled:3",
		["station"] = "sled3",
		["xs"] = nil,
		["zs"] = nil,
		["ys"] = nil,
		["half"] = 7,
		["blend"] = 12,
		["xs"] = {
			170,
			164,
			148,
			153,
			137,
			119,
			103,
			94
		},
		["zs"] = {
			-362,
			-324,
			-288,
			-250,
			-212,
			-176,
			-144,
			-120
		},
		["ys"] = {
			54,
			52,
			44.6,
			33,
			21.2,
			11.5,
			8,
			8
		}
	}
}
local v2 = {}
local v3 = {}
local v4 = {}
for _, v5 in v1 do
	local v6 = {
		["id"] = v5.id,
		["xs"] = v5.xs,
		["zs"] = v5.zs,
		["ys"] = v5.ys,
		["half"] = v5.half,
		["blend"] = v5.blend
	}
	table.insert(v2, v6)
	local v7 = {
		["xs"] = v5.xs,
		["zs"] = v5.zs,
		["r"] = v5.half + v5.blend + 14
	}
	table.insert(v3, v7)
	local v8 = {}
	for v9 = 1, #v5.xs do
		local v10 = { v5.xs[v9], v5.ys[v9], v5.zs[v9] }
		table.insert(v8, v10)
	end
	local v11 = {
		["id"] = v5.id,
		["points"] = v8
	}
	table.insert(v4, v11)
end
return {
	["runs"] = v1,
	["grades"] = v2,
	["corridors"] = v3,
	["rows"] = v4,
	["length"] = function(p12) -- name: length
		local v13 = 0
		for v14 = 1, #p12.xs - 1 do
			local v15 = p12.xs[v14 + 1] - p12.xs[v14]
			local v16 = p12.zs[v14 + 1] - p12.zs[v14]
			local v17 = v15 * v15 + v16 * v16
			v13 = v13 + math.sqrt(v17)
		end
		return v13
	end
}