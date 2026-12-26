require("./Rng")
local v_u_52 = {
	["new"] = function() -- name: new
		return {
			["played"] = {}
		}
	end,
	["wait"] = function(p1, p2) -- name: wait
		local v3 = p2.min
		local v4 = p2.max
		local v5 = math.min(v3, v4)
		local v6 = p2.min
		local v7 = p2.max
		return v5 + (math.max(v6, v7) - v5) * p1:next()
	end,
	["first"] = function(p8, p9) -- name: first
		-- upvalues: (copy) v_u_52
		return v_u_52.wait(p8, p9.firstS)
	end,
	["gap"] = function(p10, p11) -- name: gap
		-- upvalues: (copy) v_u_52
		return v_u_52.wait(p10, p11.gapS)
	end,
	["on"] = function(p12, p13) -- name: on
		-- upvalues: (copy) v_u_52
		return v_u_52.wait(p12, p13.onS)
	end,
	["pick"] = function(p14, p15, p16, p17) -- name: pick
		if p16 <= 1 then
			if p16 == 1 then
				local v18 = p14.played
				table.insert(v18, 1)
			end
			return 1
		end
		local v19 = math.floor(p17)
		local v20 = p16 - 1
		local v21 = math.clamp(v19, 1, v20)
		local v22 = #p14.played
		local v23 = #p14.played - v21 + 1
		local v24 = {}
		for v25 = v22, math.max(1, v23), -1 do
			v24[p14.played[v25]] = true
		end
		local v26 = {}
		for v27 = 1, p16 do
			if v24[v27] then
				continue
			end
			table.insert(v26, v27)
		end
		local v28 = p15:next() * #v26
		local v29 = math.floor(v28) + 1
		local v30 = #v26
		local v31 = v26[math.clamp(v29, 1, v30)]
		local v32 = p14.played
		table.insert(v32, v31)
		while p16 < #p14.played do
			table.remove(p14.played, 1)
		end
		return v31
	end,
	["ends"] = function(p33, p34, p35) -- name: ends
		local v36 = p34.lengthS
		local v37 = math.max(v36, 0)
		local v38 = v37 - p33.fadeOutS
		local v39 = p33.fadeInS
		local v40 = math.min(v39, v37)
		return p35 + math.max(v38, v40), p35 + v37
	end,
	["plan"] = function(p41, p42, p43, p44) -- name: plan
		-- upvalues: (copy) v_u_52
		local v45 = {}
		local v46 = #p41.tracks
		if v46 == 0 then
			return v45
		end
		local v47 = v_u_52.new()
		local v48 = p43 + v_u_52.first(p42, p41)
		while v48 < p44 do
			local v49 = v_u_52.pick(v47, p42, v46, p41.avoid)
			local v50, v51 = v_u_52.ends(p41, p41.tracks[v49], v48)
			table.insert(v45, {
				["track"] = v49,
				["at"] = v48,
				["fadeAt"] = v50,
				["ends"] = v51
			})
			v48 = v51 + v_u_52.gap(p42, p41)
		end
		return v45
	end
}
return v_u_52