local v_u_1 = require("../Config/Daily")
local v_u_2 = require("./Grants")
local v_u_3 = {}
local v_u_4 = v_u_1.days
local v_u_5 = v_u_1.rewards
local v_u_6 = v_u_1.firstCooldownS
local v_u_7 = v_u_1.cooldownS
local v_u_8 = v_u_1.windowS
local v_u_9 = math.max(v_u_6, v_u_7)
local v_u_10 = "^" .. v_u_1.mark .. "%.(%d+)%.(%d+)%.(%d+)$"
local v_u_11 = v_u_1.display
local v_u_12 = v_u_1.menu
v_u_3.DAYS = v_u_4
v_u_3.FIRST = v_u_6
v_u_3.COOLDOWN = v_u_7
v_u_3.WINDOW = v_u_8
function v_u_3.today(p13) -- name: today
	local v14 = p13 / 86400
	return math.floor(v14)
end
function v_u_3.cooldown(p15) -- name: cooldown
	-- upvalues: (copy) v_u_6, (copy) v_u_7
	if p15 <= 1 then
		return v_u_6
	else
		return v_u_7
	end
end
function v_u_3.key(p16) -- name: key
	local v17 = string.format
	local v18 = math.floor(p16)
	return v17("c%d", (math.max(1, v18)))
end
function v_u_3.legacyKey(p19, p20) -- name: legacyKey
	return string.format("d%d-%d", math.floor(p19), (math.floor(p20)))
end
function v_u_3.reward(p21) -- name: reward
	-- upvalues: (copy) v_u_5, (copy) v_u_4
	local v22 = v_u_5
	local v23 = math.floor(p21)
	local v24 = v_u_4
	return v22[math.clamp(v23, 1, v24)]
end
function v_u_3.kind(p25) -- name: kind
	-- upvalues: (copy) v_u_3
	local v26 = v_u_3.reward(p25)
	return v26.kind == "chest" and "chest" or v26.tier
end
function v_u_3.coins(p27) -- name: coins
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	return v_u_2.coinValue(v_u_3.kind(p27))
end
local function v_u_35(p28) -- name: parseMark
	-- upvalues: (copy) v_u_10, (copy) v_u_4
	if type(p28) ~= "string" then
		return nil
	end
	local v29, v30, v31 = string.match(p28, v_u_10)
	local v32 = tonumber(v29)
	local v33 = tonumber(v30)
	local v34 = tonumber(v31)
	return v32 ~= nil and (v33 ~= nil and (v34 ~= nil and (v32 >= 1 and (v33 >= 1 and v_u_4 >= v33)))) and {
		["n"] = v32,
		["step"] = v33,
		["at"] = v34
	} or nil
end
function v_u_3.merge(p36, p37) -- name: merge
	if p36.n == p37.n then
		if p36.at == p37.at then
			if p36.step >= p37.step then
				return p36
			else
				return p37
			end
		elseif p36.at < p37.at then
			return p36
		else
			return p37
		end
	elseif p36.n > p37.n then
		return p36
	else
		return p37
	end
end
function v_u_3.readMark(p38) -- name: readMark
	-- upvalues: (copy) v_u_35, (copy) v_u_3
	local v39 = nil
	for _, v40 in p38 or {} do
		local v41 = v_u_35(v40)
		if not v41 then
			continue
		end
		if v39 then
			v39 = v_u_3.merge(v39, v41)
		else
			v39 = v41
		end
	end
	return v39
end
function v_u_3.encodeMark(p42) -- name: encodeMark
	-- upvalues: (copy) v_u_1, (copy) v_u_4
	local v43 = string.format
	local v44 = v_u_1.mark
	local v45 = p42.n
	local v46 = math.floor(v45)
	local v47 = math.max(1, v46)
	local v48 = p42.step
	local v49 = math.floor(v48)
	local v50 = v_u_4
	local v51 = math.clamp(v49, 1, v50)
	local v52 = p42.at
	local v53 = math.floor(v52)
	return v43("%s.%d.%d.%d", v44, v47, v51, (math.max(0, v53)))
end
function v_u_3.writeMark(p54, p55) -- name: writeMark
	-- upvalues: (copy) v_u_3, (copy) v_u_35
	local v56 = v_u_3.readMark(p54)
	if v56 then
		p55 = v_u_3.merge(v56, p55)
	end
	for v57 = #p54, 1, -1 do
		if v_u_35(p54[v57]) == nil then
			continue
		end
		table.remove(p54, v57)
	end
	local v58 = v_u_3.encodeMark
	table.insert(p54, v58(p55))
