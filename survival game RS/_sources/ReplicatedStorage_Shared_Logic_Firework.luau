local v_u_1 = require("../Config/Look/Firework")
local v_u_52 = {
	["read"] = function(p2, p3) -- name: read
		if type(p2) ~= "table" then
			return nil
		end
		if p3(p2.p) then
			local v4 = p2.t
			local v5
			if type(v4) == "number" and (v4 == v4 and v4 ~= (1 / 0)) then
				v5 = v4 ~= (-1 / 0)
			else
				v5 = false
			end
			if v5 then
				local v6 = p2.u
				if v6 ~= nil then
					local v7
					if type(v6) == "number" and (v6 == v6 and v6 ~= (1 / 0)) then
						v7 = v6 ~= (-1 / 0)
					else
						v7 = false
					end
					if not v7 then
						return nil
					end
				end
				return {
					["p"] = p2.p,
					["t"] = p2.t,
					["u"] = v6
				}
			end
		end
		return nil
	end,
	["stage"] = function(p8, p9, p10) -- name: stage
		-- upvalues: (copy) v_u_1
		local v11 = p10 or v_u_1
		local v12 = p9 - p8
		if v12 == v12 then
			if v12 < v11.delayS then
				return "wait", v11.delayS - v12
			else
				local v13 = v12 - v11.delayS
				if v13 < v11.riseS then
					return "rise", v13
				else
					local v14 = v13 - v11.riseS
					if v11.lateS < v14 then
						return "late", v14
					else
						return "burst", v14
					end
				end
			end
		else
			return "late", 0
		end
	end,
	["height"] = function(p15, p16) -- name: height
		-- upvalues: (copy) v_u_1
		local v17 = p16 or v_u_1
		if p15 ~= p15 or p15 <= 0 then
			return 0
		end
		if v17.riseS <= p15 then
			return v17.height
		end
		local v18 = 1 - p15 / v17.riseS
		return v17.height * (1 - v18 ^ (v17.ease or 2))
	end,
	["speed"] = function(p19, p20) -- name: speed
		-- upvalues: (copy) v_u_1
		local v21 = p20 or v_u_1
		if p19 ~= p19 or (p19 < 0 or v21.riseS <= p19) then
			return 0
		end
		local v22 = v21.ease or 2
		local v23 = 1 - p19 / v21.riseS
		return v21.height * v22 * v23 ^ (v22 - 1) / v21.riseS
	end,
	["lean"] = function(p24, p25) -- name: lean
		-- upvalues: (copy) v_u_1, (copy) v_u_52
		local v26 = p25 or v_u_1
		return v_u_52.height(p24, v26) * v26.lean
	end,
	["tier"] = function(p27, p28) -- name: tier
		-- upvalues: (copy) v_u_1
		local v29 = (p28 or v_u_1).tiers
		return v29[p27] or v29.Low
	end,
	["glow"] = function(p30, p31) -- name: glow
		-- upvalues: (copy) v_u_1
		local v32 = (p31 or v_u_1).core.glow
		local v33
		if type(p30) == "number" and (p30 == p30 and p30 ~= (1 / 0)) then
			v33 = p30 ~= (-1 / 0)
		else
			v33 = false
		end
		if not v33 then
			return 0
		end
		local v34 = p30 % 24 - 12
		local v35 = math.abs(v34)
		local v36 = v32.fullHours - v32.fromHours
		local v37 = math.max(v36, 1e-6)
		local v38 = (v35 - v32.fromHours) / v37
		return math.clamp(v38, 0, 1) * v32.emission
	end,
	["sameArena"] = function(p39, p40, p41, p42, p43) -- name: sameArena
		local v44 = p43.size / 2
		local v45 = p39 - p43.x
		local v46
		if math.abs(v45) <= v44 then
			local v47 = p40 - p43.z
			v46 = math.abs(v47) <= v44
		else
			v46 = false
		end
		local v48 = p43.size / 2
		local v49 = p41 - p43.x
		local v50
		if math.abs(v49) <= v48 then
			local v51 = p42 - p43.z
			v50 = math.abs(v51) <= v48
		else
			v50 = false
		end
		return v46 == v50
	end
}
return v_u_52