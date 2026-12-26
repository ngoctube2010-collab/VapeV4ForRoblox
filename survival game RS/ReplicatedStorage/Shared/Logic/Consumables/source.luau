local v_u_1 = require("./Buffs")
local v_u_2 = require("../Config/Consumables")
require("../Types/Inventory")
local v_u_3 = require("../Config/Items")
require("../Types/Items")
local v_u_4 = {}
local v_u_5 = v_u_2.worth
function v_u_4.is(p6) -- name: is
	-- upvalues: (copy) v_u_3
	local v7 = v_u_3.def(p6)
	local v8
	if v7 and v7.category == "food" then
		v8 = v7.food
	else
		v8 = nil
	end
	return v8 ~= nil
end
local v_u_9 = {}
function v_u_4.worth(p10) -- name: worth
	-- upvalues: (copy) v_u_9, (copy) v_u_3, (copy) v_u_5, (copy) v_u_1
	local v11 = v_u_9[p10]
	if v11 then
		return v11
	end
	local v12 = v_u_3.def(p10)
	local v13
	if v12 and v12.category == "food" then
		v13 = v12.food
	else
		v13 = nil
	end
	if v13 == nil then
		return 0
	end
	local v14 = v13.heal
	local v15 = math.max(v14, 0) * v_u_5.heal
	for _, v16 in v_u_1.of(v13) do
		local v17 = v16.kind
		local v18 = v16.seconds
		local v19 = v_u_5.fightS
		local v20 = math.min(v18, v19)
		if v17 == "regen" then
			v15 = v15 + v16.strength * v16.seconds * v_u_5.regen
		elseif v17 == "shield" then
			v15 = v15 + v16.strength * v_u_5.shield
		elseif v17 == "haste" then
			v15 = v15 + (v16.strength - 1) * v20 * v_u_5.haste
		elseif v17 == "guard" then
			v15 = v15 + v16.strength * v20 * v_u_5.guard
		else
			if v17 ~= "cleanse" then
				continue
			end
			v15 = v15 + v20 * v_u_5.cleanse
		end
	end
	v_u_9[p10] = v15
	return v15
end
function v_u_4.heals(p21) -- name: heals
	-- upvalues: (copy) v_u_3, (copy) v_u_1
	local v22 = v_u_3.def(p21)
	local v23
	if v22 and v22.category == "food" then
		v23 = v22.food
	else
		v23 = nil
	end
	if v23 == nil then
		return 0
	end
	local v24 = v23.heal
	local v25 = math.max(v24, 0)
	for _, v26 in v_u_1.of(v23) do
		if v26.kind ~= "regen" then
			continue
		end
		v25 = v25 + v26.strength * v26.seconds
	end
	return v25
end
function v_u_4.before(p27, p28) -- name: before
	-- upvalues: (copy) v_u_4, (copy) v_u_3
	local v29 = v_u_4.worth(p27)
	local v30 = v_u_4.worth(p28)
	if v29 == v30 then
		local v31 = v_u_3.def(p27)
		local v32 = not v31 and 0 or v_u_3.tierIndex(v31.tier)
		local v33 = v_u_3.def(p28)
		local v34 = not v33 and 0 or v_u_3.tierIndex(v33.tier)
		if v32 == v34 then
			return p27 < p28
		else
			return v32 < v34
		end
	else
		return v29 < v30
	end
end
function v_u_4.better(p35, p36) -- name: better
	-- upvalues: (copy) v_u_4, (copy) v_u_2
	if p35 == p36 or not (v_u_4.is(p35) and v_u_4.is(p36)) then
		return false
	end
	local v37 = v_u_4.worth(p36)
	local v38
	if v_u_4.worth(p35) >= v37 * v_u_2.betterBy - 1e-9 then
		v38 = v37 < v_u_4.worth(p35)
	else
		v38 = false
	end
	return v38
end
function v_u_4.pushes(p39, p40) -- name: pushes
	-- upvalues: (copy) v_u_4, (copy) v_u_2
	if type(p40) == "table" then
		local v41 = p40.item
		if type(v41) == "string" then
			local v42 = p40.count
			if type(v42) == "number" and p40.count >= 1 then
				if not v_u_4.better(p39, p40.item) then
					return false
				end
				if p40.count == 1 then
					return true
				end
				local v43
				if p40.count <= v_u_2.smallStack then
					v43 = v_u_4.worth(p40.item) <= v_u_4.worth(p39) * v_u_2.meaningfully + 1e-9
				else
					v43 = false
				end
				return v43
			end
		end
	end
	return false
end
function v_u_4.weakest(p44, p45) -- name: weakest
	-- upvalues: (copy) v_u_4, (copy) v_u_3
	if not v_u_4.is(p45) then
		return nil
	end
	local v46 = nil
	local v47 = nil
	for v48, v49 in p44 do
		if type(v49) ~= "table" or not v_u_4.pushes(p45, v49) then
			continue
		end
		local v50 = v_u_4.worth(v49.item)
		local v51 = {}
		local v52 = v49.count * v50
		local v53 = v49.item
		local v54 = v_u_3.def(v53)
		__set_list(v51, 1, {v52, v50, not v54 and 0 or v_u_3.tierIndex(v54.tier), v48})
		local v55 = v46 == nil
		if v46 then
			for v56 = 1, #v51 do
				if v51[v56] == v46[v56] then
					continue
				end
				v55 = v51[v56] < v46[v56]
			end
		end
		if not v55 then
			continue
		end
		v47 = v48
		v46 = v51
	end
	return v47
end
return v_u_4