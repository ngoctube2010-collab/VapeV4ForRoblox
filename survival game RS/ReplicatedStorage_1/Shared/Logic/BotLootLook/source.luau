local v1 = require("../Config/Bots")
require("../Types/Chest")
local v_u_2 = require("./Reveal")
local v_u_59 = {
	["config"] = v1.lootLook,
	["holdS"] = function(p3, p4) -- name: holdS
		-- upvalues: (copy) v_u_2
		return (not p4 or #p3 == 0) and 0 or v_u_2.totalSeconds(p3, false)
	end,
	["pitch"] = function(p5, p6, p7, p8) -- name: pitch
		-- upvalues: (copy) v_u_59
		local v9 = p8 or v_u_59.config
		local v10 = p5 * p5 + p7 * p7
		local v11 = math.sqrt(v10)
		local v12 = math.max(v11, 0.001)
		local v13 = math.atan2(p6, v12)
		local v14 = math.deg(v13)
		local v15 = v9.pitch[1]
		local v16 = v9.pitch[2]
		return math.clamp(v14, v15, v16)
	end,
	["extent"] = function(p17, p18, p19, p20, p21, p22, p23, p24) -- name: extent
		local v25 = p17 * p19 + p18 * p20
		local v26 = math.abs(v25) * p23
		local v27 = p17 * p21 + p18 * p22
		return (v26 + math.abs(v27) * p24) * 0.5
	end,
	["glance"] = function(p28, p29, p30, p31) -- name: glance
		-- upvalues: (copy) v_u_59
		local v32 = p31 or v_u_59.config
		if p28 <= 1 then
			local v33 = ((p30[1] or 0.5) * 2 - 1) * v32.middle
			local v34 = ((p30[2] or 0.5) * 2 - 1) * v32.middle
			local v35 = v32.firstS
			local v36 = p30[3] or 0.5
			local v37 = v35[1] + (v35[2] - v35[1]) * math.clamp(v36, 0, 1)
			if (p30[4] or 0.5) < 0.5 then
				return v33, v34, v37, -1
			else
				return v33, v34, v37, 1
			end
		else
			if (p30[5] or 0.5) < v32.backToMiddle then
				local v38 = ((p30[1] or 0.5) * 2 - 1) * v32.middle
				local v39 = ((p30[2] or 0.5) * 2 - 1) * v32.middle
				local v40 = v32.dwellS
				local v41 = p30[3] or 0.5
				return v38, v39, v40[1] + (v40[2] - v40[1]) * math.clamp(v41, 0, 1), p29
			end
			if (p30[4] or 0.5) < v32.turnBack then
				p29 = -p29
			end
			local v42 = { v32.minSide, 1 }
			local v43 = p30[1] or 0.5
			local v44 = p29 * (v42[1] + (v42[2] - v42[1]) * math.clamp(v43, 0, 1))
			local v45 = (p30[2] or 0.5) * 2 - 1
			local v46 = v32.dwellS
			local v47 = p30[3] or 0.5
			return v44, v45, v46[1] + (v46[2] - v46[1]) * math.clamp(v47, 0, 1), p29
		end
	end,
	["follow"] = function(p48, p49, p50, p51) -- name: follow
		-- upvalues: (copy) v_u_59
		local v52 = p51 or v_u_59.config
		local v53 = p49 - p48
		if math.abs(v53) <= v52.settleDeg then
			return p49
		else
			local v54 = math.abs(v53) * v52.share
			local v55 = v52.maxDegS * math.max(p50, 0)
			local v56 = math.min(v54, v55)
			if v53 < 0 then
				v56 = -v56
			end
			local v57 = p48 + v56
			local v58 = p49 - v57
			if math.abs(v58) <= v52.settleDeg then
				return p49
			else
				return v57
			end
		end
	end
}
return v_u_59