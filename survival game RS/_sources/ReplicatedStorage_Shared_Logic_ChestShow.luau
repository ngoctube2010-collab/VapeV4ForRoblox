local v_u_1 = require("../Config/Cards")
require("../Types/Cards")
local v_u_2 = require("../Config/Roles")
local v_u_3 = require("../Config/Showcase").show
local v_u_4 = v_u_3.timeline
local v5 = v_u_4.overshoot
local v6 = 0
local v7 = 4
local v_u_8 = {}
local v_u_9 = {
	["worn"] = true,
	["iron"] = true,
	["gilded"] = true,
	["construct"] = true
}
local v_u_10 = {
	["COMMON"] = 1,
	["RARE"] = 2,
	["EPIC"] = 3,
	["LEGENDARY"] = 4
}
local v_u_11 = {
	"COMMON",
	"RARE",
	"EPIC",
	"LEGENDARY"
}
for _ = 1, 40 do
	local v12 = (v6 + v7) / 2
	if v12 ^ 3 * 4 / ((v12 + 1) ^ 2 * 27) < v5 then
		v6 = v12
	else
		v7 = v12
	end
end
local v_u_13 = (v6 + v7) / 2
function v_u_8.fromOpening(p14, p15, p16, p17) -- name: fromOpening
	local v18 = #p14.cards - 5 + 1
	local v19 = {}
	for v20 = math.max(1, v18), #p14.cards do
		local v21 = p14.cards[v20]
		local v22 = {
			["role"] = v21.role,
			["count"] = v21.count
		}
		table.insert(v19, v22)
	end
	return {
		["u"] = p15,
		["tier"] = p14.tier,
		["source"] = p14.source == "crate" and "crate" or "match",
		["cards"] = v19,
		["x"] = p16.x,
		["y"] = p16.y,
		["z"] = p16.z,
		["yaw"] = p17
	}
end
function v_u_8.valid(p23) -- name: valid
	-- upvalues: (copy) v_u_9, (copy) v_u_2
	if type(p23) ~= "table" then
		return nil
	end
	local v24 = p23.u
	local v25
	if type(v24) == "number" and v24 == v24 then
		v25 = math.abs(v24) ~= (1 / 0)
	else
		v25 = false
	end
	if not v25 or (not v_u_9[p23.tier] or p23.source ~= "match" and p23.source ~= "crate") then
		return nil
	end
	local v26 = p23.x
	local v27
	if type(v26) == "number" and v26 == v26 then
		v27 = math.abs(v26) ~= (1 / 0)
	else
		v27 = false
	end
	if v27 then
		local v28 = p23.y
		local v29
		if type(v28) == "number" and v28 == v28 then
			v29 = math.abs(v28) ~= (1 / 0)
		else
			v29 = false
		end
		if v29 then
			local v30 = p23.z
			local v31
			if type(v30) == "number" and v30 == v30 then
				v31 = math.abs(v30) ~= (1 / 0)
			else
				v31 = false
			end
			if v31 then
				local v32 = p23.yaw
				local v33
				if type(v32) == "number" and v32 == v32 then
					v33 = math.abs(v32) ~= (1 / 0)
				else
					v33 = false
				end
				if v33 then
					local v34 = p23.cards
					if type(v34) ~= "table" then
						return nil
					end
					local v35 = #p23.cards
					if v35 < 1 or v35 > 5 then
						return nil
					end
					local v36 = {}
					for v37 = 1, v35 do
						local v38 = p23.cards[v37]
						if type(v38) ~= "table" or not v_u_2.valid(v38.role) then
							return nil
						end
						local v39 = v38.count
						local v40
						if type(v39) == "number" and v39 == v39 then
							v40 = math.abs(v39) ~= (1 / 0)
						else
							v40 = false
						end
						if not v40 or (v39 ~= math.floor(v39) or (v39 < 1 or v39 > 10000)) then
							return nil
						end
						local v41 = {
							["role"] = v38.role,
							["count"] = v39
						}
						table.insert(v36, v41)
					end
					return {
						["u"] = p23.u,
						["tier"] = p23.tier,
						["source"] = p23.source,
						["cards"] = v36,
						["x"] = p23.x,
						["y"] = p23.y,
						["z"] = p23.z,
						["yaw"] = p23.yaw
					}
				end
			end
		end
	end
	return nil