end
function v_u_3.markChange(p59) -- name: markChange
	-- upvalues: (copy) v_u_3
	local v_u_60 = {
		["n"] = p59.n,
		["step"] = p59.step,
		["at"] = p59.at
	}
	return function(p61)
		-- upvalues: (ref) v_u_3, (copy) v_u_60
		v_u_3.writeMark(p61.marks, v_u_60)
	end
end
function v_u_3.nextStep(p62, p63) -- name: nextStep
	-- upvalues: (copy) v_u_8, (copy) v_u_4
	return p62 == nil and 1 or (p63 - p62.at > v_u_8 and 1 or p62.step % v_u_4 + 1)
end
function v_u_3.after(p64, p65, p66) -- name: after
	-- upvalues: (copy) v_u_3
	if p64 == nil then
		return {
			["ready"] = true,
			["step"] = 1,
			["n"] = 1,
			["key"] = nil,
			["readyAt"] = 0,
			["last"] = nil,
			["from"] = "none",
			["key"] = v_u_3.key(1)
		}
	end
	local v67
	if p65 < p64.at then
		p64 = {
			["n"] = p64.n,
			["step"] = p64.step,
			["at"] = p65
		}
		v67 = "fix"
	else
		v67 = p66 or "mark"
	end
	local v68 = p64.n + 1
	local v69 = p64.at + v_u_3.cooldown(p64.n)
	return p65 < v69 and {
		["ready"] = false,
		["step"] = nil,
		["n"] = nil,
		["key"] = nil,
		["readyAt"] = nil,
		["last"] = nil,
		["from"] = nil,
		["step"] = p64.step,
		["n"] = v68,
		["key"] = v_u_3.key(v68),
		["readyAt"] = v69,
		["last"] = p64,
		["from"] = v67
	} or {
		["ready"] = true,
		["step"] = nil,
		["n"] = nil,
		["key"] = nil,
		["readyAt"] = nil,
		["last"] = nil,
		["from"] = nil,
		["step"] = v_u_3.nextStep(p64, p65),
		["n"] = v68,
		["key"] = v_u_3.key(v68),
		["readyAt"] = v69,
		["last"] = p64,
		["from"] = v67
	}
end
function v_u_3.keys(p70, p71) -- name: keys
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v72 = not p70 and 0 or p70.n
	local v73 = { v_u_3.key(v72 + 1), v_u_3.key((not p70 and 2 or p70.n + 1) + 1) }
	local v74 = v_u_3.today(p71)
	for _, v75 in { v74 - 1, v74 } do
		for v76 = 1, v_u_4 do
			local v77 = v_u_3.legacyKey
			table.insert(v73, v77(v75, v76))
		end
	end
	return v73
end
function v_u_3.state(p78, p79, p80) -- name: state
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	for _, v81 in v_u_3.keys(p78, p80) do
		if p79(v81) ~= nil then
			continue
		end
		return nil
	end
	local v82 = v_u_3.today(p80)
	local v83 = nil
	for _, v84 in { v82 - 1, v82 } do
		for v85 = 1, v_u_4 do
			if not p79(v_u_3.legacyKey(v84, v85)) then
				continue
			end
			v83 = {
				["day"] = v84,
				["step"] = v85
			}
		end
	end
	local v86 = p78 and "mark" or "none"
	if v83 then
		local v87 = v83.day * 86400
		if p78 == nil or p78.at < v87 then
			p78 = {
				["n"] = not p78 and 2 or p78.n + 1,
				["step"] = v83.step,
				["at"] = v87
			}
			v86 = "legacy"
		end
	end
	local v88 = (not p78 and 0 or p78.n) + 1
	if p79(v_u_3.key(v88)) then
		return v_u_3.after({
			["n"] = v88,
			["step"] = v_u_3.nextStep(p78, p80),
			["at"] = p80
		}, p80, "guard")
	else
		return v_u_3.after(p78, p80, v86)
	end
end
function v_u_3.cards(p89, p90) -- name: cards
	-- upvalues: (copy) v_u_4
	local v91 = p89 % v_u_4 + 1
	local v92 = {}
	for v93 = 1, v_u_4 do
		if p90 then
			if v93 == v91 then
				v92[v93] = "next"
			elseif p89 == v_u_4 or v93 <= p89 then
				v92[v93] = "claimed"
			else
				v92[v93] = "locked"
			end
		else
			v92[v93] = v93 < p89 and "claimed" or (v93 == p89 and "today" or "locked")
		end
	end
	return v92
