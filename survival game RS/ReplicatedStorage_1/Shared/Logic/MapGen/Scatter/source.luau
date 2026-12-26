local v_u_1 = require("./Geo")
local v_u_2 = require("./Height")
require("../Rng")
require("./Types")
local v_u_3 = require("./Zones")
local v5 = {
	["classOf"] = function(p4) -- name: classOf
		return string.sub(p4, 1, 7) == "Boulder" and "rock" or (p4 == "Reeds" and "reed" or (p4 == "Outcrop" and "rock" or ((p4 == "Fern" or (p4 == "Bush" or (p4 == "Log" or p4 == "Flowers"))) and "plant" or "tree")))
	end
}
local function v_u_13(p6, p7, p8) -- name: slopeAt
	-- upvalues: (copy) v_u_2
	local v9 = v_u_2.at(p6, p7 + 2, p8) - v_u_2.at(p6, p7 - 2, p8)
	local v10 = v_u_2.at(p6, p7, p8 + 2) - v_u_2.at(p6, p7, p8 - 2)
	local v11 = math.abs(v9)
	local v12 = math.abs(v10)
	return math.max(v11, v12) / 4
end
local function v_u_20(p14, p15) -- name: pick
	local v16 = 0
	for _, v17 in p15 do
		v16 = v16 + v17.weight
	end
	local v18 = p14 * v16
	for _, v19 in p15 do
		v18 = v18 - v19.weight
		if v18 >= 0 then
			continue
		end
		return v19.kind
	end
	return p15[#p15].kind
end
function v5.place(p21, p22, p23, p24) -- name: place
	-- upvalues: (copy) v_u_3, (copy) v_u_20, (copy) v_u_2, (copy) v_u_13, (copy) v_u_1
	local v25 = {}
	for _, v26 in p23.zones do
		v25[v26.id] = v26
	end
	local v27 = p24.rng
	local v28 = p24.cell
	local v29 = p24.half
	local v30 = v29 * 2 / v28
	local v31 = math.floor(v30)
	local v32 = p24.clearCentre * p24.clearCentre
	local v33 = {}
	for v34 = 0, v31 - 1 do
		for v35 = 0, v31 - 1 do
			local v36 = v27:next()
			local v37 = v27:next()
			local v38 = v27:next()
			local v39 = v27:next()
			local v40 = v27:next()
			local v41 = v27:next()
			local v42 = -v29 + (v35 + 0.5) * v28 + (v37 - 0.5) * v28 * 0.7
			local v43 = -v29 + (v34 + 0.5) * v28 + (v38 - 0.5) * v28 * 0.7
			if v42 * v42 + v43 * v43 < v32 then
				continue
			end
			local v44 = v25[v_u_3.ground(p22, v42, v43)]
			if v44 == nil or (v44.density == nil or (v44.scatter == nil or v44.density * v28 * v28 / 10000 <= v36)) then
				continue
			end
			local v45 = v_u_20(v39, v44.scatter)
			local v46 = string.sub(v45, 1, 7) == "Boulder" and "rock" or (v45 == "Reeds" and "reed" or (v45 == "Outcrop" and "rock" or ((v45 == "Fern" or (v45 == "Bush" or (v45 == "Log" or v45 == "Flowers"))) and "plant" or "tree")))
			local v47, v48, v49, v50 = v_u_2.column(p21, v42, v43)
			if v49 > 0 then
				continue
			end
			if v46 == "reed" then
				if v48 then
					if v48 - v47 > 1.4 then
						continue
					end
				elseif v50 == nil then
					continue
				end
			else
				if v48 then
					continue
				end
				if v50 == "ice" then
					continue
				end
				if (v50 == "stream" or v50 == "creek") and v46 ~= "rock" then
					continue
				end
			end
			if v_u_13(p21, v42, v43) > (v46 == "rock" and 1.3 or (v46 == "tree" and 0.7 or 0.9)) then
				continue
			end
			local v51 = 0.85 + v41 * 0.3
			local v52 = not p24.reach and 0 or (p24.reach[v45] or 0) * v51
			local v53 = false
			for _, v54 in p24.avoid do
				local v55 = v42 - v54.x
				local v56 = v43 - v54.z
				local v57 = v54.footprint
				if v55 * v55 + v56 * v56 >= v54.r * v54.r and (not v57 or (v52 <= 0 or v_u_1.boxDistance(v42, v43, v57.x, v57.z, v57.hx, v57.hz, v57.yaw) - v57.grow >= v52)) then
					continue
				end
				v53 = true
			end
			if not v53 then
				for _, v58 in p24.tracks do
					if v_u_1.distance(v58.track, v42, v43) >= v58.r then
						continue
					end
					v53 = true
				end
			end
			if v53 then
				break
			end
			local v59 = {
				["kind"] = v45,
				["x"] = v42,
				["y"] = v47,
				["z"] = v43
			}
			local v60 = v40 * 360
			v59.yaw = math.floor(v60)
			v59.scale = v51
			v59.tint = v44.tint or "meadow"
			table.insert(v33, v59)
		end
	end
	return v33
end
function v5.shore(p_u_61, p_u_62, p_u_63) -- name: shore
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v_u_64 = {}
	local v_u_65 = p_u_62.rng
	local v66 = p_u_61.cfg
	local function v79(p67, p68) -- name: try
		-- upvalues: (ref) v_u_2, (copy) p_u_61, (copy) p_u_63, (copy) p_u_62, (copy) v_u_64, (copy) v_u_65
		local v69, v70, v71, v72 = v_u_2.column(p_u_61, p67, p68)
		if v71 > 0 or (v72 == nil or v72 == "creek") then
			return
		elseif not v70 or v70 - v69 <= p_u_63.maxDepth then
			for _, v73 in p_u_62.avoid do
				local v74 = p67 - v73.x
				local v75 = p68 - v73.z
				if v74 * v74 + v75 * v75 >= v73.r * v73.r then
					continue
				end
				return
			end
			local v76 = v_u_64
			local v77 = {
				["kind"] = p_u_63.kind,
				["x"] = p67,
				["y"] = v69,
				["z"] = p68
			}
			local v78 = v_u_65:next() * 360
			v77.yaw = math.floor(v78)
			v77.scale = 0.8 + v_u_65:next() * 0.4
			v77.tint = p_u_63.tint
			table.insert(v76, v77)
		end
	end
	local v80 = v66.lake
	for _ = 1, not (v80 and p_u_63.lake) and 0 or p_u_63.lake.count do
		local v81 = v_u_65:next() * 3.141592653589793 * 2
		local v82 = p_u_63.lake.qFrom + v_u_65:next() * (p_u_63.lake.qTo - p_u_63.lake.qFrom)
		local v83 = v80.x + math.cos(v81) * v80.ra * v82
		local v84 = v80.z + math.sin(v81) * v80.rb * v82
		if v_u_2.plateau(p_u_61, v83, v84) >= 0.05 then
			continue
		end
		v79(v83, v84)
	end
	local v85 = v66.stream
	if v85 == nil or p_u_63.stream == nil then
		return v_u_64
	end
	local v86 = v_u_1.length(v85.xs, v85.zs)
	local v87 = p_u_63.stream.every / 2
	local v88 = 1
	while v87 < v86 do
		local v89, v90, v91, v92 = v_u_1.along(v85.xs, v85.zs, v87)
		local v93 = v85.half + p_u_63.stream.from + v_u_65:next() * (p_u_63.stream.to - p_u_63.stream.from)
		v79(v89 - v92 * v93 * v88, v90 + v91 * v93 * v88)
		v88 = -v88
		v87 = v87 + p_u_63.stream.every * (0.7 + v_u_65:next() * 0.6)
	end
	return v_u_64
end
return v5