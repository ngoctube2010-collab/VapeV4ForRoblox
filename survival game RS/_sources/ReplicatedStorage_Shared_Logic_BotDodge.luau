return {
	["config"] = require("../Config/Bots").dodge,
	["roll"] = function(p1, p2, p3, p4) -- name: roll
		if p4.share <= p1 then
			return 0, 0
		end
		local v5 = p4.react
		local v6 = v5[1] + (v5[2] - v5[1]) * math.clamp(p2, 0, 1)
		local v7 = p4.reactS
		return v6, v7[1] + (v7[2] - v7[1]) * math.clamp(p3, 0, 1)
	end,
	["flying"] = function(p8, p9, p10, p11) -- name: flying
		if p11.flyStuds < p10 then
			return false
		end
		local v12 = p8.x * p8.x + p8.z * p8.z
		local v13 = math.sqrt(v12)
		local v14 = p9.x * p9.x + p9.z * p9.z
		local v15 = math.sqrt(v14)
		if v13 < 1e-6 then
			return false
		end
		if v15 < 1e-6 then
			return true
		end
		local v16 = (p8.x * p9.x + p8.z * p9.z) / (v13 * v15)
		local v17 = math.clamp(v16, -1, 1)
		local v18 = math.acos(v17)
		return math.deg(v18) <= p11.flyDeg
	end,
	["delay"] = function(p19, p20, p21, p22) -- name: delay
		local v23 = p19 + (math.clamp(p20, 0, 1) * 2 - 1) * p22.jitterS
		local v24 = p21 ~= p21 and 1 or p21
		local v25 = v23 / math.clamp(v24, 0.8, 1.25)
		local v26 = p22.reactS[1]
		local v27 = p22.reactS[2] + p22.jitterS
		return math.clamp(v25, v26, v27)
	end,
	["leg"] = function(p28, p29) -- name: leg
		local v30 = p29.legS
		return v30[1] + (v30[2] - v30[1]) * math.clamp(p28, 0, 1)
	end,
	["closes"] = function(p31, p32) -- name: closes
		local v33 = p31.melee and not p31.launcher
		if v33 then
			if p31.share >= p32.closeAbove then
				v33 = p31.shy < p32.closeShy
			else
				v33 = false
			end
		end
		return v33
	end
}