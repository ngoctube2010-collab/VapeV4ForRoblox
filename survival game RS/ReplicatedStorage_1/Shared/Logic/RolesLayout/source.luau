local v_u_1 = require("../Config/RolesUi")
local v_u_2 = require("../Config/Economy")
local v3 = require("../Config/Roles")
local v_u_4 = v_u_1.picker
local v_u_5 = v_u_1.detail
local v_u_6 = #v3.list
local function v8(p7) -- name: metrics
	return {
		["columns"] = p7.columns,
		["rowGap"] = p7.rowGap,
		["pop"] = p7.pop,
		["peek"] = p7.peek,
		["titleBand"] = p7.titleBand,
		["titleSize"] = p7.titleSize,
		["subSize"] = p7.subSize,
		["card"] = p7.card,
		["gap"] = p7.gap,
		["padding"] = p7.padding,
		["emblem"] = p7.emblem,
		["nameSize"] = p7.nameSize,
		["levelSize"] = p7.levelSize,
		["bar"] = p7.bar,
		["mark"] = p7.mark,
		["lock"] = p7.lock,
		["tag"] = p7.tag,
		["coinSize"] = p7.coinSize,
		["cardInset"] = p7.cardInset,
		["partGap"] = p7.partGap
	}
end
local v_u_9 = v8(v_u_4.full)
local v_u_10 = v8(v_u_4.compact)
local v_u_26 = {
	["FULL"] = v_u_9,
	["COMPACT"] = v_u_10,
	["uiScale"] = function(p11, p12, p13) -- name: uiScale
		local v14 = p11 / 1280
		local v15 = p12 / 720
		local v16 = math.min(v14, v15)
		if p13 then
			v16 = math.max(v16, 0.8)
		end
		return math.clamp(v16, 0.5, 3)
	end,
	["safe"] = function(p17) -- name: safe
		-- upvalues: (copy) v_u_26
		local v18 = v_u_26.uiScale(p17.w, p17.h, p17.touch)
		local v19 = p17.insets or {
			["left"] = 0,
			["top"] = 0,
			["right"] = 0,
			["bottom"] = 0
		}
		local v20 = v19.top
		local v21 = p17.topbar or 0
		local v22 = math.max(v20, v21)
		return {
			["safeW"] = (p17.w - v19.left - v19.right) / v18 - 40,
			["safeH"] = (p17.h - v22 - v19.bottom) / v18 - 40,
			["scale"] = v18
		}
	end,
	["texts"] = function(p23) -- name: texts
		-- upvalues: (copy) v_u_9, (copy) v_u_10, (copy) v_u_5
		local v24
		if p23 == "full" then
			v24 = v_u_9
		else
			v24 = v_u_10
		end
		local v25
		if p23 == "full" then
			v25 = v_u_5.full
		else
			v25 = v_u_5.compact
		end
		return {
			["title"] = v24.titleSize,
			["sub"] = v24.subSize,
			["name"] = v24.nameSize,
			["level"] = v24.levelSize,
			["bar"] = v24.bar.textSize,
			["tag"] = v24.tag.textSize,
			["coin"] = v24.coinSize,
			["back"] = v_u_5.back.size,
			["detailName"] = v25.nameSize,
			["detailLevel"] = v25.levelSize,
			["about"] = v25.aboutSize,
			["caption"] = v25.captionSize,
			["detailBar"] = v25.bar.textSize,
			["next"] = v25.nextSize,
			["key"] = v25.key.textSize
		}
	end
}
local function v_u_52(p27, p28, p29) -- name: grid
	local v30 = p27.card.width
	local v31 = p27.gap
	local v32 = (p28 - p27.padding * 2 + v31) / (v30 + v31)
	local v33 = math.floor(v32)
	local v34 = p27.columns
	local v35 = math.min(v33, v34, p29)
	local v36 = math.max(1, v35)
	local v37 = p29 / v36
	local v38 = math.ceil(v37)
	local v39 = math.max(1, v38)
	local v40 = v36 * v30 + (v36 - 1) * v31
	local v41 = p27.padding
	local v42 = (p28 - v40) / 2
	local v43 = math.max(v41, v42)
	local v44 = math.floor(v43)
	local v45 = p27.pop + p27.cardInset
	local v46 = p27.card.height + p27.rowGap + p27.pop
	local v47 = {}
	for v48 = 1, p29 do
		local v49 = (v48 - 1) % v36
		local v50 = (v48 - 1) // v36
		local v51 = {
			["x"] = v44 + v49 * (v30 + v31),
			["y"] = v45 + v50 * v46,
			["w"] = v30,
			["h"] = p27.card.height
		}
		table.insert(v47, v51)
	end
	return v47, v45 + v39 * p27.card.height + (v39 - 1) * (p27.rowGap + p27.pop) + p27.padding, v36, v39
