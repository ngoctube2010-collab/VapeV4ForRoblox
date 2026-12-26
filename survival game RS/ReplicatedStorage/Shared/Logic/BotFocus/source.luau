local v_u_1 = {
	["config"] = require("../Config/Bots").focus
}
local v_u_2 = {
	"watch",
	"keep",
	"stalk",
	"cover",
	"run"
}
function v_u_1.on(p3, p4) -- name: on
	return p4.weights[p3] ~= nil
end
function v_u_1.traits(p5, p6, p7) -- name: traits
	-- upvalues: (copy) v_u_1
	if not v_u_1.on(p5, p7) then
		return nil
	end
	local v8 = {
		["arch"] = p5
	}
	local v9 = p7.trackS
	local v10 = p6[1] or 0.5
	v8.trackS = v9[1] + (v9[2] - v9[1]) * math.clamp(v10, 0, 1)
	v8.memoryS = p7.memoryS
	v8.searchScale = p7.searchScale
	v8.sprint = p7.sprint[p5] or 0.7
	v8.cut = (p6[2] or 1) < (p7.cut.share[p5] or 0)
	local v11 = p7.chase.judgeS
	local v12 = p6[3] or 0.5
	v8.judgeS = v11[1] + (v11[2] - v11[1]) * math.clamp(v12, 0, 1)
	return v8
end
function v_u_1.weights(p13, p14, p15) -- name: weights
	local v16 = p15.weights[p13] or {
		["watch"] = 1,
		["keep"] = 0,
		["stalk"] = 0,
		["cover"] = 0,
		["run"] = 0
	}
	local v17 = {
		["watch"] = v16.watch,
		["keep"] = v16.keep,
		["stalk"] = v16.stalk,
		["cover"] = v16.cover,
		["run"] = v16.run
	}
	if p14.stance == "hide" then
		local v18 = p15.shape.hide
		if v18 then
			v17.watch = v17.watch * v18.watch
			v17.keep = v17.keep * v18.keep
			v17.stalk = v17.stalk * v18.stalk
			v17.cover = v17.cover * v18.cover
			v17.run = v17.run * v18.run
		end
	else
		local v19 = p14.stance == "loot" and p15.shape.loot
		if v19 then
			v17.watch = v17.watch * v19.watch
			v17.keep = v17.keep * v19.keep
			v17.stalk = v17.stalk * v19.stalk
			v17.cover = v17.cover * v19.cover
			v17.run = v17.run * v19.run
		end
	end
	local v20 = p14.blocked and not p14.off and p15.shape.blocked
	if v20 then
		v17.watch = v17.watch * v20.watch
		v17.keep = v17.keep * v20.keep
		v17.stalk = v17.stalk * v20.stalk
		v17.cover = v17.cover * v20.cover
		v17.run = v17.run * v20.run
	end
	local v21 = p14.off and p15.shape.off
	if v21 then
		v17.watch = v17.watch * v21.watch
		v17.keep = v17.keep * v21.keep
		v17.stalk = v17.stalk * v21.stalk
		v17.cover = v17.cover * v21.cover
		v17.run = v17.run * v21.run
	end
	local v22 = p14.rush and p15.shape.rush
	if v22 then
		v17.watch = v17.watch * v22.watch
		v17.keep = v17.keep * v22.keep
		v17.stalk = v17.stalk * v22.stalk
		v17.cover = v17.cover * v22.cover
		v17.run = v17.run * v22.run
	end
	local v23 = p14.weak and p15.shape.weak
	if v23 then
		v17.watch = v17.watch * v23.watch
		v17.keep = v17.keep * v23.keep
		v17.stalk = v17.stalk * v23.stalk
		v17.cover = v17.cover * v23.cover
		v17.run = v17.run * v23.run
	end
	local v24 = not p14.armed and p15.shape.unarmed
	if v24 then
		v17.watch = v17.watch * v24.watch
		v17.keep = v17.keep * v24.keep
		v17.stalk = v17.stalk * v24.stalk
		v17.cover = v17.cover * v24.cover
		v17.run = v17.run * v24.run
	end
	if p14.off or (p14.rush or p14.weak) then
		v17.stalk = 0
	end
	if p14.studs > p15.farStuds then
		v17.keep = 0
		v17.stalk = 0
		v17.cover = 0
		v17.run = 0
	end
	return v17
