require("./HudLayout")
require("../Types/Inventory")
require("../Types/Items")
local v_u_1 = require("../Config/Items")
local v_u_2 = require("../Config/Hud")
local v_u_3 = require("./Loot")
local v_u_4 = {
	["HEAD"] = 7,
	["BODY"] = 8,
	["AMMO"] = 10,
	["OUTSIDE"] = -1
}
local v_u_5 = v_u_2.inventory
local function v_u_13(p6, p7, p8, p9, p10) -- name: row
	local v11 = {}
	for v12 = 1, p10 do
		v11[v12] = {
			["x"] = p6 + (v12 - 1) * (p8 + p9),
			["y"] = p7,
			["w"] = p8,
			["h"] = p8
		}
	end
	return v11
end
local function v_u_24(p14, p15, p16) -- name: headerOf
	-- upvalues: (copy) v_u_5, (copy) v_u_2
	local v17 = {
		["x"] = p14.x,
		["y"] = p14.y,
		["w"] = p14.w,
		["h"] = p15
	}
	local v18 = {
		["x"] = p14.x + p16,
		["y"] = p14.y,
		["w"] = v_u_5.titleW,
		["h"] = p15
	}
	local v19 = {
		["x"] = nil,
		["y"] = nil,
		["w"] = 56,
		["h"] = 56,
		["x"] = p14.x + p14.w - 8 - 56,
		["y"] = p14.y + (p15 - 56) / 2
	}
	local v20 = v_u_2.bag.cap
	local v21 = {
		["x"] = v19.x - v_u_5.capGap - v20.w,
		["y"] = p14.y + (p15 - v20.h) / 2,
		["w"] = v20.w,
		["h"] = v20.h
	}
	local v22 = v18.x + v18.w + 12
	local v23 = v21.x - 12 - v22
	return v17, v18, v19, v21, v_u_5.hintMin <= v23 and {
		["x"] = v22,
		["y"] = p14.y,
		["w"] = v23,
		["h"] = p15
	} or nil
end
local function v_u_31(p25, p26, p27, p28) -- name: chips
	-- upvalues: (copy) v_u_5
	local v29 = {}
	for v30 = 1, v_u_5.ammo.max do
		v29[v30] = {
			["x"] = p25 + (v30 - 1) * (p27 + v_u_5.ammo.gap),
			["y"] = p26,
			["w"] = p27,
			["h"] = p28
		}
	end
	return v29
