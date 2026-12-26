local v_u_1 = require("../Config/Gym")
local v_u_2 = {}
local v_u_3 = v_u_1.pump
local v_u_4 = v_u_1.hud.card
local v_u_5 = v_u_1.hud.next
local v_u_6 = v_u_1.hud.chip
local v_u_7 = {
	["COMMON"] = 1,
	["RARE"] = 2,
	["EPIC"] = 3,
	["LEGENDARY"] = 4
}
function v_u_2.open(p8, p9) -- name: open
	local v10
	if p8 == nil or p8.at > p9 then
		v10 = false
	else
		v10 = p9 <= p8.til
	end
	return v10
end
function v_u_2.pace(p11, p12) -- name: pace
	-- upvalues: (copy) v_u_3
	return (p11 == nil or p12 >= p11) and 1 or v_u_3.mult
end
function v_u_2.spot(p13, p14, p15, p16, p17, p18) -- name: spot
	local v19 = p17.grid
	local v20 = math.floor(v19)
	local v21 = math.max(1, v20)
	local v22 = p13.x + p15 / 2
	local v23 = p13.x + p13.w - p15 / 2
	local v24 = p13.y + p16 / 2
	local v25 = p13.y + p13.h - p16 / 2
	if v23 < v22 or v25 < v24 then
		return nil, nil
	end
	local v26 = {}
	local v27 = {}
	for v28 = 0, v21 - 1 do
		local v29
		if v21 == 1 then
			v29 = (v22 + v23) / 2
		else
			v29 = v22 + (v23 - v22) * v28 / (v21 - 1)
		end
		for v30 = 0, v21 - 1 do
			local v31
			if v21 == 1 then
				v31 = (v24 + v25) / 2
			else
				v31 = v24 + (v25 - v24) * v30 / (v21 - 1)
			end
			local v32 = {
				["x"] = v29 - p15 / 2,
				["y"] = v31 - p16 / 2,
				["w"] = p15,
				["h"] = p16
			}
			local v33 = true
			for _, v34 in p14 do
				local v35 = p17.gap
				local v36
				if v32.x < v34.x + v34.w + v35 and (v34.x < v32.x + v32.w + v35 and v32.y < v34.y + v34.h + v35) then
					v36 = v34.y < v32.y + v32.h + v35
				else
					v36 = false
				end
				if not v36 then
					continue
				end
				v33 = false
			end
			if not v33 then
				break
			end
			local v37 = {
				["x"] = v29,
				["y"] = v31
			}
			table.insert(v26, v37)
			local v38 = p17.last
			if v38 ~= nil and p17.move ~= nil then
				local v39 = v29 - v38.x
				local v40 = math.abs(v39)
				local v41 = v31 - v38.y
				local v42 = math.abs(v41)
				if math.max(v40, v42) < p17.move then
					break
				end
			end
			table.insert(v27, v37)
		end
	end
	if #v27 > 0 then
		v26 = v27
	end
	if #v26 == 0 then
		return nil, nil
	end
	local v43 = math.clamp(p18, 0, 1) * #v26
	local v44 = math.floor(v43) + 1
	local v45 = #v26
	local v46 = v26[math.clamp(v44, 1, v45)]
	return v46.x, v46.y
end
function v_u_2.meter() -- name: meter
	return {
		["heard"] = false,
		["snap"] = false,
		["fresh"] = false,
		["word"] = nil,
		["cycle"] = 0,
		["shown"] = 0,
		["phase"] = "follow",
		["at"] = 0,
		["from"] = 0,
		["word"] = {
			["f"] = 0,
			["r"] = 0,
			["p"] = 0,
			["n"] = 0,
			["t"] = (-1 / 0)
		}
	}
end
function v_u_2.wake(p47) -- name: wake
	-- upvalues: (copy) v_u_5
	p47.fresh = true
	local v48 = p47.word
	p47.word = {
		["f"] = nil,
		["r"] = 0,
		["p"] = 0,
		["n"] = nil,
		["t"] = nil,
		["f"] = v48.f,
		["n"] = v48.n,
		["t"] = v48.t
	}
	if p47.phase ~= "follow" then
		p47.phase = "follow"
		local v49 = v48.f
		local v50 = v_u_5.cap
		p47.shown = math.min(v49, v50)
	end
	p47.cycle = v48.n
