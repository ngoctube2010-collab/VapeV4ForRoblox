local v_u_1 = require("../Config/Hud")
local v_u_2 = require("../Config/Taunt")
local v_u_3 = require("./TouchEdit")
local v_u_4 = require("../Config/Ui")
local v_u_5 = {}
local v_u_6 = v_u_4.hud.hotbar
local v_u_7 = v_u_4.hud.feed
local v_u_8 = v_u_4.touchFeel
local v_u_9 = v_u_1.layout.edge
local v_u_10 = v_u_1.layout.gap
local v_u_11 = v_u_1.layout.stackGap
function v_u_5.rect(p12, p13, p14, p15) -- name: rect
	return {
		["x"] = p12,
		["y"] = p13,
		["w"] = p14,
		["h"] = p15
	}
end
function v_u_5.overlaps(p16, p17) -- name: overlaps
	local v18
	if p16.x < p17.x + p17.w and (p17.x < p16.x + p16.w and p16.y < p17.y + p17.h) then
		v18 = p17.y < p16.y + p16.h
	else
		v18 = false
	end
	return v18
end
function v_u_5.inside(p19, p20) -- name: inside
	local v21
	if p19.x >= p20.x - 0.01 and (p19.y >= p20.y - 0.01 and p19.x + p19.w <= p20.x + p20.w + 0.01) then
		v21 = p19.y + p19.h <= p20.y + p20.h + 0.01
	else
		v21 = false
	end
	return v21
end
function v_u_5.union(p22, p23) -- name: union
	local v24 = p22.x
	local v25 = p23.x
	local v26 = math.min(v24, v25)
	local v27 = p22.y
	local v28 = p23.y
	local v29 = math.min(v27, v28)
	local v30 = {
		["x"] = v26,
		["y"] = v29
	}
	local v31 = p22.x + p22.w
	local v32 = p23.x + p23.w
	v30.w = math.max(v31, v32) - v26
	local v33 = p22.y + p22.h
	local v34 = p23.y + p23.h
	v30.h = math.max(v33, v34) - v29
	return v30
end
function v_u_5.clearOf(p35, p36, p37, p38, p39, p40, p41) -- name: clearOf
	-- upvalues: (copy) v_u_5
	local v42 = {
		["x"] = p35 - p37,
		["y"] = p36 - p38,
		["w"] = p37 * 2,
		["h"] = p38 * 2
	}
	local v43 = {
		["x"] = p40.x - p41,
		["y"] = p40.y - p41,
		["w"] = p40.w + p41 * 2,
		["h"] = p40.h + p41 * 2
	}
	if not v_u_5.overlaps(v42, v43) then
		return p35, p36
	end
	local v44 = p36
	local v45 = p35
	local v46 = (1 / 0)
	for _, v47 in {
		{ p35, v43.y - p38 },
		{ p35, v43.y + v43.h + p38 },
		{ v43.x - p37, p36 },
		{ v43.x + v43.w + p37, p36 }
	} do
		local v48 = v47[1]
		local v49 = v47[2]
		local v50 = v48 - p35
		local v51 = math.abs(v50)
		local v52 = v49 - p36
		local v53 = v51 + math.abs(v52)
		if v53 >= v46 then
			continue
		end
		local v54
		if v48 - p37 >= p39.x - 0.01 and (v48 + p37 <= p39.x + p39.w + 0.01 and v49 - p38 >= p39.y - 0.01) then
			v54 = v49 + p38 <= p39.y + p39.h + 0.01
		else
			v54 = false
		end
		if not v54 then
			continue
		end
		v44 = v49
		v45 = v48
		v46 = v53
	end
	return v45, v44
end
function v_u_5.large(p55) -- name: large
	-- upvalues: (copy) v_u_8
	local v56 = p55.touch
	if v56 then
		local v57 = p55.w
		local v58 = p55.h
		v56 = math.min(v57, v58) * p55.scale > v_u_8.largeAbove
	end
	return v56
end
function v_u_5.settingsButton(p59) -- name: settingsButton
	-- upvalues: (copy) v_u_1
	local v60 = v_u_1.topbar
	local v61 = p59.scale
	local v62 = math.max(v61, 0.01)
	local v63 = v60.size / v62
	local v64 = p59.topbar
	local v65 = p59.w - p59.insets.right
	if v64 and v64.height > 0 then
		local v66 = v64.right
		v65 = math.min(v65, v66)
	end
	local v67 = {
		["x"] = v65 - v60.side / v62 - v63,
		["y"] = v60.top / v62,
		["w"] = v63,
		["h"] = v63
	}
	local v68
	if p59.touch then
		local v69 = v60.target
		v68 = math.max(v63, v69)
	else
		v68 = v63
	end
	local v70 = {
		["settingsFace"] = v67
	}
	local v71 = {}
	local v72 = v67.x + (v63 - v68) / 2
	local v73 = v65 - v68
	v71.x = math.min(v72, v73)
	local v74 = v67.y + (v63 - v68) / 2
	v71.y = math.max(v74, 0)
	v71.w = v68
	v71.h = v68
	v70.settings = v71
	return v70
end
function v_u_5.musicButton(p75) -- name: musicButton
	-- upvalues: (copy) v_u_1
	local v76 = v_u_1.topbar
	local v77 = p75.scale
	local v78 = math.max(v77, 0.01)
	local v79 = v76.size / v78
	local v80 = p75.topbar
	local v81 = p75.insets.left + v76.side / v78
	if v80 and v80.height > 0 then
		local v82 = p75.insets.left
		local v83 = v80.left
		v81 = math.max(v82, v83) + v76.leftGap / v78
	end
	local v84 = {
		["x"] = v81,
		["y"] = v76.top / v78,
		["w"] = v79,
		["h"] = v79
	}
	local v85
	if p75.touch then
		local v86 = v76.target
		v85 = math.max(v79, v86)
	else
		v85 = v79
	end
	local v87 = v81 - v76.leftGap / v78 / 2
	local v88 = {
		["settingsFace"] = v84
	}
	local v89 = {}
	local v90 = v84.x + (v79 - v85) / 2
	v89.x = math.max(v90, v87)
	local v91 = v84.y + (v79 - v85) / 2
	v89.y = math.max(v91, 0)
	v89.w = v85
	v89.h = v85
	v88.settings = v89
	return v88
end
local function v_u_98(p92, p93) -- name: button
	local v94 = p93.x + p93.w
	local v95 = p93.y + p93.h
	if p92.anchor ~= "BottomRight" and p92.anchor ~= "TopRight" then
		v94 = p93.x
	end
	if p92.anchor ~= "BottomRight" and p92.anchor ~= "BottomLeft" then
		v95 = p93.y
	end
	local v96 = p92.size[1]
	local v97 = p92.size[2]
	return {
		["x"] = v94 + p92.center[1] - v96 / 2,
		["y"] = v95 + p92.center[2] - v97 / 2,
		["w"] = v96,
		["h"] = v97
	}