end
local function v_u_62(p53, p54) -- name: cutAt
	-- upvalues: (copy) v_u_26
	local v55 = p53.pop + p53.cardInset
	local v56 = p53.card.height + p53.rowGap + p53.pop
	local v57 = (p54 - v55) / v56
	local v58 = math.floor(v57)
	local v59 = v55 + math.max(0, v58) * v56
	local v60 = p54 - v59
	local v61 = v_u_26.card(p53).name.y - p53.partGap
	if v61 < v60 and v60 < p53.card.height then
		return v59 + v61
	else
		return p54
	end
end
local function v_u_74(p63, p64, p65, p66) -- name: heightFor
	-- upvalues: (copy) v_u_62
	local v67 = p63.titleBand + p64
	local v68 = p63.titleBand + p63.pop + p63.cardInset + p63.card.height + p63.peek
	local v69 = math.min(v67, v68)
	local v70 = p65 - p66
	local v71 = math.max(v69, v70)
	local v72 = math.min(v67, v71)
	if v72 < v67 then
		local v73 = p63.titleBand + v_u_62(p63, v72 - p63.titleBand)
		v72 = math.max(v69, v73)
	end
	return math.floor(v72)
end
function v_u_26.picker(p_u_75, p76) -- name: picker
	-- upvalues: (copy) v_u_4, (copy) v_u_6, (copy) v_u_52, (copy) v_u_26, (copy) v_u_9, (copy) v_u_74, (copy) v_u_10
	local v77 = p_u_75.scale
	local v_u_78 = math.max(v77, 0.01)
	local v79 = p_u_75.safeW - v_u_4.gutter
	local v_u_80 = p_u_75.safeH - v_u_4.vgutter
	local v81 = p76 or v_u_6
	local v82 = math.floor(v81)
	local v_u_83 = math.max(1, v82)
	local function v106(p84, p85, p86, p87, p88) -- name: result
		-- upvalues: (ref) v_u_52, (copy) v_u_83, (copy) v_u_80, (ref) v_u_4, (copy) v_u_78, (copy) p_u_75, (ref) v_u_26
		local v89, v90, v91, v92 = v_u_52(p85, p87, v_u_83)
		local v93 = p88 - p85.titleBand
		local v94 = p85.card.height + p85.rowGap + p85.pop
		local v95 = v_u_80
		local v96 = p88 * p86
		local v97 = v95 - v96
		local v98 = v_u_4.addressClear
		local v99 = math.clamp(v97, 0, v98)
		local v100 = v_u_4.vgutter / 2 + v99 + (v95 - v99 - v96) / 2
		local v101 = {
			["mode"] = p84,
			["m"] = p85,
			["k"] = p86,
			["px"] = p86 * v_u_78,
			["width"] = p87,
			["height"] = p88
		}
		local v102 = (p_u_75.safeW - p87 * p86) / 2
		v101.x = math.floor(v102)
		v101.y = math.floor(v100)
		v101.reserve = v99
		v101.row = {
			["x"] = 0,
			["y"] = nil,
			["w"] = nil,
			["h"] = nil,
			["y"] = p85.titleBand,
			["w"] = p87,
			["h"] = v93
		}
		v101.cards = v89
		v101.content = v90
		v101.columns = v91
		v101.rows = v92
		v101.scroll = v93 + 0.5 < v90
		local v103 = (v93 - p85.cardInset + p85.rowGap) / v94
		v101.inView = math.min(v92, v103)
		local v104 = (1 / 0)
		for _, v105 in v_u_26.texts(p84) do
			v104 = math.min(v104, v105)
		end
		v101.minText = v104 * p86 * v_u_78
		return v101
	end
	local v107 = v_u_9
	local v108 = v_u_9.columns
	local v109 = math.min(v108, v_u_83)
	local v110 = v109 * v107.card.width + (v109 - 1) * v107.gap + v107.padding * 2
	local _, v111 = v_u_52(v_u_9, v110, v_u_83)
	local v112 = v_u_74(v_u_9, v111, v_u_80, v_u_4.addressClear)
	local v113 = v79 / v110
	local v114 = v_u_80 / v112
	local v115 = math.min(1, v113, v114)
	if v_u_4.fullAt <= v115 then
		local v116 = (1 / 0)
		for _, v117 in v_u_26.texts("full") do
			v116 = math.min(v116, v117)
		end
		if v116 * v115 * v_u_78 >= v_u_4.minPx then
			return v106("full", v_u_9, v115, v110, v112)
		end
	end
	local v118 = v_u_10
	local v119 = v_u_80 / (v118.titleBand + v118.pop + v118.cardInset + v118.card.height + v118.peek)
	local v120 = math.min(1, v119)
	local v121 = v79 / v120
	local v122 = v118.columns
	local v123 = math.min(v122, v_u_83)
	local v124 = v123 * v118.card.width + (v123 - 1) * v118.gap + v118.padding * 2
	local v125 = math.min(v121, v124)
	local v126 = math.floor(v125)
	local _, v127 = v_u_52(v118, v126, v_u_83)
	local v128 = v_u_74(v118, v127, v_u_80 / v120, v_u_4.addressClear)
	local v129 = v_u_80 / v120
	local v130 = math.floor(v129)
	return v106("compact", v118, v120, v126, (math.min(v128, v130)))
