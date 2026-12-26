local v1 = require("../Config/Cards")
local v2 = {}
local v_u_3 = v1.ui.chest.reveal
local v_u_4 = v1.ui.chest.odds
local function v_u_34(p5, p6) -- name: summary
	-- upvalues: (copy) v_u_3
	local v7 = v_u_3.summary
	local v8 = v7.grow or 1
	local v9 = math.max(1, p6)
	local v10 = 0
	local v11 = 1
	for v12 = 1, 2 do
		local v13 = p6 / v12
		local v14 = math.ceil(v13)
		local v15 = math.max(1, v14)
		local v16 = (p5.w - (v15 - 1) * v7.gap) / (v15 * v7.w)
		local v17 = (p5.h - (v12 - 1) * v7.gap) / (v12 * v7.h)
		local v18 = math.min(v8, v16, v17)
		if v10 + 1e-6 < v18 then
			if v18 * v7.w >= v7.min then
				v11 = v12
			else
				v15 = v9
				v18 = v10
			end
		else
			v15 = v9
			v18 = v10
		end
		if v8 <= v18 then
			v9 = v15
			v10 = v18
			break
		end
		v9 = v15
		v10 = v18
	end
	if v10 <= 0 then
		v10 = v7.min / v7.w
		v9 = math.max(1, p6)
		v11 = 1
	end
	local v19 = v7.w * v10
	local v20 = v7.h * v10
	local v21 = v11 * v20 + (v11 - 1) * v7.gap
	local v22 = p5.y
	local v23 = (p5.h - v21) / 2
	local v24 = v22 + math.max(0, v23)
	local v25 = {}
	for v26 = 1, p6 do
		local v27 = (v26 - 1) / v9
		local v28 = math.floor(v27)
		local v29 = p6 - v28 * v9
		local v30 = math.min(v9, v29)
		local v31 = v26 - 1 - v28 * v9
		local v32 = v30 * v19 + (v30 - 1) * v7.gap
		local v33 = {
			["x"] = p5.x + (p5.w - v32) / 2 + v31 * (v19 + v7.gap),
			["y"] = v24 + v28 * (v20 + v7.gap),
			["w"] = v19,
			["h"] = v20
		}
		table.insert(v25, v33)
	end
	return v25, v10, v11