end
local function v_u_124(p_u_99, p_u_100, p_u_101) -- name: banner
	-- upvalues: (copy) v_u_1
	local v_u_102 = v_u_1.killBanner
	local v_u_103 = p_u_100.y + v_u_102.clear
	local v104 = v_u_102.minScale
	local v105 = (1 - v_u_102.minScale) * 100
	local v106 = math.round(v105)
	local v107 = math.max(1, v106)
	local function v112(p108) -- name: floor
		-- upvalues: (copy) p_u_99, (copy) p_u_101, (copy) p_u_100, (copy) v_u_103, (copy) v_u_102
		local v109 = p_u_99
		for _, v110 in p_u_101 do
			if v110.x >= p_u_100.x + p108 or (p_u_100.x - p108 >= v110.x + v110.w or v_u_103 >= v110.y + v110.h) then
				continue
			end
			local v111 = v110.y
			v109 = math.min(v109, v111)
		end
		return v109 - v_u_102.gap
	end
	for v113 = 0, v107 do
		local v114 = 1 - (1 - v_u_102.minScale) * v113 / v107
		if v112(v_u_102.width * v114 / 2) - v_u_103 < v_u_102.height * v114 - 1e-6 then
			continue
		end
		v104 = v114
	end
	local v115 = v_u_102.width * v104
	local v116 = v_u_102.height * v104
	local v117 = v112(v115 / 2)
	local v118 = p_u_99 * v_u_102.at - v116 / 2
	local v119 = v117 - v116
	local v120 = math.max(v_u_103, v119)
	local v121 = math.clamp(v118, v_u_103, v120)
	if v117 < v121 + v116 then
		local v122 = v117 - v116
		local v123 = p_u_100.y + v_u_102.clearMin
		v121 = math.max(v122, v123)
	end
	return {
		["x"] = p_u_100.x - v115 / 2,
		["y"] = v121,
		["w"] = v115,
		["h"] = v116
	}, v104
end
local function v_u_176(p125, p126, p127, p128) -- name: stripOf
	-- upvalues: (copy) v_u_1, (copy) v_u_6, (copy) v_u_10, (copy) v_u_5
	local v129 = v_u_1.strip
	local v130 = p125.w
	local v131 = p125.h
	local v132 = p125.insets
	local v133 = v_u_6.slots
	local v134 = v_u_6.chip
	local v135
	if p128 > 0 then
		v135 = p126.y + p126.h - p128
	else
		v135 = v131 - v132.bottom - v129.bottom
	end
	local v136 = v130 / 2
	local v137 = v129.slot
	local v138 = v129.gap
	local v139 = v129.armourGap
	while true do
		local v140 = (v133 + 2) * v137 + v133 * v138 + v139
		local v141 = v135 - v137 - v129.chipHalf
		local v142 = v132.left
		local v143 = p126.x
		local v144 = math.max(v142, v143)
		local v145 = v130 - v132.right
		local v146 = p126.x + p126.w
		local v147 = math.min(v145, v146)
		for _, v148 in p127 do
			if v148.y >= v135 or v141 >= v148.y + v148.h then
				continue
			end
			if v148.x + v148.w / 2 < v136 then
				local v149 = v148.x + v148.w + v_u_10
				v144 = math.max(v144, v149)
			else
				local v150 = v148.x - v_u_10
				v147 = math.min(v147, v150)
			end
		end
		local v151 = v136 - v140 / 2
		local v152 = v147 - v140
		local v153 = math.max(v144, v152)
		local v154 = math.clamp(v151, v144, v153)
		if v154 + v140 <= v147 + 0.01 or v137 <= v129.minSlot then
			local v155 = v_u_1.layout.slotGapMin
			while v154 + ((v133 + 2) * v137 + v133 * v138 + v139) > v147 + 0.01 and (v155 < v138 or v155 < v139) do
				local v156 = v138 - 0.25
				v138 = math.max(v155, v156)
				local v157 = v139 - 0.25
				v139 = math.max(v155, v157)
				local v158 = v136 - ((v133 + 2) * v137 + v133 * v138 + v139) / 2
				local v159 = v147 - ((v133 + 2) * v137 + v133 * v138 + v139)
				local v160 = math.max(v144, v159)
				v154 = math.clamp(v158, v144, v160)
			end
			local v161 = v135 - v137
			local v162 = {
				{
					["x"] = v154,
					["y"] = v161,
					["w"] = v137,
					["h"] = v137
				},
				{
					["x"] = v154 + v137 + v138,
					["y"] = v161,
					["w"] = v137,
					["h"] = v137
				}
			}
			local v163 = v154 + 2 * v137 + v138 + v139
			local v164 = {}
			local v165 = {}
			local v166 = {}
			for v167 = 1, v133 do
				local v168 = v163 + (v167 - 1) * (v137 + v138)
				v165[v167] = {
					["x"] = v168,
					["y"] = v161,
					["w"] = v137,
					["h"] = v137
				}
				v166[v167] = {
					["x"] = v168 + (v137 - v134.w) / 2,
					["y"] = v161 - v134.h / 2,
					["w"] = v134.w,
					["h"] = v134.h
				}
				v164[v167] = {
					["x"] = v168 + (v137 - v134.target) / 2,
					["y"] = v161 - v129.chipHalf,
					["w"] = v134.target,
					["h"] = v134.target
				}
			end
			local v169 = v_u_1.bag.cap
			local v170 = v162[1]
			local v171 = v162[2]
			local v172 = {
				["x"] = (v170.x + v171.x + v171.w) / 2 - v169.w / 2,
				["y"] = v170.y - v169.h / 2,
				["w"] = v169.w,
				["h"] = v169.h
			}
			local v173 = v165[v133]
			local v174 = {
				["x"] = v154,
				["y"] = v161 - v129.chipHalf,
				["w"] = v173.x + v173.w - v154,
				["h"] = v137 + v129.chipHalf
			}
			local v175 = v_u_5.union(v174, v172)
			return {
				["slot"] = v137,
				["gap"] = v138,
				["armourGap"] = v139,
				["slots"] = v165,
				["chips"] = v166,
				["chipTargets"] = v164,
				["armour"] = v162,
				["cap"] = v172,
				["bounds"] = v175,
				["top"] = v175.y
			}
		end
		v137 = v137 - 1
	end
end
function v_u_5.safeOf(p177) -- name: safeOf
	-- upvalues: (copy) v_u_9
	local v178 = p177.insets
	local v179 = {
		["x"] = v178.left + v_u_9,
		["y"] = v178.top + v_u_9
	}
	local v180 = p177.w - v178.left - v178.right - 2 * v_u_9
	v179.w = math.max(v180, 0)
	local v181 = p177.h - v178.top - v178.bottom - 2 * v_u_9
	v179.h = math.max(v181, 0)
	return v179
