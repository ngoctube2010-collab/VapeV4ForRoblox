local v_u_1 = require("./Consumables")
local v_u_2 = require("../Config/Inventory")
require("../Types/Inventory")
local v_u_3 = require("../Config/Items")
require("../Types/Items")
local v_u_4 = require("./Loot")
local v_u_5 = require("../Config/Weapons")
local v_u_6 = v_u_2.hotbarSlots
local v_u_7 = { "bow", "blowgun" }
local v_u_8 = { "head", "body" }
local v_u_35 = {
	["new"] = function() -- name: new
		-- upvalues: (copy) v_u_6
		local v9 = v_u_6
		return {
			["v"] = 0,
			["hotbar"] = nil,
			["selected"] = 0,
			["ammo"] = nil,
			["ammoPick"] = nil,
			["hotbar"] = table.create(v9, false),
			["ammo"] = {},
			["ammoPick"] = {}
		}
	end,
	["clone"] = function(p10) -- name: clone
		-- upvalues: (copy) v_u_6
		local v11 = v_u_6
		local v12 = table.create(v11, false)
		for v13 = 1, v_u_6 do
			local v14 = p10.hotbar[v13]
			if type(v14) ~= "table" then
				v14 = nil
			end
			v12[v13] = v14 and {
				["item"] = v14.item,
				["count"] = v14.count
			} or false
		end
		return {
			["v"] = p10.v,
			["hotbar"] = v12,
			["selected"] = p10.selected,
			["head"] = p10.head,
			["body"] = p10.body,
			["ammo"] = table.clone(p10.ammo),
			["ammoPick"] = table.clone(p10.ammoPick)
		}
	end,
	["worn"] = function(p15, p16) -- name: worn
		if p16 == "head" then
			return p15.head
		else
			return p15.body
		end
	end,
	["gained"] = function(p17, p18) -- name: gained
		-- upvalues: (copy) v_u_8, (copy) v_u_35, (copy) v_u_6, (copy) v_u_3
		local v19 = {}
		local v20 = {}
		for _, v21 in v_u_8 do
			local v22 = v_u_35.worn(p18, v21)
			if not v22 or v22 == v_u_35.worn(p17, v21) then
				continue
			end
			table.insert(v19, v21)
			table.insert(v20, v22)
		end
		for v23 = 1, v_u_6 do
			local v24 = p18.hotbar[v23]
			if type(v24) ~= "table" then
				v24 = nil
			end
			local v25 = p17.hotbar[v23]
			if type(v25) ~= "table" then
				v25 = nil
			end
			if not v24 or v25 ~= nil and (v25.item == v24.item and v24.count <= v25.count) then
				continue
			end
			local v26 = ("hotbar%*"):format(v23)
			local v27 = v24.item
			table.insert(v19, v26)
			table.insert(v20, v27)
		end
		local v28 = {}
		for v29, v30 in p18.ammo do
			if (p17.ammo[v29] or 0) >= v30 then
				continue
			end
			table.insert(v28, v29)
		end
		table.sort(v28)
		for _, v34 in v28 do
			local v32 = v_u_3.def(v34)
			local v33 = ("pouch:%*"):format(v34)
			if v32 and (v32.ammo and v32.ammo.kind == v34) then
				local v34 = v32.id
			end
			table.insert(v19, v33)
			table.insert(v20, v34)
		end
		return v19, v20
	end
}
local function v_u_42(p36, p37) -- name: hotbarRoom
	-- upvalues: (copy) v_u_6
	local v38 = 0
	for v39 = 1, v_u_6 do
		local v40 = p36.hotbar[v39]
		if type(v40) ~= "table" then
			v40 = nil
		end
		if v40 then
			if v40.item ~= p37.id then
				continue
			end
			local v41 = p37.stack - v40.count
			v38 = v38 + math.max(0, v41)
		else
			v38 = v38 + p37.stack
		end
	end
	return v38
end
local function v_u_53(p43, p44, p45) -- name: worstOfClass
	-- upvalues: (copy) v_u_6, (copy) v_u_3
	local v46
	if p44 and p44.weapon then
		v46 = p44.weapon.class
	else
		v46 = nil
	end
	if v46 then
		local v47 = (1 / 0)
		local v48 = nil
		for v49 = 1, v_u_6 do
			local v50 = p43.hotbar[v49]
			if type(v50) ~= "table" then
				v50 = nil
			end
			local v51
			if v50 then
				v51 = v_u_3.def(v50.item)
			else
				v51 = nil
			end
			if not v51 then
				continue
			end
			local v52
			if v51 and v51.weapon then
				v52 = v51.weapon.class
			else
				v52 = nil
			end
			if v52 ~= v46 or (v51.rank or 0) >= v47 then
				continue
			end
			v47 = v51.rank or 0
			v48 = v49
		end
		if v48 and (p45 and v47 >= (p44.rank or 0)) then
			return nil
		else
			return v48
		end
	else
		return nil
	end