end
local function v_u_83(p32) -- name: stacked
	-- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_24, (copy) v_u_13, (copy) v_u_31
	local v33 = p32.w
	local v34 = p32.h
	local v35 = p32.insets
	local v36 = p32.touch
	local v37 = v_u_5.pad
	local v38 = v_u_5.slots.gap
	local v39
	if v36 then
		v39 = v_u_5.slots.touch
	else
		v39 = v_u_5.slots.pc
	end
	local v40 = v_u_5.worn.slot
	local v41
	if v36 then
		v41 = v_u_5.ammo.wTouch
	else
		v41 = v_u_5.ammo.w
	end
	local v42
	if v36 then
		v42 = v_u_5.ammo.hTouch
	else
		v42 = v_u_5.ammo.h
	end
	local v43
	if v36 then
		v43 = v_u_5.drop.wTouch
	else
		v43 = v_u_5.drop.w
	end
	local v44
	if v36 then
		v44 = v_u_5.drop.hTouch
	else
		v44 = v_u_5.drop.h
	end
	local v45 = v_u_5.label
	local v46 = 6 * v39 + 5 * v38
	local v47 = v_u_5.ammo.max * v41 + (v_u_5.ammo.max - 1) * v_u_5.ammo.gap
	local v48 = 2 * v40 + v_u_5.worn.gap
	local v49 = math.max(v46, v47, v48)
	local v50 = v_u_5.width
	local v51 = v37 + v_u_5.figure.w + v37 + v49 + v37
	local v52 = math.max(v50, v51)
	local v53 = v45.h + v40 + v45.gap + (v45.h + v39) + v45.gap + (v45.h + v42)
	local v54 = v_u_5.header + v_u_5.top + v53 + v_u_5.infoGap + v44 + v37
	local v55 = v33 - v35.left - v35.right
	local v56 = v34 - v35.top - v35.bottom
	if v55 - 2 * v_u_2.layout.edge < v52 or v56 - 2 * v_u_2.layout.edge < v54 then
		return nil
	end
	local v57 = {
		["x"] = v35.left + (v55 - v52) / 2,
		["y"] = v35.top + (v56 - v54) / 2,
		["w"] = v52,
		["h"] = v54
	}
	local v58, v59, v60, v61, v62 = v_u_24(v57, v_u_5.header, v37)
	local v63 = v57.y + v_u_5.header + v_u_5.top
	local v64 = v57.y + v57.h - v37
	local v65 = {
		["x"] = v57.x + v37,
		["y"] = v63,
		["w"] = v_u_5.figure.w,
		["h"] = v64 - v63
	}
	local v66 = v65.x + v65.w + v37
	local v67 = v66 + (v57.x + v57.w - v37 - v66 - v46) / 2
	local v68 = v67 + v46
	local v69 = {
		["x"] = v67,
		["y"] = v63,
		["w"] = v46,
		["h"] = v45.h
	}
	local v70 = v63 + v45.h
	local v71 = v_u_5.worn.gap
	local v72 = {
		{
			["x"] = v67 + (v40 + v71) * 0,
			["y"] = v70,
			["w"] = v40,
			["h"] = v40
		},
		{
			["x"] = v67 + (v40 + v71) * 1,
			["y"] = v70,
			["w"] = v40,
			["h"] = v40
		}
	}
	local v73 = v63 + v45.h + v40 + v45.gap
	local v74 = {
		["x"] = v67,
		["y"] = v73,
		["w"] = v46,
		["h"] = v45.h
	}
	local v75 = v_u_13(v67, v73 + v45.h, v39, v38, 6)
	local v76 = v73 + v45.h + v39 + v45.gap
	local v77 = {
		["x"] = v67,
		["y"] = v76,
		["w"] = v46,
		["h"] = v45.h
	}
	local v78 = v_u_31(v67, v76 + v45.h, v41, v42)
	local v79 = {
		["x"] = v68 - v43,
		["y"] = v64 - v44,
		["w"] = v43,
		["h"] = v44
	}
	local v80 = {
		["x"] = v67,
		["y"] = v79.y,
		["w"] = v79.x - v_u_5.info.gap - v67,
		["h"] = v44
	}
	local v81 = v_u_5.figure
	local v82 = {
		["compact"] = false,
		["touch"] = nil,
		["panel"] = nil,
		["header"] = nil,
		["title"] = nil,
		["hint"] = nil,
		["cap"] = nil,
		["close"] = nil,
		["figure"] = nil,
		["share"] = nil,
		["wornLabel"] = nil,
		["worn"] = nil,
		["hotbarLabel"] = nil,
		["slots"] = nil,
		["slot"] = nil,
		["ammoLabel"] = nil,
		["ammo"] = nil,
		["info"] = nil,
		["drop"] = nil,
		["dropCap"] = nil,
		["targets"] = nil,
		["touch"] = v36,
		["panel"] = v57,
		["header"] = v58,
		["title"] = v59,
		["hint"] = v62,
		["cap"] = v61,
		["close"] = v60,
		["figure"] = v65,
		["share"] = {
			["x"] = v65.x,
			["y"] = v65.y + v65.h - v81.shareH - 6,
			["w"] = v65.w,
			["h"] = v81.shareH
		},
		["wornLabel"] = v69,
		["worn"] = v72,
		["hotbarLabel"] = v74,
		["slots"] = v75,
		["slot"] = v39,
		["ammoLabel"] = v77,
		["ammo"] = v78,
		["info"] = v80,
		["drop"] = v79,
		["dropCap"] = {
			["x"] = v79.x + 6,
			["y"] = v79.y + 6,
			["w"] = v_u_5.drop.cap.w,
			["h"] = v_u_5.drop.cap.h
		},
		["targets"] = {}
	}
	return v82
