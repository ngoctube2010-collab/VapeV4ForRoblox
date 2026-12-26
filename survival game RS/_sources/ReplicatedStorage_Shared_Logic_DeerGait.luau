local v_u_1 = {}
local v_u_2 = {
	["LegFL"] = 0,
	["LegBR"] = 0,
	["LegFR"] = 0.5,
	["LegBL"] = 0.5
}
v_u_1.LEGS = table.freeze({
	"LegFL",
	"LegFR",
	"LegBL",
	"LegBR"
})
v_u_1.JOINTS = table.freeze({
	"Body",
	"Neck",
	"Head",
	"EarL",
	"EarR",
	"Tail",
	"LegFL",
	"LegBL",
	"LegFR",
	"LegBR"
})
local v_u_3 = {
	["EarL"] = "EarR",
	["EarR"] = "EarL",
	["LegFL"] = "LegFR",
	["LegFR"] = "LegFL",
	["LegBL"] = "LegBR",
	["LegBR"] = "LegBL"
}
function v_u_1.stride(p4, p5) -- name: stride
	local v6 = p4 % 1
	if v6 < p5 then
		return 1 - v6 * 2 / p5, 0
	end
	local v7 = (v6 - p5) / (1 - p5)
	local v8 = v7 * 2 * v7 * (3 - v7 * 2) + -1
	local v9 = 3.141592653589793 * v7
	return v8, math.sin(v9)
end
function v_u_1.ease(p10) -- name: ease
	local v11 = math.clamp(p10, 0, 1)
	return v11 * v11 * (2 - v11 * 0.6) / 1.4
end
function v_u_1.new(p12) -- name: new
	return {
		["phase"] = nil,
		["moving"] = 0,
		["trot"] = 0,
		["graze"] = 0,
		["alert"] = 0,
		["seed"] = nil,
		["earAt"] = 0,
		["earSide"] = 1,
		["phase"] = p12 % 1,
		["seed"] = p12 % 1
	}
end
function v_u_1.step(p13, p14, p15, p16, p17, p18) -- name: step
	local v19 = p14.gait
	local v20 = p14.startle.speed * v19.trotAt <= p16
	local v21 = p13.trot
	local v22 = p15 / 0.25
	local v23 = math.min(1, v22)
	p13.trot = v21 + ((v20 and 1 or 0) - v21) * v23
	local v24 = v19.stride * (p13.trot * 0.45 + 1)
	p13.phase = (p13.phase + p16 * p15 / v24) % 1
	local v25 = p13.moving
	local v26 = p16 > 0.05 and 1 or 0
	local v27 = p15 / 0.18
	local v28 = math.min(1, v27)
	p13.moving = v25 + (v26 - v25) * v28
	local v29 = p13.graze
	local v30 = p17 == "graze" and p16 <= 0.05 and 1 or 0
	local v31 = v19.grazeS
	if v31 > 0 then
		local v32 = p15 / v31
		local v33 = math.min(1, v32)
		v30 = v29 + (v30 - v29) * v33
	end
	p13.graze = v30
	local v34 = p13.alert
	local v35 = p17 == "look" and 1 or 0
	local v36 = v19.alertS
	if v36 > 0 then
		local v37 = p15 / v36
		local v38 = math.min(1, v37)
		v35 = v34 + (v35 - v34) * v38
	end
	p13.alert = v35
	if p13.earAt <= p18 then
		local v39 = v19.earFlickEvery
		local v40 = p18 * 12.9898 + p13.seed * 78.233
		local v41 = math.sin(v40) * 43758.5453 % 1
		p13.earAt = p18 + v39[1] + (v39[2] - v39[1]) * v41
		p13.earSide = v41 < 0.5 and -1 or 1
	end