end
function v_u_2.hear(p51, p52) -- name: hear
	local v53 = p52.f
	local v54 = p52.r
	local v55 = p52.p
	local v56 = p52.n
	local v57 = p52.t
	local v58
	if type(v53) == "number" and (v53 == v53 and v53 ~= (1 / 0)) then
		v58 = v53 ~= (-1 / 0)
	else
		v58 = false
	end
	if v58 then
		local v59
		if type(v54) == "number" and (v54 == v54 and v54 ~= (1 / 0)) then
			v59 = v54 ~= (-1 / 0)
		else
			v59 = false
		end
		if v59 then
			local v60
			if type(v55) == "number" and (v55 == v55 and v55 ~= (1 / 0)) then
				v60 = v55 ~= (-1 / 0)
			else
				v60 = false
			end
			if v60 then
				local v61
				if type(v56) == "number" and (v56 == v56 and v56 ~= (1 / 0)) then
					v61 = v56 ~= (-1 / 0)
				else
					v61 = false
				end
				if v61 then
					local v62
					if type(v57) == "number" and (v57 == v57 and v57 ~= (1 / 0)) then
						v62 = v57 ~= (-1 / 0)
					else
						v62 = false
					end
					if v62 then
						if v54 < 0 or (v54 > 2 or v56 < 0) then
							return false
						end
						if p51.heard and v57 < p51.word.t then
							return false
						end
						local v63 = math.floor(v56)
						p51.word = {
							["f"] = math.clamp(v53, 0, 1),
							["r"] = v54,
							["p"] = math.max(0, v55),
							["n"] = v63,
							["t"] = v57
						}
						if p51.heard and v63 >= p51.cycle then
							if p51.fresh then
								p51.cycle = v63
							end
						else
							p51.cycle = v63
							p51.snap = true
						end
						p51.heard = true
						p51.fresh = false
						return true
					end
				end
			end
		end
	end
	return false
end
function v_u_2.goal(p64, p65) -- name: goal
	-- upvalues: (copy) v_u_5, (copy) v_u_3
	local v66 = p64.word
	local v67 = v66.t + v_u_5.leadS
	local v68 = math.min(p65, v67) - v66.t
	if v68 <= 0 then
		local v69 = v66.f
		local v70 = v_u_5.cap
		return math.min(v69, v70)
	end
	local v71 = v66.p > v66.t
	local v72
	if v71 then
		local v73 = v66.p - v66.t
		v72 = math.min(v68, v73)
	else
		v72 = v68
	end
	local v74
	if v71 then
		v74 = v66.r / v_u_3.mult
	else
		v74 = v66.r
	end
	local v75 = v66.f + v66.r * v72 + v74 * (v68 - v72)
	local v76 = v_u_5.cap
	return math.min(v75, v76)
end
function v_u_2.step(p77, p78, p79, p80) -- name: step
	-- upvalues: (copy) v_u_2, (copy) v_u_5
	if not p77.heard then
		return p77.shown, "follow"
	end
	if p77.snap then
		p77.snap = false
		p77.phase = "follow"
		p77.shown = v_u_2.goal(p77, p78)
		return p77.shown, "follow"
	end
	local v81 = (p80 == nil or p80 <= 0) and 1 or p80
	if p77.phase == "follow" and p77.word.n > p77.cycle then
		p77.phase = "fill"
		p77.at = p78
		p77.from = p77.shown
	end
	if p77.phase == "fill" then
		local v82 = v_u_5.fillS / v81
		local v83 = (p78 - p77.at) / v82
		if v83 < 1 then
			local v84 = p77.from
			local v85 = 1 - p77.from
			local v86 = math.clamp(v83, 0, 1)
			p77.shown = v84 + v85 * (1 - (1 - v86) * (1 - v86))
			return p77.shown, "fill"
		end
		p77.phase = "full"
		p77.at = p77.at + v82
		p77.shown = 1
	end
	if p77.phase == "full" then
		if p78 - p77.at < v_u_5.fullS / v81 then
			return 1, "full"
		end
		p77.phase = "follow"
		p77.cycle = p77.word.n
		p77.shown = 0
	end
	local v87 = p77.shown
	local v88 = math.max(0, p79)
	local v89 = v_u_2.goal(p77, p78 - v88)
	local v90 = v_u_2.goal(p77, p78)
	local v91 = v89 - v87
	if v91 >= 0 then
		local v92 = -v88 / v_u_5.easeS
		v90 = v90 - v91 * math.exp(v92)
	elseif v91 >= -v_u_5.reset then
		local v93 = v90 - v89
		local v94 = v_u_5.crawl
		local v95 = 1 + v91 / v_u_5.slack
		v90 = v87 + v93 * math.max(v94, v95)
	end
	if v91 >= -v_u_5.reset then
		v90 = math.max(v87, v90)
	end
	local v96 = v_u_5.cap
	p77.shown = math.clamp(v90, 0, v96)
	return p77.shown, "follow"