end
local function v_u_116(p35, p36, p37, p38) -- name: arrange
	-- upvalues: (copy) v_u_3, (copy) v_u_34
	local v39 = v_u_3.gap
	local v40 = {
		["x"] = 0,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil,
		["w"] = p35,
		["h"] = v_u_3.head
	}
	local v41 = v_u_3.corner
	local v42 = {
		["x"] = p35 - v41.w,
		["y"] = (v_u_3.head - v41.h) / 2,
		["w"] = v41.w,
		["h"] = v41.h
	}
	local v43 = v41.h
	local v44 = v41.target
	local v45 = math.max(v43, v44)
	local v46 = v42.y + v41.h / 2 - v45 / 2
	local v47 = math.max(0, v46)
	local v48 = {
		["x"] = v42.x,
		["y"] = v47,
		["w"] = v41.w,
		["h"] = v45
	}
	local v49 = v42.x - v39
	local v50 = math.max(0, v49)
	local v51 = {
		["x"] = 0,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil,
		["w"] = v50
	}
	local v52 = v_u_3.titleSize * 1.2
	v51.h = math.ceil(v52)
	local v53 = {
		["x"] = 0,
		["y"] = nil,
		["w"] = nil,
		["h"] = nil
	}
	local v54 = v_u_3.titleSize * 1.2
	v53.y = math.ceil(v54)
	v53.w = v50
	local v55 = v_u_3.subSize * 1.2
	v53.h = math.ceil(v55)
	local v56 = v_u_3.head + v39
	local v57 = {
		["x"] = 0,
		["y"] = nil,
		["w"] = nil,
		["h"] = nil,
		["y"] = p36 - v_u_3.hint,
		["w"] = p35,
		["h"] = v_u_3.hint
	}
	local v58 = {
		["x"] = 0,
		["y"] = nil,
		["w"] = nil,
		["h"] = nil,
		["y"] = v56,
		["w"] = p35
	}
	local v59 = v57.y - v56
	v58.h = math.max(0, v59)
	local v60 = {
		["x"] = 0,
		["y"] = nil,
		["w"] = nil,
		["h"] = nil,
		["y"] = p36 - v_u_3.keys.h,
		["w"] = p35,
		["h"] = v_u_3.keys.h
	}
	local v61 = {
		["x"] = 0,
		["y"] = nil,
		["w"] = nil,
		["h"] = nil,
		["y"] = v56,
		["w"] = p35
	}
	local v62 = v60.y - v39 - v56
	v61.h = math.max(0, v62)
	local v63 = v_u_3.tapOpen
	local v64 = v_u_3.chest
	local v65
	if p38 then
		v65 = v64.tight
	else
		v65 = v64.min
	end
	local v66 = v61.h - v63.gap - v63.h
	local v67 = math.max(0, v66)
	local v68 = v64.size
	local v69 = v64.readyShare * v67
	local v70 = math.min(v68, v69)
	local v71 = math.max(v65, v70)
	local v72 = math.min(v67, v71)
	local v73 = v61.y
	local v74 = (v61.h - (v72 + v63.gap + v63.h)) / 2
	local v75 = v73 + math.max(0, v74)
	local v76 = {
		["x"] = (p35 - v72) / 2,
		["y"] = v75,
		["w"] = v72,
		["h"] = v72
	}
	local v77 = {
		["x"] = 0,
		["y"] = nil,
		["w"] = nil,
		["h"] = nil,
		["y"] = v75 + v72 + v63.gap,
		["w"] = p35,
		["h"] = v63.h
	}
	local v78 = v58.h
	local v79 = v_u_3.card
	local v80 = v79.min * v79.h / v79.w
	local v81
	if v79.h * v79.grow <= v78 then
		v81 = v79.h * v79.grow
	else
		local v82 = v79.h
		local v83 = math.min(v82, v78)
		v81 = math.max(v80, v83)
	end
	local v84 = v58.h
	local v85 = v_u_3.card.min * v_u_3.card.h / v_u_3.card.w
	local v86 = math.max(v84, v85)
	local v87 = math.min(v81, v86)
	local v88 = v87 * v_u_3.card.w / v_u_3.card.h
	local v89 = {
		["x"] = (p35 - v88) / 2,
		["y"] = v58.y + (v58.h - v87) / 2,
		["w"] = v88,
		["h"] = v87
	}
	local v90 = v64.min
	local v91 = v64.deal
	local v92 = v64.dealShare * v58.h
	local v93 = math.min(v91, v92)
	local v94 = math.max(v90, v93)
	local v95 = v89.x - v39
	local v96 = math.max(0, v95)
	local v97 = math.min(v94, v96)
	local v98 = v89.y + v89.h - v97
	local v99 = v58.y
	local v100 = v58.y
	local v101 = v58.y + v58.h - v97
	local v102 = math.max(v100, v101)
	local v103 = math.clamp(v98, v99, v102)
	local v104 = {}
	local v105 = v89.x - v39 - v97
	v104.x = math.max(0, v105)
	v104.y = v103
	v104.w = v97
	v104.h = v97
	local v106 = {
		["x"] = v104.x + v97 / 2,
		["y"] = v104.y + v64.mouth * v97
	}
	local v107 = v_u_3.badge
	local v108 = {
		["x"] = v104.x + v97 - v107.size
	}
	local v109 = v58.y
	local v110 = v104.y - v107.size / 2
	v108.y = math.max(v109, v110)
	v108.w = v107.size
	v108.h = v107.size
	local v111 = {
		["x"] = 0,
		["y"] = nil,
		["w"] = nil,
		["h"] = nil,
		["y"] = v56,
		["w"] = p35
	}
	local v112 = v60.y - v39 - v56
	v111.h = math.max(0, v112)
	local v113, v114, v115 = v_u_34(v111, p37)
	return {
		["w"] = nil,
		["h"] = nil,
		["top"] = 0,
		["head"] = nil,
		["title"] = nil,
		["sub"] = nil,
		["corner"] = nil,
		["cornerHit"] = nil,
		["stage"] = nil,
		["hint"] = nil,
		["room"] = nil,
		["readyHint"] = nil,
		["keys"] = nil,
		["ready"] = nil,
		["deal"] = nil,
		["mouth"] = nil,
		["badge"] = nil,
		["card"] = nil,
		["cardScale"] = nil,
		["summary"] = nil,
		["summaryScale"] = nil,
		["summaryRows"] = nil,
		["w"] = p35,
		["h"] = p36,
		["head"] = v40,
		["title"] = v51,
		["sub"] = v53,
		["corner"] = v42,
		["cornerHit"] = v48,
		["stage"] = v58,
		["hint"] = v57,
		["room"] = v61,
		["readyHint"] = v77,
		["keys"] = v60,
		["ready"] = v76,
		["deal"] = v104,
		["mouth"] = v106,
		["badge"] = v108,
		["card"] = v89,
		["cardScale"] = v87 / v_u_3.card.h,
		["summary"] = v113,
		["summaryScale"] = v114,
		["summaryRows"] = v115
	}