end
function v_u_3.validStep(p94) -- name: validStep
	-- upvalues: (copy) v_u_4
	local v95
	if type(p94) == "number" and (p94 == p94 and p94 == math.floor(p94)) then
		v95 = math.abs(p94) < 2147483648
	else
		v95 = false
	end
	if v95 then
		if p94 >= 1 then
			v95 = p94 <= v_u_4
		else
			v95 = false
		end
	end
	return v95
end
function v_u_3.wire(p96, p97, p98) -- name: wire
	-- upvalues: (copy) v_u_9
	local v99
	if p96.ready then
		v99 = 0
	else
		local v100 = p96.readyAt - p98
		local v101 = math.ceil(v100)
		local v102 = v_u_9
		v99 = math.clamp(v101, 1, v102)
	end
	return {
		["s"] = p96.step,
		["c"] = not p96.ready,
		["v"] = p97,
		["r"] = v99
	}
end
function v_u_3.parse(p103) -- name: parse
	-- upvalues: (copy) v_u_3, (copy) v_u_9
	if type(p103) ~= "table" then
		return nil
	end
	if v_u_3.validStep(p103.s) then
		local v104 = p103.c
		if type(v104) == "boolean" then
			if p103.v ~= "cards" and p103.v ~= "coins" then
				return nil
			end
			local v105 = p103.r
			return type(v105) == "number" and (p103.r == p103.r and (p103.r >= 0 and v_u_9 >= p103.r)) and {
				["step"] = p103.s,
				["claimed"] = p103.c,
				["variant"] = p103.v,
				["left"] = not p103.c and 0 or p103.r
			} or nil
		end
	end
	return nil
end
function v_u_3.near(p106, p107, p108) -- name: near
	-- upvalues: (copy) v_u_11, (copy) v_u_1
	local v109 = p106 - v_u_11.at.x
	local v110 = p107 - v_u_11.at.z
	local v111 = p108 or v_u_1.reach
	return v109 * v109 + v110 * v110 <= v111 * v111
