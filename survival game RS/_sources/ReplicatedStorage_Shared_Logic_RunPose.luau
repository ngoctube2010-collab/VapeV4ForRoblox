local v_u_1 = require("../Config/LobbyBodies")
local v_u_2 = {}
local function v_u_5(p3, p4) -- name: apply
	return {
		["x"] = p3.x.x * p4.x + p3.y.x * p4.y + p3.z.x * p4.z,
		["y"] = p3.x.y * p4.x + p3.y.y * p4.y + p3.z.y * p4.z,
		["z"] = p3.x.z * p4.x + p3.y.z * p4.y + p3.z.z * p4.z
	}
end
local function v_u_8(p6, p7) -- name: mul
	-- upvalues: (copy) v_u_5
	return {
		["x"] = v_u_5(p6, p7.x),
		["y"] = v_u_5(p6, p7.y),
		["z"] = v_u_5(p6, p7.z)
	}
end
local function v_u_13(p9) -- name: rotX
	local v10 = math.cos(p9)
	local v11 = math.sin(p9)
	local v12 = {
		["x"] = {
			["x"] = 1,
			["y"] = 0,
			["z"] = 0
		},
		["y"] = {
			["x"] = 0,
			["y"] = nil,
			["z"] = nil,
			["y"] = v10,
			["z"] = v11
		},
		["z"] = {
			["x"] = 0,
			["y"] = nil,
			["z"] = nil,
			["y"] = -v11,
			["z"] = v10
		}
	}
	return v12
end
local function v_u_18(p14) -- name: rotY
	local v15 = math.cos(p14)
	local v16 = math.sin(p14)
	local v17 = {
		["x"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v15,
			["z"] = -v16
		},
		["y"] = {
			["x"] = 0,
			["y"] = 1,
			["z"] = 0
		},
		["z"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v16,
			["z"] = v15
		}
	}
	return v17
end
function v_u_2.hz(p19, p20) -- name: hz
	-- upvalues: (copy) v_u_1
	local v21 = p20 or v_u_1.run
	local v22 = p19 / v21.studsPerCycle
	local v23 = v21.minHz
	local v24 = v21.maxHz
	return math.clamp(v22, v23, v24)
end
function v_u_2.advance(p25, p26, p27, p28) -- name: advance
	-- upvalues: (copy) v_u_2
	return (p25 + p26 * v_u_2.hz(p27, p28)) % 1
end
function v_u_2.armPitch(p29, p30) -- name: armPitch
	-- upvalues: (copy) v_u_1
	local v31 = p30 or v_u_1.run
	local v32 = v31.arms.forward
	local v33 = v31.arms.back
	return (v32 + v33) / 2 * p29 + (v32 - v33) / 2 * p29 * p29
