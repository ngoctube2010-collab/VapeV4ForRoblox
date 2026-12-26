local v_u_1 = require("./Projectile")
local v_u_120 = {
	["share"] = function(p2, p3, p4) -- name: share
		if p3 <= 0 or p3 <= p2 then
			return 0
		end
		local v5 = 1 - math.max(p2, 0) / p3
		local v6 = v5 * v5
		if p4 ~= nil and p4 < p3 then
			if p4 <= p2 then
				return 0
			end
			local v7 = 1 - p4 / p3
			v6 = v6 - v7 * v7 * math.max(p2, 0) / math.max(p4, 1e-9)
		end
		return math.max(v6, 0)
	end,
	["drawnAt"] = function(p8, p9, p10) -- name: drawnAt
		-- upvalues: (copy) v_u_1, (copy) v_u_120
		local v11, v12, v13 = v_u_1.position(p8.ox, p8.oy, p8.oz, p8.dx, p8.dy, p8.dz, p8.speed, p8.gravity, p9)
		local v14 = v_u_120.share(p9, p8.blendS, p10)
		return v11 + p8.fx * v14, v12 + p8.fy * v14, v13 + p8.fz * v14
	end,
	["drawnSpeed"] = function(p15, p16, p17) -- name: drawnSpeed
		-- upvalues: (copy) v_u_1
		local v18, v19, v20 = v_u_1.velocity(p15.dx, p15.dy, p15.dz, p15.speed, p15.gravity, p16)
		local v21 = p15.blendS
		local v22
		if v21 <= 0 or (v21 <= p16 or p16 < 0) then
			v22 = 0
		else
			v22 = (1 - p16 / v21) * -2 / v21
			if p17 ~= nil and p17 < v21 then
				if p17 <= p16 then
					v22 = 0
				else
					local v23 = 1 - p17 / v21
					v22 = v22 - v23 * v23 / math.max(p17, 1e-9)
				end
			end
		end
		local v24 = v18 + p15.fx * v22
		local v25 = v19 + p15.fy * v22
		local v26 = v20 + p15.fz * v22
		local v27 = v24 * v24 + v25 * v25 + v26 * v26
		local v28 = math.sqrt(v27)
		return math.max(v28, 1)
	end,
	["chords"] = function(p29, p30, p31, p32, p33) -- name: chords
		-- upvalues: (copy) v_u_1
		local v34 = { 0 }
		if p30 <= 0 or p31 <= 0 then
			return v34
		end
		local v35 = math.floor(p33)
		local v36 = math.max(1, v35)
		local v37 = p31 / v36
		local v38 = math.max(p32, v37, 1e-9)
		local v39 = p29.ox
		local v40 = p29.oy
		local v41 = p29.oz
		local v42 = 0
		local v43 = 0
		for _ = 1, v36 do
			local v44, v45, v46 = v_u_1.velocity(p29.dx, p29.dy, p29.dz, p29.speed, p29.gravity, v43)
			local v47 = v44 * v44 + v45 * v45 + v46 * v46
			local v48 = math.sqrt(v47)
			local v49 = v43 + v38 / math.max(v48, 1)
			local v50 = math.min(v49, p30)
			local v51, v52, v53 = v_u_1.position(p29.ox, p29.oy, p29.oz, p29.dx, p29.dy, p29.dz, p29.speed, p29.gravity, v50)
			local v54 = (v51 - v39) ^ 2 + (v52 - v40) ^ 2 + (v53 - v41) ^ 2
			local v55 = math.sqrt(v54)
			if p31 <= v42 + v55 and v55 > 1e-9 then
				local v56 = v50 - v43
				local v57 = (p31 - v42) / v55
				local v58 = v43 + v56 * math.clamp(v57, 0, 1)
				table.insert(v34, v58)
				return v34
			end
			table.insert(v34, v50)
			if p30 <= v50 then
				return v34
			end
			v42 = v42 + v55
			v43 = v50
			v41 = v53
			v40 = v52
			v39 = v51
		end
		return v34
	end,
	["split"] = function(p59, p60, p61) -- name: split
		local v62 = math.floor(p61)
		local v63 = math.max(1, v62)
		local v64 = v63 + 1
		local v65 = table.create(v64)
		for v66 = 0, v63 do
			local v67 = v66 + 1
			local v68
			if v66 == v63 then
				v68 = p60
			else
				v68 = p59 + (p60 - p59) * v66 / v63
			end
			v65[v67] = v68
		end
		return v65
	end,
	["hitTime"] = function(p69, p70, p71) -- name: hitTime
		return p69 + (p70 - p69) * math.clamp(p71, 0, 1)
	end,
	["alpha"] = function(p72, p73) -- name: alpha
		local v74 = p72 - p73.skip
		local v75 = p73.fadeIn
		local v76 = v74 / math.max(v75, 1e-9)
		local v77 = math.clamp(v76, 0, 1)
		local v78 = p72 - p73.fadeStart
		local v79 = p73.fadeEnd - p73.fadeStart
		local v80 = v78 / math.max(v79, 1e-9)
		local v81 = 1 - math.clamp(v80, 0, 1)
		return v77 * v77 * (3 - v77 * 2) * (v81 * v81 * (3 - v81 * 2))
	end,
	["gap"] = function(p82, p83) -- name: gap
		local v84 = p82 * p83.gapRatio
		local v85 = p83.minGap
		local v86 = p83.maxGap
		return math.clamp(v84, v85, v86)
	end,
	["dashes"] = function(p87, p88, p89, p90, p91, p92, p93) -- name: dashes
		-- upvalues: (copy) v_u_120
		table.clear(p93)
		local v94 = p92.maxDashes
		local v95 = math.floor(v94)
		local v96 = math.max(1, v95)
		local v97 = 0
		local v98 = 0
		local v99 = 0
		for _ = 1, v96 * 8 do
			if p91 <= v97 or (p92.fadeEnd <= v98 or v96 <= v99) then
				break
			end
			local v100, v101, v102 = v_u_120.drawnAt(p87, v97, p91)
			local v103 = (v100 - p88) ^ 2 + (v101 - p89) ^ 2 + (v102 - p90) ^ 2
			local v104 = math.sqrt(v103)
			local v105 = v_u_120.gap(v104, p92)
			local v106 = v_u_120.drawnSpeed(p87, v97, p91)
			local v107 = v97 + v105 * p92.dashShare / v106
			local v108 = math.min(v107, p91)
			local v109 = v98 + (v108 - v97) * v106
			local v110 = v_u_120.alpha(v98, p92)
			local v111 = v_u_120.alpha(v109, p92)
			if p92.skip < v109 and (v110 > 0 or v111 > 0) and v97 < v108 then
				local v112, v113, v114 = v_u_120.drawnAt(p87, v108, p91)
				table.insert(p93, v100)
				table.insert(p93, v101)
				table.insert(p93, v102)
				table.insert(p93, v112)
				table.insert(p93, v113)
				table.insert(p93, v114)
				table.insert(p93, v110)
				table.insert(p93, v111)
				v99 = v99 + 1
			end
			v97 = v97 + v105 / v106
			v98 = v98 + v105
		end
		return v99
	end,
	["screenSize"] = function(p115, p116, p117, p118) -- name: screenSize
		local v119 = p115 * p116
		return math.clamp(v119, p117, p118)
	end
}
return v_u_120