end
function v_u_8.look(p42) -- name: look
	return p42.source == "crate" and "crate" or p42.tier
end
function v_u_8.best(p43) -- name: best
	-- upvalues: (copy) v_u_10, (copy) v_u_1, (copy) v_u_11
	local v44 = 0
	local v45 = ""
	for _, v46 in p43.cards do
		local v47 = v_u_10
		local v48 = v46.role
		local v49 = v_u_1.rarity[v48]
		local v50 = v47[v49 == "LIMITED" and "LEGENDARY" or (v49 ~= "RARE" and (v49 ~= "EPIC" and v49 ~= "LEGENDARY") and "COMMON" or v49)]
		if v44 > v50 then
			continue
		end
		v45 = v46.role
		v44 = v50
	end
	return v_u_11[math.max(v44, 1)], v45
end
function v_u_8.big(p51) -- name: big
	-- upvalues: (copy) v_u_8, (copy) v_u_10
	local v52 = v_u_8.best(p51)
	return p51.source == "crate" and true or v_u_10[v52] >= 3
end
function v_u_8.dims(p53) -- name: dims
	-- upvalues: (copy) v_u_3
	local v54 = v_u_3.size[p53] or v_u_3.size.worn
	local v55 = v_u_3.proportion
	return {
		["width"] = v54,
		["height"] = v54 * v55.height,
		["depth"] = v54 * v55.depth,
		["lid"] = v54 * v55.lid
	}
end
function v_u_8.times(p56, p57, p58, p59) -- name: times
	-- upvalues: (copy) v_u_8, (copy) v_u_4
	local v60 = #p56.cards
	local v61 = math.floor(p58)
	local v62 = math.max(0, v61)
	local v63 = math.min(v60, v62)
	local v64
	if p56.source == "crate" and not p57 then
		local v65 = math.floor(p59)
		v64 = math.max(0, v65)
	else
		v64 = 0
	end
	local v66 = v_u_8.big(p56)
	if p57 then
		local v67 = v_u_4.plain
		local v68
		if v66 then
			v68 = v67.big
		else
			v68 = v67.small
		end
		return {
			["burst"] = v67.open,
			["deal"] = v67.open,
			["best"] = v67.open,
			["holdEnd"] = v68 - v67.fade,
			["length"] = v68
		}
	end
	local v69 = p56.source == "crate"
	local v70
	if v69 then
		v70 = v_u_4.crate.shakeEnd
	else
		v70 = v_u_4.shakeEnd
	end
	local v71
	if v69 then
		v71 = v70 + v_u_4.crate.fountainGap * v64 + v_u_4.crate.stacksAfter
	else
		v71 = v_u_4.dealAt
	end
	local v72 = v71 + v_u_4.dealGap * (math.max(v63, 1) - 1) + v_u_4.rise
	local v73
	if v69 then
		v73 = v72 + v_u_4.crate.hold
	elseif v66 then
		v73 = v72 + v_u_4.bigHold
	else
		local v74 = v_u_4.hold
		local v75 = v72 + v_u_4.rise
		v73 = math.max(v74, v75)
	end
	return {
		["burst"] = v70,
		["deal"] = v71,
		["best"] = v72,
		["holdEnd"] = v73,
		["length"] = v73 + v_u_4.fade
	}
end
function v_u_8.length(p76, p77, p78, p79) -- name: length
	-- upvalues: (copy) v_u_8
	return v_u_8.times(p76, p77, p78, p79).length
end
function v_u_8.fan(p80, p81, p82) -- name: fan
	-- upvalues: (copy) v_u_3
	local v83 = v_u_3.fan
	if p82 then
		return {
			["side"] = 0,
			["up"] = nil,
			["angle"] = 0,
			["up"] = v83.best
		}
	end
	local v84 = p80 - 1
	local v85 = math.max(1, v84)
	local v86 = v85 / 2
	local v87 = math.ceil(v86)
	local v88 = v85 - v87
	local v89
	if p81 <= v87 then
		if v87 == 1 then
			v89 = -(v83.degrees + v83.gapDegrees) / 2
		else
			v89 = -v83.degrees + (v83.degrees - v83.gapDegrees) * (p81 - 1) / (v87 - 1)
		end
	else
		local v90 = p81 - v87
		if v88 == 1 then
			v89 = (v83.degrees + v83.gapDegrees) / 2
		else
			v89 = v83.gapDegrees + (v83.degrees - v83.gapDegrees) * (v90 - 1) / (v88 - 1)
		end
	end
	local v91 = math.rad(v89)
	return {
		["side"] = v83.radius * math.sin(v91),
		["up"] = v83.low + (v83.high - v83.low) * (1 - math.abs(v89) / v83.degrees),
		["angle"] = v89
	}