end
function v_u_26.card(p131) -- name: card
	local v132 = p131.card.width
	local v133 = p131.card.height
	local v134 = p131.cardInset
	local v135 = p131.partGap
	local v136 = v134 + p131.bar.inset
	local v137 = {
		["x"] = v136,
		["y"] = v133 - v134 - p131.bar.height,
		["w"] = v132 - v136 * 2,
		["h"] = p131.bar.height
	}
	local v138 = p131.levelSize + 2
	local v139 = {
		["x"] = v134,
		["y"] = v137.y - v135 - v138,
		["w"] = v132 - v134 * 2,
		["h"] = v138
	}
	local v140 = p131.nameSize + 2
	local v141 = {
		["x"] = v134,
		["y"] = v139.y - v140,
		["w"] = v132 - v134 * 2,
		["h"] = v140
	}
	local v142 = v141.y - v135
	local v143 = {
		["x"] = v134,
		["y"] = v134,
		["w"] = v132 - v134 * 2,
		["h"] = v142 - v134
	}
	local v144 = v142 + p131.pop
	return {
		["art"] = {
			["x"] = (v132 - v144) / 2,
			["y"] = -p131.pop,
			["w"] = v144,
			["h"] = v144
		},
		["well"] = v143,
		["name"] = v141,
		["level"] = v139,
		["bar"] = v137,
		["mark"] = {
			["x"] = v143.x + v143.w - 4 - p131.mark,
			["y"] = v143.y + 4,
			["w"] = p131.mark,
			["h"] = p131.mark
		},
		["lock"] = {
			["x"] = v143.x + (v143.w - p131.lock) / 2,
			["y"] = v143.y + (v143.h - p131.lock) / 2,
			["w"] = p131.lock,
			["h"] = p131.lock
		}
	}