end
local v_u_182 = v_u_4.touchEdit.ids
local v_u_183 = v_u_4.touchEdit.scale
local v_u_184 = v_u_4.touchEdit.target
local function v_u_518(p185, p186, p_u_187) -- name: computeAt
	-- upvalues: (copy) v_u_5, (copy) v_u_8, (copy) v_u_4, (copy) v_u_98, (copy) v_u_1, (copy) v_u_11, (copy) v_u_10, (copy) v_u_6, (copy) v_u_7, (copy) v_u_176, (copy) v_u_184, (copy) v_u_124, (copy) v_u_2
	local v188 = p185.w
	local v189 = p185.h
	local v190 = p185.scale
	local v191 = math.max(v190, 0.01)
	local v192 = p185.insets
	local v_u_193 = v_u_5.safeOf(p185)
	local v194 = v_u_193.x + v_u_193.w
	local v195 = v_u_193.y + v_u_193.h
	local v196 = p185.touch
	local v197 = v_u_5.large(p185)
	local v198 = {
		["x"] = v188 / 2,
		["y"] = v189 / 2
	}
	local v199, v200, v_u_201
	if v196 then
		local v202
		if v197 then
			v202 = v_u_8.jump.large
		else
			v202 = v_u_8.jump.small
		end
		v199 = {
			["x"] = v188 - v192.right - v202.x / v191,
			["y"] = v189 - v192.bottom - v202.y / v191,
			["w"] = v202.size / v191,
			["h"] = v202.size / v191
		}
		local v203
		if v197 then
			v203 = v_u_8.stick.large
		else
			v203 = v_u_8.stick.small
		end
		v200 = {
			["x"] = v192.left,
			["y"] = v189 - v192.bottom - v203.h / v191,
			["w"] = v203.w / v191,
			["h"] = v203.h / v191
		}
		local v204
		if v197 then
			v204 = v_u_4.touchLarge.PRIMARY or v_u_4.touch.PRIMARY
		else
			v204 = v_u_4.touch.PRIMARY
		end
		local v205 = v_u_98(v204, v_u_193)
		v_u_201 = {
			["x"] = v205.x,
			["y"] = v205.y,
			["w"] = v205.w,
			["h"] = v205.h
		}
		if p186 ~= 1 then
			local v206 = v205.w * p186
			v_u_201 = {
				["x"] = v205.x + v205.w - v206,
				["y"] = v205.y + v205.h - v206,
				["w"] = v206,
				["h"] = v206
			}
		end
	else
		v199 = nil
		v_u_201 = nil
		v200 = nil
	end
	local v207 = v_u_1.topbar
	local v208 = v_u_1.top
	local v_u_209 = v207.size / v191
	local v210 = v207.top / v191
	local v211 = v_u_5.settingsButton(p185)
	local v212 = v211.settingsFace
	local v_u_213 = v211.settings
	local v214 = v_u_5.musicButton(p185)
	local v215 = v214.settingsFace
	local v216 = v214.settings
	local v217 = v_u_193.y
	local v218 = v216.y + v216.h + v_u_11
	local v219 = math.max(v217, v218)
	local v_u_220 = v_u_1.clock
	local v_u_221 = v_u_1.alive
	local v_u_222 = v208.pill
	local v_u_223 = v_u_222.padX * 2 + v_u_222.clockW + v_u_222.gap + v_u_221.width
	local v_u_224 = v207.gap / v191
	local v225 = v198.x - v_u_223 / 2
	local function v231(p226, p227) -- name: rowAt
		-- upvalues: (copy) v_u_223, (copy) v_u_209, (copy) v_u_222, (copy) v_u_220, (copy) v_u_221, (copy) v_u_224
		local v228 = {
			["x"] = p226,
			["y"] = p227,
			["w"] = v_u_223,
			["h"] = v_u_209
		}
		local v229 = p227 + v_u_209 / 2
		local v230 = {
			["x"] = v228.x + v_u_222.padX,
			["y"] = v229 - v_u_220.height / 2,
			["w"] = v_u_222.clockW,
			["h"] = v_u_220.height
		}
		return v228, v230, {
			["x"] = v230.x + v_u_222.clockW + v_u_222.gap,
			["y"] = v229 - v_u_221.height / 2,
			["w"] = v_u_221.width,
			["h"] = v_u_221.height
		}, {
			["x"] = v228.x + v_u_223 + v_u_224,
			["y"] = p227,
			["w"] = v_u_209,
			["h"] = v_u_209
		}
	end
	local v232 = v215.x + v215.w + v208.margin
	local v233 = v216.x + v216.w
	local v234 = math.max(v232, v233)
	local v_u_235, v236, v237, v_u_238 = v231(math.max(v225, v234), v210)
	local v239 = v_u_5.inside(v_u_235, {
		["x"] = 0,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil,
		["w"] = v188,
		["h"] = v189
	})
	if v239 then
		v239 = v_u_238.x + v_u_238.w <= v212.x - v_u_10 + 0.01
	end
	if not v239 then
		local v240 = v192.top
		local v241 = v210 + v_u_209
		v_u_235, v236, v237, v_u_238 = v231(v225, math.max(v240, v241) + v208.under)
	end
	local v242 = {
		["x"] = nil,
		["y"] = nil,
		["w"] = 0,
		["h"] = 0,
		["x"] = v_u_238.x + v_u_238.w / 2,
		["y"] = v_u_238.y + v_u_238.h
	}
	local v243 = v189 < v208.rowBelowHeight
	local v244 = v_u_5.union(v_u_235, v_u_238)
	local v245 = v237.x + v_u_221.countWidth + v_u_1.kills.gap
	local v246 = {
		["x"] = v245,
		["y"] = v237.y
	}
	local v247 = v237.x + v237.w - v245
	v246.w = math.max(v247, 0)
	v246.h = v237.h
	local v248 = v_u_6.slots
	local v249
	if v196 then
		v249 = v_u_6.touchSlot
	else
		v249 = v_u_6.slot
	end
	local v250
	if v196 then
		v250 = v_u_6.touchGap
	else
		v250 = v_u_6.gap
	end
	local v251 = p185.lift or 0
	local v252 = math.max(v251, 0)
	if v252 > 0 then
		if v243 then
			local v253 = v_u_1.watch.slot
			v249 = math.min(v249, v253)
		end
		local v254 = v244.y + v244.h + v208.feedGap + v_u_7.max * v_u_7.rowHeight + (v_u_7.max - 1) * 4
		if p185.mate then
			local v255 = v219 + v_u_1.mate.height
			v254 = math.max(v254, v255)
		end
		local v256 = v244.y + v244.h
		local v257 = math.max(v256, v254) + v_u_10
		local v258 = v195 - v252 - v257
		local v259 = v_u_6.chip.target / 2 + v_u_1.health.gap + v_u_1.health.barHeight + v_u_11
		local v260 = v_u_1.status.size
		local v261 = v_u_1.itemName.height
		local v262 = v258 - (v259 + math.max(v260, v261))
		local v263 = math.floor(v262)
		local v264 = v_u_1.watch.minSlot
		local v265 = math.min(v264, v249)
		v249 = math.clamp(v263, v265, v249)
	end
	local v266 = {}
	for _, v267 in { v200, v199, v_u_201 } do
		if not v267 then
			continue
		end
		table.insert(v266, v267)
	end
	local v268 = v_u_6.bottom - v192.bottom
	local v269 = math.max(v268, v252)
	local v270, v271
	while true do
		local v272 = v248 * v249 + (v248 - 1) * v250
		local v273 = v195 - v269 - v249
		local v274 = v_u_6.chip.target / 2 + v_u_1.health.gap + v_u_1.health.barHeight + v_u_11
		local v275 = v_u_1.status.size
		local v276 = v_u_1.itemName.height
		local v277 = v273 - (v274 + math.max(v275, v276))
		local v278 = v_u_193.x + (2 * v_u_1.armour.size + v_u_1.armour.gap) + v_u_10
		v270 = v194
		for _, v279 in v266 do
			if v279.y >= v273 + v249 or v277 >= v279.y + v279.h then
				continue
			end
			if v279.x + v279.w / 2 < v198.x then
				local v280 = v279.x + v279.w + v_u_10 + (2 * v_u_1.armour.size + v_u_1.armour.gap) + v_u_10
				v278 = math.max(v278, v280)
			else
				local v281 = v279.x - v_u_10
				v194 = math.min(v194, v281)
			end
		end
		local v282 = v198.x - v272 / 2
		local v283 = v194 - v272
		local v284 = math.max(v278, v283)
		local v285 = math.clamp(v282, v278, v284)
		v271 = {
			["x"] = v285,
			["y"] = v273,
			["w"] = v272,
			["h"] = v249
		}
		if v285 + v272 <= v194 + 0.01 or v249 <= v_u_6.minSlot then
			break
		end
		v249 = v249 - 1
		v194 = v270
	end
	if v271.x + v271.w > v194 + 0.01 and v248 > 1 then
		local v286 = (v194 - v278 - v248 * v249) / (v248 - 1)
		local v287 = v_u_1.layout.slotGapMin
		local v288 = math.min(v250, v286)
		v250 = math.max(v287, v288)
		local v289 = v248 * v249 + (v248 - 1) * v250
		local v290 = v198.x - v289 / 2
		local v291 = v194 - v289
		local v292 = math.max(v278, v291)
		v271 = {
			["x"] = math.clamp(v290, v278, v292),
			["y"] = v271.y,
			["w"] = v289,
			["h"] = v249
		}
	end
	local v293 = v_u_6.chip
	local v294 = {}
	local v295 = {}
	local v296 = {}
	for v297 = 1, v248 do
		local v298 = v271.x + (v297 - 1) * (v249 + v250)
		v294[v297] = {
			["x"] = v298,
			["y"] = v271.y,
			["w"] = v249,
			["h"] = v249
		}
		v295[v297] = {
			["x"] = v298 + (v249 - v293.w) / 2,
			["y"] = v271.y - v293.h / 2,
			["w"] = v293.w,
			["h"] = v293.h
		}
		v296[v297] = {
			["x"] = v298 + (v249 - v293.target) / 2,
			["y"] = v271.y - v293.target / 2,
			["w"] = v293.target,
			["h"] = v293.target
		}
	end
	local v299 = v_u_1.bag
	local v300
	if v196 then
		v300 = v299.tileTouch
	else
		v300 = v299.tilePc
	end
	local v301 = math.min(v300, v249)
	local v302 = {
		["x"] = v271.x - v299.gap - v301,
		["y"] = v271.y + v249 - v301,
		["w"] = v301,
		["h"] = v301
	}
	local v303 = {
		["x"] = v302.x + (v301 - v299.cap.w) / 2,
		["y"] = v302.y - v299.cap.h / 2,
		["w"] = v299.cap.w,
		["h"] = v299.cap.h
	}
	local v304, v305
	if v196 then
		v304 = nil
		v305 = nil
	else
		local v306 = v_u_1.truce
		local v307 = v306.tilePc
		local v308 = math.min(v307, v249)
		v305 = {
			["x"] = v271.x + v271.w + v306.tileGap,
			["y"] = v271.y + v249 - v308,
			["w"] = v308,
			["h"] = v308
		}
		v304 = {
			["x"] = v305.x + (v308 - v306.cap.w) / 2,
			["y"] = v305.y - v306.cap.h / 2,
			["w"] = v306.cap.w,
			["h"] = v306.cap.h
		}
	end
	local v309, v310
	if v305 then
		local v311 = v_u_1.throw
		local v312 = v311.tilePc
		local v313 = math.min(v312, v249)
		v309 = {
			["x"] = v305.x + v305.w + v311.tileGap,
			["y"] = v271.y + v249 - v313,
			["w"] = v313,
			["h"] = v313
		}
		v310 = {
			["x"] = v309.x + (v313 - v311.cap.w) / 2,
			["y"] = v309.y - v311.cap.h / 2,
			["w"] = v311.cap.w,
			["h"] = v311.cap.h
		}
	else
		v309 = nil
		v310 = nil
	end
	local v314 = v_u_1.health
	local v315 = v271.y - v293.target / 2 - v314.gap - v314.barHeight
	local v316 = {
		["x"] = v271.x,
		["y"] = v315,
		["w"] = v271.w - v314.numberWidth - v_u_11,
		["h"] = v314.barHeight
	}
	local v317 = v314.numberSize + 4
	local v318 = {
		["x"] = v316.x + v316.w + v_u_11,
		["y"] = v315 + v314.barHeight / 2 - v317 / 2,
		["w"] = v314.numberWidth,
		["h"] = v317
	}
	local v319 = v_u_1.armour
	local v320 = v315 + v314.barHeight / 2 - v319.size / 2
	local v321 = {
		{
			["x"] = v271.x - v_u_10 - (2 * v_u_1.armour.size + v_u_1.armour.gap),
			["y"] = v320,
			["w"] = v319.size,
			["h"] = v319.size
		},
		{
			["x"] = v271.x - v_u_10 - v319.size,
			["y"] = v320,
			["w"] = v319.size,
			["h"] = v319.size
		}
	}
	local v322 = v_u_1.status
	local v323 = #v322.kinds * v322.size + (#v322.kinds - 1) * v322.gap
	local v324 = v318.y
	local v325 = math.min(v315, v324) - v_u_11
	local v326 = {
		["x"] = v271.x + v271.w - v323,
		["y"] = v325 - v322.size,
		["w"] = v323,
		["h"] = v322.size
	}
	local v327 = v_u_1.buffs
	local v328 = v327.cols * v327.chip.w + (v327.cols - 1) * v327.gap
	local v329 = v327.rows * v327.chip.h + (v327.rows - 1) * v327.rowGap
	local v330 = {
		["x"] = v271.x + v271.w - v328,
		["y"] = v326.y - v_u_11 - v329,
		["w"] = v328,
		["h"] = v329
	}
	local v331 = v271.w - 2 * (v323 + v_u_10)
	local v332 = math.max(v331, 0)
	local v333 = {
		["x"] = v271.x + (v271.w - v332) / 2,
		["y"] = v325 - v_u_1.itemName.height,
		["w"] = v332,
		["h"] = v_u_1.itemName.height
	}
	local v334 = {}
	for _, v335 in { v200, v199 } do
		if not v335 then
			continue
		end
		table.insert(v334, v335)
	end
	local v336 = v_u_176(p185, v_u_193, v334, v252)
	local v337 = v271
	for _, v338 in {
		v296[1],
		v316,
		v318,
		v321[1],
		v321[2],
		v326,
		v333,
		v302,
		v303
	} do
		v271 = v_u_5.union(v271, v338)
	end
	for _, v339 in {
		v305,
		v304,
		v309,
		v310
	} do
		if not v339 then
			continue
		end
		v271 = v_u_5.union(v271, v339)
	end
	local v340 = v_u_1.stealth.hidden
	local v341 = v_u_1.stealth.rooted
	local v342 = {
		["x"] = v337.x,
		["y"] = v325 - v340.height
	}
	local v343 = v340.width
	local v344 = v333.x - v337.x - v_u_11
	local v345 = math.min(v343, v344)
	v342.w = math.max(v345, 0)
	v342.h = v340.height
	local v346 = {
		["x"] = v342.x,
		["y"] = v342.y - v_u_11 - v342.h,
		["w"] = v342.w,
		["h"] = v342.h
	}
	local v347 = v341.width
	local v348 = math.min(v347, v332)
	local v349 = {
		["x"] = v337.x + (v337.w - v348) / 2,
		["y"] = v325 - v341.height,
		["w"] = v348,
		["h"] = v341.height
	}
	local v350, v351, v352, v353, v354, v355
	if v_u_201 then
		local v_u_356 = v_u_1.slide
		local v_u_357 = v_u_1.sprint
		local v_u_358 = v_u_1.throw
		local v_u_359 = v_u_1.truce
		local v360 = v_u_1.prone
		local v_u_361 = v_u_356.size * p186
		local v362 = v_u_184
		local v_u_363 = math.max(v_u_361, v362)
		if v_u_361 >= v_u_363 - 0.001 then
			v_u_361 = nil
		end
		local v_u_364 = v_u_357.size * p186
		local v365 = v_u_184
		local v_u_366 = math.max(v_u_364, v365)
		if v_u_364 >= v_u_366 - 0.001 then
			v_u_364 = nil
		end
		local v_u_367 = v_u_358.size * p186
		local v368 = v_u_184
		local v_u_369 = math.max(v_u_367, v368)
		if v_u_367 >= v_u_369 - 0.001 then
			v_u_367 = nil
		end
		local v_u_370 = v_u_359.size * p186
		local v371 = v_u_184
		local v_u_372 = math.max(v_u_370, v371)
		if v_u_370 >= v_u_372 - 0.001 then
			v_u_370 = nil
		end
		local v_u_373 = v_u_1.layout.keyGapMin
		local function v376(p374) -- name: clear
			-- upvalues: (copy) v_u_193, (copy) v_u_213, (ref) v_u_235, (ref) v_u_238, (ref) v_u_5, (copy) v_u_373
			if p374.y < v_u_193.y - 0.01 then
				return false
			end
			for _, v375 in { v_u_213, v_u_235, v_u_238 } do
				if not v_u_5.overlaps(p374, {
					["x"] = v375.x,
					["y"] = v375.y,
					["w"] = v375.w,
					["h"] = v375.h + v_u_373
				}) then
					continue
				end
				return false
			end
			return true
		end
		local v377 = v_u_356.gap
		local v378 = v_u_357.gap
		local v379 = v_u_358.gap
		local v380 = v_u_359.gap
		local v381 = math.max(v377, v378, v379, v380)
		local function v395(p382) -- name: keysAt
			-- upvalues: (copy) v_u_201, (copy) v_u_363, (copy) v_u_356, (copy) v_u_361, (copy) v_u_366, (copy) v_u_357, (copy) v_u_364, (copy) v_u_358, (copy) v_u_369, (copy) v_u_367, (copy) v_u_372, (copy) v_u_359, (copy) v_u_370
			local v383 = {
				["x"] = v_u_201.x + (v_u_201.w - v_u_363) / 2
			}
			local v384 = v_u_201.y
			local v385 = v_u_356.gap
			v383.y = v384 - math.min(v385, p382) - v_u_363
			v383.w = v_u_363
			v383.h = v_u_363
			v383.face = v_u_361
			local v386 = {
				["x"] = v383.x + (v_u_363 - v_u_366) / 2
			}
			local v387 = v383.y
			local v388 = v_u_357.gap
			v386.y = v387 - math.min(v388, p382) - v_u_366
			v386.w = v_u_366
			v386.h = v_u_366
			v386.face = v_u_364
			local v389 = {}
			local v390 = v383.x
			local v391 = v_u_358.gap
			v389.x = v390 - math.min(v391, p382) - v_u_369
			v389.y = v383.y + (v_u_363 - v_u_369) / 2
			v389.w = v_u_369
			v389.h = v_u_369
			v389.face = v_u_367
			local v392 = {
				["x"] = v389.x + (v_u_369 - v_u_372) / 2
			}
			local v393 = v389.y
			local v394 = v_u_359.gap
			v392.y = v393 - math.min(v394, p382) - v_u_372
			v392.w = v_u_372
			v392.h = v_u_372
			v392.face = v_u_370
			return v383, v386, v389, v392
		end
		while v_u_373 < v381 do
			local _, v396, _, v397 = v395(v381)
			if v376(v396) and v376(v397) then
				break
			end
			local v398 = v381 - 0.25
			v381 = math.max(v_u_373, v398)
		end
		v350, v351, v352, v353 = v395(v381)
		local v399 = v_u_356.gap
		v354 = math.min(v399, v381)
		local v400 = v360.size * p186
		local v401 = v_u_184
		local v402 = math.max(v400, v401)
		if v400 >= v402 - 0.001 then
			v400 = nil
		end
		v355 = {
			["x"] = v352.x + (v_u_369 - v402) / 2,
			["y"] = v352.y + (v_u_369 - v402) / 2,
			["w"] = v402,
			["h"] = v402,
			["face"] = v400
		}
	else
		v352 = nil
		v354 = nil
		v351 = nil
		v350 = nil
		v353 = nil
		v355 = nil
	end
	local v403 = v_u_7.max
	local v404 = v403 * v_u_7.rowHeight + (v403 - 1) * 4
	local v405 = v_u_7.width
	local v406 = v_u_193.w
	local v407 = math.min(v405, v406)
	local v408 = {
		["x"] = v198.x - v407 / 2,
		["y"] = v244.y + v244.h + v208.feedGap,
		["w"] = v407,
		["h"] = v404
	}
	local v409 = v408.y + v408.h
	local v410 = v_u_4.hud.toasts.width
	local v411 = v409 + v_u_4.hud.toasts.gap
	local v412 = {
		["x"] = v198.x - v410 / 2,
		["y"] = v411,
		["w"] = v410
	}
	local v413 = v198.y - v_u_1.crosshair.zone - v411
	v412.h = math.max(v413, 0)
	local v414 = v_u_1.mate
	local v415
	if p185.mate then
		local v416 = v408.x - v_u_10
		if v412.y < v219 + v414.height then
			local v417 = v412.x - v_u_10
			v416 = math.min(v416, v417)
		end
		v415 = {
			["x"] = v_u_193.x,
			["y"] = v219
		}
		local v418 = v414.width
		local v419 = v416 - v_u_193.x
		local v420 = math.min(v418, v419)
		v415.w = math.max(v420, 0)
		v415.h = v414.height
	else
		v415 = nil
	end
	local v421 = v_u_1.prompt.margin
	local v422 = v244.y + v244.h
	local v423 = math.max(v422, v409) + v421
	if v_u_201 then
		v270 = v_u_201.x - v421
	end
	for _, v424 in {
		v351,
		v350,
		v352,
		v353,
		v355
	} do
		if not v424 then
			continue
		end
		local v425 = v424.x - v421
		v270 = math.min(v270, v425)
	end
	local v426 = {
		["x"] = v_u_193.x,
		["y"] = v423
	}
	local v427 = v270 - v_u_193.x
	v426.w = math.max(v427, 0)
	local v428 = v271.y - v421 - v423
	v426.h = math.max(v428, 0)
	if p_u_187 then
		local function v435(p429, p430) -- name: placed
			-- upvalues: (copy) p_u_187
			local v431 = p_u_187[p429]
			if p430 == nil or (v431 == nil or not v431.custom) then
				return p430
			end
			local v432 = v431.rect
			local v433 = {
				["x"] = v432.x,
				["y"] = v432.y,
				["w"] = v432.w,
				["h"] = v432.h
			}
			local v434
			if v431.face < v432.w - 0.001 then
				v434 = v431.face
			else
				v434 = nil
			end
			v433.face = v434
			return v433
		end
		v_u_201 = v435("attack", v_u_201)
		v350 = v435("slide", v350)
		v351 = v435("sprint", v351)
		v352 = v435("throw", v352)
		v353 = v435("truce", v353)
		v355 = v435("prone", v355)
	end
	local v436 = {
		v337,
		v316,
		v318,
		v321[1],
		v321[2],
		v302,
		v303
	}
	for _, v437 in v296 do
		table.insert(v436, v437)
	end
	for _, v438 in {
		v_u_201,
		v351,
		v350,
		v352,
		v353,
		v355,
		v305,
		v304,
		v309,
		v310,
		v199,
		v200
	} do
		if not v438 then
			continue
		end
		table.insert(v436, v438)
	end
	local v439, v440 = v_u_124(v189, v198, v436)
	local v441 = v_u_1.killBanner.gap
	local v_u_442 = {
		["x"] = v439.x - v441,
		["y"] = v439.y - v441,
		["w"] = v439.w + 2 * v441,
		["h"] = v439.h + 2 * v441
	}
	local v443
	if v_u_5.overlaps(v342, v_u_442) or v_u_5.overlaps(v346, v_u_442) then
		local v444 = v321[1].x
		local v445 = v342.w
		local v446 = v_u_442.x - v444
		local v447 = math.min(v445, v446)
		local v448 = v340.minWidth
		local v449 = math.max(v447, v448)
		local v450 = v342.x
		local v451 = v_u_442.x - v449
		local v452 = math.min(v450, v451)
		local v453 = math.max(v444, v452)
		local v454 = v342.y
		local v455 = v321[1].y - v_u_1.stealth.armourGap - v340.height
		local v456 = math.min(v454, v455)
		v342 = {
			["x"] = v453,
			["y"] = v456,
			["w"] = v449,
			["h"] = v340.height
		}
		v346 = {
			["x"] = v453,
			["y"] = v456 - v_u_11 - v340.height,
			["w"] = v449,
			["h"] = v340.height
		}
		v443 = false
	else
		v443 = true
	end
	local v_u_457 = {}
	for _, v458 in {
		v_u_201,
		v351,
		v350,
		v352,
		v353,
		v355
	} do
		if not v458 then
			continue
		end
		local v459 = {
			["x"] = v458.x - v_u_10,
			["y"] = v458.y - v_u_10,
			["w"] = v458.w + 2 * v_u_10,
			["h"] = v458.h + 2 * v_u_10
		}
		table.insert(v_u_457, v459)
	end
	local v460 = v_u_1.crosshair.zone
	local v_u_461 = {
		["x"] = v198.x - v460,
		["y"] = v198.y - v460,
		["w"] = 2 * v460,
		["h"] = 2 * v460
	}
	local function v464(p462) -- name: sharpClear
		-- upvalues: (ref) v_u_5, (copy) v_u_193, (copy) v_u_442, (copy) v_u_461, (copy) v_u_457
		if not v_u_5.inside(p462, v_u_193) or (v_u_5.overlaps(p462, v_u_442) or v_u_5.overlaps(p462, v_u_461)) then
			return false
		end
		for _, v463 in v_u_457 do
			if not v_u_5.overlaps(p462, v463) then
				continue
			end
			return false
		end
		return true
	end
	local v465 = {
		["x"] = v330.x + v330.w - v328,
		["y"] = v330.y - v327.rowGap - v327.chip.h,
		["w"] = v328,
		["h"] = v327.chip.h
	}
	local v466 = {
		["x"] = v330.x - v_u_10 - v328,
		["y"] = v330.y + v330.h - v327.chip.h,
		["w"] = v328,
		["h"] = v327.chip.h
	}
	if not v464(v465) then
		if v464(v466) then
			v465 = v466
		else
			for _ = 1, #v_u_457 do
				local v467 = false
				for _, v468 in v_u_457 do
					if not v_u_5.overlaps(v465, v468) then
						continue
					end
					v465 = {
						["x"] = v468.x - v465.w,
						["y"] = v465.y,
						["w"] = v465.w,
						["h"] = v465.h
					}
					v467 = true
				end
				if v467 then
					break
				end
			end
		end
	end
	local v469 = v_u_1.zipHint
	local v470 = {
		["x"] = v198.x - v469.width / 2,
		["y"] = v198.y - v469.above - v469.height,
		["w"] = v469.width,
		["h"] = v469.height
	}
	local v471 = v_u_2.key
	local v472
	if v196 and v200 then
		local v473 = v471.touch.w
		local v474 = v471.touch.h
		local v475 = v198.x + v_u_1.crosshair.zone
		local v476 = v_u_193.x + v_u_193.w
		for _, v477 in {
			v_u_201,
			v351,
			v350,
			v352,
			v353,
			v355
		} do
			if not v477 or v475 >= v477.x then
				continue
			end
			local v478 = v477.x
			v476 = math.min(v476, v478)
		end
		local v479 = v476 - v471.gap - v473
		local v480 = v475 + v471.gap
		local v481 = math.max(v479, v480)
		local v482 = v_u_193.x
		local v483 = v_u_193.x
		local v484 = v_u_193.x + v_u_193.w - v473
		local v485 = math.max(v483, v484)
		local v486 = math.clamp(v481, v482, v485)
		v472 = {
			["x"] = v486,
			["y"] = v408.y + v408.h + v471.gap,
			["w"] = v473,
			["h"] = v474
		}
		for _, v487 in v_u_457 do
			if not v_u_5.overlaps(v472, v487) then
				continue
			end
			local v488, v489 = v_u_5.clearOf(v486 + v473 / 2, v472.y + v474 / 2, v473 / 2, v474 / 2, v_u_193, v487, 0)
			v472 = {
				["x"] = v488 - v473 / 2,
				["y"] = v489 - v474 / 2,
				["w"] = v473,
				["h"] = v474
			}
		end
	else
		local v490
		if v196 then
			v490 = v471.touch
		else
			v490 = v471.pc
		end
		local v491 = v490.w
		local v492 = v490.h
		local v493 = v439.x + v439.w + v471.gap
		if v493 + v491 > v_u_193.x + v_u_193.w then
			v493 = v439.x - v471.gap - v491
		end
		v472 = {
			["x"] = v493,
			["y"] = v439.y + v439.h / 2 - v492 / 2,
			["w"] = v491,
			["h"] = v492
		}
	end
	local v494 = v_u_4.hud.toasts
	local v495
	if v412.h < v494.height then
		local v496 = v271.y
		if v200 then
			local v497 = v200.y
			v496 = math.min(v496, v497)
		end
		local v498 = v496 - v494.gap
		if v415 then
			v219 = v415.y + v415.h + v494.gap
		end
		local v499 = v498 - v494.height
		local v500 = math.min(v219, v499)
		local v501 = v198.x - v_u_1.crosshair.zone - v_u_10
		local v502 = v408.x - v_u_10
		local v503 = math.min(v501, v502)
		if v439.y < v498 and v500 < v439.y + v439.h then
			local v504 = v439.x - v_u_10
			v503 = math.min(v503, v504)
		end
		v495 = {
			["x"] = v_u_193.x,
			["y"] = v500
		}
		local v505 = v494.width
		local v506 = v503 - v_u_193.x
		local v507 = math.min(v505, v506)
		v495.w = math.max(v507, 0)
		local v508 = v498 - v500
		v495.h = math.max(v508, 0)
	else
		v495 = nil
	end
	local v509 = v_u_1.lobbyKey.card
	local v510 = v509.width
	local v511 = v_u_193.w
	local v512 = math.min(v510, v511)
	local v513 = {}
	local v514 = v_u_193.x
	local v515 = v215.x
	local v516 = v198.x - v_u_1.crosshair.zone - v_u_10 - v512
	local v517 = math.min(v515, v516)
	v513.x = math.max(v514, v517)
	v513.y = v216.y + v216.h + v_u_10
	v513.w = v512
	v513.h = 2 * v509.pad + v509.title + v509.line + v509.gap + v509.key
	return {
		["screen"] = p185,
		["safe"] = v_u_193,
		["centre"] = v198,
		["touch"] = v196,
		["large"] = v197,
		["row"] = true,
		["compact"] = v243,
		["band"] = v239,
		["plate"] = v_u_235,
		["compass"] = v_u_238,
		["clock"] = v236,
		["alive"] = v237,
		["kills"] = v246,
		["distance"] = v242,
		["top"] = v244,
		["mate"] = v415,
		["feed"] = v408,
		["toasts"] = v412,
		["toastsSide"] = v495,
		["view"] = v_u_213,
		["settings"] = v_u_213,
		["settingsFace"] = v212,
		["lobby"] = v216,
		["lobbyFace"] = v215,
		["lobbyCard"] = v513,
		["slot"] = v249,
		["gap"] = v250,
		["hotbar"] = v337,
		["slots"] = v294,
		["bag"] = v302,
		["bagCap"] = v303,
		["strip"] = v336,
		["chips"] = v295,
		["chipTargets"] = v296,
		["health"] = v316,
		["healthNumber"] = v318,
		["armour"] = v321,
		["status"] = v326,
		["buffs"] = v330,
		["sharp"] = v465,
		["name"] = v333,
		["bottom"] = v271,
		["attack"] = v_u_201,
		["sprint"] = v351,
		["slide"] = v350,
		["throw"] = v352,
		["truce"] = v353,
		["prone"] = v355,
		["keyGap"] = v354,
		["truceTile"] = v305,
		["truceCap"] = v304,
		["throwTile"] = v309,
		["throwCap"] = v310,
		["hidden"] = v342,
		["chipAbove"] = v346,
		["chipCap"] = v443,
		["rooted"] = v349,
		["jump"] = v199,
		["stick"] = v200,
		["promptBox"] = v426,
		["banner"] = v439,
		["bannerScale"] = v440,
		["zipHint"] = v470,
		["taunt"] = v472,
		["keyScale"] = not v196 and 1 or p186,
		["keyWant"] = not v196 and 1 or p186,
		["scene"] = nil,
		["placed"] = {}
	}