end
function v_u_8.row(p92, p93, p94) -- name: row
	-- upvalues: (copy) v_u_3
	local v95 = v_u_3.row
	local v96 = v_u_3.card
	if p94 then
		return {
			["side"] = 0,
			["up"] = nil,
			["angle"] = 0,
			["up"] = v95.bestUp
		}
	end
	local v97 = p92 - 1
	local v98 = math.max(1, v97) / 2
	local v99 = math.ceil(v98)
	local v100 = v96.width * v_u_3.bestScale.LEGENDARY / 2 + v95.gap + v96.width / 2
	local v101
	if p93 <= v99 then
		v101 = -(v100 + (v96.width + v95.gap) * (v99 - p93))
	else
		v101 = v100 + (v96.width + v95.gap) * (p93 - v99 - 1)
	end
	return {
		["side"] = nil,
		["up"] = nil,
		["angle"] = 0,
		["side"] = v101,
		["up"] = v95.up
	}
end
function v_u_8.pour(p102, p103) -- name: pour
	-- upvalues: (copy) v_u_1
	local v104 = {}
	local v105 = p102.cards
	if p103 <= 0 or #v105 == 0 then
		return v104
	end
	local v106 = 0
	for _, v107 in p102.cards do
		v106 = v106 + v107.count
	end
	local v108 = #v105 <= p103 and 1 or 0
	local v109 = {}
	for v110 = 1, #v105 do
		v109[v110] = v108
		p103 = p103 - v108
	end
	local v111 = p103
	local v112 = {}
	for v113, v114 in v105 do
		local v115 = v106 <= 0 and 0 or p103 * v114.count / v106
		local v116 = math.floor(v115)
		v109[v113] = v109[v113] + v116
		v111 = v111 - v116
		local v117 = {
			["index"] = v113,
			["rest"] = v115 - v116
		}
		table.insert(v112, v117)
	end
	table.sort(v112, function(p118, p119)
		if p118.rest == p119.rest then
			return p118.index > p119.index
		else
			return p118.rest > p119.rest
		end
	end)
	local v120 = 1
	while v111 > 0 and #v112 > 0 do
		local v121 = v112[v120].index
		v109[v121] = v109[v121] + 1
		v111 = v111 - 1
		v120 = v120 % #v112 + 1
	end
	for v122, v123 in v105 do
		local v124 = v123.role
		local v125 = v_u_1.rarity[v124]
		local v126 = v125 == "LIMITED" and "LEGENDARY" or (v125 ~= "RARE" and (v125 ~= "EPIC" and v125 ~= "LEGENDARY") and "COMMON" or v125)
		for _ = 1, v109[v122] do
			table.insert(v104, v126)
		end
	end
	return v104
end
function v_u_8.spot(p127) -- name: spot
	return p127[1] and (p127[2] and (p127[3] and (p127[4] and 0 or 4) or 3) or 2) or 1
end
local function v_u_128() -- name: emptyFrame
	return {
		["phase"] = "done",
		["appear"] = 1,
		["drop"] = 0,
		["tilt"] = nil,
		["hop"] = 0,
		["seam"] = 0,
		["mouth"] = 0,
		["lid"] = 0,
		["ball"] = nil,
		["ring"] = nil,
		["rays"] = nil,
		["cards"] = nil,
		["fountain"] = nil,
		["beam"] = nil,
		["flare"] = nil,
		["big"] = 0,
		["label"] = 0,
		["fade"] = 1,
		["tilt"] = {
			["x"] = 0,
			["z"] = 0
		},
		["cards"] = {},
		["fountain"] = {}
	}