end
local function v_u_130(p117, p118) -- name: needed
	-- upvalues: (copy) v_u_3
	local v119 = v_u_3.head + v_u_3.gap
	local v120 = v119 + v_u_3.card.min * v_u_3.card.h / v_u_3.card.w + v_u_3.hint
	local v121 = v119 + v_u_3.chest.tight + v_u_3.tapOpen.gap + v_u_3.tapOpen.h + v_u_3.gap + v_u_3.keys.h
	local v122 = v_u_3.summary
	local v123 = (p117 + v122.gap) / (v122.min + v122.gap)
	local v124 = math.floor(v123)
	local v125 = math.max(1, v124)
	local v126 = math.max(1, p118) / v125
	local v127 = math.ceil(v126)
	local v128 = math.min(2, v127)
	local v129 = v119 + v128 * v122.min * v122.h / v122.w + (v128 - 1) * v122.gap + v_u_3.gap + v_u_3.keys.h
	return math.max(v120, v121, v129)
end
function v2.layout(p131, p132, p133, p134) -- name: layout
	-- upvalues: (copy) v_u_3, (copy) v_u_130, (copy) v_u_116
	local v135
	if p134 and p134 > 0 then
		local v136 = math.ceil(p134) + v_u_3.addressGap
		local v137 = p132 - v_u_130(p131, p133)
		local v138 = math.max(0, v137)
		v135 = math.min(v136, v138)
	else
		v135 = 0
	end
	local v139 = v_u_116(p131, p132 - v135, p133, v135 > 0)
	if v135 <= 0 then
		return v139
	end
	local v140 = {}
	for _, v141 in v139.summary do
		local v142 = {
			["x"] = v141.x,
			["y"] = v141.y + v135,
			["w"] = v141.w,
			["h"] = v141.h
		}
		table.insert(v140, v142)
	end
	local v143 = {
		["w"] = p131,
		["h"] = p132,
		["top"] = v135
	}
	local v144 = v139.head
	v143.head = {
		["x"] = v144.x,
		["y"] = v144.y + v135,
		["w"] = v144.w,
		["h"] = v144.h
	}
	local v145 = v139.title
	v143.title = {
		["x"] = v145.x,
		["y"] = v145.y + v135,
		["w"] = v145.w,
		["h"] = v145.h
	}
	local v146 = v139.sub
	v143.sub = {
		["x"] = v146.x,
		["y"] = v146.y + v135,
		["w"] = v146.w,
		["h"] = v146.h
	}
	local v147 = v139.corner
	v143.corner = {
		["x"] = v147.x,
		["y"] = v147.y + v135,
		["w"] = v147.w,
		["h"] = v147.h
	}
	local v148 = v139.cornerHit
	v143.cornerHit = {
		["x"] = v148.x,
		["y"] = v148.y + v135,
		["w"] = v148.w,
		["h"] = v148.h
	}
	local v149 = v139.stage
	v143.stage = {
		["x"] = v149.x,
		["y"] = v149.y + v135,
		["w"] = v149.w,
		["h"] = v149.h
	}
	local v150 = v139.hint
	v143.hint = {
		["x"] = v150.x,
		["y"] = v150.y + v135,
		["w"] = v150.w,
		["h"] = v150.h
	}
	local v151 = v139.room
	v143.room = {
		["x"] = v151.x,
		["y"] = v151.y + v135,
		["w"] = v151.w,
		["h"] = v151.h
	}
	local v152 = v139.readyHint
	v143.readyHint = {
		["x"] = v152.x,
		["y"] = v152.y + v135,
		["w"] = v152.w,
		["h"] = v152.h
	}
	local v153 = v139.keys
	v143.keys = {
		["x"] = v153.x,
		["y"] = v153.y + v135,
		["w"] = v153.w,
		["h"] = v153.h
	}
	local v154 = v139.ready
	v143.ready = {
		["x"] = v154.x,
		["y"] = v154.y + v135,
		["w"] = v154.w,
		["h"] = v154.h
	}
	local v155 = v139.deal
	v143.deal = {
		["x"] = v155.x,
		["y"] = v155.y + v135,
		["w"] = v155.w,
		["h"] = v155.h
	}
	v143.mouth = {
		["x"] = v139.mouth.x,
		["y"] = v139.mouth.y + v135
	}
	local v156 = v139.badge
	v143.badge = {
		["x"] = v156.x,
		["y"] = v156.y + v135,
		["w"] = v156.w,
		["h"] = v156.h
	}
	local v157 = v139.card
	v143.card = {
		["x"] = v157.x,
		["y"] = v157.y + v135,
		["w"] = v157.w,
		["h"] = v157.h
	}
	v143.cardScale = v139.cardScale
	v143.summary = v140
	v143.summaryScale = v139.summaryScale
	v143.summaryRows = v139.summaryRows
	return v143
