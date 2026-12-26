local v_u_85 = {
	["solve"] = function(p1, p2, p3, p4, p5, p6) -- name: solve
		if p6 <= 0 or p4 <= 0 then
			return p1, p2
		else
			local v7 = 6.283185307179586 * p4
			local v8 = p1 - p3
			local v9 = p5 - 1
			if math.abs(v9) < 0.0001 then
				local v10 = -v7 * p6
				local v11 = math.exp(v10)
				local v12 = p2 + v7 * v8
				return p3 + (v8 + v12 * p6) * v11, (p2 - v7 * v12 * p6) * v11
			elseif p5 < 1 then
				local v13 = math.max(p5, 0)
				local v14 = v13 * v7
				local v15 = 1 - v13 * v13
				local v16 = v7 * math.sqrt(v15)
				local v17 = -v14 * p6
				local v18 = math.exp(v17)
				local v19 = v16 * p6
				local v20 = math.cos(v19)
				local v21 = v16 * p6
				local v22 = math.sin(v21)
				return p3 + v18 * (v8 * v20 + (p2 + v14 * v8) / v16 * v22), v18 * (p2 * v20 - (v14 * p2 + v7 * v7 * v8) / v16 * v22)
			else
				local v23 = p5 * p5 - 1
				local v24 = math.sqrt(v23)
				local v25 = -v7 * (p5 - v24)
				local v26 = -v7 * (p5 + v24)
				local v27 = (p2 - v26 * v8) / (v25 - v26)
				local v28 = v8 - v27
				local v29 = v25 * p6
				local v30 = math.exp(v29)
				local v31 = v26 * p6
				local v32 = math.exp(v31)
				return p3 + v27 * v30 + v28 * v32, v25 * v27 * v30 + v26 * v28 * v32
			end
		end
	end,
	["phase"] = function(p33) -- name: phase
		return p33 * 0.6180339887498949 % 1 * 6.283185307179586
	end,
	["new"] = function(p34) -- name: new
		return {
			["phase"] = nil,
			["yaw"] = 0,
			["yawV"] = 0,
			["pitch"] = 0,
			["pitchV"] = 0,
			["tracking"] = false,
			["lostAt"] = (-1 / 0),
			["phase"] = p34
		}
	end,
	["frame"] = function(p35, p36, p37, p38) -- name: frame
		return p37 * p35 + p38 * p36, p37 * -p36 + p38 * p35
	end,
	["yawTo"] = function(p39, p40) -- name: yawTo
		local v41 = -p40
		return math.atan2(v41, p39)
	end,
	["idleYaw"] = function(p42, p43, p44) -- name: idleYaw
		local v45 = p42.sweepDeg
		local v46 = math.rad(v45)
		local v47 = 6.283185307179586 * p43 / p42.sweepPeriodS + p44
		return v46 * math.sin(v47)
	end,
	["sees"] = function(p48, p49, p50, p51) -- name: sees
		-- upvalues: (copy) v_u_85
		if p50 <= 0 then
			return false
		end
		local v52 = p48.rangeStuds * (not p49 and 1 or p48.loseRangeMult)
		if p50 * p50 + p51 * p51 > v52 * v52 then
			return false
		end
		local v53 = p48.coneDeg / 2 + (not p49 and 0 or p48.loseConeDeg)
		local v54 = math.rad(v53)
		local v55 = v_u_85.yawTo(p50, p51)
		return math.abs(v55) <= v54
	end,
	["step"] = function(p56, p57, p58, p59) -- name: step
		-- upvalues: (copy) v_u_85
		local v60 = p58.now
		local v61 = p58.hasTarget and not p58.blackout
		if v61 then
			v61 = v_u_85.sees(p57, p56.tracking, p58.forward, p58.side)
		end
		local v62 = false
		if v61 and not p56.tracking then
			v62 = v60 - p56.lostAt >= p57.reacquireS
		elseif p56.tracking and not v61 then
			p56.lostAt = v60
		end
		p56.tracking = v61
		local v63 = p57.springDamping
		local v64, v65
		if p58.blackout then
			v64 = p56.yaw
			local v66 = p57.droopPitchDeg
			v65 = math.rad(v66)
			v63 = p57.droopDamping
		elseif v61 then
			v64 = v_u_85.yawTo(p58.forward, p58.side)
			local v67 = p58.forward * p58.forward + p58.side * p58.side
			local v68 = math.sqrt(v67)
			local v69 = p58.dy
			local v70 = math.atan2(v69, v68)
			local v71 = p57.pitchMinDeg
			local v72 = math.rad(v71)
			local v73 = p57.pitchMaxDeg
			local v74 = math.rad(v73)
			v65 = math.clamp(v70, v72, v74)
		else
			v64 = v_u_85.idleYaw(p57, v60, p56.phase)
			local v75 = p57.idlePitchDeg
			v65 = math.rad(v75)
		end
		local v76 = math.min(p59, 0.1)
		if v76 <= 0 then
			return v62
		end
		local v77, v78 = v_u_85.solve(p56.yaw, p56.yawV, v64, p57.springHz, v63, v76)
		local v79 = p57.maxYawRateDeg
		local v80 = math.rad(v79) * v76
		local v81 = v77 - p56.yaw
		if v80 < math.abs(v81) then
			local v82 = p56.yaw
			if v81 <= 0 then
				v80 = -v80
			end
			v77 = v82 + v80
			v78 = (v77 - p56.yaw) / v76
		end
		p56.yaw = v77
		p56.yawV = v78
		local v83, v84 = v_u_85.solve(p56.pitch, p56.pitchV, v65, p57.springHz, v63, v76)
		p56.pitch = v83
		p56.pitchV = v84
		return v62
	end
}
return v_u_85