end
local function v_u_154(p129, p130, p131, p132, p133, p134) -- name: bigMoment
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v135 = v_u_3.beam[p130]
	if v135 ~= nil and (p131 >= p132 and (not p133 or p132 + v135.s > p131)) then
		local v136 = v135.height
		local v137 = v_u_3.beamAlpha
		if p133 then
			local v138 = v135.height
			local v139 = (p131 - p132) / v_u_4.beamRise
			local v140 = 1 - math.clamp(v139, 0, 1)
			v136 = v138 * ((1 - v140 * v140) * 0.75 + 0.25)
			local v141 = p132 + v135.s - v_u_4.fade
			if v141 < p131 then
				local v142 = 1 - v_u_3.beamAlpha
				local v143 = (p131 - v141) / v_u_4.fade
				v137 = v137 + v142 * math.clamp(v143, 0, 1)
			end
		else
			local v144 = 1 - v_u_3.beamAlpha
			local v145 = (p131 - p132) / p134
			v137 = 1 - v144 * math.clamp(v145, 0, 1)
		end
		local v146 = v_u_3.beamAlpha + (1 - v_u_3.beamAlpha) * p129.fade
		local v147 = math.max(v137, v146)
		p129.beam = {
			["height"] = v136,
			["width"] = v135.width,
			["alpha"] = v147
		}
		local v148 = v135.ring
		local v149 = v135.ringS
		if p133 and (v148 and (v149 and p131 < p132 + v149)) then
			local v150 = (p131 - p132) / v149
			local v151 = {}
			local v152 = v148 - 2
			local v153 = 1 - math.clamp(v150, 0, 1)
			v151.size = 2 + v152 * (1 - v153 * v153)
			v151.alpha = 0.3 + 0.7 * v150
			p129.flare = v151
		end
	end
end
local function v_u_181(p155, p156, p157, p158, p159) -- name: still
	-- upvalues: (copy) v_u_4, (copy) v_u_8, (copy) v_u_3, (copy) v_u_10
	local v160 = v_u_4.plain
	local v161 = v_u_8.best(p155)
	local v162 = p156 / v160.appear
	p159.appear = math.clamp(v162, 0, 1)
	p159.label = p159.appear
	if p156 < v160.open then
		p159.phase = "appear"
		return p159
	end
	p159.phase = p156 < v160.open + v160.ballS and "open" or (p156 < p158.holdEnd and "hold" or "fade")
	p159.lid = v_u_4.lidOpen
	p159.mouth = 1
	p159.seam = 1
	if p156 < v160.open + v160.ballS then
		local v163 = {
			["size"] = v160.ball
		}
		local v164 = v160.ballAlpha
		local v165 = p159.fade
		v163.alpha = math.max(v164, v165)
		p159.ball = v163
	end
	local v166 = v_u_3.bestScale[v161] or 1
	for v167 = 1, p157 do
		local v168 = v167 == p157
		local v169 = v_u_8.row(p157, v167, v168)
		local v170 = p159.cards
		local v171 = {
			["i"] = nil,
			["rise"] = 1,
			["spin"] = 0,
			["scale"] = nil,
			["alpha"] = nil,
			["side"] = nil,
			["up"] = nil,
			["best"] = nil,
			["i"] = v167,
			["scale"] = not v168 and 1 or v166,
			["alpha"] = p159.fade,
			["side"] = v169.side,
			["up"] = v169.up,
			["best"] = v168
		}
		table.insert(v170, v171)
	end
	if v_u_10[v161] >= 3 then
		p159.big = 1
		local v172 = v160.open
		local v173 = v160.beamIn
		local v174 = v_u_3.beam[v161]
		if v174 ~= nil and p156 >= v172 then
			local v175 = v174.height
			local _ = v_u_3.beamAlpha
			local v176 = 1 - v_u_3.beamAlpha
			local v177 = (p156 - v172) / v173
			local v178 = 1 - v176 * math.clamp(v177, 0, 1)
			local v179 = v_u_3.beamAlpha + (1 - v_u_3.beamAlpha) * p159.fade
			local v180 = math.max(v178, v179)
			p159.beam = {
				["height"] = v175,
				["width"] = v174.width,
				["alpha"] = v180
			}
			local _ = v174.ring
			local _ = v174.ringS
		end
	end
	return p159