end
function v_u_35.fits(p54, p55, p56) -- name: fits
	-- upvalues: (copy) v_u_3, (copy) v_u_35, (copy) v_u_2, (copy) v_u_42
	local v57 = v_u_3.def(p55)
	if v57 then
		local v58
		if type(p56) == "number" and (p56 == p56 and (p56 % 1 == 0 and p56 >= 1)) then
			v58 = p56 <= (1 / 0)
		else
			v58 = false
		end
		if v58 then
			if v57.armour then
				local v59 = v_u_35.worn(p54, v57.armour.slot)
				local v60
				if v59 then
					v60 = v_u_3.def(v59)
				else
					v60 = nil
				end
				local v61
				if v60 and v60.armour then
					v61 = v60.armour.reduce
				else
					v61 = nil
				end
				return v61 == nil and true or v57.armour.reduce > v61 + 1e-9
			else
				if not v57.ammo then
					return p56 <= v_u_42(p54, v57)
				end
				local v62 = (p54.ammo[v57.ammo.kind] or 0) + p56
				local v63
				if v57.category == "ammo" then
					local v64 = v57.stack
					local v65 = v_u_2.ammoCap
					v63 = math.min(v64, v65)
				else
					v63 = v57.stack
				end
				return v62 <= v63
			end
		end
	end
	return false
end
local function v_u_73(p66, p67, p68) -- name: giveArmour
	-- upvalues: (copy) v_u_35
	local v69 = p67.armour
	local v70 = {}
	local v71 = v_u_35.worn(p66, v69.slot)
	if v71 then
		table.insert(v70, {
			["item"] = nil,
			["count"] = 1,
			["item"] = v71
		})
	end
	if v69.slot == "head" then
		p66.head = p67.id
	else
		p66.body = p67.id
	end
	if p68 > 1 then
		local v72 = {
			["item"] = p67.id,
			["count"] = p68 - 1
		}
		table.insert(v70, v72)
	end
	p66.v = p66.v + 1
	return {
		["ok"] = true,
		["displaced"] = nil,
		["displaced"] = v70
	}
end
local function v_u_88(p74, p75, p76) -- name: giveAmmo
	-- upvalues: (copy) v_u_2
	local v77 = p75.ammo.kind
	local v78 = p74.ammo[v77] or 0
	local v79
	if p75.category == "ammo" then
		local v80 = p75.stack
		local v81 = v_u_2.ammoCap
		v79 = math.min(v80, v81)
	else
		v79 = p75.stack
	end
	local v82 = v79 - v78
	if v82 <= 0 then
		return {
			["ok"] = false,
			["reason"] = "Full",
			["displaced"] = nil,
			["displaced"] = {}
		}
	end
	local v83 = math.min(v82, p76)
	local v84 = v78 + v83
	local v85 = p74.ammo
	if v84 <= 0 then
		v84 = nil
	end
	v85[v77] = v84
	p74.v = p74.v + 1
	local v86 = {}
	if v83 < p76 then
		local v87 = {
			["item"] = p75.id,
			["count"] = p76 - v83
		}
		table.insert(v86, v87)
	end
	return {
		["ok"] = true,
		["displaced"] = nil,
		["displaced"] = v86
	}
end
local function v_u_114(p89, p90, p91) -- name: giveHotbar
	-- upvalues: (copy) v_u_6, (copy) v_u_2, (copy) v_u_53, (copy) v_u_1
	local v92 = nil
	local v93 = {}
	for v94 = 1, v_u_6 do
		local v95 = p89.hotbar[v94]
		if type(v95) ~= "table" then
			v95 = nil
		end
		if p91 <= 0 or (not v95 or (v95.item ~= p90.id or v95.count >= p90.stack)) then
			continue
		end
		local v96 = p90.stack - v95.count
		local v97 = math.min(p91, v96)
		v95.count = v95.count + v97
		p91 = p91 - v97
		v92 = v92 or v94
	end
	local v98
	if p91 > 0 and p89.selected > 0 then
		local v99 = p89.selected
		local v100 = p89.hotbar[v99]
		if type(v100) ~= "table" then
			v100 = nil
		end
		if not v100 then
			local v101 = p89.selected
			local v102 = p90.stack
			local v103 = math.min(p91, v102)
			p89.hotbar[v101] = {
				["item"] = p90.id,
				["count"] = v103
			}
			p91 = p91 - v103
			v98 = v92 or v101
			v92 = v98
		end
	end
	for v104 = 1, v_u_6 do
		if p91 <= 0 then
			continue
		end
		local v105 = p89.hotbar[v104]
		if type(v105) ~= "table" then
			v105 = nil
		end
		if v105 then
			continue
		end
		local v106 = p90.stack
		local v107 = math.min(p91, v106)
		p89.hotbar[v104] = {
			["item"] = p90.id,
			["count"] = v107
		}
		p91 = p91 - v107
		v98 = v92 or v104
		v92 = v98
	end
	if p91 > 0 and v_u_2.replaceSelected then
		local v108 = v_u_53(p89, p90, true) or v_u_1.weakest(p89.hotbar, p90.id) or (p89.selected <= 0 and 1 or p89.selected)
		local v109 = p89.hotbar[v108]
		if type(v109) ~= "table" then
			v109 = nil
		end
		if not v109 or v109.item ~= p90.id then
			if v109 then
				local v110 = {
					["item"] = v109.item,
					["count"] = v109.count
				}
				table.insert(v93, v110)
			end
			local v111 = p90.stack
			local v112 = math.min(p91, v111)
			p89.hotbar[v108] = {
				["item"] = p90.id,
				["count"] = v112
			}
			p91 = p91 - v112
			v98 = v92 or v108
			v92 = v98
		end
	end
	if p91 > 0 then
		local v113 = {
			["item"] = p90.id,
			["count"] = p91
		}
		table.insert(v93, v113)
	end
	if v92 and (p89.selected == 0 and p90.category == "weapon") then
		p89.selected = v92
	end
	p89.v = p89.v + 1
	return {
		["ok"] = v92 ~= nil,
		["reason"] = not v92 and "Full" or nil,
		["displaced"] = v93,
		["slot"] = v92
	}