end
function v_u_26.detail(p145, p146) -- name: detail
	-- upvalues: (copy) v_u_5
	local v147 = math.floor(p146)
	local v148 = math.clamp(v147, 0, 3)
	local v149 = v_u_5.back.target
	local v150 = p145.m
	local v151 = p145.mode == "full"
	local v152
	if v151 then
		v152 = v_u_5.full
	else
		v152 = v_u_5.compact
	end
	local v153 = p145.width
	local v154
	if v151 then
		v154 = p145.height - v150.titleBand
	else
		v154 = p145.height
	end
	local v155
	if v151 then
		v155 = v_u_5.full.top
	else
		v155 = v_u_5.compact.band + v_u_5.compact.top
	end
	local v156
	if v151 then
		v156 = v150.padding
	else
		v156 = v_u_5.compact.foot
	end
	local v157 = v154 - v155 - v156
	if v152.most < v157 then
		local v158 = (v157 - v152.most) / 2
		v155 = v155 + math.floor(v158)
		v157 = v152.most
	end
	local v159
	if v151 then
		v159 = v_u_5.full.art.width
	else
		local v160 = v_u_5.compact.art.width
		local v161 = v157 * v_u_5.compact.aspect
		v159 = math.min(v160, v161)
	end
	local v162 = math.floor(v159)
	local v163 = {
		["x"] = v150.padding,
		["y"] = v155,
		["w"] = v162,
		["h"] = v157
	}
	local v164 = v163.x + v163.w + v152.gap
	local v165 = {
		["x"] = v164,
		["y"] = v155,
		["w"] = v153 - v150.padding - v164,
		["h"] = v157
	}
	local v166, v167
	if v151 then
		v166 = {
			["x"] = v165.x,
			["y"] = v155,
			["w"] = v165.w,
			["h"] = v_u_5.full.nameSize + 6
		}
		v167 = v155 + (v166.h + v152.space)
	else
		v167 = v155
		v166 = nil
	end
	local v168 = v152.aboutLines
	local v169 = v152.aboutSize * 1.25
	local v170 = v168 * math.ceil(v169)
	local v171 = {
		["x"] = v165.x,
		["y"] = v167,
		["w"] = v165.w,
		["h"] = v170
	}
	local v172 = v152.key.height
	local v173 = v155 + v157 - v172
	local v174 = v152.nextSize * 1.3
	local v175 = math.ceil(v174)
	local v176 = {
		["x"] = v165.x,
		["y"] = v173 - v152.space - v175,
		["w"] = v165.w,
		["h"] = v175
	}
	local v177 = {
		["x"] = v165.x,
		["y"] = v176.y - v152.space - v152.bar.height,
		["w"] = v165.w,
		["h"] = v152.bar.height
	}
	local v178 = v152.captionSize + 4
	local v179 = {
		["x"] = v165.x,
		["y"] = v177.y - 2 - v178,
		["w"] = v165.w,
		["h"] = v178
	}
	local v180 = {}
	if v148 > 0 then
		local v181 = v152.key.width
		local v182 = (v165.w - (v148 - 1) * v152.key.gap) / v148
		local v183 = math.min(v181, v182)
		for v184 = 1, v148 do
			local v185 = {
				["x"] = v165.x + (v184 - 1) * (v183 + v152.key.gap),
				["y"] = v173,
				["w"] = v183,
				["h"] = v172
			}
			table.insert(v180, v185)
		end
	end
	if v151 then
		return {
			["mode"] = "full",
			["back"] = nil,
			["body"] = nil,
			["art"] = nil,
			["info"] = nil,
			["title"] = nil,
			["about"] = nil,
			["caption"] = nil,
			["progress"] = nil,
			["next"] = nil,
			["keys"] = nil,
			["back"] = {
				["x"] = v150.padding - 6,
				["y"] = (v150.titleBand - v149) / 2,
				["w"] = v149,
				["h"] = v149
			},
			["body"] = {
				["x"] = 0,
				["y"] = nil,
				["w"] = nil,
				["h"] = nil,
				["y"] = v150.titleBand,
				["w"] = v153,
				["h"] = v154
			},
			["art"] = v163,
			["info"] = v165,
			["title"] = v166,
			["about"] = v171,
			["caption"] = v179,
			["progress"] = v177,
			["next"] = v176,
			["keys"] = v180
		}
	end
	local v186 = v_u_5.compact
	return {
		["mode"] = "compact",
		["back"] = nil,
		["body"] = nil,
		["art"] = nil,
		["info"] = nil,
		["about"] = nil,
		["caption"] = nil,
		["progress"] = nil,
		["next"] = nil,
		["keys"] = nil,
		["band"] = nil,
		["bar"] = nil,
		["back"] = {
			["x"] = 2,
			["y"] = nil,
			["w"] = nil,
			["h"] = nil,
			["y"] = (v186.band - v149) / 2,
			["w"] = v149,
			["h"] = v149
		},
		["body"] = {
			["x"] = 0,
			["y"] = 0,
			["w"] = nil,
			["h"] = nil,
			["w"] = v153,
			["h"] = v154
		},
		["art"] = v163,
		["info"] = v165,
		["about"] = v171,
		["caption"] = v179,
		["progress"] = v177,
		["next"] = v176,
		["keys"] = v180,
		["band"] = {
			["x"] = 0,
			["y"] = 0,
			["w"] = nil,
			["h"] = nil,
			["w"] = v153,
			["h"] = v186.band
		},
		["bar"] = {
			["x"] = 0,
			["y"] = nil,
			["w"] = nil,
			["h"] = nil,
			["y"] = v173 - v186.space,
			["w"] = v153,
			["h"] = v154 - (v173 - v186.space)
		}
	}