end
function v_u_2.judge(p97, p98) -- name: judge
	-- upvalues: (copy) v_u_5
	local v99 = not (p98 and p98.settleS) and 1 or p98.settleS
	local v100 = not (p98 and p98.still) and 1e-9 or p98.still
	local v101 = {
		["frames"] = nil,
		["backs"] = 0,
		["stillMax"] = 0,
		["gapMax"] = 0,
		["atGrant"] = nil,
		["grants"] = 0,
		["frames"] = #p97,
		["atGrant"] = {}
	}
	local v102 = (-1 / 0)
	local v103 = nil
	for v104, v105 in p97 do
		local v106 = p97[v104 - 1]
		if v106 then
			local v107
			if v106.phase == "follow" then
				v107 = false
			else
				v107 = v105.phase == "follow"
			end
			if v107 then
				v102 = v105.t
			end
			if v105.phase == "fill" and v106.phase == "follow" then
				v101.grants = v101.grants + 1
				local v108 = v101.atGrant
				local v109 = v106.shown
				table.insert(v108, v109)
			end
			if v105.shown < v106.shown - 1e-9 and not v107 then
				v101.backs = v101.backs + 1
			end
			local v110
			if v105.phase == "follow" then
				v110 = v106.phase == "follow"
			else
				v110 = false
			end
			if v110 and (v105.ref > v106.ref + v100 and (v105.shown <= v106.shown + v100 and v105.shown < v_u_5.cap - 0.01)) then
				v103 = v103 or v106.t
				local v111 = v101.stillMax
				local v112 = v105.t - v103
				v101.stillMax = math.max(v111, v112)
			else
				v103 = nil
			end
		end
		if v105.phase ~= "follow" or v99 > v105.t - v102 then
			continue
		end
		local v113 = v101.gapMax
		local v114 = v105.ref - v105.shown
		local v115 = math.abs(v114)
		v101.gapMax = math.max(v113, v115)
	end
	return v101
end
function v_u_2.sounds(p116) -- name: sounds
	-- upvalues: (copy) v_u_7, (copy) v_u_1
	local v117 = v_u_7[p116] or 0
	if v117 >= 3 then
		return v_u_1.sounds.card, v_u_1.sounds.epic
	elseif v117 >= 2 then
		return v_u_1.sounds.card, v_u_1.sounds.rare
	else
		return v_u_1.sounds.card, nil
	end
end
function v_u_2.flightS(p118, p119) -- name: flightS
	-- upvalues: (copy) v_u_4
	local v120
	if p118 then
		v120 = v_u_4.holdBusyS
	else
		v120 = v_u_4.holdS
	end
	if p119 then
		return v_u_4.riseS + v_u_4.flipS + v120
	else
		return v_u_4.riseS + v_u_4.flipS + v120 + v_u_4.flyS
	end
