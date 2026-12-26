require("./Types")
local v_u_25 = {
	["R6_HEIGHT"] = 5,
	["JUMP_APEX"] = 5.392456676860347,
	["cairn"] = function(p1) -- name: cairn
		local v2 = p1.rise
		local v3 = {}
		for v4, v5 in p1.ledges do
			local v6 = v5.lx
			local v7 = v5.lz
			local v8 = v5.sx
			local v9 = v5.sz
			local v10 = v2 * v4
			local v11 = {
				["x"] = v6,
				["y"] = (v10 + -2) / 2,
				["z"] = v7,
				["sx"] = v8,
				["sy"] = v10 - -2,
				["sz"] = v9
			}
			table.insert(v3, v11)
		end
		local v12 = v2 * (#p1.ledges + 1)
		local v13 = p1.core.sx
		local v14 = p1.core.sz
		local v15 = {
			["x"] = 0,
			["y"] = nil,
			["z"] = 0,
			["sx"] = nil,
			["sy"] = nil,
			["sz"] = nil,
			["y"] = (v12 + -2) / 2,
			["sx"] = v13,
			["sy"] = v12 - -2,
			["sz"] = v14
		}
		table.insert(v3, v15)
		local v16 = p1.crown
		local v17 = v16.lx
		local v18 = v16.lz
		local v19 = v16.sx
		local v20 = v16.sz
		local v21 = v12 - 0.5
		local v22 = p1.top
		local v23 = {
			["x"] = v17,
			["y"] = (v21 + v22) / 2,
			["z"] = v18,
			["sx"] = v19,
			["sy"] = v22 - v21,
			["sz"] = v20
		}
		table.insert(v3, v23)
		return v3
	end,
	["top"] = function(p24) -- name: top
		return p24.y + p24.sy / 2
	end
}
local function v_u_35(p26, p27) -- name: gap
	local v28 = p26.x - p27.x
	local v29 = math.abs(v28) - (p26.sx + p27.sx) / 2
	local v30 = math.max(0, v29)
	local v31 = p26.z - p27.z
	local v32 = math.abs(v31) - (p26.sz + p27.sz) / 2
	local v33 = math.max(0, v32)
	local v34 = v30 * v30 + v33 * v33
	return math.sqrt(v34)
end
function v_u_25.climb(p36) -- name: climb
	-- upvalues: (copy) v_u_25, (copy) v_u_35
	local v37 = 0
	local v38 = {}
	for v39, v40 in p36 do
		local v41 = v_u_25.top(v40)
		local v42 = v39 == 1 and 0 or v_u_35(p36[v39 - 1], v40)
		local v43 = v39 > 1 and v40.y - v40.sy / 2 >= v_u_25.top(p36[v39 - 1]) - 1 and 0 or v42
		local v44 = {
			["rise"] = v41 - v37,
			["gap"] = v43
		}
		table.insert(v38, v44)
		v37 = v41
	end
	return v38
end
return v_u_25