end
function v_u_26.burst(p187, p188, p189, p190) -- name: burst
	-- upvalues: (copy) v_u_1
	local v191 = v_u_1.burst
	local v192 = v191.margin
	local v193 = p187.width
	local v194
	if p187.mode == "full" then
		v194 = {
			["x"] = v192,
			["y"] = v192 - p187.m.titleBand,
			["w"] = v193 - 2 * v192,
			["h"] = p187.height - 2 * v192
		}
	else
		local v195 = p188.band
		local v196 = p188.bar
		local v197 = v195.y + v195.h
		v194 = {
			["x"] = v192,
			["y"] = v197,
			["w"] = v193 - 2 * v192,
			["h"] = v196.y - v197
		}
	end
	local v198 = {
		["x"] = p188.art.x + p188.art.w / 2,
		["y"] = p188.art.y + p188.art.h / 2
	}
	local v199 = v191.levelFrom
	local v200 = math.max(1, v199)
	local v201 = v191.levelSize / 2 + 4
	local v202 = p189 * v200
	local v203 = math.max(v202, p190 or 0)
	local v204 = (v191.levelSize + 8) * v200 / 2
	local v205
	if p190 then
		v205 = v201 + v191.unlockSize + 6
	else
		v205 = v204
	end
	local v206 = v194.w / math.max(v203, 1e-6)
	local v207 = v194.h
	local v208 = v204 + v205
	local v209 = v207 / math.max(v208, 1e-6)
	local v210 = math.min(1, v206, v209)
	local v211 = v203 * v210 / 2
	local v212 = v198.x
	local v213 = v194.x + v211
	local v214 = v194.x + v194.w - v211
	local v215 = math.clamp(v212, v213, v214)
	local v216 = v198.y
	local v217 = v194.y + v204 * v210
	local v218 = v194.y + v194.h - v205 * v210
	local v219 = math.clamp(v216, v217, v218)
	local v220 = v198.x - v194.x
	local v221 = v194.x + v194.w - v198.x
	local v222 = v198.y - v194.y
	local v223 = v194.y + v194.h - v198.y
	local v224 = math.min(v220, v221, v222, v223)
	local v225 = {
		["centre"] = v198,
		["words"] = {
			["x"] = v215,
			["y"] = v219
		},
		["unlockDrop"] = v201 * v210,
		["scale"] = v210
	}
	local v226 = v191.ring
	local v227 = v224 * 2
	local v228 = math.min(v226, v227)
	v225.ring = math.max(0, v228)
	local v229 = v191.rayLength
	local v230 = v224 - v191.rayFrom
	local v231 = math.min(v229, v230)
	v225.ray = math.max(0, v231)
	v225.area = v194
	return v225
end
function v_u_26.textUnits(p232, p233, p234) -- name: textUnits
	if p233 > 0 and p234 > 0 then
		return p232 * p234 / p233
	else
		return p232
	end
end
local v_u_235 = v_u_1.shop
local function v237(p236) -- name: shopMetrics
	return {
		["titleBand"] = p236.titleBand,
		["titleSize"] = p236.titleSize,
		["subSize"] = p236.subSize,
		["tile"] = p236.tile,
		["gap"] = p236.gap,
		["padding"] = p236.padding,
		["icon"] = p236.icon,
		["coinsSize"] = p236.coinsSize,
		["bonusSize"] = p236.bonusSize,
		["chip"] = p236.chip,
		["coinSize"] = p236.coinSize
	}
end
v_u_26.SHOP_FULL = v237(v_u_235.full)
v_u_26.SHOP_COMPACT = v237(v_u_235.compact)
function v_u_26.shopTexts(p238) -- name: shopTexts
	-- upvalues: (copy) v_u_26
	local v239
	if p238 == "full" then
		v239 = v_u_26.SHOP_FULL
	else
		v239 = v_u_26.SHOP_COMPACT
	end
	return {
		["title"] = v239.titleSize,
		["sub"] = v239.subSize,
		["coins"] = v239.coinsSize,
		["bonus"] = v239.bonusSize,
		["chip"] = v239.chip.textSize,
		["coin"] = v239.coinSize
	}
