local v_u_1 = require("../Config/Moderation")
local v_u_2 = require("./RolesLayout")
local v_u_3 = v_u_1.ui
local v_u_4 = v_u_3.pad
local v_u_5 = v_u_3.gap
local v_u_6 = #v_u_1.report.reasons
local v_u_23 = {
	["screen"] = function(p7) -- name: screen
		-- upvalues: (copy) v_u_2
		local v8 = v_u_2.safe(p7)
		return {
			["safeW"] = v8.safeW,
			["safeH"] = v8.safeH,
			["scale"] = v8.scale,
			["touch"] = p7.touch
		}
	end,
	["band"] = function(p9) -- name: band
		-- upvalues: (copy) v_u_3
		local v10 = v_u_3.stageTop
		local v11 = p9.safeH - 1
		local v12 = math.max(0, v11)
		local v13 = math.min(v10, v12)
		local v14 = {
			["x"] = 0,
			["y"] = nil,
			["w"] = nil,
			["h"] = nil,
			["y"] = v13,
			["w"] = p9.safeW
		}
		local v15 = p9.safeH - v13
		v14.h = math.max(1, v15)
		return v14
	end,
	["key"] = function(p16, p17) -- name: key
		-- upvalues: (copy) v_u_3
		if not p17.touch then
			return p16
		end
		local v18 = v_u_3.touchKey
		return math.max(p16, v18)
	end,
	["text"] = function(p19, p20) -- name: text
		-- upvalues: (copy) v_u_3
		local v21 = v_u_3.textFloor / math.max(p20, 0.001) - 1e-6
		local v22 = math.ceil(v21)
		return math.max(p19, v22)
	end
}
local function v_u_39(p24, p25, p26, p27) -- name: fit
	-- upvalues: (copy) v_u_23
	local v28 = v_u_23.band(p24)
	local v29 = v28.h
	local v30 = math.min(p27, p26)
	local v31 = math.clamp(v29, v30, p26)
	local v32 = p24.safeW / p25
	local v33 = v28.h / v31
	local v34 = math.min(1, v32, v33)
	local v35 = math.max(0.01, v34)
	local v36 = (p24.safeW - p25 * v35) / 2
	local v37 = v28.y
	local v38 = (v28.h - v31 * v35) / 2
	return v28, v31, v35, v36, v37 + math.max(0, v38)
