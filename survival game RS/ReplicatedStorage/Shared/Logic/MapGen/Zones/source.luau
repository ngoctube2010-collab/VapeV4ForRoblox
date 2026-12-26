local v_u_1 = require("./Geo")
require("./Types")
local v_u_2 = {}
local function v_u_11(p3) -- name: overlaysOf
	if p3.overlays then
		return p3.overlays
	end
	local v4 = {}
	local v5 = p3.cornucopia
	if v5 then
		local v6 = {
			["kind"] = "disc",
			["zone"] = "cornucopia",
			["priority"] = nil,
			["x"] = nil,
			["z"] = nil,
			["radius"] = nil,
			["priority"] = v5.priority,
			["x"] = v5.x,
			["z"] = v5.z,
			["radius"] = v5.radius
		}
		table.insert(v4, v6)
	end
	local v7 = p3.lake
	if v7 then
		local v8 = {
			["kind"] = "lake",
			["zone"] = "lake",
			["priority"] = nil,
			["margin"] = nil,
			["northZ"] = nil,
			["priority"] = v7.priority,
			["margin"] = v7.margin,
			["northZ"] = v7.northZ
		}
		table.insert(v4, v8)
	end
	local v9 = p3.brookway
	if v9 then
		local v10 = {
			["kind"] = "corridor",
			["zone"] = "brookway",
			["priority"] = nil,
			["xs"] = nil,
			["zs"] = nil,
			["half"] = nil,
			["priority"] = v9.priority,
			["xs"] = v9.xs,
			["zs"] = v9.zs,
			["half"] = v9.half
		}
		table.insert(v4, v10)
	end
	return v4
end
function v_u_2.new(p12, p13, p14, p15) -- name: new
	-- upvalues: (copy) v_u_11, (copy) v_u_1
	local v16 = {
		["cave"] = p12.caveP,
		["pit"] = p12.pitP
	}
	local v17 = {}
	for _, v18 in v_u_11(p12) do
		v16[v18.zone] = v18.priority
		local v19 = {
			["kind"] = v18.kind,
			["zone"] = v18.zone,
			["priority"] = v18.priority,
			["row"] = v18
		}
		local v20
		if v18.kind == "corridor" then
			v20 = v_u_1.track(v18.xs, v18.zs, v18.half)
		else
			v20 = nil
		end
		v19.track = v20
		table.insert(v17, v19)
	end
	for v25 = 2, #v17 do
		local _ = v25
		while v25 > 1 and v17[v25].priority > v17[v25 - 1].priority do
			local v22 = v25 - 1
			local v23 = v17[v25 - 1]
			local v24 = v17[v25]
			v17[v25] = v23
			v17[v22] = v24
			local v25 = v25 - 1
		end
	end
	for _, v26 in p12.seeds or {} do
		v16[v26.zone] = v16[v26.zone] or 1
	end
	return {
		["cfg"] = p12,
		["terrain"] = p13,
		["overlays"] = v17,
		["fallback"] = p12.fallback or (not v17[1] and "cornucopia" or v17[1].zone),
		["caves"] = p14 or {},
		["pit"] = p15,
		["priority"] = v16
	}
end
local function v_u_41(p27, p28, p29, p30) -- name: claims
	-- upvalues: (copy) v_u_1
	local v31 = p28.row
	if p28.kind == "disc" then
		local v32 = p29 - v31.x
		local v33 = p30 - v31.z
		return v32 * v32 + v33 * v33 < v31.radius * v31.radius
	end
	if p28.kind ~= "lake" then
		local v34 = p28.track
		local v35
		if v34 == nil then
			v35 = false
		else
			v35 = v_u_1.distance(v34, p29, p30) < v31.half
		end
		return v35
	end
	local v36 = p27.terrain.lake
	if v36 == nil then
		return false
	end
	local v37 = (p29 - v36.x) / v36.ra
	local v38 = (p30 - v36.z) / v36.rb
	local v39 = 1 + v31.margin
	local v40
	if v31.northZ == nil or v31.northZ < p30 then
		v40 = v37 * v37 + v38 * v38 < v39 * v39
	else
		v40 = false
	end
	return v40