end
local function v_u_526(p519) -- name: fits
	-- upvalues: (copy) v_u_1, (copy) v_u_5, (copy) v_u_10
	local v520 = v_u_1.layout.keyGapMin
	for _, v521 in {
		p519.attack,
		p519.slide,
		p519.sprint,
		p519.throw,
		p519.truce,
		p519.prone
	} do
		if v521 == nil then
			continue
		end
		if not v_u_5.inside(v521, p519.safe) then
			return false
		end
		for _, v522 in { p519.bottom, p519.jump, p519.stick } do
			if not (v522 and v_u_5.overlaps(v521, v522)) then
				continue
			end
			return false
		end
		for _, v523 in { p519.settings, p519.plate, p519.compass } do
			if not (v523 and v_u_5.overlaps(v521, {
				["x"] = v523.x,
				["y"] = v523.y,
				["w"] = v523.w,
				["h"] = v523.h + v520
			})) then
				continue
			end
			return false
		end
	end
	local v524 = p519.attack
	if v524 then
		local v525 = {
			["x"] = v524.x - v_u_10 + 0.01,
			["y"] = v524.y,
			["w"] = v524.w + v_u_10 - 0.01,
			["h"] = v524.h
		}
		if v_u_5.overlaps(v525, p519.hotbar) then
			return false
		end
	end
	return true
