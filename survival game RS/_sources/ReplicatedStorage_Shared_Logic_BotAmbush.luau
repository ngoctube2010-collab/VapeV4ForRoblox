return {
	["config"] = require("../Config/Bots").ambush,
	["segments"] = function(p1) -- name: segments
		local v2 = {}
		for v3, v4 in p1 or {} do
			local v5 = v4.xs
			local v6 = v4.zs
			local v7 = #v5
			local v8 = #v6
			for v9 = 1, math.min(v7, v8) - 1 do
				local v10 = v5[v9]
				local v11 = v6[v9]
				local v12 = v5[v9 + 1]
				local v13 = v6[v9 + 1]
				local v14 = (v12 - v10) ^ 2 + (v13 - v11) ^ 2
				local v15 = math.sqrt(v14)
				if v15 <= 1e-6 then
					continue
				end
				table.insert(v2, {
					["ax"] = v10,
					["az"] = v11,
					["bx"] = v12,
					["bz"] = v13,
					["len"] = v15,
					["path"] = v3
				})
			end
		end
		return v2
	end,
	["nearest"] = function(p16, p17, p18) -- name: nearest
		local v19 = nil
		for v20, v21 in p16 do
			local v22 = (v21.bx - v21.ax) / v21.len
			local v23 = (v21.bz - v21.az) / v21.len
			local v24 = ((p17 - v21.ax) * v22 + (p18 - v21.az) * v23) / v21.len
			local v25 = math.clamp(v24, 0, 1)
			local v26 = v21.ax + (v21.bx - v21.ax) * v25
			local v27 = v21.az + (v21.bz - v21.az) * v25
			local v28 = (p17 - v26) ^ 2 + (p18 - v27) ^ 2
			local v29 = math.sqrt(v28)
			if v19 ~= nil and v29 >= v19.studs then
				continue
			end
			v19 = {
				["x"] = v26,
				["z"] = v27,
				["studs"] = v29,
				["seg"] = v20,
				["t"] = v25,
				["dx"] = v22,
				["dz"] = v23
			}
		end
		return v19
	end,
	["along"] = function(p30, p31, p32) -- name: along
		local v33 = p31.seg
		local v34 = p30[v33]
		local v35 = p31.t * v34.len + p32
		while v34.len < v35 and (p30[v33 + 1] and p30[v33 + 1].path == v34.path) do
			v35 = v35 - v34.len
			v33 = v33 + 1
			v34 = p30[v33]
		end
		while v35 < 0 and (p30[v33 - 1] and p30[v33 - 1].path == v34.path) do
			v33 = v33 - 1
			v34 = p30[v33]
			v35 = v35 + v34.len
		end
		local v36 = v35 / v34.len
		local v37 = math.clamp(v36, 0, 1)
		return v34.ax + (v34.bx - v34.ax) * v37, v34.az + (v34.bz - v34.az) * v37
	end,
	["score"] = function(p38, p39) -- name: score
		local v40 = p39.weights
		local v41 = false
		local v42 = (1 / 0)
		local v43 = nil
		local v44 = false
		for v45, v46 in p38 do
			v44 = true
			if v46.claimed or (v46.enemyNear or v46.skipped) then
				continue
			end
			local v47 = not v46.route
			if v47 then
				v47 = not v46.bait
			end
			local v48 = v46.studs - (not v46.route and 0 or v40.route) - (not v46.bait and 0 or v40.bait)
			local v49 = v46.toward
			local v50 = v48 + math.clamp(v49, -1, 1) * v40.toward
			local v51 = v46.u
			local v52 = v50 + math.clamp(v51, 0, 1) * v40.jitter
			local v53
			if v43 == nil or v41 and not v47 then
				v53 = true
			elseif v47 and not v41 then
				v53 = false
			else
				v53 = v52 < v42
			end
			if not v53 then
				continue
			end
			v43 = v45
			v42 = v52
			v41 = v47
		end
		if v43 == nil then
			local v54 = nil
			if v44 then
				return v54, "none"
			else
				return v54, "nothing"
			end
		else
			local v55 = p38[v43]
			if v55.route then
				return v43, "route"
			elseif v55.bait then
				return v43, "bait"
			else
				return v43, "near"
			end
		end
	end,
	["chestTrapSpot"] = function(p56, p57, p58, p59, p60, p61) -- name: chestTrapSpot
		local v62 = p58 or p59
		local v63 = 1
		local v64 = 0
		if v62 then
			local v65 = v62.x - p56
			local v66 = v62.z - p57
			local v67 = v65 * v65 + v66 * v66
			local v68 = math.sqrt(v67)
			if v68 > 0.001 then
				v63 = v65 / v68
				v64 = v66 / v68
			end
		end
		local v69 = p61.trapChestStuds
		local v70 = v69[1] + (v69[2] - v69[1]) * math.clamp(p60, 0, 1)
		return p56 + v63 * v70, p57 + v64 * v70
	end,
	["eligible"] = function(p71, p72) -- name: eligible
		if p71.chance <= 0 then
			return false, "none"
		elseif p71.phase == "live" and not p71.final then
			if p71.since < p72.fromS then
				return false, "early"
			elseif p71.looted < p71.lootFirst and p71.since < p72.lootWaiveS then
				return false, "looting"
			elseif p71.badly or not p71.armed then
				local v73 = false
				if p71.badly then
					return v73, "hurt"
				else
					return v73, "unarmed"
				end
			elseif p71.busy then
				return false, "busy"
			elseif p71.episodes >= p72.maxEpisodes then
				return false, "done"
			elseif p71.now < p71.readyAt then
				return false, "again"
			else
				return true, nil
			end
		else
			return false, "phase"
		end
	end,
	["spring"] = function(p74, p75, p76) -- name: spring
		if p74.lethal then
			return false, "spare"
		elseif p74.claimed then
			return false, "claimed"
		elseif p74.crowd >= p76.crowd then
			return false, "crowd"
		else
			local v77 = p74.awayDeg >= p76.awayDeg
			if p74.ranged then
				if p74.studs <= p75 and v77 then
					return true, "bow"
				else
					return false, nil
				end
			elseif p74.studs <= p75 then
				return true, "near"
			elseif p74.studs <= p76.springNear and (p74.passing or v77) then
				local v78 = true
				if p74.passing then
					return v78, "passing"
				else
					return v78, "away"
				end
			else
				return false, nil
			end
		end
	end
}