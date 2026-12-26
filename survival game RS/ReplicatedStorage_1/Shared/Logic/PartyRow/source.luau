local v_u_28 = {
	["faces"] = function(p1, p2) -- name: faces
		return p2 <= 0 and 0 or p2 * p1.face + (p2 - 1) * p1.faceGap
	end,
	["beside"] = function(p3, p4, p5, p6) -- name: beside
		-- upvalues: (copy) v_u_28
		local v7 = v_u_28.faces(p3, p4) + p3.space
		local v8 = {
			["x"] = v7
		}
		local v9 = p5 - v7
		local v10 = math.min(p6, v9)
		v8.w = math.max(0, v10)
		return v8
	end,
	["bar"] = function(p11, p12, p13) -- name: bar
		-- upvalues: (copy) v_u_28
		local v14 = p11.keyW + p11.space
		local v15 = v14 + v_u_28.faces(p11, p12) + p11.space
		local v16 = p11.over - v15
		local v17 = math.min(p13, v16)
		local v18 = math.max(0, v17)
		return {
			["width"] = v15 + v18,
			["height"] = p11.keyH,
			["faces"] = v14,
			["pill"] = v15,
			["pillW"] = v18
		}
	end,
	["endKey"] = function(p19, p20) -- name: endKey
		local v21 = p20.item
		if v21 == nil then
			return {
				["itemW"] = 0,
				["x"] = nil,
				["over"] = false,
				["x"] = p20.from
			}
		end
		local v22 = p20.half - p20.from
		local v23 = math.floor(v22)
		local v24 = v23 - p20.gap - p19.keyW
		local v25 = p20.fixed
		if not v25 then
			if v21.min <= v24 then
				v23 = v24
			end
			local v26 = v21.min
			local v27 = v21.max
			v25 = math.clamp(v23, v26, v27)
		end
		return v25 <= v24 and {
			["itemW"] = nil,
			["x"] = nil,
			["over"] = false,
			["itemW"] = v25,
			["x"] = p20.from + v25 + p20.gap
		} or {
			["itemW"] = nil,
			["x"] = nil,
			["over"] = true,
			["itemW"] = v25,
			["x"] = p20.from + v25 - p19.keyW
		}
	end
}
return v_u_28