end
function v_u_35.give(p115, p116, p117) -- name: give
	-- upvalues: (copy) v_u_3, (copy) v_u_73, (copy) v_u_88, (copy) v_u_114
	local v118 = v_u_3.def(p116)
	if v118 then
		local v119
		if type(p117) == "number" and (p117 == p117 and (p117 % 1 == 0 and p117 >= 1)) then
			v119 = p117 <= 1000000
		else
			v119 = false
		end
		if v119 then
			if v118.armour then
				return v_u_73(p115, v118, p117)
			elseif v118.ammo then
				return v_u_88(p115, v118, p117)
			else
				return v_u_114(p115, v118, p117)
			end
		else
			return {
				["ok"] = false,
				["reason"] = "BadCount",
				["displaced"] = nil,
				["displaced"] = {}
			}
		end
	else
		return {
			["ok"] = false,
			["reason"] = "Unknown",
			["displaced"] = nil,
			["displaced"] = {}
		}
	end
end
function v_u_35.replace(p120, p121, p122, p123) -- name: replace
	-- upvalues: (copy) v_u_3, (copy) v_u_6
	local v124 = v_u_3.def(p122)
	if v124 and not (v124.armour or v124.ammo) then
		local v125 = v_u_6
		local v126
		if type(p121) == "number" and (p121 == p121 and (p121 % 1 == 0 and p121 >= 1)) then
			v126 = p121 <= v125
		else
			v126 = false
		end
		if v126 then
			local v127 = v124.stack
			local v128
			if type(p123) == "number" and (p123 == p123 and (p123 % 1 == 0 and p123 >= 1)) then
				v128 = p123 <= v127
			else
				v128 = false
			end
			if v128 then
				local v129 = p120.hotbar[p121]
				if type(v129) ~= "table" then
					v129 = nil
				end
				if not v129 or v129.item ~= v124.id then
					p120.hotbar[p121] = {
						["item"] = v124.id,
						["count"] = p123
					}
					p120.v = p120.v + 1
					return v129 and {
						["item"] = v129.item,
						["count"] = v129.count
					} or nil
				end
				local v130 = v124.stack - v129.count
				local v131 = math.clamp(v130, 0, p123)
				if v131 > 0 then
					v129.count = v129.count + v131
					p120.v = p120.v + 1
				end
				local v132 = p123 - v131
				return v132 > 0 and {
					["item"] = v124.id,
					["count"] = v132
				} or nil
			end
		end
	end
	return nil
end
function v_u_35.unwear(p133, p134) -- name: unwear
	local v135 = nil
	if p134 == "head" then
		v135 = p133.head
		p133.head = nil
	elseif p134 == "body" then
		v135 = p133.body
		p133.body = nil
	end
	if not v135 then
		return nil
	end
	p133.v = p133.v + 1
	return {
		["item"] = nil,
		["count"] = 1,
		["item"] = v135
	}
end
function v_u_35.kindOf(p136) -- name: kindOf
	-- upvalues: (copy) v_u_3
	local v137 = v_u_3.def(p136)
	if v137 then
		local v138 = v137.weapon
		local v139 = v137.armour
		local v140 = v137.ammo
		if v138 then
			return v138.class
		elseif v139 then
			return v139.slot
		elseif v140 then
			return "ammo:" .. v140.class
		else
			return v137.id
		end
	else
		return nil
	end
end
function v_u_35.better(p141, p142) -- name: better
	-- upvalues: (copy) v_u_3, (copy) v_u_35
	local v143 = v_u_3.def(p141)
	local v144 = v_u_3.def(p142)
	if not v143 or (not v144 or v_u_35.kindOf(p141) ~= v_u_35.kindOf(p142)) then
		return false
	end
	if v143.weapon and v144.weapon then
		return (v143.rank or 0) > (v144.rank or 0)
	end
	local v145 = v143.armour
	local v146 = v144.armour
	if v145 and v146 then
		if v145.reduce > v146.reduce + 1e-9 then
			return true
		end
		local v147 = v145.reduce - v146.reduce
		if math.abs(v147) <= 1e-9 then
			return (v145.regen or 0) > (v146.regen or 0)
		end
	end
	return false