end
local function v_u_148(p84) -- name: compactForm
	-- upvalues: (copy) v_u_5, (copy) v_u_24, (copy) v_u_13, (copy) v_u_31
	local v85 = p84.w
	local v86 = p84.h
	local v87 = p84.insets
	local v88 = p84.touch
	local v89 = v_u_5.padCompact
	local v90 = v_u_5.slots.gap
	local v91 = v_u_5.inset
	local v92 = v87.left + v91
	local v93 = v87.top + v91
	local v94 = v85 - v87.left - v87.right - 2 * v91
	local v95 = math.max(v94, 0)
	local v96 = v86 - v87.top - v87.bottom - 2 * v91
	local v97 = {
		["x"] = v92,
		["y"] = v93,
		["w"] = v95,
		["h"] = math.max(v96, 0)
	}
	local v98, v99, v100, v101, v102 = v_u_24(v97, v_u_5.headerCompact, v89)
	local v103 = v_u_5.label
	local v104 = v97.y + v_u_5.headerCompact + v_u_5.topCompact
	local v105 = v97.y + v97.h - v89
	local v106
	if v88 then
		v106 = v_u_5.slots.touch
	else
		v106 = v_u_5.slots.pc
	end
	local v107 = v_u_5.figure
	local v108 = v107.wCompact
	local v109 = v97.x + v89 + v108 + v89
	local v110 = v97.x + v97.w - v89 - v109
	local v111 = (v110 - 6 * v90 - v_u_5.wornGap) / 8
	local v112 = math.floor(v111)
	local v113 = v_u_5.slots.min
	local v114 = math.clamp(v112, v113, v106)
	if v114 < v107.keepSlot then
		v108 = v107.wSmall
		local v115 = v97.x + v89 + v108 + v89
		v110 = v97.x + v97.w - v89 - v115
		local v116 = (v110 - 6 * v90 - v_u_5.wornGap) / 8
		local v117 = math.floor(v116)
		local v118 = v_u_5.slots.min
		v114 = math.clamp(v117, v118, v106)
	end
	local v119 = v97.x + v89
	local v120 = v107.h
	local v121 = v105 - v104
	local v122 = {
		["x"] = v119,
		["y"] = v104,
		["w"] = v108,
		["h"] = math.min(v120, v121)
	}
	local v123 = v122.x + v122.w + v89
	local v124 = v114 * 8 + 6 * v90 + v_u_5.wornGap
	local v125 = v110 - v124
	local v126 = v123 + math.max(v125, 0) / 2
	local v127 = v126 + v124
	local v128 = {
		["x"] = v126,
		["y"] = v104,
		["w"] = v114 * 2 + v90,
		["h"] = v103.hCompact
	}
	local v129 = v104 + v103.hCompact
	local v130 = {
		{
			["x"] = v126 + (v114 + v90) * 0,
			["y"] = v129,
			["w"] = v114,
			["h"] = v114
		},
		{
			["x"] = v126 + (v114 + v90) * 1,
			["y"] = v129,
			["w"] = v114,
			["h"] = v114
		}
	}
	local v131 = v126 + v114 * 2 + v90 + v_u_5.wornGap
	local v132 = {
		["x"] = v131,
		["y"] = v104,
		["w"] = v114 * 6 + 5 * v90,
		["h"] = v103.hCompact
	}
	local v133 = v_u_13(v131, v104 + v103.hCompact, v114, v90, 6)
	local v134
	if v88 then
		v134 = v_u_5.ammo.wTouch
	else
		v134 = v_u_5.ammo.w
	end
	local v135
	if v88 then
		v135 = v_u_5.ammo.hTouch
	else
		v135 = v_u_5.ammo.h
	end
	local v136
	if v88 then
		v136 = v_u_5.drop.wTouch
	else
		v136 = v_u_5.drop.w
	end
	local v137
	if v88 then
		v137 = v_u_5.drop.hTouch
	else
		v137 = v_u_5.drop.h
	end
	local v138 = {
		["x"] = v127 - v136,
		["y"] = v105 - v137,
		["w"] = v136,
		["h"] = v137
	}
	local v139 = v104 + v103.hCompact + v114
	local v140 = v103.hCompact + v135
	local v141 = v139 + v103.gapCompact
	local v142 = v139 + (v138.y - v139 - v140) / 2
	local v143 = math.max(v141, v142)
	local v144 = {
		["x"] = v126,
		["y"] = v143,
		["w"] = v124,
		["h"] = v103.hCompact
	}
	local v145 = v_u_31(v126, v143 + v103.hCompact, v134, v135)
	local v146 = {
		["x"] = v126,
		["y"] = v138.y,
		["w"] = v138.x - v_u_5.info.gap - v126,
		["h"] = v137
	}
	local v147 = {
		["compact"] = true,
		["touch"] = nil,
		["panel"] = nil,
		["header"] = nil,
		["title"] = nil,
		["hint"] = nil,
		["cap"] = nil,
		["close"] = nil,
		["figure"] = nil,
		["share"] = nil,
		["wornLabel"] = nil,
		["worn"] = nil,
		["hotbarLabel"] = nil,
		["slots"] = nil,
		["slot"] = nil,
		["ammoLabel"] = nil,
		["ammo"] = nil,
		["info"] = nil,
		["drop"] = nil,
		["dropCap"] = nil,
		["targets"] = nil,
		["touch"] = v88,
		["panel"] = v97,
		["header"] = v98,
		["title"] = v99,
		["hint"] = v102,
		["cap"] = v101,
		["close"] = v100,
		["figure"] = v122,
		["share"] = {
			["x"] = v122.x,
			["y"] = v122.y + v122.h - v107.shareH - 6,
			["w"] = v122.w,
			["h"] = v107.shareH
		},
		["wornLabel"] = v128,
		["worn"] = v130,
		["hotbarLabel"] = v132,
		["slots"] = v133,
		["slot"] = v114,
		["ammoLabel"] = v144,
		["ammo"] = v145,
		["info"] = v146,
		["drop"] = v138,
		["dropCap"] = {
			["x"] = v138.x + 6,
			["y"] = v138.y + 6,
			["w"] = v_u_5.drop.cap.w,
			["h"] = v_u_5.drop.cap.h
		},
		["targets"] = {}
	}
	return v147
