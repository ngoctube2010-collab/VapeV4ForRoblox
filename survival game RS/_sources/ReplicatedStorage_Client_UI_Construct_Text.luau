local v_u_34 = {
	["length"] = function(p1) -- name: length
		return utf8.len(p1) or #p1
	end,
	["slice"] = function(p2, p3) -- name: slice
		-- upvalues: (copy) v_u_34
		if p3 <= 0 then
			return ""
		end
		if v_u_34.length(p2) <= p3 then
			return p2
		end
		local v4 = utf8.offset(p2, p3 + 1)
		if v4 == nil then
			return p2
		end
		local v5 = v4 - 1
		return string.sub(p2, 1, v5)
	end,
	["revealed"] = function(p6, p7, p8) -- name: revealed
		-- upvalues: (copy) v_u_34
		local v9 = v_u_34.length(p6)
		if p8 <= 0 then
			return v9
		end
		local v10 = p7 * p8
		local v11 = math.floor(v10)
		return math.clamp(v11, 0, v9)
	end,
	["typeDuration"] = function(p12, p13) -- name: typeDuration
		-- upvalues: (copy) v_u_34
		return p13 <= 0 and 0 or v_u_34.length(p12) / p13
	end,
	["cursorOn"] = function(p14, p15) -- name: cursorOn
		if p15 <= 0 then
			return true
		end
		local v16 = p14 / p15
		return math.floor(v16) % 2 == 0
	end,
	["clock"] = function(p17) -- name: clock
		local v18 = math.ceil(p17)
		local v19 = math.max(0, v18)
		local v20 = v19 // 3600
		local v21 = v19 % 3600 // 60
		local v22 = v19 % 60
		if v20 > 0 then
			return string.format("%d:%02d:%02d", v20, v21, v22)
		else
			return string.format("%02d:%02d", v21, v22)
		end
	end,
	["matchClock"] = function(p23) -- name: matchClock
		local v24 = math.ceil(p23)
		local v25 = math.max(0, v24)
		return string.format("%d:%02d", v25 // 60, v25 % 60)
	end,
	["label"] = function(p26, p27) -- name: label
		local v28 = string.gsub(string.upper(p26), "[^%w%s%p]", "")
		local v29 = string.gsub(v28, "%s+", " ")
		local v30 = string.gsub(v29, "^%s+", "")
		local v31 = string.gsub(v30, "%s+$", "")
		return string.sub(v31, 1, p27)
	end,
	["continueKey"] = function(p32, p33) -- name: continueKey
		return p32 == "KeyboardMouse" and "[ENTER]" or (p32 ~= "Gamepad" and "" or ("[%*]"):format((not p33 or p33 == "") and "A" or string.upper(p33)))
	end
}
return v_u_34