end
local function v_u_245(p182, p183, p184, p185, p186, p187, p188) -- name: moving
	-- upvalues: (copy) v_u_8, (copy) v_u_4, (copy) v_u_3, (copy) v_u_13, (copy) v_u_10, (copy) v_u_154
	local v189 = p182.source == "crate"
	local v190 = v_u_8.best(p182)
	local v191 = v_u_8.look(p182)
	local v192 = p188 or v_u_8.dims(v191).height
	local v193 = v_u_4.drop + v_u_4.land
	local v194
	if v189 then
		v194 = v_u_4.crate.tellAt
	else
		v194 = v_u_4.tellAt
	end
	if p183 < v_u_4.drop then
		p187.phase = "drop"
		local v195 = v_u_4.dropHeight
		local v196 = p183 / v_u_4.drop
		local v197 = math.clamp(v196, 0, 1)
		p187.drop = v195 * (1 - v197 * v197)
	elseif p183 < v193 then
		p187.phase = "land"
		local v198 = -v_u_4.dip
		local v199 = 3.141592653589793 * (p183 - v_u_4.drop) / v_u_4.land
		p187.hop = v198 * math.sin(v199)
	elseif p183 < p186.burst then
		p187.phase = "shake"
		local v200 = v_u_4.shake
		local v201 = (p183 - v193) / (p186.burst - v193)
		local v202 = v200.from + (v200.degrees - v200.from) * v201
		local v203 = 6.283185307179586 * v200.hz * (p183 - v193)
		local v204 = v202 * math.sin(v203)
		local v205 = v203 / 3.141592653589793
		if math.floor(v205) % 2 == 0 then
			p187.tilt = {
				["x"] = nil,
				["z"] = 0,
				["x"] = v204
			}
		else
			p187.tilt = {
				["x"] = 0,
				["z"] = nil,
				["z"] = v204
			}
		end
		for _, v206 in v_u_4.hops do
			if v206 > p183 or (p183 >= v206 + v_u_4.hopS or v206 + v_u_4.hopS > p186.burst) then
				continue
			end
			local v207 = p187.hop
			local v208 = v_u_4.hop
			local v209 = 3.141592653589793 * (p183 - v206) / v_u_4.hopS
			p187.hop = v207 + v208 * math.sin(v209)
		end
	elseif p183 < p186.deal then
		p187.phase = "burst"
	elseif p183 < p186.best then
		p187.phase = "cards"
	elseif p183 < p186.holdEnd then
		p187.phase = "hold"
	else
		p187.phase = "fade"
	end
	if v_u_4.labelAt <= p183 then
		p187.label = 1
	end
	if v194 <= p183 then
		local v210
		if p186.burst <= p183 then
			v210 = 1
		else
			local v211 = (p183 - v194) / (p186.burst - v194)
			local v212 = 1 - math.clamp(v211, 0, 1)
			v210 = 1 - v212 * v212
		end
		p187.seam = v210
	end
	if p183 < p186.burst then
		return p187
	end
	local v213 = p183 - p186.burst
	local v214 = v_u_4.lidOpen
	local v215 = v213 / v_u_4.burstLid
	local v216 = 1 - math.clamp(v215, 0, 1)
	p187.lid = v214 * (1 - v216 * v216)
	p187.mouth = 1
	if v213 < v_u_4.ballS then
		local v217 = v213 / v_u_4.ballS
		local v218 = {}
		local v219 = (v_u_3.ball[v190] or v_u_3.ball.COMMON) - 1
		local v220 = 1 - math.clamp(v217, 0, 1)
		v218.size = 1 + v219 * (1 - v220 * v220)
		v218.alpha = 0.1 + 0.9 * v217
		p187.ball = v218
	end
	if v213 < v_u_4.ringS then
		local v221 = v213 / v_u_4.ringS
		local v222 = {}
		local v223 = v_u_4.ring.from
		local v224 = v_u_4.ring.to - v_u_4.ring.from
		local v225 = 1 - math.clamp(v221, 0, 1)
		v222.size = v223 + v224 * (1 - v225 * v225)
		v222.alpha = 0.3 + 0.7 * v221
		p187.ring = v222
	end
	if v213 < v_u_4.raysS then
		p187.rays = v213 / v_u_4.raysS
	end
	for v226 = 1, p185 do
		local v227 = p186.burst + v_u_4.crate.fountainGap * (v226 - 1)
		if v227 > p183 or p183 >= v227 + v_u_4.crate.fountainS then
			continue
		end
		local v228 = p187.fountain
		local v229 = {
			["i"] = v226,
			["u"] = (p183 - v227) / v_u_4.crate.fountainS
		}
		table.insert(v228, v229)
	end
	local v230 = v_u_3.bestScale[v190] or 1
	for v231 = 1, p184 do
		local v232 = p186.deal + v_u_4.dealGap * (v231 - 1)
		if p183 < v232 then
			break
		end
		local v233 = (p183 - v232) / v_u_4.rise
		local v234 = v231 == p184
		local v235 = v_u_8.fan(p184, v231, v234)
		local v236 = math.clamp(v233, 0, 1) - 1
		local v237 = 1 + (v_u_13 + 1) * v236 * v236 * v236 + v_u_13 * v236 * v236
		local v238
		if p186.best <= p183 then
			local v239 = v_u_4.bob
			local v240 = 6.283185307179586 * v_u_4.bobHz * (p183 - p186.best) + v231 * 1.3
			v238 = v239 * math.sin(v240)
		else
			v238 = 0
		end
		local v241 = p187.cards
		local v242 = {
			["i"] = v231,
			["rise"] = v237
		}
		local v243 = 1 - math.clamp(v233, 0, 1)
		v242.spin = 6.283185307179586 * (1 - v243 * v243)
		v242.scale = not v234 and 1 or v230
		v242.alpha = p187.fade
		v242.side = v235.side * v237
		v242.up = v192 + (v235.up - v192) * v237 + v238
		v242.best = v234
		table.insert(v241, v242)
	end
	if v_u_10[v190] >= 3 and p186.best <= p183 then
		local v244 = (p183 - p186.best) / v_u_4.popS
		p187.big = math.clamp(v244, 0, 1)
		v_u_154(p187, v190, p183, p186.best, true, 0)
	end
	return p187