end
function v_u_1.pick(p25, p26) -- name: pick
	-- upvalues: (copy) v_u_2
	local v27 = 0
	for _, v28 in v_u_2 do
		local v29 = p25[v28]
		v27 = v27 + math.max(v29, 0)
	end
	if v27 <= 0 then
		return "watch"
	end
	local v30 = math.clamp(p26, 0, 1) * v27
	for _, v31 in v_u_2 do
		local v32 = p25[v31]
		local v33 = math.max(v32, 0)
		if v30 < v33 then
			return v31
		end
		v30 = v30 - v33
	end
	for v34 = #v_u_2, 1, -1 do
		local v35 = v_u_2[v34]
		local v36 = p25[v35]
		if math.max(v36, 0) <= 0 then
			continue
		end
		return v35
	end
	return "watch"
end
function v_u_1.kind(p37, p38, p39, p40) -- name: kind
	-- upvalues: (copy) v_u_1
	return v_u_1.pick(v_u_1.weights(p37, p38, p40), p39)
end
function v_u_1.stalled(p41, p42, p43, p44) -- name: stalled
	local v45 = p41[#p41]
	if v45 == nil or v45.studs <= p44.fromStuds then
		return false
	end
	local v46 = nil
	for v47 = #p41, 1, -1 do
		if p43 > p42 - p41[v47].t then
			continue
		end
		v46 = v47
	end
	if v46 == nil then
		return false
	end
	for v48 = v46, #p41 do
		if p41[v48].studs > p44.fromStuds then
			continue
		end
		return false
	end
	local v49 = p41[v46]
	local v50 = (v45.x - v49.x) ^ 2 + (v45.z - v49.z) ^ 2
	local v51 = math.sqrt(v50)
	local v52
	if v49.studs - v45.studs < p44.closeStuds then
		v52 = p44.movedStuds <= v51
	else
		v52 = false
	end
	return v52
end
function v_u_1.verdict(p53, p54, p55, p56, p57, p58) -- name: verdict
	local v59 = p57.verdict[p53] or {
		["shoot"] = 1,
		["leave"] = 1,
		["persist"] = 1
	}
	local v60 = not p55 and 0 or v59.shoot
	local v61
	if p58 then
		local v62 = v59.persist
		local v63 = p57.stayPersist
		v61 = math.max(v62, v63)
	else
		v61 = p56 >= p57.persistMax and 0 or v59.persist
	end
	local v64 = p58 and 0 or v59.leave
	local v65 = v60 + v61 + v64
	if v65 <= 0 then
		return p58 and "persist" or "leave"
	end
	local v66 = math.clamp(p54, 0, 1) * v65
	return v66 < v60 and "shoot" or ((v66 < v60 + v61 or p58) and "persist" or "leave")
end
function v_u_1.intercept(p67, p68, p69, p70, p71, p72, p73, p74) -- name: intercept
	local v75 = p69 - p67
	local v76 = p70 - p68
	local v77 = v75 * v75 + v76 * v76
	local v78 = math.sqrt(v77)
	local v79 = p71 * p71 + p72 * p72
	local v80 = math.sqrt(v79)
	if v78 < p74.fromStuds or v80 < p74.minSpeed then
		return nil, nil
	end
	if -(v75 * p71 + v76 * p72) / (v78 * v80) > p74.towardDot then
		return nil, nil
	end
	local v81 = p71 * p71 + p72 * p72 - p73 * p73
	local v82 = (v75 * p71 + v76 * p72) * 2
	local v83 = v75 * v75 + v76 * v76
	local v84 = nil
	if math.abs(v81) < 1e-6 then
		if v82 < 0 then
			v84 = -v83 / v82
		end
	else
		local v85 = v82 * v82 - v81 * 4 * v83
		if v85 >= 0 then
			local v86 = math.sqrt(v85)
			local v87 = (-v82 - v86) / (v81 * 2)
			local v88 = (-v82 + v86) / (v81 * 2)
			local v89 = math.min(v87, v88)
			local v90 = math.max(v87, v88)
			if v89 > 0 then
				v84 = v89
			elseif v90 > 0 then
				v84 = v90
			end
		end
	end
	local v91 = v84 or p74.leadS
	local v92 = p74.leadS
	local v93 = math.min(v91, v92) * v80
	local v94 = p74.maxLead
	local v95 = math.min(v93, v94)
	return p69 + p71 / v80 * v95, p70 + p72 / v80 * v95
end
return v_u_1