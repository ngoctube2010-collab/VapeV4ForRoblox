local v1 = require("../Config/Gym")
local v_u_2 = {}
local v_u_3 = v1.pose
local v_u_4 = v1.station.bar.home
local v_u_5 = {
	{
		["name"] = "right",
		["sign"] = -1
	},
	{
		["name"] = "left",
		["sign"] = 1
	}
}
local v_u_6 = {
	["x"] = -1,
	["y"] = 0,
	["z"] = 0
}
local function v_u_22(p7, p8) -- name: limb
	-- upvalues: (copy) v_u_6
	local v9 = {
		["x"] = p8.x - p7.x,
		["y"] = p8.y - p7.y,
		["z"] = p8.z - p7.z
	}
	local v10 = v9.x * v9.x + v9.y * v9.y + v9.z * v9.z
	local v11 = math.sqrt(v10)
	local v12 = v11 < 1e-9 and {
		["x"] = 0,
		["y"] = 1,
		["z"] = 0
	} or {
		["x"] = v9.x / v11,
		["y"] = v9.y / v11,
		["z"] = v9.z / v11
	}
	local v13 = v_u_6
	local v14 = v_u_6
	local v15 = v_u_6
	local v16 = v_u_6
	local v17 = {
		["x"] = v12.x * (v14.x * v12.x + v14.y * v12.y + v14.z * v12.z),
		["y"] = v12.y * (v15.x * v12.x + v15.y * v12.y + v15.z * v12.z),
		["z"] = v12.z * (v16.x * v12.x + v16.y * v12.y + v16.z * v12.z)
	}
	local v18 = {
		["x"] = v13.x - v17.x,
		["y"] = v13.y - v17.y,
		["z"] = v13.z - v17.z
	}
	local v19 = v18.x * v18.x + v18.y * v18.y + v18.z * v18.z
	local v20 = math.sqrt(v19)
	local v21 = v20 < 1e-9 and {
		["x"] = 0,
		["y"] = 1,
		["z"] = 0
	} or {
		["x"] = v18.x / v20,
		["y"] = v18.y / v20,
		["z"] = v18.z / v20
	}
	return {
		["at"] = {
			["x"] = p7.x + v12.x * 1,
			["y"] = p7.y + v12.y * 1,
			["z"] = p7.z + v12.z * 1
		},
		["right"] = v21,
		["up"] = v12
	}
end
function v_u_2.sink(p23) -- name: sink
	-- upvalues: (copy) v_u_3
	local v24 = v_u_3.periodS
	local v25 = p23 % v24 / v24
	if v25 < v_u_3.down then
		local v26 = v25 / v_u_3.down
		local v27 = math.clamp(v26, 0, 1)
		return v27 * v27 * (3 - v27 * 2)
	end
	if v25 >= v_u_3.down + v_u_3.up then
		return 0
	end
	local v28 = (v25 - v_u_3.down) / v_u_3.up
	local v29 = math.clamp(v28, 0, 1)
	return 1 - v29 * v29 * (3 - v29 * 2)
end
function v_u_2.phase(p30) -- name: phase
	-- upvalues: (copy) v_u_3
	local v31 = math.floor(p30)
	return math.abs(v31) % 9973 * 0.618034 % 1 * v_u_3.periodS
end
function v_u_2.at(p32, p33) -- name: at
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_4, (copy) v_u_6, (copy) v_u_5, (copy) v_u_22
	local v34 = math.clamp(p33, 0, 1)
	local v35 = v_u_3.depth * v_u_2.sink(p32) * v34
	local v36 = {
		["x"] = 0,
		["y"] = nil,
		["z"] = nil,
		["y"] = v_u_3.lockout - v35,
		["z"] = v_u_3.shoulder.z
	}
	local v37 = v_u_4[1]
	local v38 = v37 + (v36.x - v37) * v34
	local v39 = v_u_4[2]
	local v40 = v39 + (v36.y - v39) * v34
	local v41 = v_u_4[3]
	local v42 = {
		["x"] = v38,
		["y"] = v40,
		["z"] = v41 + (v36.z - v41) * v34
	}
	local v43 = v_u_3.torso.y
	local v44 = {
		["at"] = {
			["x"] = 0,
			["y"] = nil,
			["z"] = nil,
			["y"] = v43,
			["z"] = v_u_3.torso.z
		},
		["right"] = v_u_6,
		["up"] = {
			["x"] = 0,
			["y"] = 0,
			["z"] = -1
		}
	}
	local v45 = {}
	local v46 = {}
	for _, v47 in v_u_5 do
		local v48 = v47.sign
		local v49 = v_u_3.shoulder.x * v48
		local v50 = {
			["x"] = v49,
			["y"] = v43,
			["z"] = v_u_3.shoulder.z
		}
		local v51 = {
			["x"] = v49,
			["y"] = v42.y + v_u_3.grip,
			["z"] = v42.z
		}
		local v52 = v47.name
		local v53 = v_u_22
		local v54 = {
			["x"] = v50.x - v51.x,
			["y"] = v50.y - v51.y,
			["z"] = v50.z - v51.z
		}
		local v55 = v54.x * v54.x + v54.y * v54.y + v54.z * v54.z
		local v56 = math.sqrt(v55)
		local v57 = v56 < 1e-9 and {
			["x"] = 0,
			["y"] = 1,
			["z"] = 0
		} or {
			["x"] = v54.x / v56,
			["y"] = v54.y / v56,
			["z"] = v54.z / v56
		}
		v45[v52] = v53(v51, {
			["x"] = v51.x + v57.x * 2,
			["y"] = v51.y + v57.y * 2,
			["z"] = v51.z + v57.z * 2
		})
		local v58 = {
			["x"] = v_u_3.hip.x * v48,
			["y"] = v43,
			["z"] = v_u_3.hip.z
		}
		local v59 = v_u_3.foot.x - v_u_3.hip.x
		local v60 = v43 - v_u_3.foot.y
		local v61 = 4 - v59 * v59 - v60 * v60
		local v62 = math.max(0, v61)
		local v63 = math.sqrt(v62)
		local v64 = {
			["x"] = v_u_3.foot.x * v48,
			["y"] = v_u_3.foot.y,
			["z"] = v_u_3.hip.z + v63
		}
		v46[v47.name] = v_u_22(v64, v58)
	end
	return {
		["torso"] = v44,
		["rightArm"] = v45.right,
		["leftArm"] = v45.left,
		["rightLeg"] = v46.right,
		["leftLeg"] = v46.left,
		["bar"] = v42,
		["sink"] = v35
	}
end
return v_u_2