end
function v_u_8.frame(p246, p247, p248, p249, p250, p251) -- name: frame
	-- upvalues: (copy) v_u_128, (copy) v_u_8, (copy) v_u_181, (copy) v_u_245
	local v252 = v_u_128()
	local v253 = #p246.cards
	local v254 = math.floor(p249)
	local v255 = math.max(0, v254)
	local v256 = math.min(v253, v255)
	local v257
	if p246.source == "crate" and not p248 then
		local v258 = math.floor(p250)
		v257 = math.max(0, v258)
	else
		v257 = 0
	end
	local v259 = v_u_8.times(p246, p248, p249, p250)
	local v260 = math.max(0, p247)
	if v259.length <= v260 then
		return v252
	else
		local v261 = (v260 - v259.holdEnd) / (v259.length - v259.holdEnd)
		v252.fade = math.clamp(v261, 0, 1)
		if p248 then
			return v_u_181(p246, v260, v256, v259, v252)
		else
			return v_u_245(p246, v260, v256, v257, v259, v252, p251)
		end
	end
end
local function v_u_266(p262, p263) -- name: cut
	-- upvalues: (copy) v_u_3
	local v264 = utf8.len(p262)
	if v264 == nil then
		if p263 < #p262 then
			return string.sub(p262, 1, p263) .. v_u_3.words.ellipsis
		else
			return p262
		end
	else
		if v264 <= p263 then
			return p262
		end
		local v265 = (utf8.offset(p262, p263 + 1) or #p262 + 1) - 1
		return string.sub(p262, 1, v265) .. v_u_3.words.ellipsis
	end
end
function v_u_8.label(p267, p268, p269) -- name: label
	-- upvalues: (copy) v_u_3, (copy) v_u_8, (copy) v_u_10, (copy) v_u_1, (copy) v_u_2, (copy) v_u_266
	local v270 = v_u_3.words
	local v271, v272 = v_u_8.best(p267)
	local v273
	if v_u_10[v271] >= 3 then
		local v274 = (v_u_1.ui.rarity[v271] or {}).name or v271
		local v275 = v_u_2.def(v272)
		if v_u_3.classWord[p268] and v275 then
			local v276 = v270.big
			local v_u_277 = {
				["RARITY"] = v274,
				["CLASS"] = string.upper(v275.name)
			}
			v273 = string.gsub(v276, "{(%u+)}", function(p278)
				-- upvalues: (copy) v_u_277
				return v_u_277[p278] or ("{%*}"):format(p278)
			end)
		else
			local v279 = v270.bigPlain
			local v_u_280 = {
				["RARITY"] = v274
			}
			v273 = string.gsub(v279, "{(%u+)}", function(p281)
				-- upvalues: (copy) v_u_280
				return v_u_280[p281] or ("{%*}"):format(p281)
			end)
		end
	else
		v273 = nil
	end
	local v282
	if p267.source == "crate" then
		v282 = v270.crate[p268] or v270.crate.cards
	else
		local v283 = v_u_1.ui.chest.tiers[p267.tier]
		if v283 then
			v282 = v283.name
		else
			v282 = string.upper(p267.tier)
		end
	end
	return {
		["big"] = v273,
		["title"] = string.upper(v282),
		["name"] = v_u_266(string.upper(p269 or ""), v_u_3.label.nameMax)
	}
end
function v_u_8.gap(p284, p285, p286) -- name: gap
	-- upvalues: (copy) v_u_3
	local v287 = v_u_3.beamGap
	local v288 = v287.low
	local v289 = v_u_3.fan.best + v_u_3.card.height * (v_u_3.bestScale[p284] or 1) / 2
	if p285 then
		v289 = math.max(v289, p285)
	end
	if p286 then
		local v290 = p286.low - v287.over
		local v291 = math.min(v288, v290)
		v288 = math.max(0, v291)
		local v292 = p286.high
		v289 = math.max(v289, v292)
	end
	return v288, v289 + v287.over
end
function v_u_8.rank(p293) -- name: rank
	-- upvalues: (copy) v_u_10, (copy) v_u_8
	return (v_u_10[v_u_8.best(p293)] or 0) + (p293.source == "crate" and 0.5 or 0)
end
function v_u_8.labels(p_u_294, p295, p296) -- name: labels
	local v297 = {}
	for v298 in p_u_294 do
		table.insert(v297, v298)
	end
	table.sort(v297, function(p299, p300)
		-- upvalues: (copy) p_u_294
		local v301 = p_u_294[p299]
		local v302 = p_u_294[p300]
		if v301.rank == v302.rank then
			if v301.dist == v302.dist then
				return p299 < p300
			else
				return v301.dist < v302.dist
			end
		else
			return v301.rank > v302.rank
		end
	end)
	local v303 = #p_u_294
	local v304 = table.create(v303, false)
	local v305 = {}
	local v306 = {}
	for _, v307 in v297 do
		local v308 = p_u_294[v307]
		if not v308.on then
			continue
		end
		local v309 = nil
		for _, v310 in v305 do
			local v311 = p_u_294[v310]
			local v312 = v308.x - v311.x
			if math.abs(v312) >= p295 then
				continue
			end
			local v313 = v308.y - v311.y
			if math.abs(v313) >= p296 then
				continue
			end
			v309 = v310
		end
		if v309 then
			v306[v307] = v309
		else
			table.insert(v305, v307)
			v304[v307] = true
		end
	end
	return v304, v306
end
function v_u_8.better(p314, p315) -- name: better
	-- upvalues: (copy) v_u_10, (copy) v_u_8
	local v316 = v_u_10[v_u_8.best(p314)]
	local v317 = v_u_10[v_u_8.best(p315)]
	if v316 ~= v317 then
		return v317 < v316
	end
	local v318 = p314.source == "crate"
	if v318 ~= (p315.source == "crate") then
		return v318
	end
	local v319 = 0
	for _, v320 in p314.cards do
		v319 = v319 + v320.count
	end
	local v321 = 0
	for _, v322 in p315.cards do
		v321 = v321 + v322.count
	end
	return v321 < v319
end
v_u_8.Throttle = {}
function v_u_8.Throttle.new(p_u_323) -- name: new
	-- upvalues: (copy) v_u_8
	local v_u_324 = {}
	local v_u_325 = {}
	local function v_u_327(p326) -- name: prune
		-- upvalues: (copy) v_u_325, (copy) p_u_323
		while #v_u_325 > 0 and v_u_325[1] <= p326 - p_u_323.window do
			table.remove(v_u_325, 1)
		end
	end
	return {
		["offer"] = function(p328, p329, p330) -- name: offer
			-- upvalues: (copy) v_u_324, (copy) p_u_323, (ref) v_u_8, (copy) v_u_327, (copy) v_u_325
			local v331 = v_u_324[p328]
			if v331 == nil then
				v331 = {
					["last"] = nil,
					["held"] = nil,
					["heldAt"] = nil,
					["heldAt"] = p330
				}
				v_u_324[p328] = v331
			end
			local v332 = v331.held
			if v332 and (p330 - v331.heldAt <= p_u_323.holdS and not v_u_8.better(p329, v332)) then
				return "drop"
			end
			v331.held = p329
			v331.heldAt = p330
			v_u_327(p330)
			local v333 = v331.last
			return (v333 == nil and true or p330 - v333 >= p_u_323.gapS) and #v_u_325 < p_u_323.perWindow and "now" or "held"
		end,
		["due"] = function(p334) -- name: due
			-- upvalues: (copy) v_u_327, (copy) v_u_324, (copy) p_u_323, (ref) v_u_8, (copy) v_u_325
			v_u_327(p334)
			local v335 = {}
			for v336, v337 in v_u_324 do
				local v338 = v337.held
				if v338 and p334 - v337.heldAt > p_u_323.holdS then
					v337.held = nil
				elseif v338 then
					local v339 = v337.last
					if v339 == nil and true or p334 - v339 >= p_u_323.gapS then
						table.insert(v335, {
							["userId"] = v336,
							["entry"] = v337
						})
					end
				end
				if v337.held ~= nil or v337.last ~= nil and p334 - v337.last < p_u_323.gapS then
					continue
				end
				v_u_324[v336] = nil
			end
			table.sort(v335, function(p340, p341)
				-- upvalues: (ref) v_u_8
				local v342 = p340.entry.held
				local v343 = p341.entry.held
				if v_u_8.better(v342, v343) then
					return true
				elseif v_u_8.better(v343, v342) then
					return false
				elseif p340.entry.heldAt == p341.entry.heldAt then
					return p340.userId < p341.userId
				else
					return p340.entry.heldAt < p341.entry.heldAt
				end
			end)
			local v344 = {}
			for _, v345 in v335 do
				if #v_u_325 >= p_u_323.perWindow then
					break
				end
				local v346 = v345.entry.held
				v345.entry.held = nil
				v345.entry.last = p334
				v_u_324[v345.userId] = v345.entry
				local v347 = v_u_325
				table.insert(v347, p334)
				local v348 = {
					["userId"] = v345.userId,
					["show"] = v346
				}
				table.insert(v344, v348)
			end
			return v344
		end,
		["forget"] = function(p349) -- name: forget
			-- upvalues: (copy) v_u_324
			v_u_324[p349] = nil
		end,
		["held"] = function(p350) -- name: held
			-- upvalues: (copy) v_u_324
			local v351 = v_u_324[p350]
			if v351 then
				return v351.held
			else
				return nil
			end
		end
	}
end
function v_u_8.pick(p352, p353, p354) -- name: pick
	-- upvalues: (copy) v_u_3
	local v355 = v_u_3.budget[p354] or v_u_3.budget.Mid
	if p353.dist > v_u_3.beamReach then
		return "skip", nil
	end
	local v356
	if p353.dist > v355.full then
		if not (p353.big and v355.beamOnly) then
			return "skip", nil
		end
		v356 = "beam"
	else
		v356 = "full"
	end
	for v357, v358 in p352 do
		if v358.u ~= p353.u then
			continue
		end
		return v356, v357
	end
	if #p352 < v355.live then
		return v356, nil
	end
	if p353.big then
		local v359 = nil
		for v360, v361 in p352 do
			if v361.big or v359 ~= nil and v361.at >= p352[v359].at then
				continue
			end
			v359 = v360
		end
		if v359 then
			return v356, v359
		end
	end
	return "skip", nil
end
return v_u_8