end
function v_u_3.clock(p112) -- name: clock
	local v113 = math.floor(p112)
	local v114 = math.max(0, v113)
	return string.format("%02d:%02d:%02d", v114 // 3600, v114 // 60 % 60, v114 % 60)
end
function v_u_3.short(p115) -- name: short
	local v116 = math.floor(p115)
	local v117 = math.max(0, v116)
	local v118 = v117 // 3600
	local v119 = v117 // 60 % 60
	if v118 > 0 then
		if v119 > 0 then
			return string.format("%dH %dM", v118, v119)
		else
			return string.format("%dH", v118)
		end
	else
		return string.format("%dM", (math.max(1, v119)))
	end
end
function v_u_3.frame() -- name: frame
	-- upvalues: (copy) v_u_11
	local v120 = v_u_11.faces.x - v_u_11.at.x
	local v121 = v_u_11.faces.z - v_u_11.at.z
	local v122 = v120 * v120 + v121 * v121
	local v123 = math.sqrt(v122)
	local v124 = v123 > 1e-6 and {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = v120 / v123,
		["z"] = v121 / v123
	} or {
		["x"] = 0,
		["y"] = 0,
		["z"] = -1
	}
	local v125 = {
		["at"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v_u_11.at.x,
			["z"] = v_u_11.at.z
		},
		["look"] = v124
	}
	local v126 = -v124.x
	local v127 = -v124.z
	v125.yaw = math.atan2(v126, v127)
	return v125
end
function v_u_3.display() -- name: display
	-- upvalues: (copy) v_u_11, (copy) v_u_3
	local v128 = v_u_11.pedestal
	local v_u_129 = v_u_3.frame()
	local v_u_130 = v_u_129.at.x
	local v_u_131 = v_u_129.at.z
	local function v139(p132, p133, p134, p135, p136, p137) -- name: disc
		-- upvalues: (copy) v_u_130, (copy) v_u_131, (copy) v_u_129
		local v138 = {
			["name"] = nil,
			["shape"] = "Disc",
			["at"] = nil,
			["size"] = nil,
			["yaw"] = nil,
			["color"] = nil,
			["material"] = nil,
			["name"] = p132,
			["at"] = {
				["x"] = v_u_130,
				["y"] = p133 + p135 / 2,
				["z"] = v_u_131
			},
			["size"] = {
				["x"] = p134,
				["y"] = p135,
				["z"] = p134
			},
			["yaw"] = v_u_129.yaw,
			["color"] = p136,
			["material"] = p137
		}
		return v138
	end
	return { v139("Pedestal", 0, v128.size, v128.base, v128.color, "Concrete"), v139("Line", v128.base, v128.size + 2 * v128.lineOut, v128.line, v128.lineColor, "SmoothPlastic"), (v139("Cap", v128.base + v128.line, v128.capSize, v128.cap, v128.capColor, "SmoothPlastic")) }
end
function v_u_3.crate(p140, p141, p142) -- name: crate
	-- upvalues: (copy) v_u_3, (copy) v_u_11
	local v143 = v_u_3.frame()
	local v144 = {
		["name"] = "Pick",
		["shape"] = "Box",
		["at"] = nil,
		["size"] = nil,
		["yaw"] = nil,
		["color"] = nil,
		["material"] = "SmoothPlastic",
		["at"] = {
			["x"] = v143.at.x,
			["y"] = v_u_3.top() + p142 / 2,
			["z"] = v143.at.z
		},
		["size"] = {
			["x"] = p140,
			["y"] = p142,
			["z"] = p141
		},
		["yaw"] = v143.yaw,
		["color"] = v_u_11.pedestal.color
	}
	return v144
end
function v_u_3.top() -- name: top
	-- upvalues: (copy) v_u_11
	local v145 = v_u_11.pedestal
	return v145.base + v145.line + v145.cap
end
function v_u_3.corners(p146) -- name: corners
	local v147 = p146.shape == "Disc" and 0 or p146.yaw
	local v148 = math.cos(v147)
	local v149 = math.sin(v147)
	local v150 = {}
	for _, v151 in { -1, 1 } do
		for _, v152 in { -1, 1 } do
			for _, v153 in { -1, 1 } do
				local v154 = v151 * p146.size.x / 2
				local v155 = v152 * p146.size.y / 2
				local v156 = v153 * p146.size.z / 2
				local v157 = {
					["x"] = p146.at.x + v154 * v148 + v156 * v149,
					["y"] = p146.at.y + v155,
					["z"] = p146.at.z - v154 * v149 + v156 * v148
				}
				table.insert(v150, v157)
			end
		end
	end
	return v150
end
local v_u_158 = v_u_12.card
local function v_u_176(p159, p160) -- name: inside
	-- upvalues: (copy) v_u_158
	local v161 = v_u_158.key.inset
	local v162 = {
		["x"] = v161,
		["y"] = p160 - v_u_158.key.h - v161,
		["w"] = p159 - 2 * v161,
		["h"] = v_u_158.key.h
	}
	local v163 = v_u_158.nameSize * 1.3
	local v164 = math.ceil(v163) + 2
	local v165 = {
		["x"] = 4,
		["y"] = nil,
		["w"] = nil,
		["h"] = nil,
		["y"] = v162.y - v164 - 4,
		["w"] = p159 - 8,
		["h"] = v164
	}
	local v166 = {
		["x"] = 0,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil,
		["w"] = p159,
		["h"] = v_u_158.dayH
	}
	local v167 = v165.y - v_u_158.dayH - 2
	local v168 = p159 * v_u_158.art
	local v169 = math.min(v168, v167)
	local v170 = math.floor(v169)
	local v171 = math.max(0, v170)
	local v172 = {}
	local v173 = (p159 - v171) / 2
	v172.x = math.floor(v173)
	local v174 = v_u_158.dayH
	local v175 = (v167 - v171) / 2
	v172.y = v174 + math.floor(v175)
	v172.w = v171
	v172.h = v171
	return v166, v172, v165, v162
end
local function v_u_250(p177, p178) -- name: arrange
	-- upvalues: (copy) v_u_12, (copy) v_u_4, (copy) v_u_158, (copy) v_u_176
	local v179 = p177.scale
	local v180 = math.max(v179, 0.01)
	local v181 = p177.safeW - 2 * v_u_12.gutter
	local v182 = math.max(1, v181)
	local v183 = p177.safeH - v_u_12.vgutter
	local v184 = math.max(1, v183)
	local v185 = v_u_12.padding
	local v186 = v_u_12.gap
	local v187 = p178 == 1 and {
		{
			1,
			2,
			3,
			4,
			5,
			6,
			7
		}
	} or {
		{
			1,
			2,
			3,
			4
		},
		{ 5, 6, 7 }
	}
	local v188 = 0
	local v189 = 0
	for _, v190 in v187 do
		local v191 = 0
		for _, v192 in v190 do
			v191 = v191 + (v192 ~= v_u_4 and 1 or v_u_158.wide)
		end
		if v188 >= v191 then
			break
		end
		v189 = #v190 - 1
		v188 = v191
	end
	local v193 = (v182 - 2 * v185 - v189 * v186) / v188
	local v194 = v_u_158.minW
	local v195 = v_u_158.w
	local v196 = math.clamp(v193, v194, v195)
	local v197 = v_u_158.h - (v_u_158.w - v196) * 0.6 + 0.5
	local v198 = math.floor(v197)
	local v199 = 2 * v185 + v188 * v196 + v189 * v186
	local v200 = v_u_12.titleBand + p178 * v198 + (p178 - 1) * v186 + v_u_12.footer
	local v201 = v185 / 2
	local v202 = v200 + math.floor(v201)
	local v203 = v182 / v199
	local v204 = v184 / v202
	local v205 = math.min(1, v203, v204)
	local v206 = {}
	for v207, v208 in v187 do
		local v209 = 0
		for v210, v211 in v208 do
			local v212
			if v211 == v_u_4 then
				v212 = v_u_158.wide * v196
			else
				v212 = v196
			end
			v209 = v209 + (v212 + (v210 <= 1 and 0 or v186))
		end
		local v213 = (v199 - v209) / 2
		local v214 = v_u_12.titleBand + (v207 - 1) * (v198 + v186)
		for _, v215 in v208 do
			local v216
			if v215 == v_u_4 then
				local v217 = v_u_158.wide * v196 + 0.5
				v216 = math.floor(v217)
			else
				local v218 = v196 + 0.5
				v216 = math.floor(v218)
			end
			local v219, v220, v221, v222 = v_u_176(v216, v198)
			local v223 = {
				["day"] = v215
			}
			local v224 = {}
			local v225 = v213 + 0.5
			v224.x = math.floor(v225)
			v224.y = v214
			v224.w = v216
			v224.h = v198
			v223.rect = v224
			v223.dayLabel = v219
			v223.art = v220
			v223.name = v221
			v223.foot = v222
			table.insert(v206, v223)
			local v226
			if v215 == v_u_4 then
				v226 = v_u_158.wide * v196
			else
				v226 = v196
			end
			v213 = v213 + (v226 + v186)
		end
	end
	table.sort(v206, function(p227, p228)
		return p227.day < p228.day
	end)
	local v229 = v_u_158.nameSize
	local v230 = v_u_12.footSize
	local v231 = v_u_12.subSize
	local v232 = v_u_158.daySize
	local v233 = v_u_12.ruleSize
	local v234 = math.min(v229, v230, v231, v232, v233)
	local v235 = v199 * v205
	local v236 = v202 * v205
	local v237 = v184 - v236
	local v238 = v_u_12.addressClear
	local v239 = math.clamp(v237, 0, v238)
	local v240 = {
		["rows"] = p178,
		["k"] = v205,
		["px"] = v205 * v180
	}
	local v241 = v199 + 0.5
	v240.width = math.floor(v241)
	v240.height = v202
	local v242 = (p177.safeW - v235) / 2
	v240.x = math.floor(v242)
	local v243 = v_u_12.vgutter / 2
	local v244 = (p177.safeH - v236 + v239) / 2
	local v245 = math.max(v243, v244)
	v240.y = math.floor(v245)
	v240.title = {
		["x"] = nil,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil,
		["x"] = v185,
		["w"] = v199 - 2 * v185 - 56,
		["h"] = v_u_12.titleBand
	}
	v240.close = {
		["x"] = nil,
		["y"] = nil,
		["w"] = 56,
		["h"] = 56,
		["x"] = v199 - 56 - 4,
		["y"] = (v_u_12.titleBand - 56) / 2
	}
	v240.cards = v206
	local v246 = {
		["x"] = v185
	}
	local v247 = v202 - v_u_12.footer
	local v248 = v185 / 2
	v246.y = v247 - math.floor(v248)
	v246.w = v199 - 2 * v185
	v246.h = v_u_12.footer
	v240.footer = v246
	local v249 = v_u_12.minText
	v240.minText = math.max(v234, v249) * v205 * v180
	return v240
end
function v_u_3.layout(p251) -- name: layout
	-- upvalues: (copy) v_u_250
	local v252 = v_u_250(p251, 1)
	local v253 = v_u_250(p251, 2)
	if v253.k > v252.k + 0.02 then
		return v253
	else
		return v252
	end
end
return v_u_3