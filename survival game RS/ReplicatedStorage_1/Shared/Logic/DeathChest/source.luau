require("./AnalyticsFunnel")
local v_u_1 = {}
local v_u_2 = require("../Config/Analytics").deathChest
v_u_1.FELL = 1
v_u_1.SHOWN = 2
v_u_1.TAPPED = 3
v_u_1.PROMPT = 4
v_u_1.BOUGHT = 5
local function v_u_5(p3, p4) -- name: call
	-- upvalues: (copy) v_u_2
	return {
		["kind"] = "funnel",
		["funnel"] = nil,
		["session"] = nil,
		["step"] = nil,
		["name"] = nil,
		["fields"] = nil,
		["funnel"] = v_u_2.name,
		["session"] = p3.id,
		["step"] = p4,
		["name"] = v_u_2.steps[p4],
		["fields"] = { p3.killer }
	}
end
function v_u_1.fell(p6, p7, p8, p9) -- name: fell
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_5
	if type(p7) ~= "string" or (p7 == "" or (type(p8) ~= "number" or p8 ~= p8)) then
		return nil
	end
	if table.find(v_u_2.killers, p9) == nil then
		return nil
	end
	local v10 = {
		["id"] = p7,
		["at"] = p8,
		["killer"] = p9,
		["step"] = v_u_1.FELL
	}
	local v11 = v_u_5(v10, v_u_1.FELL)
	table.insert(p6, v11)
	return v10
end
function v_u_1.step(p12, p13, p14, p15) -- name: step
	-- upvalues: (copy) v_u_2, (copy) v_u_5
	if type(p14) ~= "number" or (p14 < 2 or (#v_u_2.steps < p14 or p14 % 1 ~= 0)) then
		return false, "Step"
	end
	if p15 - p12.at > v_u_2.windowS then
		return false, "Late"
	end
	if p14 <= p12.step then
		return false, "Repeat"
	end
	if p12.step < v_u_2.needs[p14] then
		return false, "Order"
	end
	p12.step = p14
	local v16 = v_u_5(p12, p14)
	table.insert(p13, v16)
	return true, nil
end
return table.freeze(v_u_1)