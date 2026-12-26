local v_u_5 = {
	["whole"] = function(p1) -- name: whole
		if p1 ~= p1 then
			return 0
		end
		local v2 = math.ceil(p1)
		return math.max(0, v2)
	end,
	["format"] = function(p3) -- name: format
		-- upvalues: (copy) v_u_5
		local v4 = v_u_5.whole(p3)
		return string.format("%d:%02d", v4 // 60, v4 % 60)
	end
}
return v_u_5