end
local function v_u_152(p148, p149) -- name: carries
	-- upvalues: (copy) v_u_6
	for v150 = 1, v_u_6 do
		local v151 = p148.hotbar[v150]
		if type(v151) ~= "table" then
			v151 = nil
		end
		if not v151 or v151.item ~= p149 then
			continue
		end
		return true
	end
	return false
end
local function v_u_158(p153) -- name: emptySlot
	-- upvalues: (copy) v_u_6
	if p153.selected > 0 then
		local v154 = p153.selected
		local v155 = p153.hotbar[v154]
		if type(v155) ~= "table" then
			v155 = nil
		end
		if not v155 then
			return p153.selected
		end
	end
	for v156 = 1, v_u_6 do
		local v157 = p153.hotbar[v156]
		if type(v157) ~= "table" then
			v157 = nil
		end
		if v157 then
			continue
		end
		return v156
	end
	return nil
end
function v_u_35.upgrades(p159, p160) -- name: upgrades
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_35, (copy) v_u_2, (copy) v_u_53, (copy) v_u_158, (copy) v_u_42, (copy) v_u_1, (copy) v_u_152
	local v_u_161 = {}
	local v162 = {}
	local v_u_163 = {}
	for v164, v165 in p160 do
		local v166
		if type(v165) == "table" then
			local v167 = v165.item
			if type(v167) == "string" then
				v166 = v_u_3.def(v165.item)
			else
				v166 = nil
			end
		else
			v166 = nil
		end
		if not v166 or v165.taken then
			continue
		end
		local v168 = v165.count
		local v169
		if type(v168) == "number" and (v168 == v168 and (v168 % 1 == 0 and v168 >= 1)) then
			v169 = v168 <= 1000000
		else
			v169 = false
		end
		if not v169 then
			continue
		end
		table.insert(v162, v164)
		v_u_163[v164] = (v166.weapon or v166.armour) and 1 or (v166.ammo and 3 or 2)
		local v170 = v165.oneIn
		if type(v170) ~= "number" or v170 ~= v170 then
			v170 = v_u_4.cardFor(v165.item, v165.count).oneIn
		end
		v_u_161[v164] = v170
	end
	table.sort(v162, function(p171, p172)
		-- upvalues: (copy) v_u_163, (copy) v_u_161
		if v_u_163[p171] == v_u_163[p172] then
			if v_u_161[p171] == v_u_161[p172] then
				return p171 < p172
			else
				return v_u_161[p171] > v_u_161[p172]
			end
		else
			return v_u_163[p171] < v_u_163[p172]
		end
	end)
	local v173 = v_u_35.clone(p159)
	local v174 = {}
	local v175 = {}
	for _, v176 in v162 do
		local v177 = p160[v176]
		local v178 = v_u_3.def(v177.item)
		local v179 = v177.count
		local v180 = v178.armour
		local v181 = v178.ammo
		if v180 then
			local v182 = v_u_35.worn(v173, v180.slot)
			if v182 == nil or v_u_35.better(v178.id, v182) then
				v174[v176] = v182 == nil and "new" or "upgrade"
				table.insert(v175, {
					["index"] = nil,
					["action"] = "wear",
					["slot"] = nil,
					["count"] = nil,
					["index"] = v176,
					["count"] = v179
				})
				v_u_35.give(v173, v178.id, v179)
			else
				v174[v176] = "worse"
			end
		elseif v181 then
			local v183
			if v178.category == "ammo" then
				local v184 = v178.stack
				local v185 = v_u_2.ammoCap
				v183 = math.min(v184, v185)
			else
				v183 = v178.stack
			end
			local v186 = v183 - (v173.ammo[v181.kind] or 0)
			if v186 <= 0 then
				v174[v176] = "full"
			else
				local v187 = math.min(v186, v179)
				v174[v176] = "refill"
				table.insert(v175, {
					["index"] = nil,
					["action"] = "refill",
					["slot"] = nil,
					["count"] = nil,
					["index"] = v176,
					["count"] = v187
				})
				v_u_35.give(v173, v178.id, v187)
			end
		else
			local v188, v189, v190, v191
			if v178.weapon then
				local v192
				if v178 == nil or v178.weapon == nil then
					v192 = false
				else
					v192 = v178.weapon.class == "throw"
				end
				if v192 then
					v188 = v_u_42(v173, v178)
					if v188 < v179 and v179 - v188 <= v178.stack then
						v189 = v_u_1.weakest(v173.hotbar, v178.id)
					else
						v189 = nil
					end
					if v179 <= v188 then
						v174[v176] = v_u_152(v173, v178.id) and "refill" or "new"
						v190 = {
							["index"] = nil,
							["action"] = "add",
							["slot"] = nil,
							["count"] = nil,
							["index"] = v176,
							["slot"] = v_u_35.give(v173, v178.id, v179).slot,
							["count"] = v179
						}
						table.insert(v175, v190)
					elseif v189 and v188 == 0 then
						v174[v176] = "upgrade"
						table.insert(v175, {
							["index"] = nil,
							["action"] = "replace",
							["slot"] = nil,
							["count"] = nil,
							["index"] = v176,
							["slot"] = v189,
							["count"] = v179
						})
						v_u_35.replace(v173, v189, v178.id, v179)
					elseif v189 then
						v174[v176] = "upgrade"
						v191 = {
							["index"] = nil,
							["action"] = "add",
							["slot"] = nil,
							["count"] = nil,
							["index"] = v176,
							["slot"] = v_u_35.give(v173, v178.id, v179).slot,
							["count"] = v179
						}
						table.insert(v175, v191)
					else
						v174[v176] = "full"
					end
				else
					local v193 = v_u_53(v173, v178, false)
					local v194
					if v193 then
						v194 = v173.hotbar[v193]
						if type(v194) ~= "table" then
							v194 = nil
						end
					else
						v194 = nil
					end
					if v193 and v194 then
						if v_u_35.better(v178.id, v194.item) then
							v174[v176] = "upgrade"
							table.insert(v175, {
								["index"] = nil,
								["action"] = "replace",
								["slot"] = nil,
								["count"] = nil,
								["index"] = v176,
								["slot"] = v193,
								["count"] = v179
							})
							v_u_35.replace(v173, v193, v178.id, v179)
						else
							v174[v176] = "worse"
						end
					elseif v_u_158(v173) then
						v174[v176] = "new"
						local v195 = {
							["index"] = nil,
							["action"] = "add",
							["slot"] = nil,
							["count"] = nil,
							["index"] = v176,
							["slot"] = v_u_35.give(v173, v178.id, v179).slot,
							["count"] = v179
						}
						table.insert(v175, v195)
					else
						v174[v176] = "full"
					end
				end
			else
				v188 = v_u_42(v173, v178)
				if v188 < v179 and v179 - v188 <= v178.stack then
					v189 = v_u_1.weakest(v173.hotbar, v178.id)
				else
					v189 = nil
				end
				if v179 <= v188 then
					v174[v176] = v_u_152(v173, v178.id) and "refill" or "new"
					v190 = {
						["index"] = nil,
						["action"] = "add",
						["slot"] = nil,
						["count"] = nil,
						["index"] = v176,
						["slot"] = v_u_35.give(v173, v178.id, v179).slot,
						["count"] = v179
					}
					table.insert(v175, v190)
				elseif v189 and v188 == 0 then
					v174[v176] = "upgrade"
					table.insert(v175, {
						["index"] = nil,
						["action"] = "replace",
						["slot"] = nil,
						["count"] = nil,
						["index"] = v176,
						["slot"] = v189,
						["count"] = v179
					})
					v_u_35.replace(v173, v189, v178.id, v179)
				elseif v189 then
					v174[v176] = "upgrade"
					v191 = {
						["index"] = nil,
						["action"] = "add",
						["slot"] = nil,
						["count"] = nil,
						["index"] = v176,
						["slot"] = v_u_35.give(v173, v178.id, v179).slot,
						["count"] = v179
					}
					table.insert(v175, v191)
				else
					v174[v176] = "full"
				end
			end
		end
	end
	return {
		["steps"] = v175,
		["verdicts"] = v174
	}