end
function v_u_4.layout(p149, p150) -- name: layout
	-- upvalues: (copy) v_u_83, (copy) v_u_148
	local v151
	if p150 then
		v151 = nil
	else
		v151 = v_u_83(p149)
	end
	local v152 = v151 or v_u_148(p149)
	local v153 = {}
	for _, v154 in v152.slots do
		table.insert(v153, v154)
	end
	for _, v155 in v152.worn do
		table.insert(v153, v155)
	end
	for _, v156 in v152.ammo do
		table.insert(v153, v156)
	end
	local v157 = v152.drop
	table.insert(v153, v157)
	local v158 = v152.close
	table.insert(v153, v158)
	v152.targets = v153
	return v152
end
function v_u_4.filled(p159, p160) -- name: filled
	-- upvalues: (copy) v_u_4
	local v161
	if p160 >= 1 then
		v161 = p160 <= 6
	else
		v161 = false
	end
	if v161 then
		local v162
		if p159 == nil or (p160 < 1 or p160 > 6) then
			v162 = nil
		else
			v162 = p159.hotbar[p160]
			if type(v162) ~= "table" then
				v162 = nil
			end
		end
		return v162 ~= nil
	end
	if p160 ~= v_u_4.HEAD and p160 ~= v_u_4.BODY then
		return false
	end
	local v163
	if p159 == nil then
		v163 = nil
	elseif p160 == v_u_4.HEAD then
		v163 = p159.head
	elseif p160 == v_u_4.BODY then
		v163 = p159.body
	else
		v163 = nil
	end
	return v163 ~= nil
end
local v_u_164 = table.freeze({
	["kind"] = "none"
})
function v_u_4.dropOf(p165, p166, p167) -- name: dropOf
	-- upvalues: (copy) v_u_4, (copy) v_u_164, (copy) v_u_5
	if not v_u_4.filled(p166, p165) then
		return v_u_164
	end
	if p167 then
		return {
			["kind"] = "refuse",
			["reason"] = nil,
			["at"] = nil,
			["reason"] = v_u_5.drop.frozen,
			["at"] = p165
		}
	end
	local v168
	if p165 >= 1 then
		v168 = p165 <= 6
	else
		v168 = false
	end
	return v168 and {
		["kind"] = "drop",
		["slot"] = nil,
		["slot"] = p165
	} or {
		["kind"] = "unwear",
		["armour"] = nil,
		["armour"] = p165 == v_u_4.HEAD and "head" or "body"
	}
