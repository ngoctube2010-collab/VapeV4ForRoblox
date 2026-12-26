local v_u_1 = require("../Config/Inventory")
require("../Types/Items")
local v_u_2 = require("../Config/Items")
local v3 = {}
local v_u_4 = v_u_2.ammoItem
local function v_u_18(p5, p6) -- name: targetOf
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_4
	if p5 == "head" or p5 == "body" then
		local v7 = p5 == "head" and "head" or "body"
		local v8 = {
			["slot"] = v7,
			["kind"] = v7,
			["item"] = p6
		}
		local v9
		if p6 then
			v9 = v_u_2.def(p6)
		else
			v9 = nil
		end
		v8.tier = not v9 and "COMMON" or v9.tier
		return v8
	end
	local v10 = string.match(p5, "^hotbar(%d+)$")
	if v10 then
		local v11 = tonumber(v10)
		if not v11 or (v11 < 1 or (v11 > v_u_1.hotbarSlots or v11 ~= math.floor(v11))) then
			return nil
		end
		local v12 = {
			["slot"] = nil,
			["kind"] = "hotbar",
			["index"] = nil,
			["item"] = nil,
			["tier"] = nil,
			["slot"] = p5,
			["index"] = v11,
			["item"] = p6
		}
		local v13
		if p6 then
			v13 = v_u_2.def(p6)
		else
			v13 = nil
		end
		v12.tier = not v13 and "COMMON" or v13.tier
		return v12
	end
	local v14 = string.match(p5, "^pouch:(.+)$")
	if not (v14 and v_u_4[v14]) then
		return nil
	end
	local v15 = {
		["slot"] = nil,
		["kind"] = "pouch",
		["ammo"] = nil,
		["item"] = nil,
		["tier"] = nil,
		["slot"] = p5,
		["ammo"] = v14,
		["item"] = p6 or v_u_4[v14]
	}
	local v16 = p6 or v_u_4[v14]
	local v17
	if v16 then
		v17 = v_u_2.def(v16)
	else
		v17 = nil
	end
	v15.tier = not v17 and "COMMON" or v17.tier
	return v15
end
function v3.parse(p19, p20) -- name: parse
	-- upvalues: (copy) v_u_18
	local v21 = {}
	if type(p19) ~= "table" then
		return v21
	end
	local v22 = p19.slots
	if type(v22) ~= "table" then
		return v21
	end
	local v23 = p19.items
	if type(v23) ~= "table" then
		v23 = p19.item
	end
	local v24 = type(v23) ~= "table" and {} or v23
	local v25 = p20 or (1 / 0)
	local v26 = {}
	for v27, v28 in ipairs(v22) do
		if v25 <= #v21 then
			break
		end
		if type(v28) ~= "string" or v26[v28] then
			continue
		end
		local v29 = v_u_18
		local v30 = v24[v27]
		if type(v30) ~= "string" or v30 == "" then
			if type(v30) == "table" then
				v30 = v30.item
				if type(v30) ~= "string" or v30 == "" then
					v30 = nil
				end
			else
				v30 = nil
			end
		end
		local v31 = v29(v28, v30)
		if not v31 then
			continue
		end
		v26[v28] = true
		table.insert(v21, v31)
	end
	return v21
end
local function v_u_35(p32, p33, p34) -- name: hit
	return {
		["surface"] = p33,
		["slot"] = p32.slot,
		["index"] = p32.index,
		["which"] = p32.kind == "head" and "head" or (p32.kind == "body" and "body" or nil),
		["ammo"] = p32.ammo,
		["tier"] = p32.tier,
		["item"] = p32.item,
		["pop"] = p34
	}
end
function v3.route(p36, p37) -- name: route
	-- upvalues: (copy) v_u_35, (copy) v_u_2
	local v38 = {}
	for _, v39 in p36 do
		local v40 = v39.kind
		if v40 == "hotbar" then
			local v41 = v_u_35(v39, "hotbar", true)
			table.insert(v38, v41)
			if not p37.bag then
				continue
			end
			local v42 = v_u_35(v39, "bagSlot", true)
			table.insert(v38, v42)
		elseif v40 == "head" or v40 == "body" then
			local v43 = v_u_35(v39, p37.strip and "strip" or "vitals", true)
			table.insert(v38, v43)
			if not p37.bag then
				continue
			end
			local v44 = v_u_35(v39, "bagWorn", true)
			table.insert(v38, v44)
		else
			if v40 ~= "pouch" then
				continue
			end
			local v45 = v39.ammo
			local v46 = {}
			for v47, v48 in p37.launchers do
				local v49 = v_u_2.ammoFor[v48] or {}
				if not table.find(v49, v45) then
					continue
				end
				table.insert(v46, v47)
			end
			table.sort(v46)
			for _, v50 in v46 do
				local v51 = v_u_35(v39, "chip", false)
				v51.index = v50
				table.insert(v38, v51)
			end
			if not p37.bag then
				break
			end
			local v52 = v_u_35(v39, "bagAmmo", false)
			table.insert(v38, v52)
		end
	end
	return v38
end
function v3.plan(p53, p54) -- name: plan
	local v55 = p53.seconds
	local v56 = math.max(v55, 0)
	local v57 = p53.upShare
	local v58 = v56 * math.clamp(v57, 0, 1)
	local v59 = {
		["seconds"] = v56,
		["swell"] = not p54 and {
			["up"] = {
				["to"] = p53.peak,
				["s"] = v58
			},
			["down"] = {
				["to"] = 1,
				["s"] = nil,
				["s"] = v56 - v58
			}
		} or nil,
		["fill"] = {
			["from"] = p53.fillFrom,
			["s"] = v56
		},
		["ring"] = {
			["from"] = p53.ringFrom,
			["s"] = v56
		}
	}
	local v60
	if p54 then
		v60 = nil
	else
		v60 = {
			["from"] = p53.iconFrom
		}
		local v61 = p53.iconShare
		v60.s = v56 * math.clamp(v61, 0, 1)
	end
	v59.icon = v60
	return v59
end
return v3