end
function v_u_35.fromStacks(p196, p197) -- name: fromStacks
	-- upvalues: (copy) v_u_35, (copy) v_u_3, (copy) v_u_2, (copy) v_u_4, (copy) v_u_6
	local v198 = v_u_35.new()
	local v199 = {}
	for v200, v201 in p196 do
		local v202
		if type(v201) == "table" then
			local v203 = v201.item
			if type(v203) == "string" then
				v202 = v_u_3.def(v201.item)
			else
				v202 = nil
			end
		else
			v202 = nil
		end
		if not v202 then
			continue
		end
		local v204 = v201.count
		local v205
		if type(v204) == "number" and (v204 == v204 and (v204 % 1 == 0 and v204 >= 1)) then
			v205 = v204 <= 1000000
		else
			v205 = false
		end
		if not v205 then
			continue
		end
		local v206 = v202.armour
		local v207 = v202.ammo
		if v206 then
			local v208 = v_u_35.worn(v198, v206.slot)
			if v208 ~= nil and not v_u_35.better(v202.id, v208) then
				continue
			end
			if v206.slot == "head" then
				v198.head = v202.id
			else
				v198.body = v202.id
			end
		elseif v207 then
			local v209 = v207.kind
			local v210
			if v202.category == "ammo" then
				local v211 = v202.stack
				local v212 = v_u_2.ammoCap
				v210 = math.min(v211, v212)
			else
				v210 = v202.stack
			end
			local v213 = (v198.ammo[v207.kind] or 0) + v201.count
			local v214 = math.min(v210, v213)
			local v215 = v198.ammo
			if v214 <= 0 then
				v214 = nil
			end
			v215[v209] = v214
		else
			local v216 = v201.count
			local v217 = v202.stack
			local v218 = math.min(v216, v217)
			local v219 = {
				["item"] = v202.id,
				["count"] = v218,
				["oneIn"] = v_u_4.cardFor(v202.id, v218).oneIn,
				["order"] = v200
			}
			table.insert(v199, v219)
		end
	end
	table.sort(v199, function(p220, p221)
		if p220.oneIn == p221.oneIn then
			return p220.order < p221.order
		else
			return p220.oneIn > p221.oneIn
		end
	end)
	local v222 = #v199
	local v223 = v_u_6
	for v224 = 1, math.min(v222, v223) do
		v198.hotbar[v224] = {
			["item"] = v199[v224].item,
			["count"] = v199[v224].count
		}
	end
	if p197 then
		for v225 = 1, v_u_6 do
			local v226 = v198.hotbar[v225]
			if type(v226) ~= "table" then
				v226 = nil
			end
			if not v226 or v226.item ~= p197 then
				continue
			end
			v198.selected = v225
			return v198
		end
	end
	return v198