end
function v_u_4.resolve(p169, p170, p171, p172) -- name: resolve
	-- upvalues: (copy) v_u_4, (copy) v_u_164, (copy) v_u_5
	if not v_u_4.filled(p171, p169) or p169 == p170 then
		return v_u_164
	end
	if p170 == v_u_4.OUTSIDE then
		return v_u_4.dropOf(p169, p171, p172)
	end
	local v173
	if p169 >= 1 then
		v173 = p169 <= 6
	else
		v173 = false
	end
	if v173 then
		local v174
		if p170 >= 1 then
			v174 = p170 <= 6
		else
			v174 = false
		end
		if v174 then
			return {
				["kind"] = "swap",
				["a"] = nil,
				["b"] = nil,
				["a"] = p169,
				["b"] = p170
			}
		end
	end
	local v175
	if p169 ~= v_u_4.HEAD and p169 ~= v_u_4.BODY then
		if p169 >= 1 then
			v175 = p169 <= 6
		else
			v175 = false
		end
		if not v175 or p170 ~= v_u_4.HEAD and p170 ~= v_u_4.BODY then
			return v_u_164
		end
		return {
			["kind"] = "refuse",
			["reason"] = nil,
			["at"] = nil,
			["reason"] = v_u_5.refuse.text,
			["at"] = p170
		}
	end
	local v176
	if p170 >= 1 then
		v176 = p170 <= 6
	else
		v176 = false
	end
	if v176 then
		return {
			["kind"] = "refuse",
			["reason"] = nil,
			["at"] = nil,
			["reason"] = v_u_5.refuse.text,
			["at"] = p170
		}
	end
	if p169 >= 1 then
		v175 = p169 <= 6
	else
		v175 = false
	end
	if not v175 or p170 ~= v_u_4.HEAD and p170 ~= v_u_4.BODY then
		return v_u_164
	end
	return {
		["kind"] = "refuse",
		["reason"] = nil,
		["at"] = nil,
		["reason"] = v_u_5.refuse.text,
		["at"] = p170
	}
end
function v_u_4.press(p177, p178, p179, p180) -- name: press
	-- upvalues: (copy) v_u_4
	local v181
	if p178 >= 1 then
		v181 = p178 <= 6
	else
		v181 = false
	end
	if v181 or (p178 == v_u_4.HEAD or p178 == v_u_4.BODY) then
		if p177 == 0 or not v_u_4.filled(p179, p177) then
			return not v_u_4.filled(p179, p178) and 0 or p178, nil
		elseif p177 == p178 then
			return 0, nil
		else
			local v182 = v_u_4.resolve(p177, p178, p179, p180)
			if v182.kind == "refuse" then
				return p177, v182
			else
				return 0, v182
			end
		end
	else
		return p177, nil
	end
end
function v_u_4.rows(p183, p184) -- name: rows
	-- upvalues: (copy) v_u_5, (copy) v_u_4
	local v185 = v_u_5.ammo.max
	local v186 = {}
	local v187 = {
		1,
		2,
		3,
		4,
		5,
		6
	}
	for v188 = 1, math.clamp(p183, 0, v185) do
		v186[v188] = v_u_4.AMMO + v188
	end
	local v189 = {}
	if p184 then
		local v190 = {
			v_u_4.HEAD,
			v_u_4.BODY,
			1,
			2,
			3,
			4,
			5,
			6
		}
		table.insert(v189, v190)
	else
		local v191 = { v_u_4.HEAD, v_u_4.BODY }
		table.insert(v189, v191)
		table.insert(v189, v187)
	end
	if #v186 > 0 then
		table.insert(v189, v186)
	end
	return v189
