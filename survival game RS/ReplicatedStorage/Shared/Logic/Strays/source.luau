local v_u_1 = require("../Config/Items")
local v_u_75 = {
	["recoverable"] = function(p2, p3, p4) -- name: recoverable
		-- upvalues: (copy) v_u_1
		if p2 ~= "arrow" or (p3 == nil or p4 ~= "world") then
			return false
		end
		local v5 = v_u_1.def(p3)
		local v6
		if v5 then
			v6 = v5.ammo
		else
			v6 = nil
		end
		local v7
		if v6 == nil then
			v7 = false
		else
			v7 = v6.class == "bow"
		end
		return v7
	end,
	["distance"] = function(p8, p9, p10, p11, p12, p13, p14, p15, p16) -- name: distance
		local v17 = p14 - p11
		local v18 = p15 - p12
		local v19 = p16 - p13
		local v20 = v17 * v17 + v18 * v18 + v19 * v19
		local v21
		if v20 > 1e-12 then
			local v22 = ((p8 - p11) * v17 + (p9 - p12) * v18 + (p10 - p13) * v19) / v20
			v21 = math.clamp(v22, 0, 1)
		else
			v21 = 0
		end
		local v23 = p11 + v17 * v21 - p8
		local v24 = p12 + v18 * v21 - p9
		local v25 = p13 + v19 * v21 - p10
		local v26 = v23 * v23 + v24 * v24 + v25 * v25
		return math.sqrt(v26)
	end,
	["pick"] = function(p27, p28, p29) -- name: pick
		-- upvalues: (copy) v_u_75
		local v30 = {}
		if #p28 == 0 then
			return v30
		end
		for v31, v32 in p27 do
			local v33 = v32.nx
			local v34 = v32.tx
			local v35 = math.min(v33, v34) - p29
			local v36 = v32.nx
			local v37 = v32.tx
			local v38 = math.max(v36, v37) + p29
			local v39 = v32.ny
			local v40 = v32.ty
			local v41 = math.min(v39, v40) - p29
			local v42 = v32.ny
			local v43 = v32.ty
			local v44 = math.max(v42, v43) + p29
			local v45 = v32.nz
			local v46 = v32.tz
			local v47 = math.min(v45, v46) - p29
			local v48 = v32.nz
			local v49 = v32.tz
			local v50 = math.max(v48, v49) + p29
			local v51 = {}
			for v52, v53 in p28 do
				if v53.x < v35 or (v38 < v53.x or (v53.y < v41 or (v44 < v53.y or (v53.z < v47 or v50 < v53.z)))) then
					continue
				end
				local v54 = v_u_75.distance(v53.x, v53.y, v53.z, v32.nx, v32.ny, v32.nz, v32.tx, v32.ty, v32.tz)
				if v54 > p29 then
					continue
				end
				table.insert(v51, {
					["j"] = v52,
					["d"] = v54
				})
			end
			table.sort(v51, function(p55, p56)
				if p55.d == p56.d then
					return p55.j < p56.j
				else
					return p55.d < p56.d
				end
			end)
			for _, v57 in v51 do
				local v58 = {
					["arrow"] = v31,
					["taker"] = v57.j
				}
				table.insert(v30, v58)
			end
		end
		return v30
	end,
	["over"] = function(p59, p60) -- name: over
		local v61 = p59 + 1 - math.max(1, p60)
		return math.max(0, v61)
	end,
	["evict"] = function(p62, p63) -- name: evict
		-- upvalues: (copy) v_u_75
		local v64 = v_u_75.over(#p62, p63)
		local v65 = {}
		if v64 <= 0 then
			return v65
		end
		for v66, v67 in p62 do
			if v64 <= #v65 then
				break
			end
			if not v67 then
				continue
			end
			table.insert(v65, v66)
		end
		for v68, v69 in p62 do
			if v64 <= #v65 then
				break
			end
			if v69 then
				continue
			end
			table.insert(v65, v68)
		end
		table.sort(v65, function(p70, p71)
			return p71 < p70
		end)
		return v65
	end,
	["lies"] = function(p72, p73) -- name: lies
		local v74
		if p72 == nil then
			v74 = false
		else
			v74 = p73[p72] == true
		end
		return v74
	end
}
return table.freeze(v_u_75)