end
function v_u_35.take(p227, p228, p229) -- name: take
	-- upvalues: (copy) v_u_6
	local v230 = v_u_6
	local v231
	if type(p228) == "number" and (p228 == p228 and (p228 % 1 == 0 and p228 >= 1)) then
		v231 = p228 <= v230
	else
		v231 = false
	end
	if not v231 then
		return nil
	end
	local v232 = p227.hotbar[p228]
	if type(v232) ~= "table" then
		v232 = nil
	end
	if not v232 then
		return nil
	end
	if p229 == nil then
		v235 = v232.count
		v232.count = v232.count - v235
		if v232.count <= 0 then
			p227.hotbar[p228] = false
		end
		p227.v = p227.v + 1
		return {
			["item"] = v232.item,
			["count"] = v235
		}
	end
	local v233
	if type(p229) == "number" and (p229 == p229 and (p229 % 1 == 0 and p229 >= 1)) then
		v233 = p229 <= (1 / 0)
	else
		v233 = false
	end
	if not v233 then
		v235 = v232.count
		v232.count = v232.count - v235
		if v232.count <= 0 then
			p227.hotbar[p228] = false
		end
		p227.v = p227.v + 1
		return {
			["item"] = v232.item,
			["count"] = v235
		}
	end
	local v234 = v232.count
	local v235 = math.min(p229, v234)
	v232.count = v232.count - v235
	if v232.count <= 0 then
		p227.hotbar[p228] = false
	end
	p227.v = p227.v + 1
	return {
		["item"] = v232.item,
		["count"] = v235
	}
end
function v_u_35.select(p236, p237) -- name: select
	-- upvalues: (copy) v_u_6
	local v238 = v_u_6
	local v239
	if type(p237) == "number" and (p237 == p237 and (p237 % 1 == 0 and p237 >= 0)) then
		v239 = p237 <= v238
	else
		v239 = false
	end
	if not v239 then
		return false
	end
	if p236.selected ~= p237 then
		p236.selected = p237
		p236.v = p236.v + 1
	end
	return true
end
local function v_u_244(p240, p241) -- name: mergeable
	-- upvalues: (copy) v_u_3
	if not p240 or (not p241 or p240.item ~= p241.item) then
		return nil
	end
	local v242 = v_u_3.def(p240.item)
	if v242 and v242.stack > 1 then
		if v242.category == "food" or v242.category == "tool" then
			return v242
		else
			local v243
			if v242 == nil or v242.weapon == nil then
				v243 = false
			else
				v243 = v242.weapon.class == "throw"
			end
			if v243 then
				return v242
			else
				return nil
			end
		end
	else
		return nil
	end
end
function v_u_35.swap(p245, p246, p247, p248) -- name: swap
	-- upvalues: (copy) v_u_6, (copy) v_u_244
	local v249 = v_u_6
	local v250
	if type(p246) == "number" and (p246 == p246 and (p246 % 1 == 0 and p246 >= 1)) then
		v250 = p246 <= v249
	else
		v250 = false
	end
	if v250 then
		local v251 = v_u_6
		local v252
		if type(p247) == "number" and (p247 == p247 and (p247 % 1 == 0 and p247 >= 1)) then
			v252 = p247 <= v251
		else
			v252 = false
		end
		if v252 and p246 ~= p247 then
			if p248 == true then
				local v253 = p245.hotbar[p246]
				if type(v253) ~= "table" then
					v253 = nil
				end
				local v254 = p245.hotbar[p247]
				if type(v254) ~= "table" then
					v254 = nil
				end
				local v255 = v_u_244(v253, v254)
				if v255 and (v253 and v254) then
					local v256 = v255.stack - v254.count
					local v257 = v253.count
					local v258 = math.clamp(v256, 0, v257)
					if v258 <= 0 then
						return false
					end
					v254.count = v254.count + v258
					v253.count = v253.count - v258
					if v253.count <= 0 then
						p245.hotbar[p246] = false
						if p245.selected == p246 then
							p245.selected = p247
						end
					end
					p245.v = p245.v + 1
					return true
				end
			end
			local v259 = p245.hotbar
			local v260 = p245.hotbar
			local v261 = p245.hotbar[p247]
			local v262 = p245.hotbar[p246]
			v259[p246] = v261
			v260[p247] = v262
			if p245.selected == p246 then
				p245.selected = p247
			elseif p245.selected == p247 then
				p245.selected = p246
			end
			p245.v = p245.v + 1
			return true
		end
	end
	return false