end
function v_u_2.at(p34, p35) -- name: at
	-- upvalues: (copy) v_u_1, (copy) v_u_18, (copy) v_u_8, (copy) v_u_13, (copy) v_u_5, (copy) v_u_2
	local v_u_36 = p35 or v_u_1.run
	local v37 = 6.283185307179586 * p34
	local v_u_38 = math.sin(v37)
	local v39 = v_u_36.legs.bias + v_u_36.legs.swing * v_u_38
	local v40 = math.rad(v39)
	local v41 = v_u_36.legs.bias - v_u_36.legs.swing * v_u_38
	local v42 = math.rad(v41)
	local v43 = math.abs(v40)
	local v44 = math.abs(v42)
	local v45 = math.min(v43, v44)
	local v46 = (1 - math.cos(v45)) * 2
	local v47 = v_u_36.dip * v46
	local v_u_48 = {
		["x"] = 0,
		["y"] = nil,
		["z"] = 0,
		["y"] = -1 - v47
	}
	local v49 = v_u_18
	local v50 = -v_u_36.twist * v_u_38
	local v_u_51 = v49((math.rad(v50)))
	local v52 = v_u_8
	local v53 = v_u_13
	local v54 = -v_u_36.lean
	local v_u_55 = v52(v_u_51, (v53((math.rad(v54)))))
	local v56 = v_u_5(v_u_55, {
		["x"] = 0,
		["y"] = 1,
		["z"] = 0
	})
	local v57 = {
		["at"] = {
			["x"] = v_u_48.x + v56.x,
			["y"] = v_u_48.y + v56.y,
			["z"] = v_u_48.z + v56.z
		},
		["right"] = v_u_55.x,
		["up"] = v_u_55.y
	}
	local v58 = v_u_5(v_u_55, {
		["x"] = 0,
		["y"] = 2,
		["z"] = 0
	})
	local v59 = {
		["x"] = v_u_48.x + v58.x,
		["y"] = v_u_48.y + v58.y,
		["z"] = v_u_48.z + v58.z
	}
	local v60 = v_u_13
	local v61 = -v_u_36.head
	local v62 = v60((math.rad(v61)))
	local v63 = v_u_5(v62, {
		["x"] = 0,
		["y"] = 0.5,
		["z"] = 0
	})
	local v64 = {
		["at"] = {
			["x"] = v59.x + v63.x,
			["y"] = v59.y + v63.y,
			["z"] = v59.z + v63.z
		},
		["right"] = v62.x,
		["up"] = v62.y
	}
	local function v75(p65) -- name: arm
		-- upvalues: (ref) v_u_8, (copy) v_u_51, (ref) v_u_13, (ref) v_u_2, (copy) v_u_38, (copy) v_u_36, (copy) v_u_48, (ref) v_u_5, (copy) v_u_55
		local v66 = v_u_8
		local v67 = v_u_51
		local v68 = v_u_13
		local v69 = v_u_2.armPitch(-p65 * v_u_38, v_u_36)
		local v70 = v66(v67, (v68((math.rad(v69)))))
		local v71 = v_u_48
		local v72 = v_u_5(v_u_55, {
			["x"] = nil,
			["y"] = 1.5,
			["z"] = 0,
			["x"] = p65
		})
		local v73 = {
			["x"] = v71.x + v72.x,
			["y"] = v71.y + v72.y,
			["z"] = v71.z + v72.z
		}
		local v74 = v_u_5(v70, {
			["x"] = nil,
			["y"] = -0.5,
			["z"] = 0,
			["x"] = p65 * 0.5
		})
		return {
			["at"] = {
				["x"] = v73.x + v74.x,
				["y"] = v73.y + v74.y,
				["z"] = v73.z + v74.z
			},
			["right"] = v70.x,
			["up"] = v70.y
		}
	end
	local function v83(p76, p77) -- name: leg
		-- upvalues: (ref) v_u_13, (copy) v_u_48, (ref) v_u_5, (copy) v_u_55
		local v78 = v_u_13(p77)
		local v79 = v_u_48
		local v80 = v_u_5(v_u_55, {
			["x"] = nil,
			["y"] = 0,
			["z"] = 0,
			["x"] = p76
		})
		local v81 = {
			["x"] = v79.x + v80.x,
			["y"] = v79.y + v80.y,
			["z"] = v79.z + v80.z
		}
		local v82 = v_u_5(v78, {
			["x"] = nil,
			["y"] = -1,
			["z"] = 0,
			["x"] = -p76 * 0.5
		})
		return {
			["at"] = {
				["x"] = v81.x + v82.x,
				["y"] = v81.y + v82.y,
				["z"] = v81.z + v82.z
			},
			["right"] = v78.x,
			["up"] = v78.y
		}
	end
	return {
		["torso"] = v57,
		["head"] = v64,
		["rightArm"] = v75(1),
		["leftArm"] = v75(-1),
		["rightLeg"] = v83(1, v40),
		["leftLeg"] = v83(-1, v42),
		["drop"] = v47
	}
end
function v_u_2.running(p84, p85, p86) -- name: running
	-- upvalues: (copy) v_u_1
	local v87 = p86 or v_u_1.run
	if not p84.alive or (p84.seated or (p84.sliding or (p84.swimming or (p84.climbing or p84.posed)))) then
		return false
	end
	if p84.grounded then
		local v88 = p84.vy
		if math.abs(v88) <= v87.maxRise then
			if p84.forward < v87.forward then
				return false
			end
			local v89 = p84.speed
			local v90
			if p85 then
				v90 = v87.offSpeed
			else
				v90 = v87.onSpeed
			end
			return v90 <= v89
		end
	end
	return false
end
function v_u_2.blend(p91, p92, p93, p94) -- name: blend
	-- upvalues: (copy) v_u_1
	local v95 = (p94 or v_u_1.run).blendS
	local v96 = p93 / math.max(v95, 0.001)
	if not p92 then
		v96 = -v96
	end
	local v97 = p91 + v96
	return math.clamp(v97, 0, 1)
end
function v_u_2.ease(p98) -- name: ease
	local v99 = math.clamp(p98, 0, 1)
	return v99 * v99 * (3 - v99 * 2)
end
function v_u_2.lod(p100, p101, p102, p103) -- name: lod
	-- upvalues: (copy) v_u_1
	local v104 = p103 or v_u_1.run
	return v104.nearStuds < p100 and "off" or ((p100 <= v104.lodStuds or (p101 + p102) % v104.lodFrames == 0) and "full" or "hold")
end
return v_u_2