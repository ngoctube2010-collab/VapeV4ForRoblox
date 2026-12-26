local v_u_45 = {
	["config"] = require("../Config/Bots").formidable,
	["lerp"] = function(p1, p2, p3) -- name: lerp
		local v4 = p3 ~= p3 and 0 or math.clamp(p3, 0, 1)
		return p1 + (p2 - p1) * v4
	end,
	["of"] = function(p5, p6, p7) -- name: of
		if p5 ~= p5 or (p5 <= 0 or (p6 ~= p6 or p6 <= 0)) then
			return 0
		end
		local v8 = p7.fullKills - p7.fromKills
		local v9
		if v8 <= 0 then
			v9 = p7.fullKills <= p5 and 1 or 0
		else
			v9 = (p5 - p7.fromKills) / v8
		end
		return math.clamp(v9, 0, 1) * math.min(p6, 1)
	end,
	["whiffed"] = function(p10, p11, p12, p13) -- name: whiffed
		local v14 = p12 - p10
		local v15
		if p13.punishAfterS <= v14 and v14 <= p13.punishS then
			v15 = p11 < p10
		else
			v15 = false
		end
		return v15
	end,
	["punish"] = function(p16, p17, p18, p19) -- name: punish
		-- upvalues: (copy) v_u_45
		local v20 = p16 + p19.punish
		local v21 = math.max(p17, p16)
		local v22 = math.min(v20, v21)
		return v_u_45.lerp(p16, v22, p18)
	end,
	["reply"] = function(p23, p24, p25) -- name: reply
		-- upvalues: (copy) v_u_45
		if p24 <= 0 then
			return p23
		end
		local v26 = v_u_45.lerp(1, p25.replyKeep, p24)
		return {
			["fight"] = p23.fight,
			["eat"] = p23.eat * v26,
			["cover"] = p23.cover * v26,
			["flee"] = p23.flee * v26
		}
	end,
	["commits"] = function(p27, p28, p29) -- name: commits
		local v30
		if p28 > 0 then
			local v31 = math.clamp(p28, 0, 1)
			local v32 = p29.commit
			v30 = p27 < v31 * math.clamp(v32, 0, 1)
		else
			v30 = false
		end
		return v30
	end,
	["eat"] = function(p33, p34, p35, p36) -- name: eat
		-- upvalues: (copy) v_u_45
		local v37
		if p33 <= 0 then
			v37 = p35 < 0.5 and 0 or v_u_45.lerp(0, p36.eatBelow, (p35 - 0.5) * 2)
		else
			local v38 = v_u_45.lerp
			local v39 = p36.eatBelow
			v37 = v38(p33, math.max(p33, v39), p35)
		end
		if p34 <= 0 then
			return v37, p36.safeStuds
		end
		local v40 = v_u_45.lerp
		local v41 = p36.safeStuds
		return v37, v40(p34, math.min(p34, v41), p35)
	end,
	["best"] = function(p42, p43) -- name: best
		local v44
		if p42 > 0 then
			v44 = p43.bestFrom <= p42
		else
			v44 = false
		end
		return v44
	end
}
return v_u_45