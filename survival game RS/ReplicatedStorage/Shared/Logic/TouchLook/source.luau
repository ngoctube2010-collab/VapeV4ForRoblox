return {
	["new"] = function(p1, p2, p3) -- name: new
		return {
			["state"] = "new",
			["x"] = nil,
			["y"] = nil,
			["at"] = nil,
			["meanX"] = nil,
			["meanY"] = nil,
			["anchorX"] = nil,
			["anchorY"] = nil,
			["anchorAt"] = nil,
			["restX"] = nil,
			["restY"] = nil,
			["x"] = p1,
			["y"] = p2,
			["at"] = p3,
			["meanX"] = p1,
			["meanY"] = p2,
			["anchorX"] = p1,
			["anchorY"] = p2,
			["anchorAt"] = p3,
			["restX"] = p1,
			["restY"] = p2
		}
	end,
	["step"] = function(p4, p5, p6, p7, p8) -- name: step
		local v9 = p5 - p4.x
		local v10 = p6 - p4.y
		local v11 = p7 - p4.at
		p4.x = p5
		p4.y = p6
		p4.at = p7
		if p4.state == "new" then
			local v12 = p5 - p4.anchorX
			local v13 = p6 - p4.anchorY
			local v14 = v12 * v12 + v13 * v13
			local v15 = math.sqrt(v14)
			if v15 < p8.slopPx then
				return 0, 0
			end
			local v16 = v15 <= 0 and 0 or (v15 - p8.slopPx) / v15
			p4.state = "awake"
			p4.meanX = p5
			p4.meanY = p6
			local v17 = p4.meanX
			local v18 = p4.meanY
			p4.anchorX = v17
			p4.anchorY = v18
			p4.anchorAt = p7
			return v12 * v16, v13 * v16
		end
		local v19 = -v11 / p8.smoothS
		local v20 = math.exp(v19)
		local v21 = (p4.meanX - p5) * v20
		local v22 = (p4.meanY - p6) * v20
		local v23 = v21 * v21 + v22 * v22
		local v24 = math.sqrt(v23)
		local v25 = p8.lagPx >= v24 and 1 or p8.lagPx / v24
		local v26 = p5 + v21 * v25
		local v27 = p6 + v22 * v25
		p4.meanX = v26
		p4.meanY = v27
		local v28 = p4.meanX - p4.anchorX
		local v29 = p4.meanY - p4.anchorY
		local v30 = v28 * v28 + v29 * v29
		local v31 = math.sqrt(v30)
		if p4.state ~= "resting" then
			if p8.restPx > v31 then
				if p7 - p4.anchorAt >= p8.restS then
					p4.state = "resting"
					p4.restX = p5
					p4.restY = p6
					local v32 = p4.meanX
					local v33 = p4.meanY
					p4.anchorX = v32
					p4.anchorY = v33
					p4.anchorAt = p7
				end
				return v9, v10
			end
			local v34 = p4.meanX
			local v35 = p4.meanY
			p4.anchorX = v34
			p4.anchorY = v35
			p4.anchorAt = p7
			return v9, v10
		end
		if v31 < p8.restPx then
			local v36
			if v31 > 0 then
				local v37 = p8.creepPx * v11 / v31
				v36 = math.min(1, v37)
			else
				v36 = 0
			end
			p4.anchorX = p4.anchorX + v28 * v36
			p4.anchorY = p4.anchorY + v29 * v36
			p4.restX = p4.restX + v28 * v36
			p4.restY = p4.restY + v29 * v36
			return 0, 0
		end
		local v38 = p5 - p4.restX
		local v39 = p6 - p4.restY
		p4.state = "awake"
		local v40 = p4.meanX
		local v41 = p4.meanY
		p4.anchorX = v40
		p4.anchorY = v41
		p4.anchorAt = p7
		return v38, v39
	end
}