end
function v_u_2.inBox(p42, p43, p44, p45) -- name: inBox
	-- upvalues: (copy) v_u_1
	local v46 = p44 - p42.y
	if math.abs(v46) > p42.sy / 2 then
		return false
	else
		return v_u_1.inBox(p43, p45, p42.x, p42.z, p42.sx / 2, p42.sz / 2, p42.yaw)
	end
end
function v_u_2.ground(p47, p48, p49) -- name: ground
	-- upvalues: (copy) v_u_41
	for _, v50 in p47.overlays do
		if not v_u_41(p47, v50, p48, p49) then
			continue
		end
		return v50.zone
	end
	local v51 = p47.fallback
	local v52 = (1 / 0)
	for _, v53 in p47.cfg.seeds or {} do
		local v54 = p48 - v53.x
		local v55 = p49 - v53.z
		local v56 = v54 * v54 + v55 * v55
		if v56 >= v52 then
			continue
		end
		v51 = v53.zone
		v52 = v56
	end
	return v51
end
function v_u_2.at(p57, p58, p59, p60) -- name: at
	-- upvalues: (copy) v_u_2
	for _, v61 in p57.caves do
		if not v_u_2.inBox(v61, p58, p59, p60) then
			continue
		end
		return "cave"
	end
	local v62 = p57.pit
	return v62 and v_u_2.inBox(v62, p58, p59, p60) and "pit" or v_u_2.ground(p57, p58, p60)
end
function v_u_2.boxes(p63, p64) -- name: boxes
	-- upvalues: (copy) v_u_2
	local v65 = p63.cfg.raster
	local v66 = v65.cell
	local v67 = p64 * 2 / v66
	local v68 = math.ceil(v67)
	local v69 = {}
	local v70 = {}
	for v71 = 0, v68 - 1 do
		local v72 = -p64 + (v71 + 0.5) * v66
		local v73 = {}
		for v74 = 0, v68 - 1 do
			local v75 = -p64 + (v74 + 0.5) * v66
			local v76 = v_u_2.ground(p63, v75, v72)
			local v77 = v73[#v73]
			if v77 and v77.zone == v76 then
				v77.i1 = v74
			else
				table.insert(v73, {
					["zone"] = v76,
					["i0"] = v74,
					["i1"] = v74
				})
			end
		end
		local v78 = {}
		for _, v79 in v73 do
			local v80 = ("%*:%*:%*"):format(v79.zone, v79.i0, v79.i1)
			local v81 = v70[v80]
			if v81 then
				v81.j1 = v71
			else
				v81 = {
					["zone"] = v79.zone,
					["i0"] = v79.i0,
					["i1"] = v79.i1,
					["j0"] = v71,
					["j1"] = v71
				}
				table.insert(v69, v81)
			end
			v78[v80] = v81
		end
		v70 = v78
	end
	local v82 = v65.maxY - v65.minY
	local v83 = {}
	for _, v84 in v69 do
		local v85 = -p64 + v84.i0 * v66
		local v86 = -p64 + (v84.i1 + 1) * v66
		local v87 = math.min(p64, v86)
		local v88 = -p64 + v84.j0 * v66
		local v89 = -p64 + (v84.j1 + 1) * v66
		local v90 = math.min(p64, v89)
		local v91 = {
			["zone"] = nil,
			["priority"] = nil,
			["x"] = nil,
			["y"] = nil,
			["z"] = nil,
			["sx"] = nil,
			["sy"] = nil,
			["sz"] = nil,
			["yaw"] = 0,
			["zone"] = v84.zone,
			["priority"] = p63.priority[v84.zone] or 1,
			["x"] = (v85 + v87) / 2,
			["y"] = v65.minY + v82 / 2,
			["z"] = (v88 + v90) / 2,
			["sx"] = v87 - v85,
			["sy"] = v82,
			["sz"] = v90 - v88
		}
		table.insert(v83, v91)
	end
	for _, v92 in p63.caves do
		table.insert(v83, v92)
	end
	if p63.pit then
		local v93 = p63.pit
		table.insert(v83, v93)
	end
	return v83
end
return v_u_2