end
function v_u_1.pose(p42, p43, p44, p45) -- name: pose
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v46 = p43.gait
	local v47 = {}
	for _, v48 in v_u_1.JOINTS do
		v47[v48] = {
			["x"] = 0,
			["y"] = 0,
			["z"] = 0,
			["l"] = 0
		}
	end
	local v49 = p42.moving
	local v50 = p42.phase * 6.283185307179586
	local v51 = v46.swing * (v49 * 0.4 + 0.6) * v49 * (p42.trot * 0.3 + 1)
	local v52 = 0.62 - p42.trot * 0.12
	for _, v53 in v_u_1.LEGS do
		local v54, v55 = v_u_1.stride(p42.phase + v_u_2[v53], v52)
		local v56 = v47[v53]
		v56.x = v54 * v51
		v56.l = v55 * v46.lift * v49
	end
	local v57 = v46.bob * v49
	local v58 = math.sin(v50)
	local v59 = v57 * (0.5 - math.abs(v58)) * (p42.trot * 0.6 + 1)
	local v60 = v46.breath * (1 - v49)
	local v61 = 6.283185307179586 * v46.breathHz * p45 + p42.seed * 6.283185307179586
	local v62 = v59 + v60 * math.sin(v61)
	local v63 = v47.Neck
	local v64 = v63.x
	local v65 = v49 * -0.05
	local v66 = 2 * v50
	v63.x = v64 + v65 * math.sin(v66)
	local v67 = v47.Head
	local v68 = v67.x
	local v69 = v49 * 0.04
	local v70 = 2 * v50
	v67.x = v68 + v69 * math.sin(v70)
	local v71 = p42.alert
	local v72 = p42.trot * v49
	local v73 = math.max(v71, v72)
	local v74 = v47.Tail
	v74.x = v74.x + v73 * -0.5
	local v75 = v47.Tail
	local v76 = v75.y
	local v77 = 6.283185307179586 * v46.tailHz * p45 + p42.seed * 5
	v75.y = v76 + math.sin(v77) * 0.22 * (1 - v73 * 0.6)
	local v78 = p45 - (p42.earAt - 0.15)
	local v79 = 1 - math.abs(v78) / 0.15
	local v80 = math.max(0, v79)
	local v81 = v47.EarL
	v81.x = v81.x + (p42.alert * -0.25 + (p42.earSide >= 0 and 0 or v80 * 0.5))
	local v82 = v47.EarR
	v82.x = v82.x + (p42.alert * -0.25 + (p42.earSide <= 0 and 0 or v80 * 0.5))
	local v83 = v47.Neck
	v83.x = v83.x + p42.alert * 0.12
	local v84 = v47.Head
	local v85 = v84.y
	local v86 = p42.alert * 0.35
	local v87 = p45 * 0.9 + p42.seed * 6.283185307179586
	v84.y = v85 + v86 * math.sin(v87)
	local v88 = p42.graze * (1 - v49)
	if v88 > 0.001 then
		for v89, v90 in p44 do
			local v91 = string.match(v89, "^graze(%a+)$")
			if not v91 or (not v47[v91] or type(v90) ~= "table") then
				continue
			end
			local v92 = v47[v91]
			v92.x = v92.x + (v90[1] or 0) * v88
			v92.y = v92.y + (v90[2] or 0) * v88
			v92.z = v92.z + (v90[3] or 0) * v88
		end
		local v93 = v47.Head
		local v94 = v93.x
		local v95 = v88 * 0.08
		local v96 = p45 * 7 + p42.seed * 3
		v93.x = v94 + v95 * math.sin(v96)
	end
	return {
		["dy"] = nil,
		["pitch"] = 0,
		["joints"] = nil,
		["dy"] = v62,
		["joints"] = v47
	}
end
function v_u_1.dead(p97, p98) -- name: dead
	-- upvalues: (copy) v_u_1, (copy) v_u_3
	local v99 = p97.deadRoot or {
		0,
		0,
		0,
		0,
		0,
		0
	}
	local v100 = p98 > 0 and -1 or 1
	local v101 = {
		v99[1] * v100,
		v99[2],
		v99[3],
		v99[4],
		v99[5] * v100,
		v99[6] * v100
	}
	local v102 = {}
	for _, v103 in v_u_1.JOINTS do
		local v104
		if p98 > 0 then
			v104 = v_u_3[v103] or v103
		else
			v104 = v103
		end
		local v105 = p97[("dead%*"):format(v104)]
		if type(v105) == "table" then
			v102[v103] = {
				["x"] = nil,
				["y"] = nil,
				["z"] = nil,
				["l"] = 0,
				["x"] = v105[1] or 0,
				["y"] = (v105[2] or 0) * v100,
				["z"] = (v105[3] or 0) * v100
			}
		else
			v102[v103] = {
				["x"] = 0,
				["y"] = 0,
				["z"] = 0,
				["l"] = 0
			}
		end
	end
	return v101, v102
end
return v_u_1