end
function v_u_26.shop(p240) -- name: shop
	-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_235, (copy) v_u_26
	local v241 = p240.scale
	local v242 = math.max(v241, 0.01)
	local v243 = p240.safeW - v_u_4.gutter
	local v244 = p240.safeH - v_u_4.vgutter
	local v245 = #v_u_2.coinPacks
	local v246 = v_u_26.picker(p240).mode
	local v247
	if v246 == "full" then
		v247 = v_u_26.SHOP_FULL
	else
		v247 = v_u_26.SHOP_COMPACT
	end
	local v248 = v245 * v247.tile.width + (v245 - 1) * v247.gap + v247.padding * 2
	local v249 = v247.titleBand + v247.tile.height + v_u_235.bottom + v247.padding / 2
	local v250 = v243 / v248
	local v251 = v244 / v249
	local v252 = math.min(1, v250, v251)
	local v253 = v244 - v249 * v252
	local v254 = v_u_4.addressClear
	local v255 = math.clamp(v253, 0, v254)
	local v256 = v_u_4.vgutter / 2 + v255
	local v257 = (1 / 0)
	for _, v258 in v_u_26.shopTexts(v246) do
		v257 = math.min(v257, v258)
	end
	local v259 = v_u_235.tileInset
	local v260 = v247.tile.width
	local v261 = v247.tile.height
	local v262 = {}
	for v263 = 1, v245 do
		local v264 = {
			["x"] = v247.padding + (v263 - 1) * (v260 + v247.gap),
			["y"] = v247.titleBand + v247.padding / 2,
			["w"] = v260,
			["h"] = v261
		}
		local v265 = {
			["x"] = (v260 - v247.icon) / 2,
			["y"] = v259,
			["w"] = v247.icon,
			["h"] = v247.icon
		}
		local v266 = {
			["x"] = v259,
			["y"] = v265.y + v265.h + 2,
			["w"] = v260 - 2 * v259,
			["h"] = v247.coinsSize + 4
		}
		local v267 = {
			["tile"] = v264,
			["icon"] = v265,
			["coins"] = v266,
			["bonus"] = {
				["x"] = v259,
				["y"] = v266.y + v266.h,
				["w"] = v260 - 2 * v259,
				["h"] = v247.bonusSize + 4
			},
			["chip"] = {
				["x"] = (v260 - v247.chip.width) / 2,
				["y"] = v261 - v259 - v247.chip.height,
				["w"] = v247.chip.width,
				["h"] = v247.chip.height
			}
		}
		table.insert(v262, v267)
	end
	local v268 = {
		["mode"] = v246,
		["m"] = v247,
		["k"] = v252,
		["px"] = v252 * v242,
		["width"] = v248,
		["height"] = v249
	}
	local v269 = (p240.safeW - v248 * v252) / 2
	v268.x = math.floor(v269)
	v268.y = math.floor(v256)
	v268.tiles = v262
	v268.minText = v257 * v252 * v242
	return v268
end
function v_u_26.glowAt(p270, p271, p272) -- name: glowAt
	local v273 = -p272
	local v274 = math.exp(v273)
	local v275 = -p272 * p270 * p270
	return p271 * (math.exp(v275) - v274) / (1 - v274)
end
function v_u_26.glow(p276, p277, p278) -- name: glow
	-- upvalues: (copy) v_u_26
	local v279 = math.floor(p276)
	local v280 = math.max(1, v279)
	local v281 = 0
	local v282 = {}
	for v283 = 1, v280 do
		local v284 = 1 - (v283 - 1) / v280
		local v285 = v_u_26.glowAt
		local v286 = v284 - 0.5 / v280
		local v287 = v285(math.max(v286, 0), p277, p278)
		local v288 = v281 >= 1 and 0 or 1 - (1 - v287) / (1 - v281)
		local v289 = {
			["scale"] = v284,
			["alpha"] = math.clamp(v288, 0, 1)
		}
		local v290 = (1 - v284) * 1.2
		v289.mix = math.min(1, v290)
		table.insert(v282, v289)
		v281 = v287
	end
	return v282