end
local function v_u_532(p527, p528) -- name: scaled
	-- upvalues: (copy) v_u_518, (copy) v_u_526, (copy) v_u_183
	local v529 = v_u_518(p527, p528, nil)
	while p528 > 1.000001 and not v_u_526(v529) do
		local v530 = (p528 - v_u_183.step) * 1000
		local v531 = math.round(v530) / 1000
		p528 = math.max(1, v531)
		v529 = v_u_518(p527, p528, nil)
	end
	return v529
end
function v_u_5.scene(p533, p534, p535) -- name: scene
	-- upvalues: (copy) v_u_182, (copy) v_u_5, (copy) v_u_1, (copy) v_u_4
	if not p533.touch then
		return nil
	end
	local v536 = {
		["attack"] = p533.attack,
		["slide"] = p533.slide,
		["sprint"] = p533.sprint,
		["throw"] = p533.throw,
		["truce"] = p533.truce,
		["prone"] = p533.prone
	}
	local v537 = {}
	for _, v538 in v_u_182 do
		local v539 = v536[v538]
		if not v539 then
			continue
		end
		local v540 = v539.face
		local v541 = {
			["rect"] = {
				["x"] = v539.x,
				["y"] = v539.y,
				["w"] = v539.w,
				["h"] = v539.h
			}
		}
		if type(v540) ~= "number" then
			local v542 = v539.w
			local v543 = v539.h
			v540 = math.min(v542, v543)
		end
		v541.face = v540
		v537[v538] = v541
	end
	local v544 = {}
	if p533.jump then
		v544.JUMP = p533.jump
	end
	if p533.stick then
		v544.STICK = p533.stick
	end
	v544.TOP = v_u_5.union(p533.top, p533.feed)
	v544.SETTINGS = p533.settings
	v544.LOBBY = p533.lobby
	local v545 = p533.bottom
	for _, v546 in {
		p533.hidden,
		p533.chipAbove,
		p533.rooted,
		p533.buffs
	} do
		if v546.w <= 0 or v546.h <= 0 then
			continue
		end
		v545 = v_u_5.union(v545, v546)
	end
	v544.HOTBAR = v545
	local v547 = v_u_1.crosshair.zone
	v544.CROSSHAIR = v_u_5.union({
		["x"] = p533.centre.x - v547,
		["y"] = p533.centre.y - v547,
		["w"] = 2 * v547,
		["h"] = 2 * v547
	}, p533.zipHint)
	local v548 = v_u_1.killBanner
	local v549 = p533.centre.y + v548.clear
	local v550 = p533.banner
	if v550.y >= v549 - 1e-6 then
		local v551 = v548.width * v548.minScale
		local v552 = v548.height * v548.minScale
		v544.BANNER = {
			["x"] = p533.centre.x - v551 / 2,
			["y"] = v549,
			["w"] = v551,
			["h"] = v552 + v548.gap
		}
	else
		v544.BANNER = {
			["x"] = v550.x,
			["y"] = v550.y,
			["w"] = v550.w,
			["h"] = v550.h + v548.gap
		}
	end
	local v553 = p533.mate
	if v553 and (v553.w > 0 and v553.h > 0) then
		v544.MATE = v553
	end
	local v554 = v_u_4.hud.toasts
	local v555 = v_u_4.touchEdit.noticeRows
	local v556 = v555 * v554.height + (v555 - 1) * v554.gap
	for v557, v558 in {
		["NOTICES"] = p533.toasts,
		["NOTICES_LEFT"] = p533.toastsSide
	} do
		if not v558 or (v558.w <= 0 or v558.h <= 0) then
			continue
		end
		local v559 = {
			["x"] = v558.x,
			["y"] = v558.y,
			["w"] = v558.w
		}
		local v560 = v558.h
		v559.h = math.min(v560, v556)
		v544[v557] = v559
	end
	if p535 then
		for _, v561 in p535 do
			v544[v561] = nil
		end
	end
	if p534 then
		for v562, v563 in p534 do
			v544[v562] = v563
		end
	end
	return {
		["safe"] = p533.safe,
		["elements"] = v537,
		["locks"] = v544
	}
