local v_u_1 = {
	{
		["id"] = "zip:1",
		["from"] = nil,
		["to"] = nil,
		["sag"] = 0.02,
		["from"] = {
			["set"] = "spire",
			["socket"] = "ZipGantry1"
		},
		["to"] = {
			["set"] = "pylon1",
			["socket"] = "Landing"
		}
	},
	{
		["id"] = "zip:2",
		["from"] = nil,
		["to"] = nil,
		["sag"] = 0.02,
		["from"] = {
			["set"] = "spire",
			["socket"] = "ZipGantry2"
		},
		["to"] = {
			["set"] = "stackA",
			["socket"] = "ZipLanding"
		}
	},
	{
		["id"] = "zip:3",
		["from"] = nil,
		["to"] = nil,
		["sag"] = 0.02,
		["from"] = {
			["set"] = "spire",
			["socket"] = "ZipGantry3"
		},
		["to"] = {
			["set"] = "shops1",
			["socket"] = "ZipLanding"
		}
	},
	{
		["id"] = "zip:4",
		["from"] = nil,
		["to"] = nil,
		["sag"] = 0.02,
		["from"] = {
			["set"] = "stackB",
			["socket"] = "ZipGantry"
		},
		["to"] = {
			["set"] = "shops6",
			["socket"] = "ZipLanding"
		}
	},
	{
		["id"] = "zip:5",
		["from"] = nil,
		["to"] = nil,
		["sag"] = 0.02,
		["from"] = {
			["set"] = "ziptower",
			["socket"] = "ZipGantry"
		},
		["to"] = {
			["set"] = "shops2",
			["socket"] = "ZipLanding"
		}
	},
	{
		["id"] = "zip:6",
		["from"] = nil,
		["to"] = nil,
		["sag"] = 0.02,
		["from"] = {
			["set"] = "clocktower",
			["socket"] = "ZipGantry"
		},
		["to"] = {
			["set"] = "shops5",
			["socket"] = "ZipLanding"
		}
	},
	{
		["id"] = "zip:7",
		["from"] = nil,
		["to"] = nil,
		["sag"] = 0.02,
		["from"] = {
			["set"] = "temple",
			["socket"] = "ZipGantry1"
		},
		["to"] = {
			["set"] = "shops4",
			["socket"] = "ZipLanding"
		}
	},
	{
		["id"] = "zip:8",
		["from"] = nil,
		["to"] = nil,
		["sag"] = 0.02,
		["from"] = {
			["set"] = "temple",
			["socket"] = "ZipGantry2"
		},
		["to"] = {
			["set"] = "pylon8",
			["socket"] = "Landing"
		}
	},
	{
		["id"] = "zip:9",
		["from"] = nil,
		["to"] = nil,
		["sag"] = 0.02,
		["from"] = {
			["set"] = "tenement4",
			["socket"] = "ZipGantry"
		},
		["to"] = {
			["set"] = "market",
			["socket"] = "ZipLanding"
		}
	}
}
local function v_u_17(p2, p3, p4, p5) -- name: endOf
	local v6 = p2[p5.set]
	local v7 = ("RootfallZips: %* ends on unknown set %*"):format(p4.id, p5.set)
	local v8 = assert(v6, v7)
	local v9 = v8.built and v8.built.cables
	if v9 then
		v9 = v8.built.cables[p4.id]
	end
	if v9 == nil then
		return nil, 0, 0
	end
	local v10, v11, v12, v13 = p3(p5.set)
	local v14 = math.rad(v13)
	local v15 = math.cos(v14)
	local v16 = math.sin(v14)
	return v10 + v9[1] * v15 + v9[3] * v16, v11 + v9[2], v12 - v9[1] * v16 + v9[3] * v15
end
local function v_u_31(p18, p19) -- name: resolve
	-- upvalues: (copy) v_u_1, (copy) v_u_17
	local v20 = {}
	for _, v21 in p18 do
		v20[v21.id] = v21
	end
	local v22 = {}
	for _, v23 in v_u_1 do
		local v24, v25, v26 = v_u_17(v20, p19, v23, v23.from)
		local v27, v28, v29 = v_u_17(v20, p19, v23, v23.to)
		if not (v24 and v27) then
			continue
		end
		local v30 = {
			["id"] = v23.id,
			["ax"] = v24,
			["ay"] = v25,
			["az"] = v26,
			["bx"] = v27,
			["by"] = v28,
			["bz"] = v29,
			["sag"] = v23.sag
		}
		table.insert(v22, v30)
	end
	return v22
end
return table.freeze({
	["lines"] = v_u_1,
	["resolve"] = v_u_31,
	["rows"] = function(p_u_32) -- name: rows
		-- upvalues: (copy) v_u_31
		return v_u_31(p_u_32.cfg.landmarks, function(p33)
			-- upvalues: (copy) p_u_32
			local v34 = p_u_32.landmarks[p33]
			local v35 = ("RootfallZips: the plan has no set %*"):format(p33)
			local v36 = assert(v34, v35)
			return v36.x, v36.y, v36.z, v36.yaw
		end)
	end
})