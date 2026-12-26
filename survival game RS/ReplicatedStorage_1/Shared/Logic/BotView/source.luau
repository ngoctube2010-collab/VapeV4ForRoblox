local v_u_1 = require("../Config/Inventory")
require("../Types/Inventory")
local v_u_2 = require("../Config/Items")
local v_u_3 = require("./Inventory")
local v4 = {}
local v_u_5 = v_u_1.hotbarSlots
local function v_u_14(p6) -- name: totals
	local v7 = {}
	if p6 then
		for _, v8 in p6 do
			if type(v8) ~= "table" then
				continue
			end
			local v9 = v8.item
			if type(v9) ~= "string" then
				continue
			end
			local v10 = v8.count
			if type(v10) ~= "number" then
				continue
			end
			local v11 = v8.item
			local v12 = v7[v8.item] or 0
			local v13 = v8.count
			v7[v11] = v12 + math.max(v13, 0)
		end
	end
	return v7
end
function v4.new() -- name: new
	-- upvalues: (copy) v_u_3
	return v_u_3.new()
end
local function v_u_22(p15, p16, p17) -- name: giveFitting
	-- upvalues: (copy) v_u_3
	local v18 = v_u_3.clone(p15)
	local v19 = v_u_3.give(v18, p16, p17)
	if v19.ok then
		local v20 = v_u_3.kindOf(p16)
		for _, v21 in v19.displaced do
			if v21.item == p16 or v_u_3.kindOf(v21.item) == v20 and v_u_3.better(p16, v21.item) then
				continue
			end
			return
		end
		p15.hotbar = v18.hotbar
		p15.selected = v18.selected
	end
end
function v4.sync(p23, p24, p25, p26) -- name: sync
	-- upvalues: (copy) v_u_14, (copy) v_u_2, (copy) v_u_3, (copy) v_u_1, (copy) v_u_5, (copy) v_u_22
	local v27 = v_u_14(p24)
	for v28, v29 in v_u_14(p26) do
		if not v27[v28] then
			continue
		end
		local v30 = v27[v28] - v29
		v27[v28] = math.max(v30, 0)
	end
	local v31 = nil
	local v32 = nil
	for v33, v34 in v27 do
		local v35 = v_u_2.def(v33)
		local v36
		if v35 and v34 > 0 then
			v36 = v35.armour
		else
			v36 = nil
		end
		if not v36 then
			continue
		end
		local v37
		if v36.slot == "head" then
			v37 = v32
		else
			v37 = v31
		end
		if v37 ~= nil and not v_u_3.better(v33, v37) then
			continue
		end
		if v36.slot == "head" then
			v32 = v33
		else
			v31 = v33
		end
	end
	p23.head = v32
	p23.body = v31
	local v38 = {}
	for v39, v40 in v27 do
		local v41 = v_u_2.def(v39)
		local v42
		if v41 and v40 > 0 then
			v42 = v41.ammo
		else
			v42 = nil
		end
		if not (v41 and v42) then
			continue
		end
		local v43 = v41.stack
		local v44 = v_u_1.ammoCap
		local v45 = math.min(v43, v44)
		local v46 = v42.kind
		local v47 = (v38[v42.kind] or 0) + v40
		v38[v46] = math.min(v47, v45)
	end
	p23.ammo = v38
	local v48 = {}
	for v49 = 1, v_u_5 do
		local v50 = p23.hotbar[v49]
		if type(v50) ~= "table" then
			v50 = nil
		end
		if not v50 then
			continue
		end
		v48[v50.item] = (v48[v50.item] or 0) + v50.count
	end
	for v51 = v_u_5, 1, -1 do
		local v52 = p23.hotbar[v51]
		if type(v52) ~= "table" then
			v52 = nil
		end
		if not v52 then
			continue
		end
		local v53 = (v48[v52.item] or 0) - (v27[v52.item] or 0)
		if v53 <= 0 then
			continue
		end
		local v54 = v52.count
		local v55 = math.min(v53, v54)
		v52.count = v52.count - v55
		local v56 = v52.item
		v48[v56] = v48[v56] - v55
		if v52.count > 0 then
			continue
		end
		p23.hotbar[v51] = false
	end
	local v57 = {}
	for _, v58 in p24 do
		local v59 = v58.item
		local v60 = v_u_2.def(v59)
		if not v60 or (v57[v59] or (v60.armour ~= nil or v60.ammo ~= nil)) then
			continue
		end
		v57[v59] = true
		local v61 = (v27[v59] or 0) - (v48[v59] or 0)
		if v61 <= 0 then
			continue
		end
		v_u_22(p23, v59, v61)
	end
	p23.selected = 0
	if p25 and p25 ~= "" then
		for v62 = 1, v_u_5 do
			local v63 = p23.hotbar[v62]
			if type(v63) ~= "table" then
				v63 = nil
			end
			if not v63 or v63.item ~= p25 then
				continue
			end
			p23.selected = v62
		end
	end
	p23.v = p23.v + 1
	return p23
end
function v4.upgrade(p64, p65) -- name: upgrade
	-- upvalues: (copy) v_u_3
	local v66 = {}
	for _, v67 in v_u_3.upgrades(p64, p65).steps do
		local v68 = p65[v67.index]
		if not v68 then
			continue
		end
		if v67.action == "replace" and v67.slot then
			v_u_3.replace(p64, v67.slot, v68.item, v67.count)
		else
			v_u_3.give(p64, v68.item, v67.count)
		end
		if table.find(v66, v67.index) then
			continue
		end
		local v69 = v67.index
		table.insert(v66, v69)
	end
	return v66
end
return v4