end
function v_u_5.compute(p564) -- name: compute
	-- upvalues: (copy) v_u_518, (copy) v_u_183, (copy) v_u_532, (copy) v_u_5, (copy) v_u_3
	if not p564.touch then
		return v_u_518(p564, 1, nil)
	end
	local v565 = p564.keyScale or 1
	local v566 = v_u_183.min
	local v567 = v_u_183.max
	local v568 = math.clamp(v565, v566, v567)
	local v569 = v_u_532(p564, v568)
	v569.keyWant = v568
	local v570 = v_u_5.scene(v569, p564.locks, p564.free)
	v569.scene = v570
	local v571 = p564.keys
	if v570 == nil or (v571 == nil or v571 == "") then
		return v569
	end
	local v572 = v_u_3.decode(v571)
	if next(v572) == nil then
		return v569
	end
	local v573 = v_u_3.resolve(v570, v572)
	local v574 = v_u_3.placed(v573)
	if #v574 == 0 then
		return v569
	end
	local v575 = v_u_518(p564, v569.keyScale, v573)
	v575.keyWant = v568
	v575.scene = v570
	v575.placed = v574
	return v575
end
function v_u_5.keyCap(p576) -- name: keyCap
	-- upvalues: (copy) v_u_532, (copy) v_u_183
	return not p576.touch and 1 or v_u_532(p576, v_u_183.max).keyScale