end
local function v_u_50(p40, p41, p42) -- name: column
	local v43 = 0
	for _, v44 in p42 do
		v43 = v43 + v44
	end
	local v45 = (p41 - p40 - v43) / (#p42 + 1)
	local v46 = math.max(0, v45)
	local v47 = p40 + v46
	local v48 = {}
	for _, v49 in p42 do
		table.insert(v48, v47)
		v47 = v47 + (v49 + v46)
	end
	return v48
end
local function v_u_66(p51, p52, p53, p54, p55, p56, p57, p58, p59, p60, p61) -- name: finish
	-- upvalues: (copy) v_u_23
	local v62 = p56 * p52.scale
	local v63 = {}
	for v64, v65 in p61 do
		v63[v64] = v_u_23.text(v65, v62)
	end
	return {
		["kind"] = p51,
		["compact"] = p52.touch,
		["w"] = p53,
		["h"] = p54,
		["k"] = p56,
		["x"] = p57,
		["y"] = p58,
		["px"] = v62,
		["band"] = p55,
		["parts"] = p59,
		["keys"] = p60,
		["texts"] = v63
	}
end
local function v_u_74(p67, p68, p69, p70) -- name: header
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_4
	local v71 = v_u_3.header
	local v72 = math.max(v71, p68 or 0)
	local v73 = not p68 and 0 or p68 + v_u_5
	p69.title = {
		["x"] = nil,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil,
		["x"] = v_u_4,
		["w"] = p67 - 2 * v_u_4 - v73,
		["h"] = v72
	}
	if p68 then
		p69.close = {
			["x"] = nil,
			["y"] = 0,
			["w"] = nil,
			["h"] = nil,
			["x"] = p67 - p68,
			["w"] = p68,
			["h"] = p68
		}
		table.insert(p70, "close")
	end
	return v72
end
local function v_u_89(p75, p76, p77, p78, p79, p80, p81, p82, p83, p84) -- name: grid
	for v85 = 1, p78 do
		local v86 = (v85 - 1) % p79
		local v87 = (v85 - 1) // p79
		local v88 = ("%*%*"):format(p77, v85)
		p75[v88] = {
			["x"] = p83 + v86 * (p80 + p82),
			["y"] = p84 + v87 * (p81 + p82),
			["w"] = p80,
			["h"] = p81
		}
		table.insert(p76, v88)
	end
end
function v_u_23.report(p90, p91, p92) -- name: report
	-- upvalues: (copy) v_u_3, (copy) v_u_23, (copy) v_u_6, (copy) v_u_5, (copy) v_u_4, (copy) v_u_39, (copy) v_u_74, (copy) v_u_50, (copy) v_u_89, (copy) v_u_66
	local v93 = v_u_3.report
	local v94 = v93.size[1]
	local v95 = v_u_23.key(v_u_3.close, p90)
	local v96 = v_u_23.key(v93.row, p90)
	local v97 = v93.why[1]
	local v98 = v_u_23.key(v93.why[2], p90)
	local v99 = v93.back[1]
	local v100 = v_u_23.key(v93.back[2], p90)
	local v101 = v93.whyColumns
	local v102 = v_u_6 / v101
	local v103 = math.ceil(v102)
	local v104 = v101 * v97 + (v101 - 1) * v93.whyGap
	local v105 = v103 * v98 + (v103 - 1) * v93.whyGap
	local v106 = v_u_3.header
	local v107 = math.max(v106, v95)
	local v108 = v107 + 2 * v_u_5 + v_u_3.minRows * (v96 + v93.rowGap)
	local v109 = v107 + v105 + v100 + 3 * v_u_4
	local v110, v111, v112, v113, v114 = v_u_39(p90, v94, v93.size[2], (math.max(v108, v109)))
	local v115 = {}
	local v116 = {}
	v_u_74(v94, v95, v115, v116)
	if p91 == "who" then
		v115.list = {
			["x"] = v_u_4,
			["y"] = v107 + v_u_5,
			["w"] = v94 - 2 * v_u_4,
			["h"] = v111 - v107 - 2 * v_u_5
		}
		v115.row = {
			["x"] = v_u_4,
			["y"] = v107 + v_u_5,
			["w"] = v94 - 2 * v_u_4,
			["h"] = v96
		}
		table.insert(v116, "row")
	else
		local v117 = v_u_50(v107, v111 - (not p92 and 0 or v100 + v_u_4), { v105 })
		v_u_89(v115, v116, "why", v_u_6, v101, v97, v98, v93.whyGap, (v94 - v104) / 2, v117[1])
		if p92 then
			v115.back = {
				["x"] = (v94 - v99) / 2,
				["y"] = v111 - v_u_4 - v100,
				["w"] = v99,
				["h"] = v100
			}
			table.insert(v116, "back")
		end
	end
	return v_u_66("report", p90, v94, v111, v110, v112, v113, v114, v115, v116, {
		["title"] = v_u_3.titleMin,
		["name"] = v93.nameSize,
		["tag"] = v93.tagSize,
		["key"] = v_u_3.keyText
	})
end
function v_u_23.confirm(p118) -- name: confirm
	-- upvalues: (copy) v_u_3, (copy) v_u_23, (copy) v_u_5, (copy) v_u_4, (copy) v_u_39, (copy) v_u_89, (copy) v_u_6, (copy) v_u_1, (copy) v_u_66, (copy) v_u_50
	local v119 = v_u_3.confirm
	local v120 = {}
	local v121 = {}
	local v122 = v119.labelSize + 2
	local v123 = {
		["title"] = v_u_3.titleMin,
		["caption"] = v119.labelSize,
		["key"] = v_u_3.keyText
	}
	if p118.touch then
		local v124 = v_u_3.wide
		local v125 = v124.width
		local v126 = p118.safeW
		local v127 = math.min(v125, v126)
		local v128 = v_u_23.key
		local v129 = v119.why[2]
		local v130 = v119.length[2]
		local v131 = v119.cancel[2]
		local v132 = v119.ban[2]
		local v133 = v128(math.max(v129, v130, v131, v132), p118)
		local v134 = v_u_3.header + v_u_5 + v124.caption + 4 + 2 * v133 + v_u_5 + v_u_4
		local v135, v136, v137, v138, v139 = v_u_39(p118, v127, v134, v134)
		local v140 = v_u_3.header
		local v141 = math.max(v140, 0)
		v120.title = {
			["x"] = nil,
			["y"] = 0,
			["w"] = nil,
			["h"] = nil,
			["x"] = v_u_4,
			["w"] = v127 - 2 * v_u_4 - 0,
			["h"] = v141
		}
		local v142 = (v127 - 2 * v_u_4 - v124.split - 4 * v_u_5) / (3 * (v124.why + v124.length))
		local v143 = v124.why * v142
		local v144 = v124.length * v142
		local v145 = 3 * v143 + 2 * v_u_5
		local v146 = v_u_4 + v145 + v124.split
		local v147 = 3 * v144 + 2 * v_u_5
		local v148 = v_u_3.header + v_u_5
		local v149 = v148 + v124.caption + 4
		local v150 = v149 + v133 + v_u_5
		v120.whyLabel = {
			["x"] = v_u_4,
			["y"] = v148,
			["w"] = v145,
			["h"] = v124.caption
		}
		v120.lengthLabel = {
			["x"] = v146,
			["y"] = v148,
			["w"] = v147,
			["h"] = v124.caption
		}
		v_u_89(v120, v121, "why", v_u_6, 3, v143, v133, v_u_5, v_u_4, v149)
		v_u_89(v120, v121, "length", #v_u_1.ban.sheet, 3, v144, v133, v_u_5, v146, v149)
		local v151 = (v147 - v_u_5) * v124.cancelShare
		v120.cancel = {
			["x"] = v146,
			["y"] = v150,
			["w"] = v151,
			["h"] = v133
		}
		v120.ban = {
			["x"] = v146 + v151 + v_u_5,
			["y"] = v150,
			["w"] = v147 - v_u_5 - v151,
			["h"] = v133
		}
		table.insert(v121, "cancel")
		table.insert(v121, "ban")
		return v_u_66("confirm", p118, v127, v136, v135, v137, v138, v139, v120, v121, v123)
	end
	local v152 = v119.size[1]
	local v153 = v119.why[1]
	local v154 = v_u_23.key(v119.why[2], p118)
	local v155 = v119.length[1]
	local v156 = v_u_23.key(v119.length[2], p118)
	local v157 = v119.cancel[1]
	local v158 = v_u_23.key(v119.cancel[2], p118)
	local v159 = v119.ban[1]
	local v160 = v_u_23.key(v119.ban[2], p118)
	local v161 = v119.whyColumns
	local v162 = v161 * v153 + (v161 - 1) * v119.whyGap
	local v163 = v_u_6 / v161
	local v164 = math.ceil(v163) * v154
	local v165 = v_u_6 / v161
	local v166 = v164 + (math.ceil(v165) - 1) * v119.whyGap
	local v167 = #v_u_1.ban.sheet
	local v168 = v167 * v155 + (v167 - 1) * v119.whyGap
	local v169 = math.max(v158, v160)
	local v170 = { v122 + 2 + v166, v122 + 2 + v156, v169 }
	local v171 = v_u_3.header + v170[1] + v170[2] + v170[3] + 24
	local v172, v173, v174, v175, v176 = v_u_39(p118, v152, v119.size[2], v171)
	local v177 = v_u_3.header
	local v178 = math.max(v177, 0)
	v120.title = {
		["x"] = nil,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil,
		["x"] = v_u_4,
		["w"] = v152 - 2 * v_u_4 - 0,
		["h"] = v178
	}
	local v179 = v_u_50(v_u_3.header, v173, v170)
	v120.whyLabel = {
		["x"] = (v152 - v162) / 2,
		["y"] = v179[1],
		["w"] = v162,
		["h"] = v122
	}
	v_u_89(v120, v121, "why", v_u_6, v161, v153, v154, v119.whyGap, (v152 - v162) / 2, v179[1] + v122 + 2)
	v120.lengthLabel = {
		["x"] = (v152 - v168) / 2,
		["y"] = v179[2],
		["w"] = v168,
		["h"] = v122
	}
	v_u_89(v120, v121, "length", v167, v167, v155, v156, v119.whyGap, (v152 - v168) / 2, v179[2] + v122 + 2)
	local v180 = v157 + 2 * v_u_5 + v159
	v120.cancel = {
		["x"] = (v152 - v180) / 2,
		["y"] = v179[3],
		["w"] = v157,
		["h"] = v158
	}
	v120.ban = {
		["x"] = (v152 - v180) / 2 + v157 + 2 * v_u_5,
		["y"] = v179[3],
		["w"] = v159,
		["h"] = v160
	}
	table.insert(v121, "cancel")
	table.insert(v121, "ban")
	return v_u_66("confirm", p118, v152, v173, v172, v174, v175, v176, v120, v121, v123)
end
local function v_u_193(p181, p182, p183, p184) -- name: playerHeights
	-- upvalues: (copy) v_u_3, (copy) v_u_23
	local v185 = v_u_3.admin.player
	local v186 = v_u_23.key
	local v187 = v185.tierKey[2]
	local v188 = v185.reset[2]
	local v189 = v186(math.max(v187, v188), p181)
	local v190 = v_u_23.text(v185.small, p184) + 4
	local v191 = {
		v_u_23.text(v185.name, p184) + 6,
		v190,
		v190 + 2,
		v190 + 2,
		v190 + 2,
		v189
	}
	if p182 then
		table.insert(v191, v189)
	end
	if p183 > 0 then
		local v192 = p183 * (v_u_23.text(v185.note, p184) + 3) + 1
		table.insert(v191, v192)
	end
	return v191
end
local function v_u_201(p194) -- name: paneLeast
	-- upvalues: (copy) v_u_3, (copy) v_u_23, (copy) v_u_5, (copy) v_u_193
	local v195 = v_u_3.admin
	local v196 = v195.stats
	local v197 = v_u_23.key(v195.tab[2], p194) + v_u_5 + v196.head + 2 * v196.row
	local v198 = 2 * v195.row
	local v199 = 0
	for _, v200 in v_u_193(p194, false, 0, 1) do
		v199 = v199 + v200
	end
	return math.max(v198, v199, v197)
end
local function v_u_237(p202, p203, p204, p205, p206) -- name: playerPane
	-- upvalues: (copy) v_u_3, (copy) v_u_23, (copy) v_u_4, (copy) v_u_193, (copy) v_u_5
	local v207 = v_u_3.admin.player
	p205.who = {
		["x"] = p202.x,
		["y"] = p202.y,
		["w"] = v207.who,
		["h"] = p202.h
	}
	p205.whoRow = {
		["x"] = 0,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil,
		["w"] = v207.who - 12,
		["h"] = v_u_23.key(v207.row, p203)
	}
	local v208 = p202.x + v207.who + v_u_4
	local v209 = p202.w - v207.who - v_u_4
	p205.card = {
		["x"] = v208,
		["y"] = p202.y,
		["w"] = v209,
		["h"] = p202.h
	}
	local v210 = v209 - 2 * v_u_4
	local v211 = false
	local v212 = 0
	for _, v213 in {
		{
			["wide"] = true,
			["lines"] = 2
		},
		{
			["wide"] = true,
			["lines"] = 1
		},
		{
			["wide"] = false,
			["lines"] = 2
		},
		{
			["wide"] = false,
			["lines"] = 1
		}
	} do
		local v214 = 0
		for _, v215 in v_u_193(p203, v213.wide, v213.lines, p204) do
			v214 = v214 + v215
		end
		if v214 > p202.h then
			break
		end
		v211 = v213.wide
		v212 = v213.lines
	end
	local v216 = v_u_193(p203, v211, v212, p204)
	local v217 = v212 > 0
	local v218 = p202.h
	local v219 = 0
	for _, v220 in v216 do
		v219 = v219 + v220
	end
	local v221 = (v218 - v219) / (#v216 + 1)
	local v222 = v_u_5
	local v223 = math.clamp(v221, 0, v222)
	local v224 = p202.y + v223
	local v225 = {}
	for _, v226 in v216 do
		table.insert(v225, v224)
		v224 = v224 + (v226 + v223)
	end
	local v227 = v208 + v_u_4
	p205.name = {
		["x"] = v227,
		["y"] = v225[1],
		["w"] = v210,
		["h"] = v216[1]
	}
	p205.handle = {
		["x"] = v227,
		["y"] = v225[2],
		["w"] = v210,
		["h"] = v216[2]
	}
	p205.tierLine = {
		["x"] = v227,
		["y"] = v225[3],
		["w"] = v210,
		["h"] = v216[3]
	}
	p205.cardsLine = {
		["x"] = v227,
		["y"] = v225[4],
		["w"] = v210,
		["h"] = v216[4]
	}
	p205.caption = {
		["x"] = v227,
		["y"] = v225[5],
		["w"] = v210,
		["h"] = v216[5]
	}
	local v228 = v216[6]
	local v229 = v207.reset[1]
	local v230 = math.min(v229, v210)
	local v231 = v207.tierKey[1]
	if not v211 then
		local v232 = (v210 - v230 - v_u_4 - 3 * v207.keyGap) / 4
		local v233 = math.min(v231, v232)
		v231 = math.max(v228, v233)
		local v234 = v210 - v_u_4 - 4 * v231 - 3 * v207.keyGap
		v230 = math.min(v230, v234)
	end
	for v235 = 1, 4 do
		local v236 = ("tier%*"):format(v235 - 1)
		p205[v236] = {
			["x"] = v227 + (v235 - 1) * (v231 + v207.keyGap),
			["y"] = v225[6],
			["w"] = v231,
			["h"] = v228
		}
		table.insert(p206, v236)
	end
	if v211 then
		p205.reset = {
			["x"] = v227,
			["y"] = v225[7],
			["w"] = v230,
			["h"] = v228
		}
	else
		p205.reset = {
			["x"] = v227 + v210 - v230,
			["y"] = v225[6],
			["w"] = v230,
			["h"] = v228
		}
	end
	table.insert(p206, "reset")
	if v217 then
		p205.note = {
			["x"] = v227,
			["y"] = v225[#v225],
			["w"] = v210,
			["h"] = v216[#v216]
		}
	end
end
local function v_u_257(p238, p239, p240, p241) -- name: statsPane
	-- upvalues: (copy) v_u_3, (copy) v_u_23, (copy) v_u_5, (copy) v_u_4
	local v242 = v_u_3.admin.stats
	local v243 = v_u_23.key(v242.strip, p239)
	p240.day = {
		["x"] = p238.x,
		["y"] = p238.y,
		["w"] = v242.period,
		["h"] = v243
	}
	p240.week = {
		["x"] = p238.x + v242.period + v_u_5,
		["y"] = p238.y,
		["w"] = v242.period,
		["h"] = v243
	}
	p240.refresh = {
		["x"] = p238.x + 2 * (v242.period + v_u_5),
		["y"] = p238.y,
		["w"] = v242.refresh,
		["h"] = v243
	}
	table.insert(p241, "day")
	table.insert(p241, "week")
	table.insert(p241, "refresh")
	local v244 = p238.x + 2 * (v242.period + v_u_5) + v242.refresh + v_u_4
	local v245 = p238.x + p238.w - v244
	local v246 = math.max(0, v245)
	local v247 = v242.caption + 6
	local v248 = p238.y
	local v249 = (v243 - 2 * v247) / 2
	local v250 = v248 + math.max(0, v249)
	p240.captionTop = {
		["x"] = v244,
		["y"] = v250,
		["w"] = v246,
		["h"] = v247
	}
	p240.captionBottom = {
		["x"] = v244,
		["y"] = v250 + v247,
		["w"] = v246,
		["h"] = v247
	}
	local v251 = p238.w - 12
	local v252 = p238.y + v243 + v_u_5
	p240.head = {
		["x"] = p238.x,
		["y"] = v252,
		["w"] = v251,
		["h"] = v242.head
	}
	local v253 = {
		["x"] = p238.x,
		["y"] = v252 + v242.head,
		["w"] = p238.w
	}
	local v254 = p238.y + p238.h - v252 - v242.head
	v253.h = math.max(0, v254)
	p240.grid = v253
	p240.gridRow = {
		["x"] = 0,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil,
		["w"] = v251,
		["h"] = v242.row
	}
	local v255 = {
		["x"] = 0,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil
	}
	local v256 = v242.label
	v255.w = math.min(v256, v251)
	v255.h = v242.row
	p240.gridLabel = v255
end
function v_u_23.admin(p258, p259) -- name: admin
	-- upvalues: (copy) v_u_3, (copy) v_u_23, (copy) v_u_5, (copy) v_u_201, (copy) v_u_39, (copy) v_u_4, (copy) v_u_237, (copy) v_u_257, (copy) v_u_66
	local v260 = v_u_3.admin
	local v261 = v260.size[1]
	local v262 = v_u_23.key(v_u_3.close, p258)
	local v263 = v260.tab[1]
	local v264 = v_u_23.key(v260.tab[2], p258)
	local v265 = v260.more[1]
	local v266 = v_u_23.key(v260.more[2], p258)
	local v267 = v_u_3.header
	local v268 = math.max(v267, v264, v262)
	local v269 = v260.statusLine
	local v270 = v268 + v269 + 2 * v_u_5 + v_u_201(p258)
	local v271, v272, v273, v274, v275 = v_u_39(p258, v261, v260.size[2], v270)
	local v276 = {}
	local v277 = {}
	for v278 = 1, 5 do
		local v279 = ("tab%*"):format(v278)
		v276[v279] = {
			["x"] = v_u_4 + (v278 - 1) * (v263 + v_u_5),
			["y"] = (v268 - v264) / 2,
			["w"] = v263,
			["h"] = v264
		}
		table.insert(v277, v279)
	end
	v276.close = {
		["x"] = nil,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil,
		["x"] = v261 - v262,
		["w"] = v262,
		["h"] = v262
	}
	table.insert(v277, "close")
	v276.status = {
		["x"] = v_u_4,
		["y"] = v268,
		["w"] = v261 - 2 * v_u_4,
		["h"] = v269
	}
	v276.list = {
		["x"] = v_u_4,
		["y"] = v268 + v269 + v_u_5,
		["w"] = v261 - 2 * v_u_4,
		["h"] = v272 - v268 - v269 - 2 * v_u_5
	}
	v276.more = {
		["x"] = nil,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil,
		["x"] = (v261 - 2 * v_u_4 - v265) / 2,
		["w"] = v265,
		["h"] = v266
	}
	if p259 == "player" then
		v_u_237(v276.list, p258, v273 * p258.scale, v276, v277)
	elseif p259 == "stats" then
		v_u_257(v276.list, p258, v276, v277)
	end
	local v280 = v260.player
	local v281 = v260.stats
	return v_u_66("admin", p258, v261, v272, v271, v273, v274, v275, v276, v277, {
		["tab"] = v_u_3.keyText,
		["status"] = v_u_3.statusSize,
		["name"] = v260.nameSize,
		["detail"] = v260.detailSize,
		["key"] = v_u_3.keyText,
		["cardName"] = v280.name,
		["small"] = v280.small,
		["note"] = v280.note,
		["caption"] = v281.caption,
		["rate"] = v281.rate,
		["count"] = v281.count
	})
end
function v_u_23.adminRow(p282, p283, p284, p285) -- name: adminRow
	-- upvalues: (copy) v_u_3, (copy) v_u_23, (copy) v_u_5, (copy) v_u_4
	local v286 = v_u_3.admin
	local v287 = v286.key[1]
	local v288 = v_u_23.key(v286.key[2], p285)
	local v289 = v286.nameSize + 6
	local v290 = v286.detailSize + 4
	local v291 = p283 ~= "appeals" and 0 or v286.textLines * (v286.detailSize + 2)
	local v292 = v286.row
	local v293 = v289 + v290 + v291 + 2 * v_u_5
	local v294 = v288 + v_u_5
	local v295 = math.max(v292, v293, v294)
	local v296 = p284 * v287
	local v297 = p284 - 1
	local v298 = p282 - (v296 + math.max(0, v297) * v_u_5) - 3 * v_u_4
	local v299 = math.max(40, v298)
	local v300 = {}
	for v301 = 1, p284 do
		local v302 = {
			["x"] = p282 - v_u_4 / 2 - v301 * v287 - (v301 - 1) * v_u_5,
			["y"] = (v295 - v288) / 2,
			["w"] = v287,
			["h"] = v288
		}
		table.insert(v300, v302)
	end
	local v303 = (v295 - v289 - v290 - v291) / 2
	return {
		["h"] = v295,
		["name"] = {
			["x"] = v_u_4,
			["y"] = v303,
			["w"] = v299,
			["h"] = v289
		},
		["detail"] = {
			["x"] = v_u_4,
			["y"] = v303 + v289,
			["w"] = v299,
			["h"] = v290
		},
		["text"] = v291 > 0 and {
			["x"] = v_u_4,
			["y"] = v303 + v289 + v290,
			["w"] = v299,
			["h"] = v291
		} or nil,
		["keys"] = v300
	}
end
function v_u_23.reset(p304) -- name: reset
	-- upvalues: (copy) v_u_3, (copy) v_u_23, (copy) v_u_39, (copy) v_u_4, (copy) v_u_50, (copy) v_u_5, (copy) v_u_66
	local v305 = v_u_3.reset
	local v306 = v305.size[1]
	local v307 = p304.safeW
	local v308 = math.min(v306, v307)
	local v309 = v305.cancel[1]
	local v310 = v305.reset[1]
	local v311 = v_u_23.key
	local v312 = v305.cancel[2]
	local v313 = v305.reset[2]
	local v314 = v311(math.max(v312, v313), p304)
	local v315 = v305.line + 6
	local v316 = {
		2 * v315,
		v315,
		v315,
		v314
	}
	local v317 = v_u_3.header
	local v318 = 0
	for _, v319 in v316 do
		v318 = v318 + v319
	end
	local v320 = v317 + v318 + 30
	local v321, v322, v323, v324, v325 = v_u_39(p304, v308, v305.size[2], v320)
	local v326 = {}
	local v327 = v_u_3.header
	local v328 = math.max(v327, 0)
	v326.title = {
		["x"] = nil,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil,
		["x"] = v_u_4,
		["w"] = v308 - 2 * v_u_4 - 0,
		["h"] = v328
	}
	local v329 = v_u_50(v_u_3.header, v322, v316)
	local v330 = {}
	for v331 = 1, 3 do
		v326[("line%*"):format(v331)] = {
			["x"] = v_u_4,
			["y"] = v329[v331],
			["w"] = v308 - 2 * v_u_4,
			["h"] = v316[v331]
		}
	end
	local v332 = v309 + 2 * v_u_5 + v310
	v326.cancel = {
		["x"] = (v308 - v332) / 2,
		["y"] = v329[4],
		["w"] = v309,
		["h"] = v314
	}
	v326.reset = {
		["x"] = (v308 - v332) / 2 + v309 + 2 * v_u_5,
		["y"] = v329[4],
		["w"] = v310,
		["h"] = v314
	}
	table.insert(v330, "cancel")
	table.insert(v330, "reset")
	return v_u_66("reset", p304, v308, v322, v321, v323, v324, v325, v326, v330, {
		["title"] = v_u_3.titleMin,
		["line"] = v305.line,
		["key"] = v_u_3.keyText
	})
end
return v_u_23