end
function v_u_4.step(p192, p193, p194, p195) -- name: step
	local v196 = 0
	local v197 = 0
	for v198, v199 in p192 do
		local v200 = table.find(v199, p193)
		if not v200 then
			continue
		end
		v197 = v200
		v196 = v198
	end
	if v196 == 0 then
		return 1
	end
	if p195 == 0 then
		if p194 == 0 then
			return p193
		end
		local v201 = p192[v196]
		local v202 = v197 + (p194 > 0 and 1 or -1)
		local v203 = #v201
		return v201[math.clamp(v202, 1, v203)]
	end
	local v204 = v196 + (p195 > 0 and 1 or -1)
	local v205 = #p192
	local v206 = math.clamp(v204, 1, v205)
	if v206 == v196 then
		return p193
	end
	local v207 = p192[v196]
	local v208 = p192[v206]
	local v209 = (#v207 <= 1 and 0 or (v197 - 1) / (#v207 - 1)) * (#v208 - 1) + 0.5
	local v210 = math.floor(v209) + 1
	local v211 = #v208
	return v208[math.clamp(v210, 1, v211)]
end
function v_u_4.ammoKinds(p212) -- name: ammoKinds
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	local v213 = {}
	if p212 == nil then
		return v213
	end
	for _, v214 in { "bow", "blowgun" } do
		for _, v215 in v_u_1.ammoFor[v214] or {} do
			local v216 = p212.ammo[v215]
			if type(v216) ~= "number" or (v216 <= 0 or (table.find(v213, v215) or #v213 >= v_u_5.ammo.max)) then
				continue
			end
			table.insert(v213, v215)
		end
	end
	return v213
end
function v_u_4.share(p217) -- name: share
	-- upvalues: (copy) v_u_1
	local v218 = 0
	local v219 = {}
	local v220
	if p217 then
		v220 = p217.head
	else
		v220 = nil
	end
	local v221
	if p217 then
		v221 = p217.body
	else
		v221 = nil
	end
	__set_list(v219, 1, {v220, v221})
	for _, v222 in v219 do
		local v223
		if v222 then
			v223 = v_u_1.def(v222)
		else
			v223 = nil
		end
		if v223 then
			v223 = v223.armour
		end
		if not v223 then
			continue
		end
		v218 = v218 + v223.reduce
	end
	return math.clamp(v218, 0, 1)
end
local v_u_224 = {
	["COMMON"] = "COMMON",
	["UNCOMMON"] = "UNCOMMON",
	["RARE"] = "RARE",
	["EPIC"] = "EPIC",
	["LEGENDARY"] = "LEGENDARY",
	["SECRET"] = "SECRET"
}
function v_u_4.info(p225, p226, p227) -- name: info
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_5, (copy) v_u_224, (copy) v_u_3
	local v228 = nil
	local v229 = 0
	local v230
	if p226 >= 1 then
		v230 = p226 <= 6
	else
		v230 = false
	end
	if v230 then
		local v231
		if p225 == nil or (p226 < 1 or p226 > 6) then
			v231 = nil
		else
			v231 = p225.hotbar[p226]
			if type(v231) ~= "table" then
				v231 = nil
			end
		end
		if v231 then
			v228 = v231.item
			v229 = v231.count
		end
	elseif p226 == v_u_4.HEAD and true or p226 == v_u_4.BODY then
		if p225 == nil then
			v228 = nil
		elseif p226 == v_u_4.HEAD then
			v228 = p225.head
		elseif p226 == v_u_4.BODY then
			v228 = p225.body
		else
			v228 = nil
		end
		if v228 then
			v229 = 1
		else
			v229 = 0
		end
	end
	local v232
	if v228 then
		v232 = v_u_1.def(v228)
	else
		v232 = nil
	end
	if v232 == nil or v228 == nil then
		return {
			["empty"] = true,
			["name"] = nil,
			["tier"] = "",
			["tierKey"] = nil,
			["stat"] = "",
			["count"] = 0,
			["drop"] = nil,
			["canDrop"] = false,
			["name"] = v_u_5.info.empty,
			["drop"] = v_u_5.drop.text
		}
	end
	local v233
	if p227 then
		v233 = v_u_5.drop.frozen
	elseif p226 == v_u_4.HEAD and true or p226 == v_u_4.BODY then
		v233 = v_u_5.drop.unwear
	else
		v233 = v_u_5.drop.text
	end
	return {
		["empty"] = false,
		["name"] = nil,
		["tier"] = nil,
		["tierKey"] = nil,
		["stat"] = nil,
		["count"] = nil,
		["drop"] = nil,
		["canDrop"] = nil,
		["name"] = string.upper(v232.name),
		["tier"] = v_u_224[v232.tier] or string.upper(v232.tier),
		["tierKey"] = v232.tier,
		["stat"] = v_u_3.stat(v228).text,
		["count"] = v229,
		["drop"] = v233,
		["canDrop"] = not p227
	}
end
function v_u_4.closeReason(p234) -- name: closeReason
	-- upvalues: (copy) v_u_2
	return not p234.character and "character" or (not p234.alive and "death" or (p234.screen ~= "play" and "screen" or (v_u_2.show.phases[p234.phase] ~= true and "phase" or (p234.chest and "chest" or (p234.settings and "settings" or (p234.menu and "menu" or nil))))))
end
function v_u_4.figureDistance(p235, p236, p237, p238) -- name: figureDistance
	local v239 = math.rad(p236) / 2
	local v240 = math.tan(v239) / math.max(p238, 1)
	local v241 = v240 * math.max(p237, 0.1)
	local v242 = p235.x * p235.x + p235.z * p235.z
	local v243 = math.sqrt(v242) / 2
	local v244 = v243 + p235.y / 2 / v240
	local v245 = 1 / (v241 * v241) + 1
	local v246 = v243 * math.sqrt(v245)
	return math.max(v244, v246, 0.1)
end
return v_u_4