end
function v_u_35.held(p263) -- name: held
	local v264 = p263.selected
	local v265
	if v264 > 0 then
		v265 = p263.hotbar[v264]
		if type(v265) ~= "table" then
			v265 = nil
		end
	else
		v265 = nil
	end
	if v265 then
		return v265.item, v264
	else
		return nil, v264
	end
end
function v_u_35.removeHeld(p266) -- name: removeHeld
	-- upvalues: (copy) v_u_35
	local v267, v268 = v_u_35.held(p266)
	if v267 then
		return v_u_35.take(p266, v268, 1)
	else
		return nil
	end
end
function v_u_35.ammoKind(p269, p270) -- name: ammoKind
	-- upvalues: (copy) v_u_3
	local v271 = v_u_3.ammoBest[p270]
	if not v271 then
		return nil
	end
	local v272 = p269.ammoPick[p270]
	if v272 ~= nil and (p269.ammo[v272] or 0) > 0 then
		return v272
	end
	for _, v273 in v271 do
		if (p269.ammo[v273] or 0) <= 0 then
			continue
		end
		return v273
	end
	return nil
end
function v_u_35.ammoCount(p274, p275) -- name: ammoCount
	-- upvalues: (copy) v_u_35
	local v276 = v_u_35.ammoKind(p274, p275)
	return v276 == nil and 0 or (p274.ammo[v276] or 0)
end
function v_u_35.ammoTotal(p277, p278) -- name: ammoTotal
	-- upvalues: (copy) v_u_3
	local v279 = 0
	for _, v280 in v_u_3.ammoFor[p278] or {} do
		v279 = v279 + (p277.ammo[v280] or 0)
	end
	return v279
end
function v_u_35.useAmmo(p281, p282) -- name: useAmmo
	-- upvalues: (copy) v_u_35
	local v283 = v_u_35.ammoKind(p281, p282)
	if v283 == nil then
		return nil
	end
	local v284 = (p281.ammo[v283] or 0) - 1
	local v285 = p281.ammo
	local v286
	if v284 > 0 then
		v286 = v284
	else
		v286 = nil
	end
	v285[v283] = v286
	local v287 = p281.ammoPick
	if v284 <= 0 and v287[p282] == v283 then
		v287[p282] = nil
	end
	p281.v = p281.v + 1
	return v283
end
function v_u_35.pickAmmo(p288, p289, p290) -- name: pickAmmo
	-- upvalues: (copy) v_u_3
	local v291 = v_u_3.ammoFor[p289]
	if not v291 or (not table.find(v291, p290) or (p288.ammo[p290] or 0) <= 0) then
		return false
	end
	local v292 = p288.ammoPick
	if v292[p289] ~= p290 then
		v292[p289] = p290
		p288.v = p288.v + 1
	end
	return true
end
function v_u_35.consumeFood(p293, p294) -- name: consumeFood
	-- upvalues: (copy) v_u_6, (copy) v_u_3, (copy) v_u_35
	local v295 = v_u_6
	local v296
	if type(p294) == "number" and (p294 == p294 and (p294 % 1 == 0 and p294 >= 1)) then
		v296 = p294 <= v295
	else
		v296 = false
	end
	if v296 then
		local v297 = p293.hotbar[p294]
		if type(v297) ~= "table" then
			v297 = nil
		end
		local v298
		if v297 then
			v298 = v_u_3.def(v297.item)
		else
			v298 = nil
		end
		if v297 and (v298 and v298.food) then
			local v299 = v_u_35.take(p293, p294, 1)
			if v299 then
				return v299.item
			else
				return nil
			end
		else
			return nil
		end
	else
		return nil
	end
