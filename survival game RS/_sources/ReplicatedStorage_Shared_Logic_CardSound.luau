local v1 = {}
local v_u_2 = require("../Config/Cards").ui.chest.sounds
function v1.burst(p3, p4, p5) -- name: burst
	-- upvalues: (copy) v_u_2
	local v6 = p5 or v_u_2
	if p4 == "crate" and v6.bursts.crate then
		return v6.bursts.crate
	end
	local v7
	if p3 then
		v7 = v6.bursts[p3]
	else
		v7 = nil
	end
	return v7 or v6.burst
end
function v1.levelUp(p8, p9) -- name: levelUp
	-- upvalues: (copy) v_u_2
	local v10 = p9 or v_u_2
	if p8 then
		return v10.levelUpBig
	else
		return v10.levelUp
	end
end
function v1.buildUp(p11, p12) -- name: buildUp
	-- upvalues: (copy) v_u_2
	local v13 = p12 or v_u_2
	if p11 == p11 and v13.buildS - 1e-6 <= p11 then
		return v13.build
	else
		return nil
	end
end
function v1.tickPitch(p14, p15, p16) -- name: tickPitch
	-- upvalues: (copy) v_u_2
	local v17 = p16 or v_u_2.count
	local v18
	if p15 then
		v18 = v17.stepsBig
	else
		v18 = v17.steps
	end
	local v19 = v18 * ((p14 == nil or p14 ~= p14) and 0 or math.clamp(p14, 0, 1)) + 0.5
	return 2 ^ (math.floor(v19) / 12)
end
function v1.countEnd(p20, p21) -- name: countEnd
	-- upvalues: (copy) v_u_2
	local v22 = p21 or v_u_2.count
	if v22.bigAt <= p20 then
		return v22.bigName
	else
		return v22.endName
	end
end
function v1.knockPitch(p23, p24) -- name: knockPitch
	-- upvalues: (copy) v_u_2
	local v25 = p24 or v_u_2
	local v26
	if p23 == p23 then
		local v27 = math.floor(p23) - 1
		v26 = math.clamp(v27, 0, 12)
	else
		v26 = 0
	end
	local v28 = v25.knockStep ^ v26
	return math.min(v28, 2)
end
function v1.countS(p29, p30) -- name: countS
	-- upvalues: (copy) v_u_2
	local v31 = p30 or v_u_2.count
	if p29 <= 1 then
		return 0
	end
	local v32 = v31.base + v31.perDecade * math.log10(p29)
	local v33 = v31.minS
	local v34 = v31.maxS
	return math.clamp(v32, v33, v34)
end
function v1.ticks(p35, p36, p37, p38) -- name: ticks
	-- upvalues: (copy) v_u_2
	local v39 = p38 or v_u_2.count
	local v40 = {}
	if p35 <= 1 or p36 <= 0 then
		return v40
	end
	local v41
	if p37 then
		v41 = v39.hzLight
	else
		v41 = v39.hz
	end
	local v42 = math.floor(p35)
	local v43 = v41 * p36 + 0.5
	local v44 = math.floor(v43)
	local v45 = math.min(v42, v44)
	if v45 < 1 then
		return v40
	end
	local v46
	if v39.bigAt <= p35 then
		v46 = v39.stepsBig
	else
		v46 = v39.steps
	end
	for v47 = 1, v45 do
		local v48 = v45 <= 1 and 1 or (v47 - 1) / (v45 - 1)
		local v49 = {
			["at"] = p36 * (v47 - 1) / v45
		}
		local v50 = v46 * v48 + 0.5
		v49.pitch = 2 ^ (math.floor(v50) / 12)
		local v51 = p35 * v47 / v45
		v49.value = math.ceil(v51)
		table.insert(v40, v49)
	end
	return v40
end
return v1