end
local v291 = v_u_1.deck.frame
local v292 = v_u_1.premium.stroke
local v293 = v_u_1.limited.stroke
local v_u_294 = math.max(v291, v292, v293)
v_u_26.NEIGHBOUR_FRAME = v_u_294
function v_u_26.limited(p295, p296, p297, p298, p299, p300, p301) -- name: limited
	-- upvalues: (copy) v_u_1, (copy) v_u_26, (copy) v_u_294
	local v302 = v_u_1.limited
	local v303 = v302.aura
	local v304 = p297 - 2
	local v305 = math.max(0, v304)
	local v306 = v303.spill
	local v307 = v305 - v302.stroke
	local v308 = math.max(0, v307)
	local v309 = math.min(v306, v308)
	local v310 = {}
	for _, v311 in v_u_26.glow(v303.layers, v303.peak, v303.falloff) do
		local v312 = {
			["width"] = v302.stroke + v309 * v311.scale,
			["alpha"] = v311.alpha
		}
		table.insert(v310, v312)
	end
	local v313 = p301 or 1
	local v314 = v302.inner
	local v315 = v314.width * v313
	local v316 = math.min(p295, p296) / 4
	local v317 = math.min(v315, v316)
	local v318 = {}
	for _, v319 in v_u_26.glow(v314.layers, v314.peak, v314.falloff) do
		local v320 = {}
		local v321 = v317 * v319.scale + 0.5
		local v322 = math.floor(v321)
		v320.width = math.max(1, v322)
		v320.alpha = v319.alpha
		table.insert(v318, v320)
	end
	local v323 = v302.ribbon
	local v324 = v323.hang
	local v325 = v305 - v323.stroke - v_u_294
	local v326 = math.max(0, v325)
	local v327 = math.min(v324, v326)
	local v328 = 7 * v_u_1.burst.em * p300.textSize
	local v329 = math.ceil(v328)
	local v330 = {
		["x"] = -v327
	}
	local v331 = v323.y
	local v332 = p296 - p300.height
	local v333 = math.min(v331, v332)
	v330.y = math.max(0, v333)
	v330.w = v327 + 2 * v323.pad + v329
	v330.h = p300.height
	local v334 = {
		["x"] = nil,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil,
		["x"] = v327 + v323.pad,
		["w"] = v329,
		["h"] = p300.height
	}
	local v335 = v330.y + v330.h + v323.stroke
	local v336 = v330.x + v330.w + v323.stroke
	local v337 = v330.y - v323.stroke
	local v338 = {}
	for v339, v340 in v302.sparkles do
		if v339 > 6 then
			break
		end
		local v341 = v340.size * v313 + 0.5
		local v342 = math.floor(v341)
		local v343 = math.max(4, v342)
		local v344 = v343 / 2
		local v345 = v340.x * p295
		local v346 = p295 - v344
		local v347 = math.max(v344, v346)
		local v348 = math.clamp(v345, v344, v347)
		local v349 = -p298 + v344
		local v350 = -p298 + v344
		local v351 = p299 - v344
		local v352 = math.max(v350, v351)
		local v353 = -p298 + v340.y * (p299 + p298)
		local v354 = math.clamp(v353, v349, v352)
		local v355
		if v348 - v344 < v336 and (v337 < v354 + v344 and v354 - v344 < v335) then
			v355 = v335 + 1 + v344
			if v355 > v352 then
				local v356 = v337 - 1 - v344
				local v357 = math.min(v354, v356)
				v355 = math.max(v349, v357)
			end
		else
			v355 = v354
		end
		local v358 = {
			["x"] = v348,
			["y"] = v355,
			["size"] = v343,
			["s"] = v340.s,
			["delay"] = v340.delay
		}
		table.insert(v338, v358)
	end
	return {
		["aura"] = v310,
		["reach"] = v302.stroke + v309,
		["inner"] = v318,
		["ribbon"] = v330,
		["hang"] = v327,
		["word"] = v334,
		["textSize"] = p300.textSize,
		["sparkles"] = v338
	}
end
function v_u_26.limitedDetail(p359, p360) -- name: limitedDetail
	-- upvalues: (copy) v_u_5
	local v361
	if p359.mode == "full" then
		v361 = v_u_5.full
	else
		v361 = v_u_5.compact
	end
	local v362 = p359.m.padding
	local v363 = v361.gap
	local v364 = math.min(v362, v363)
	local v365 = p360.art
	local v366 = v365.y - (not p360.band and 0 or p360.band.h)
	local v367 = p360.body.h - (v365.y + v365.h)
	local v368 = v364 - v366
	local v369 = math.max(0, v368)
	local v370 = v364 - v367
	local v371 = math.max(0, v370)
	return {
		["box"] = {
			["x"] = v365.x,
			["y"] = v365.y + v369,
			["w"] = v365.w,
			["h"] = v365.h - v369 - v371
		},
		["room"] = v364
	}
end
return v_u_26