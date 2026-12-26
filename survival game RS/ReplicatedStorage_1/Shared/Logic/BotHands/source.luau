local v1 = require("../Config/Bots")
require("./Rng")
local v2 = {}
local v_u_3 = v1.hands
local v_u_4 = v1.bored
local function v_u_13(p5, p6) -- name: pick
	local v7 = {}
	local v8 = 0
	for v9, v10 in p5 do
		if v10 <= 0 then
			continue
		end
		table.insert(v7, v9)
		v8 = v8 + v10
	end
	table.sort(v7)
	local v11 = math.clamp(p6, 0, 0.999999999) * v8
	for _, v12 in v7 do
		v11 = v11 - p5[v12]
		if v11 >= 0 then
			continue
		end
		return v12
	end
	return v7[#v7]
end
function v2.roll(p14, p15, p16) -- name: roll
	-- upvalues: (copy) v_u_3, (copy) v_u_13
	local v17 = {}
	for v18, v19 in v_u_3.jumps do
		v17[v18] = v19.weight
	end
	local v20 = v_u_3.idleSwings
	local v21 = {
		["touch"] = p14:next() < v_u_3.touch,
		["style"] = v_u_13(v_u_3.styles[p15] or v_u_3.style, p14:next()),
		["jumps"] = v_u_13(v17, p14:next()),
		["holds"] = p14:next() < v_u_3.holds,
		["run"] = v_u_13(v_u_3.run, p14:next())
	}
	local v22 = v_u_3.tempo
	local v23 = p14:next()
	v21.tempo = v22[1] + (v22[2] - v22[1]) * math.clamp(v23, 0, 1)
	v21.patience = math.clamp(p16, 0, 1) * 0.5 + 0.5 * p14:next()
	local v24
	if p14:next() < v20.share then
		local v25 = v20.perMin
		local v26 = p14:next()
		v24 = v25[1] + (v25[2] - v25[1]) * math.clamp(v26, 0, 1)
	else
		v24 = 0
	end
	v21.idle = v24
	v21.head = p14:next() < v_u_3.look.head
	local v27 = v_u_3.look.offDeg
	local v28 = p14:next()
	v21.offDeg = v27[1] + (v27[2] - v27[1]) * math.clamp(v28, 0, 1)
	v21.greets = p14:next() < v_u_3.greet.share
	return v21
end
function v2.hold(p29, p30, p31, p32) -- name: hold
	local v33 = math.max(p29, 1e-6)
	local v34 = math.log(v33) * -2
	local v35 = math.sqrt(v34)
	local v36 = 6.283185307179586 * p30
	local v37 = v35 * math.cos(v36)
	local v38 = p31[1]
	local v39 = p31[2] * v37
	local v40 = v38 * math.exp(v39) * p32
	local v41 = p31[3]
	local v42 = p31[4]
	return math.clamp(v40, v41, v42)
end
function v2.key(p43, p44, p45) -- name: key
	local v46 = (p43 - p44 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
	if p45 then
		local v47 = (v46 - p45 * 0.7853981633974483 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
		if math.abs(v47) < 0.5890486225480862 then
			return p45
		end
	end
	local v48 = v46 / 0.7853981633974483 + 0.5
	local v49 = math.floor(v48)
	return v49 == -4 and 4 or v49
end
function v2.yaw(p50, p51) -- name: yaw
	return p51 + p50 * 0.7853981633974483
end
function v2.bored(p52, p53, p54) -- name: bored
	-- upvalues: (copy) v_u_4, (copy) v_u_13
	local v55 = 1.5 - math.clamp(p54, 0, 1)
	local v56 = {}
	for v57, v58 in v_u_4.weights do
		if not p53[v57] then
			continue
		end
		local v59
		if v57 == "leave" then
			v59 = 2 - v55
		else
			v59 = v57 == "push" and 1 or v55
		end
		v56[v57] = v58 * v59
	end
	return v_u_13(v56, p52)
end
return v2