end
function v_u_5.stripTop(p577) -- name: stripTop
	-- upvalues: (copy) v_u_5
	return v_u_5.compute(p577).strip.top
end
function v_u_5.stripRaise(p578) -- name: stripRaise
	-- upvalues: (copy) v_u_5, (copy) v_u_1
	return p578.h - v_u_5.stripTop(p578) + v_u_1.strip.above
end
function v_u_5.shift(_, _) -- name: shift
	return 0
end
function v_u_5.compassScale(_, _) -- name: compassScale
	return 1
end
function v_u_5.distanceShown(_, _) -- name: distanceShown
	return false
end
function v_u_5.topAt(p579, _) -- name: topAt
	return p579.top
end
function v_u_5.addressTop(p580) -- name: addressTop
	-- upvalues: (copy) v_u_1
	return p580.top.y + p580.top.h + v_u_1.top.addressGap
end
local function v_u_591(p581, p582, p583, p584) -- name: stepUnder
	-- upvalues: (copy) v_u_1
	if p582 == nil or (p583 <= 0 or p582.w <= 0) then
		return 0
	end
	local v585 = p581.safe
	local v586 = v585.w
	local v587 = math.min(p584, v586)
	local v588 = v585.x + (v585.w - v587) / 2
	local v589 = v588 + v587
	if p582.x + p582.w <= v588 or v589 <= p582.x then
		return 0
	end
	local v590 = v585.y + p583 + v_u_1.top.reachGap - p582.y
	return math.max(0, v590)
end
function v_u_5.feedShift(p592, p593, p594) -- name: feedShift
	-- upvalues: (copy) v_u_591
	return v_u_591(p592, p592.feed, p593, p594)
end
function v_u_5.mateShift(p595, p596, p597) -- name: mateShift
	-- upvalues: (copy) v_u_591
	return v_u_591(p595, p595.mate, p596, p597)
end
return v_u_5