end
function v_u_35.takeAll(p300) -- name: takeAll
	-- upvalues: (copy) v_u_6, (copy) v_u_8, (copy) v_u_35, (copy) v_u_7, (copy) v_u_3
	local v301 = {}
	for v302 = 1, v_u_6 do
		local v303 = p300.hotbar[v302]
		if type(v303) ~= "table" then
			v303 = nil
		end
		if v303 then
			local v304 = {
				["item"] = v303.item,
				["count"] = v303.count
			}
			table.insert(v301, v304)
		end
		p300.hotbar[v302] = false
	end
	for _, v305 in v_u_8 do
		local v306 = v_u_35.worn(p300, v305)
		if not v306 then
			continue
		end
		table.insert(v301, {
			["item"] = nil,
			["count"] = 1,
			["item"] = v306
		})
	end
	p300.head = nil
	p300.body = nil
	for _, v307 in v_u_7 do
		for _, v308 in v_u_3.ammoFor[v307] or {} do
			local v309 = p300.ammo[v308] or 0
			if v309 <= 0 then
				continue
			end
			local v310 = {
				["item"] = v_u_3.ammoItem[v308],
				["count"] = v309
			}
			table.insert(v301, v310)
		end
	end
	p300.ammo = {}
	p300.ammoPick = {}
	p300.selected = 0
	p300.v = p300.v + 1
	return v301
end
function v_u_35.pinOf(p311) -- name: pinOf
	-- upvalues: (copy) v_u_3
	local v312 = p311.hotbar[1]
	if type(v312) ~= "table" then
		v312 = nil
	end
	local v313
	if v312 then
		v313 = v_u_3.def(v312.item)
	else
		v313 = nil
	end
	if v313 and v313.weapon then
		return v313.weapon.class
	else
		return nil
	end
end
local function v_u_318(p314, p315, p316) -- name: firstKey
	-- upvalues: (copy) v_u_3, (copy) v_u_35
	local v317 = v_u_3.ammoFor[p316] ~= nil
	return {
		(not v317 or v_u_35.ammoTotal(p314, p316) > 0) and 1 or 0,
		v_u_3.tierIndex(p315.tier),
		v317 and 0 or 1,
		p315.rank or 0
	}
end
function v_u_35.firstWeapon(p319, p320) -- name: firstWeapon
	-- upvalues: (copy) v_u_6, (copy) v_u_3, (copy) v_u_318
	local v321 = nil
	if p320 ~= nil then
		for v322 = 1, v_u_6 do
			local v323 = p319.hotbar[v322]
			if type(v323) ~= "table" then
				v323 = nil
			end
			if not v323 then
				continue
			end
			local v324 = v_u_3.def(v323.item)
			local v325
			if v324 and v324.weapon then
				v325 = v324.weapon.class
			else
				v325 = nil
			end
			if v325 ~= p320 then
				continue
			end
			v321 = p320
		end
	end
	local v326 = nil
	local v327 = nil
	for v328 = 1, v_u_6 do
		local v329 = p319.hotbar[v328]
		if type(v329) ~= "table" then
			v329 = nil
		end
		local v330
		if v329 then
			v330 = v_u_3.def(v329.item)
		else
			v330 = nil
		end
		local v331
		if v330 and v330.weapon then
			v331 = v330.weapon.class
		else
			v331 = nil
		end
		if not v330 or (not v331 or (v331 == "throw" or v321 ~= nil and v331 ~= v321)) then
			continue
		end
		local v332 = v_u_318(p319, v330, v331)
		if v326 ~= nil then
			for v333 = 1, #v332 do
				if v332[v333] == v326[v333] then
					continue
				end
				v334 = v332[v333] > v326[v333]
			end
			local v334 = false
			if not v334 then
				break
			end
		end
		v327 = v328
		v326 = v332
	end
	return v327
end
function v_u_35.bestFirst(p335, p336) -- name: bestFirst
	-- upvalues: (copy) v_u_35
	local v337 = v_u_35.firstWeapon(p335, p336)
	if v337 == nil or v337 == 1 then
		return false
	else
		return v_u_35.swap(p335, v337, 1)
	end
end
function v_u_35.armourReduce(p338) -- name: armourReduce
	-- upvalues: (copy) v_u_3, (copy) v_u_5
	local v339 = p338.head
	local v340
	if v339 then
		v340 = v_u_3.def(v339)
	else
		v340 = nil
	end
	local v341
	if v340 and v340.armour then
		v341 = v340.armour.reduce
	else
		v341 = nil
	end
	local v342 = v341 or 0
	local v343 = p338.body
	local v344
	if v343 then
		v344 = v_u_3.def(v343)
	else
		v344 = nil
	end
	local v345
	if v344 and v344.armour then
		v345 = v344.armour.reduce
	else
		v345 = nil
	end
	local v346 = v342 + (v345 or 0)
	local v347 = v_u_5.armourCap
	return math.min(v346, v347)
end
function v_u_35.armourRegen(p348) -- name: armourRegen
	-- upvalues: (copy) v_u_3
	local v349 = p348.head
	local v350
	if v349 then
		v350 = v_u_3.def(v349)
	else
		v350 = nil
	end
	local v351 = not (v350 and (v350.armour and v350.armour.regen)) and 0 or v350.armour.regen
	local v352 = p348.body
	local v353
	if v352 then
		v353 = v_u_3.def(v352)
	else
		v353 = nil
	end
	return v351 + (not (v353 and (v353.armour and v353.armour.regen)) and 0 or v353.armour.regen)
end
return v_u_35