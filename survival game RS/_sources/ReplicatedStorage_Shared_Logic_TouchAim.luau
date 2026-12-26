local v_u_1 = require("./Spring")
local v_u_54 = {
	["new"] = function() -- name: new
		return {
			["ref"] = nil,
			["heldAt"] = (-1 / 0),
			["strikeAt"] = (-1 / 0),
			["busyAt"] = (-1 / 0),
			["lookedAt"] = (-1 / 0),
			["velocity"] = 0
		}
	end,
	["wrap"] = function(p2) -- name: wrap
		if p2 == p2 then
			local v3 = (p2 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
			if v3 <= -3.141592653589793 then
				return v3 + 6.283185307179586
			else
				return v3
			end
		else
			return 0
		end
	end,
	["strike"] = function(p4, p5, p6) -- name: strike
		if p5 - p4.busyAt > p6.memoryS then
			p4.ref = nil
		end
		p4.strikeAt = p5
		p4.busyAt = p5
	end,
	["looked"] = function(p7, p8) -- name: looked
		p7.lookedAt = p8
		p7.velocity = 0
	end,
	["release"] = function(p9) -- name: release
		p9.velocity = 0
	end,
	["steering"] = function(p10, p11, p12, p13) -- name: steering
		if p12 then
			p10.busyAt = p11
			if p10.strikeAt <= p10.lookedAt then
				return false
			else
				return p11 - p10.lookedAt >= p13.dragHoldS
			end
		else
			return false
		end
	end,
	["hold"] = function(p14, p15, p16) -- name: hold
		if p15 ~= p14.ref then
			p14.ref = p15
			p14.heldAt = p16
		end
	end,
	["held"] = function(p17, p18, p19) -- name: held
		if p17.ref == nil or p18 - p17.busyAt > p19.memoryS then
			return nil
		else
			return p17.ref
		end
	end,
	["crosshairYaw"] = function(p20, p21, p22, p23) -- name: crosshairYaw
		-- upvalues: (copy) v_u_54
		local v24 = p21.x - p20.x
		local v25 = p21.z - p20.z
		local v26 = v24 * v24 + v25 * v25
		local v27 = math.sqrt(v26)
		if v27 < 0.0001 or v27 ~= v27 then
			return nil
		end
		local v28 = -v24
		local v29 = -v25
		local v30 = math.atan2(v28, v29)
		if p22 <= 0 then
			return v30
		end
		local v31 = math.clamp(p23 or 90, 0, 90)
		local v32 = math.rad(v31)
		local v33 = v_u_54.wrap
		local v34 = p22 / v27
		local v35 = math.min(v34, 1)
		local v36 = math.asin(v35)
		return v33(v30 + math.min(v36, v32))
	end,
	["ease"] = function(p37, p38, p39, p40, p41) -- name: ease
		-- upvalues: (copy) v_u_54, (copy) v_u_1
		if p40 <= 0 or p40 ~= p40 then
			return p37, p38
		end
		local v42 = p37 + v_u_54.wrap(p39 - p37)
		local v43 = v_u_1.solve
		local v44 = p41.turnHz
		local v45 = v_u_1.MAX_DT
		local v46, v47 = v43(p37, p38, v42, v44, 1, (math.min(p40, v45)))
		local v48 = p41.maxRate
		local v49 = math.rad(v48)
		if v49 < math.abs(v47) then
			v47 = math.sign(v47) * v49
		end
		local v50 = v46 - p37
		local v51 = -v49 * p40
		local v52 = v49 * p40
		local v53 = math.clamp(v50, v51, v52)
		return v_u_54.wrap(p37 + v53), v47
	end
}
return v_u_54