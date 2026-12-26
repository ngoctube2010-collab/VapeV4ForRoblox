local v_u_1 = require("./Hash")
local v_u_2 = require("./Rng")
local v_u_3 = {}
v_u_3.__index = v_u_3
function v_u_3.new(p4, p5, p6) -- name: new
	-- upvalues: (copy) v_u_3
	local v7 = p4 >= 1
	assert(v7, "LobbySlogans.new: at least one line")
	local v8 = p5 > 0
	assert(v8, "LobbySlogans.new: the period must be above 0")
	local v9 = {
		["count"] = nil,
		["periodS"] = nil,
		["seed"] = nil,
		["cycle"] = nil,
		["order"] = nil,
		["count"] = math.floor(p4),
		["periodS"] = p5,
		["seed"] = p6,
		["order"] = {}
	}
	local v10 = v_u_3
	return setmetatable(v9, v10)
end
local function v_u_21(p11, p12, p13) -- name: shuffled
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v14 = v_u_2.new(v_u_1.fork(v_u_1.root(("slogans-%*"):format(p12), 1), "cycle", p13))
	local v15 = {}
	for v16 = 1, p11 do
		v15[v16] = v16
	end
	for v17 = p11, 2, -1 do
		local v18 = v14:int(1, v17)
		local v19 = v15[v18]
		local v20 = v15[v17]
		v15[v17] = v19
		v15[v18] = v20
	end
	return v15
end
function v_u_3.order(p22, p23, p24) -- name: order
	-- upvalues: (copy) v_u_21
	if p22 == 2 then
		return { 1, 2 }
	end
	local v25 = v_u_21(p22, p23, p24)
	if p22 >= 3 then
		local v26 = v_u_21(p22, p23, p24 - 1)
		if v25[1] == v26[p22] then
			local v27 = v25[2]
			local v28 = v25[1]
			v25[1] = v27
			v25[2] = v28
		end
	end
	return v25
end
function v_u_3.at(p29, p30) -- name: at
	-- upvalues: (copy) v_u_3
	local v31 = (p30 ~= p30 and 0 or p30) / p29.periodS
	local v32 = math.floor(v31)
	local v33 = v32 // p29.count
	if p29.cycle ~= v33 then
		p29.cycle = v33
		p29.order = v_u_3.order(p29.count, p29.seed, v33)
	end
	return p29.order[v32 % p29.count + 1], v32 * p29.periodS, v32
end
function v_u_3.showing(p34, p35, p36) -- name: showing
	local v37, v38 = p34:at(p35)
	local v39 = (p35 ~= p35 and 0 or p35) - v38
	if v39 < p36 then
		return v37, v39
	else
		return nil, v39
	end
end
function v_u_3.typed(p40, p41, p42) -- name: typed
	if p41 == p41 and p41 > 0 then
		local v43 = p41 * p42
		local v44 = math.floor(v43)
		if #p40 <= v44 then
			return p40
		else
			return string.sub(p40, 1, v44)
		end
	else
		return ""
	end
end
return v_u_3