end
function v_u_2.flight(p121, p122, p123) -- name: flight
	-- upvalues: (copy) v_u_4
	local v124
	if p122 then
		v124 = v_u_4.holdBusyS
	else
		v124 = v_u_4.holdS
	end
	local v125 = math.max(0, p121)
	if p123 then
		local v126 = v_u_4.riseS + v_u_4.flipS + v124
		return v125 < v126 and {
			["phase"] = "hold",
			["u"] = nil,
			["face"] = true,
			["width"] = 1,
			["rise"] = 1,
			["fly"] = 0,
			["white"] = 0,
			["u"] = v125 / v126
		} or {
			["phase"] = "done",
			["u"] = 1,
			["face"] = true,
			["width"] = 1,
			["rise"] = 1,
			["fly"] = 1,
			["white"] = 0
		}
	end
	if v125 < v_u_4.riseS then
		local v127 = v125 / v_u_4.riseS
		local v128 = {
			["phase"] = "rise",
			["u"] = nil,
			["face"] = false,
			["width"] = 1,
			["rise"] = nil,
			["fly"] = 0,
			["white"] = 0,
			["u"] = v127
		}
		local v129 = math.clamp(v127, 0, 1)
		v128.rise = 1 - (1 - v129) * (1 - v129)
		return v128
	end
	local v130 = v125 - v_u_4.riseS
	if v130 < v_u_4.flipS then
		local v131 = v130 / v_u_4.flipS
		local v132 = {
			["phase"] = "flip",
			["u"] = nil,
			["face"] = nil,
			["width"] = nil,
			["rise"] = 1,
			["fly"] = 0,
			["white"] = 0,
			["u"] = v131,
			["face"] = v131 >= 0.5
		}
		local v133 = 1 - 2 * v131
		v132.width = math.abs(v133)
		return v132
	end
	local v134 = v130 - v_u_4.flipS
	if v134 < v124 then
		return {
			["phase"] = "hold",
			["u"] = nil,
			["face"] = true,
			["width"] = 1,
			["rise"] = 1,
			["fly"] = 0,
			["white"] = 0,
			["u"] = v134 / v124
		}
	end
	local v135 = v134 - v124
	if v135 >= v_u_4.flyS then
		return {
			["phase"] = "done",
			["u"] = 1,
			["face"] = true,
			["width"] = 1,
			["rise"] = 1,
			["fly"] = 1,
			["white"] = 1
		}
	end
	local v136 = v135 / v_u_4.flyS
	local v137 = (v136 - v_u_4.white) / (1 - v_u_4.white)
	local v138 = math.clamp(v137, 0, 1)
	local v139 = {
		["phase"] = "fly",
		["u"] = nil,
		["face"] = true,
		["width"] = 1,
		["rise"] = 1,
		["fly"] = nil,
		["white"] = nil,
		["u"] = v136
	}
	local v140 = math.clamp(v136, 0, 1)
	v139.fly = v140 * v140
	v139.white = v138
	return v139
end
function v_u_2.chip(p141) -- name: chip
	-- upvalues: (copy) v_u_6
	local v142 = math.max(0, p141)
	local v143 = v142 >= v_u_6.glintS and 0 or 1 - v142 / v_u_6.glintS
	if v142 < v_u_6.holdS then
		return {
			["shown"] = 1,
			["glint"] = nil,
			["glint"] = v143
		}
	end
	local v144 = {}
	local v145 = 1 - (v142 - v_u_6.holdS) / v_u_6.outS
	v144.shown = math.clamp(v145, 0, 1)
	v144.glint = v143
	return v144
end
function v_u_2.tally(p146, p147, p148) -- name: tally
	if p147.level > p146.level then
		local v149 = p147.have - (p148 or 0)
		local v150 = math.max(0, v149)
		local v151 = {
			["level"] = p147.level,
			["have"] = v150,
			["need"] = p147.need
		}
		if p146.level <= 0 then
			return v151, "new"
		else
			return v151, "up"
		end
	else
		local v152 = {
			["level"] = p147.level
		}
		local v153 = p147.have
		local v154 = p146.have + 1
		v152.have = math.min(v153, v154)
		v152.need = p147.need
		return v152, nil
	end