end
function v2.keys(p158, p159) -- name: keys
	-- upvalues: (copy) v_u_3
	local v160 = 0
	for v161, v162 in p159 do
		v160 = v160 + (v162 + (v161 <= 1 and 0 or v_u_3.keys.gap))
	end
	local v163 = p158.x + (p158.w - v160) / 2
	local v164 = {}
	for _, v165 in p159 do
		local v166 = {
			["x"] = v163,
			["y"] = p158.y,
			["w"] = v165,
			["h"] = p158.h
		}
		table.insert(v164, v166)
		v163 = v163 + (v165 + v_u_3.keys.gap)
	end
	return v164
end
function v2.text(p167, p168) -- name: text
	-- upvalues: (copy) v_u_3
	local v169 = v_u_3.card.text
	local v170 = p167 * p168
	return math.max(v169, v170)
end
function v2.sheet(p171, p172, p173, p174, p175, p176) -- name: sheet
	-- upvalues: (copy) v_u_4, (copy) v_u_3
	local v177 = v_u_4.sheet
	local v178 = v177.w
	local v179 = math.min(v178, p171)
	local v180 = (not p175 or p175 <= 0) and 0 or math.ceil(p175) + v_u_3.addressGap
	local v181 = p172 - v180
	local v182 = math.max(0, v181)
	local v183 = v177.minPx / (v177.text * ((not p176 or p176 <= 0) and 1 or p176))
	local v184 = math.min(1, v183)
	local v185 = {
		["head"] = v177.head,
		["heads"] = v177.heads,
		["row"] = v177.row,
		["note"] = v177.note
	}
	local v186 = p173 * v185.row + p174 * v185.note
	local v187 = v177.pad * 2 + v185.head + v185.heads + v186
	local v188 = v182 < v187
	if v188 then
		v185 = v177.tight
		v186 = p173 * v185.row + p174 * v185.note
		v187 = v177.pad * 2 + v185.head + v185.heads + v186
	end
	local v189 = v182 / v187
	local v190 = math.clamp(v189, v184, 1)
	local v191
	if v187 * v190 > v182 + 1e-6 then
		local v192 = v187 - v186
		local v193 = v177.scroll.least * v185.row
		local v194 = v182 / v190 - v192
		local v195 = math.max(v193, v194)
		v191 = math.min(v186, v195)
		v187 = v192 + v191
	else
		v191 = v186
	end
	local v196 = v179 * v190
	local v197 = v187 * v190
	local v198
	if v197 <= v182 + 1e-6 then
		local v199 = v182 - v197
		v198 = v180 + math.max(0, v199) / 2
	else
		local v200 = p172 - v197
		v198 = math.max(0, v200)
	end
	return {
		["x"] = (p171 - v196) / 2,
		["y"] = v198,
		["w"] = v196,
		["h"] = v197,
		["scale"] = v190,
		["baseW"] = v179,
		["baseH"] = v187,
		["tight"] = v188,
		["head"] = v185.head,
		["heads"] = v185.heads,
		["row"] = v185.row,
		["note"] = v185.note,
		["body"] = v186,
		["view"] = v191,
		["scroll"] = v191 < v186 - 1e-6
	}
end
return v2