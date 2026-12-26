local v1 = require("../Config/Cards")
local v_u_2 = require("./Cards")
local v_u_3 = require("../Config/Roles")
local v_u_4 = {
	["FACTOR"] = 2,
	["OLD_MAX"] = 10,
	["MARK"] = v1.v5.mark
}
local v_u_5 = v1.v5
local v_u_6 = v1.rarity
function v_u_4.level(p7) -- name: level
	-- upvalues: (copy) v_u_4
	local v8
	if type(p7) == "number" and (p7 == p7 and p7 ~= (1 / 0)) then
		v8 = p7 ~= (-1 / 0)
	else
		v8 = false
	end
	if not v8 then
		return v_u_4.FACTOR
	end
	local v9 = v_u_4.FACTOR
	local v10 = math.floor(p7)
	local v11 = v_u_4.OLD_MAX
	return v9 * math.clamp(v10, 1, v11)
end
function v_u_4.history(p12) -- name: history
	-- upvalues: (copy) v_u_3
	local v13 = p12.games
	local v14
	if type(v13) == "number" and (v13 == v13 and v13 ~= (1 / 0)) then
		v14 = v13 ~= (-1 / 0)
	else
		v14 = false
	end
	local v15
	if v14 then
		local v16 = math.floor(v13)
		v15 = math.max(0, v16)
	else
		v15 = 0
	end
	if v15 <= 0 then
		local v17 = p12.wins
		local v18
		if type(v17) == "number" and (v17 == v17 and v17 ~= (1 / 0)) then
			v18 = v17 ~= (-1 / 0)
		else
			v18 = false
		end
		local v19
		if v18 then
			local v20 = math.floor(v17)
			v19 = math.max(0, v20)
		else
			v19 = 0
		end
		if v19 <= 0 and p12.starter ~= true then
			local v21 = p12.roles
			if type(v21) == "table" then
				for v22, v23 in v21 do
					if v_u_3.def(v22) == nil or type(v23) ~= "table" then
						continue
					end
					return true
				end
			end
			return false
		end
	end
	return true
end
function v_u_4.profile(p24) -- name: profile
	-- upvalues: (copy) v_u_4
	local v25 = table.clone(p24)
	v25.v = 3
	local v26 = p24.roles
	if type(v26) == "table" then
		local v27 = {}
		for v28, v29 in v26 do
			if type(v29) == "table" then
				local v30 = table.clone(v29)
				v30.level = v_u_4.level(v30.level)
				v27[v28] = v30
			else
				v27[v28] = v29
			end
		end
		v25.roles = v27
	end
	v25.lvTold = not v_u_4.history(p24)
	return v25
end
function v_u_4.oldCum(p31, p32) -- name: oldCum
	-- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_5
	local v33 = v_u_6[p31]
	if v33 ~= nil then
		local v34
		if type(p32) == "number" and (p32 == p32 and p32 ~= (1 / 0)) then
			v34 = p32 ~= (-1 / 0)
		else
			v34 = false
		end
		if v34 and p32 >= 1 then
			local v35 = math.floor(p32)
			local v36 = v_u_4.OLD_MAX
			local v37 = math.min(v35, v36)
			local v38 = v_u_5.unlock[v33] or 0
			local v39 = v_u_5.levels[v33] or {}
			for v40 = 2, v37 do
				v38 = v38 + (v39[v40 - 1] or 0)
			end
			return v38
		end
	end
	return 0
end
function v_u_4.newCum(p41, p42) -- name: newCum
	-- upvalues: (copy) v_u_6, (copy) v_u_5, (copy) v_u_2
	local v43 = v_u_6[p41]
	local v44 = v_u_5.unlock8[v43]
	if v44 ~= nil then
		local v45
		if type(p42) == "number" and (p42 == p42 and p42 ~= (1 / 0)) then
			v45 = p42 ~= (-1 / 0)
		else
			v45 = false
		end
		if v45 and p42 >= 1 then
			return v_u_2.toLevel(p41, p42) - v_u_2.unlockOf(p41) + v44
		end
	end
	return v_u_2.toLevel(p41, p42)
end
function v_u_4.cardClass(p46, p47, p48) -- name: cardClass
	-- upvalues: (copy) v_u_4
	local v49
	if type(p48) == "number" and (p48 == p48 and p48 ~= (1 / 0)) then
		v49 = p48 ~= (-1 / 0)
	else
		v49 = false
	end
	local v50
	if v49 then
		local v51 = math.floor(p48)
		v50 = math.max(0, v51)
	else
		v50 = 0
	end
	local v52
	if type(p47) == "number" and (p47 == p47 and p47 ~= (1 / 0)) then
		v52 = p47 ~= (-1 / 0)
	else
		v52 = false
	end
	local v53
	if v52 then
		local v54 = math.floor(p47)
		v53 = math.max(0, v54)
	else
		v53 = 0
	end
	if v53 <= 0 then
		return 0, v50, 0
	end
	local v55 = v_u_4.OLD_MAX
	local v56 = math.min(v53, v55)
	local v57 = v_u_4.FACTOR * v56
	local v58 = v_u_4.oldCum(p46, v56)
	local v59 = v_u_4.newCum(p46, v57)
	local v60 = v59 - v58
	local v61 = math.max(0, v60)
	local v62 = v58 - v59
	return v57, v50 + math.max(0, v62), v61
end
function v_u_4.cards(p63, p64) -- name: cards
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v65 = {}
	for _, v66 in v_u_3.ids do
		local v67 = p63[v66]
		local v68 = p64[v66]
		if v67 == nil and v68 == nil then
			continue
		end
		local v69 = {}
		local v70
		if type(v67) == "number" and (v67 == v67 and v67 ~= (1 / 0)) then
			v70 = v67 ~= (-1 / 0)
		else
			v70 = false
		end
		local v71
		if v70 then
			local v72 = math.floor(v67)
			v71 = math.max(0, v72)
		else
			v71 = 0
		end
		v69.level = v71
		local v73
		if type(v68) == "number" and (v68 == v68 and v68 ~= (1 / 0)) then
			v73 = v68 ~= (-1 / 0)
		else
			v73 = false
		end
		local v74
		if v73 then
			local v75 = math.floor(v68)
			v74 = math.max(0, v75)
		else
			v74 = 0
		end
		v69.have = v74
		local v76, v77, v78 = v_u_4.cardClass(v66, v69.level, v69.have)
		if v76 > 0 then
			p63[v66] = v76
		end
		if v68 ~= nil or v77 > 0 then
			p64[v66] = v77
		end
		table.insert(v65, {
			["role"] = v66,
			["from"] = v69,
			["to"] = {
				["level"] = v76,
				["have"] = v77
			},
			["grant"] = v78
		})
	end
	return v65
end
return v_u_4