end
function v_u_2.merge(p155, p156, p157, p158, p159) -- name: merge
	-- upvalues: (copy) v_u_6
	local v160 = v_u_6.merge
	local v161 = math.max(0, p155)
	if p159 then
		local v162 = {
			["bar"] = nil,
			["full"] = false,
			["level"] = nil,
			["count"] = nil,
			["word"] = nil,
			["pill"] = 1,
			["punch"] = 1,
			["flash"] = 0
		}
		local v163
		if p157.need > 0 then
			local v164 = p157.have / p157.need
			v163 = math.clamp(v164, 0, 1)
		else
			v163 = 1
		end
		v162.bar = v163
		v162.level = p157.level
		v162.count = p157
		v162.word = p158
		return v162
	end
	local v165 = 1 - v161 / v160.flashS
	local v166 = math.clamp(v165, 0, 1)
	local v167 = v166 * v166
	local v168
	if p156.need > 0 then
		local v169 = p156.have / p156.need
		v168 = math.clamp(v169, 0, 1)
	else
		v168 = 1
	end
	local v170 = (v161 - v160.fillAt) / v160.fillS
	if p158 == nil then
		local v171
		if p157.need > 0 then
			local v172 = p157.have / p157.need
			v171 = math.clamp(v172, 0, 1)
		else
			v171 = 1
		end
		local v173 = {
			["bar"] = nil,
			["full"] = false,
			["level"] = nil,
			["count"] = nil,
			["pill"] = 1,
			["punch"] = nil,
			["flash"] = nil
		}
		local v174 = v171 - v168
		local v175
		if v170 <= 0 then
			v175 = 0
		else
			local v176 = math.clamp(v170, 0, 1) - 1
			v175 = v176 * 2.70158 * v176 * v176 + 1 + v176 * 1.70158 * v176
		end
		local v177 = v168 + v174 * v175
		v173.bar = math.clamp(v177, 0, 1)
		v173.level = p157.level
		v173.count = p157
		local v178 = v160.punch
		local v179 = v_u_6.merge
		local v180
		if v161 < 0 then
			v180 = 0
		else
			local v181 = -v179.damp * v161
			local v182 = v178 * math.exp(v181)
			local v183 = 6.283185307179586 * v179.hz * v161
			v180 = v182 * math.cos(v183)
		end
		v173.punch = v180 + 1
		v173.flash = v167
		return v173
	end
	local v184 = v160.fillAt + v160.fillS + v160.fullS
	if v161 < v184 then
		local v185 = p156.need
		local v186 = math.max(0, v185)
		local v187 = {
			["bar"] = nil,
			["full"] = nil,
			["level"] = nil,
			["count"] = nil,
			["pill"] = 1,
			["punch"] = nil,
			["flash"] = nil
		}
		local v188 = 1 - v168
		local v189 = math.clamp(v170, 0, 1)
		v187.bar = v168 + v188 * (1 - (1 - v189) * (1 - v189))
		v187.full = v170 >= 1
		v187.level = p156.level
		v187.count = {
			["level"] = p156.level,
			["have"] = v186,
			["need"] = v186
		}
		local v190 = v160.punch
		local v191 = v_u_6.merge
		local v192
		if v161 < 0 then
			v192 = 0
		else
			local v193 = -v191.damp * v161
			local v194 = v190 * math.exp(v193)
			local v195 = 6.283185307179586 * v191.hz * v161
			v192 = v194 * math.cos(v195)
		end
		v187.punch = v192 + 1
		v187.flash = v167
		return v187
	end
	local v196 = {
		["bar"] = nil,
		["full"] = false,
		["level"] = nil,
		["count"] = nil,
		["word"] = nil,
		["pill"] = nil,
		["punch"] = nil,
		["flash"] = nil
	}
	local v197
	if p157.need > 0 then
		local v198 = p157.have / p157.need
		v197 = math.clamp(v198, 0, 1)
	else
		v197 = 1
	end
	v196.bar = v197
	v196.level = p157.level
	v196.count = p157
	v196.word = p158
	local v199 = v160.pill
	local v200 = v161 - v184
	local v201 = v_u_6.merge
	local v202
	if v200 < 0 then
		v202 = 0
	else
		local v203 = -v201.damp * v200
		local v204 = v199 * math.exp(v203)
		local v205 = 6.283185307179586 * v201.hz * v200
		v202 = v204 * math.cos(v205)
	end
	v196.pill = v202 + 1
	local v206 = v160.punch
	local v207 = v_u_6.merge
	local v208
	if v161 < 0 then
		v208 = 0
	else
		local v209 = -v207.damp * v161
		local v210 = v206 * math.exp(v209)
		local v211 = 6.283185307179586 * v207.hz * v161
		v208 = v210 * math.cos(v211)
	end
	local v212 = v208 + 1
	local v213 = v160.punch
	local v214 = v161 - v184
	local v215 = v_u_6.merge
	local v216
	if v214 < 0 then
		v216 = 0
	else
		local v217 = -v215.damp * v214
		local v218 = v213 * math.exp(v217)
		local v219 = 6.283185307179586 * v215.hz * v214
		v216 = v218 * math.cos(v219)
	end
	v196.punch = v212 + v216
	v196.flash = v167
	return v196
end
function v_u_2.push(p220, p221, p222) -- name: push
	-- upvalues: (copy) v_u_4
	table.insert(p220, p221)
	local v223 = p222 or v_u_4.queue
	local v224 = false
	while v223 < #p220 do
		table.remove(p220, 1)
		v224 = true
	end
	return v224
end
return v_u_2