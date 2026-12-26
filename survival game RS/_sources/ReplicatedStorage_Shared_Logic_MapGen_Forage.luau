local v_u_1 = require("./Height")
require("./Types")
local v_u_2 = require("./Zones")
local v3 = {}
local function v_u_14(p4, p5, p6, p7, p8, p9, p10, p11, p12, p13) -- name: spot
	-- upvalues: (copy) v_u_2
	return {
		["id"] = p5,
		["kind"] = p6,
		["source"] = p7,
		["index"] = p8,
		["piece"] = p9,
		["marker"] = p10,
		["x"] = p11,
		["y"] = p12,
		["z"] = p13,
		["zone"] = v_u_2.at(p4.zones, p11, p12 + 1, p13)
	}
end
function v3.spots(p15) -- name: spots
	-- upvalues: (copy) v_u_14, (copy) v_u_1
	local v16 = p15.cfg.forage
	local v17 = {}
	if v16 == nil then
		return v17
	end
	local v18 = v16.bushKinds
	local v19 = {}
	if v18 then
		for _, v20 in v18 do
			v19[v20] = true
		end
	end
	local v21 = v16.treeKinds
	local v22 = {}
	if v21 then
		for _, v23 in v21 do
			v22[v23] = true
		end
	end
	for v24, v25 in p15.nature do
		local v26 = v19[v25.kind] and "bush" or (v22[v25.kind] and "tree" or nil)
		if not v26 then
			continue
		end
		local v27 = v_u_14(p15, ("nature:%*"):format(v24), v26, "nature", v24, v25.kind, false, v25.x, v25.y, v25.z)
		table.insert(v17, v27)
	end
	if v16.hides then
		local v28 = v16.hideUp or 0
		for v29, v30 in p15.hides do
			local v31 = v_u_1.at(p15.field, v30.x, v30.z) + v28
			local v32 = v_u_14(p15, v30.id, "bush", "hides", v29, v30.kind, true, v30.x, v31, v30.z)
			table.insert(v17, v32)
		end
	end
	if v16.climbs then
		for v33, v34 in p15.climbs do
			local v35 = v_u_14(p15, v34.id, "tree", "climbs", v33, v34.kind, false, v34.x, v34.y, v34.z)
			table.insert(v17, v35)
		end
	end
	return v17
end
function v3.tally(p36) -- name: tally
	local v37 = {
		["bush"] = 0,
		["tree"] = 0,
		["zones"] = nil,
		["zoneCount"] = 0,
		["zones"] = {}
	}
	for _, v38 in p36 do
		local v39 = v37.zones[v38.zone]
		if v39 == nil then
			v39 = {
				["bush"] = 0,
				["tree"] = 0
			}
			v37.zones[v38.zone] = v39
			v37.zoneCount = v37.zoneCount + 1
		end
		if v38.kind == "bush" then
			v37.bush = v37.bush + 1
			v39.bush = v39.bush + 1
		else
			v37.tree = v37.tree + 1
			v39.tree = v39.tree + 1
		end
	end
	return v37
end
return v3