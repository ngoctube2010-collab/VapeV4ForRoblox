local v_u_1 = require("../Config/Anticheat")
local v_u_2 = require("../Config/Execute")
require("../Types/Moderation")
local v_u_17 = {
	["rules"] = function(p3, p4, p5) -- name: rules
		-- upvalues: (copy) v_u_1, (copy) v_u_2
		local v6 = p3 or v_u_1
		local v7 = p4 or v_u_2
		local v8 = v6.speed
		local v9 = v6.allow.dash
		local v10 = v8.windowS + v8.lookS
		local v11 = v6.flyUp.floorKeepS
		local v12 = v6.hover.minS
		local v13 = math.max(v10, v11, v12) + 1
		local v14 = {
			["speed"] = {
				["windowS"] = v8.windowS,
				["slack"] = v8.slack,
				["lagMin"] = v8.lagMin,
				["lagMax"] = v8.lagMax,
				["lookS"] = v8.lookS,
				["over"] = v8.over,
				["of"] = v8.of,
				["gapS"] = v8.gapS,
				["severeMin"] = v8.severeMin,
				["severeShare"] = v8.severeShare,
				["staleSpeed"] = v8.staleSpeed,
				["stallMaxS"] = v8.stallMaxS
			},
			["flyUp"] = {
				["over"] = v6.flyUp.over,
				["floorKeepS"] = v6.flyUp.floorKeepS,
				["gapS"] = v6.flyUp.gapS
			},
			["hover"] = {
				["minS"] = v6.hover.minS,
				["maxDrop"] = v6.hover.maxDrop,
				["minHeight"] = v6.hover.minHeight,
				["minFresh"] = v6.hover.minFresh
			}
		}
		local v15 = {}
		if type(p5) ~= "number" or (p5 <= 0 or p5 >= (1 / 0)) then
			p5 = v6.air.gravity
		end
		v15.gravity = p5
		v15.heldShare = v6.air.heldShare
		v15.sure = v6.air.sure
		v15.confirmS = v6.air.confirmS
		v15.minSamples = v6.air.minSamples
		v14.air = v15
		v14.noclip = {
			["minStep"] = v6.noclip.minStep,
			["minThick"] = v6.noclip.minThick,
			["correctAfter"] = v6.noclip.correctAfter,
			["withinS"] = v6.noclip.withinS,
			["opposite"] = v6.noclip.opposite,
			["edge"] = v6.noclip.edge
		}
		v14.excuse = {
			["moved"] = v6.excuse.moved,
			["corrected"] = v6.excuse.corrected
		}
		v14.severe = {
			["flyIncidents"] = v6.severe.flyIncidents,
			["hoverS"] = v6.severe.hoverS
		}
		v14.dash = {
			["studs"] = v7.range + v9.studs,
			["rise"] = v7.rise + v9.rise,
			["forS"] = v9.forS,
			["gapS"] = v7.cooldownS - v7.cooldownSlack
		}
		v14.keepS = v13
		return v14
	end,
	["new"] = function(p16) -- name: new
		return {
			["rules"] = nil,
			["samples"] = nil,
			["excuseUntil"] = (-1 / 0),
			["allows"] = nil,
			["lastDash"] = (-1 / 0),
			["overs"] = nil,
			["lastSpeedAt"] = (-1 / 0),
			["lastFlyAt"] = (-1 / 0),
			["lastFreshAt"] = (-1 / 0),
			["lastFreshSpeed"] = 0,
			["airSince"] = nil,
			["hovering"] = false,
			["rose"] = false,
			["flyPend"] = nil,
			["hoverAt"] = 0,
			["lastFloor"] = nil,
			["good"] = nil,
			["ground"] = nil,
			["probeFrom"] = nil,
			["probeTo"] = nil,
			["crossingsAt"] = nil,
			["counts"] = nil,
			["pings"] = nil,
			["pingCount"] = 0,
			["worst"] = (-1 / 0),
			["judged"] = 0,
			["rules"] = p16,
			["samples"] = {},
			["allows"] = {},
			["overs"] = {},
			["crossingsAt"] = {},
			["counts"] = {
				["fu"] = 0,
				["hv"] = 0,
				["hc"] = 0,
				["sp"] = 0,
				["tp"] = 0,
				["nc"] = 0,
				["co"] = 0
			},
			["pings"] = {}
		}
	end
}
local function v_u_24(p18, p19, p20, p21) -- name: studsIn
	local v22 = 0
	for _, v23 in p18.allows do
		if v23.at > p20 + 1e-6 or v23.at + v23.forS + p21 < p19 - 1e-6 then
			continue
		end
		v22 = v22 + v23.studs
	end
	return v22
end
local function v_u_30(p25, p26, p27) -- name: riseAt
	local v28 = 0
	for _, v29 in p25.allows do
		if v29.at > p26 + 1e-6 or p26 > v29.at + v29.forS + p27 + 1e-6 then
			continue
		end
		v28 = v28 + v29.rise
	end
	return v28
end
local function v_u_39(p31, p32) -- name: prune
	local v33 = p31.samples
	while #v33 > 2 and v33[2].t < p32 - p31.rules.keepS do
		table.remove(v33, 1)
	end
	local v34 = p31.rules.speed
	local v35 = v34.windowS + v34.stallMaxS + v34.lagMax + 1
	local v36 = p31.allows
	for v37 = #v36, 1, -1 do
		local v38 = v36[v37]
		if v38.at + v38.forS + v35 >= p32 then
			continue
		end
		table.remove(v36, v37)
	end
end
function v_u_17.bend(p40, p41) -- name: bend
	local v42 = #p40
	if v42 < math.max(4, p41) then
		return nil, nil
	end
	local v43 = 0
	for _, v44 in p40 do
		v43 = v43 + v44.t
	end
	local v45 = v43 / v42
	local v46 = 0
	local v47 = 0
	local v48 = 0
	local v49 = 0
	local v50 = 0
	local v51 = 0
	for _, v52 in p40 do
		local v53 = v52.t - v45
		local v54 = v53 * v53
		v46 = v46 + v54
		v47 = v47 + v54 * v53
		v48 = v48 + v54 * v54
		v49 = v49 + v52.y
		v50 = v50 + v53 * v52.y
		v51 = v51 + v54 * v52.y
	end
	local v55 = v42 * (v46 * v48 - v47 * v47) - v46 * v46 * v46
	local v56
	if v55 == v55 and v55 > (-1 / 0) then
		v56 = v55 < (1 / 0)
	else
		v56 = false
	end
	if not v56 or math.abs(v55) < 1e-12 then
		return nil, nil
	end
	local v57 = (v49 * (v46 * v48 - v47 * v47) + v46 * (v50 * v47 - v46 * v51)) / v55
	local v58 = (v42 * (v50 * v48 - v47 * v51) + v46 * (v49 * v47 - v46 * v50)) / v55
	local v59 = (v42 * (v46 * v51 - v47 * v50) - v49 * v46 * v46) / v55
	local v60 = 0
	for _, v61 in p40 do
		local v62 = v61.t - v45
		local v63 = v61.y - (v57 + v58 * v62 + v59 * v62 * v62)
		v60 = v60 + v63 * v63
	end
	local v64 = v60 / (v42 - 3)
	local v65 = math.max(0, v64) * v42 * v46 / v55
	local v66 = math.sqrt(v65) * 2
	local v67
	if v59 == v59 and v59 > (-1 / 0) then
		v67 = v59 < (1 / 0)
	else
		v67 = false
	end
	if v67 then
		local v68
		if v66 == v66 and v66 > (-1 / 0) then
			v68 = v66 < (1 / 0)
		else
			v68 = false
		end
		if v68 then
			return v59 * 2, v66
		end
	end
	return nil, nil
end
function v_u_17.matchKey(p69, p70, p71) -- name: matchKey
	if type(p69) == "string" and p69 ~= "" then
		if string.sub(p69, 1, 6) == "local-" then
			return ("local:%*:%*"):format(p70, p69)
		else
			return p69
		end
	else
		return ("job:%*:%*"):format(p70, p71)
	end
end
local function v_u_76(p72, p73) -- name: floorOf
	local v74 = nil
	for _, v75 in p72.samples do
		if v75.sup ~= true or (v75.t < p73 - p72.rules.flyUp.floorKeepS - 1e-6 or v74 ~= nil and v74 >= v75.y) then
			continue
		end
		v74 = v75.y
	end
	return v74 or p72.lastFloor
end
function v_u_17.rebase(p77, p78, p79, p80) -- name: rebase
	local v81 = p77.samples
	table.clear(v81)
	local v82 = p77.overs
	table.clear(v82)
	p77.airSince = nil
	p77.hovering = false
	p77.rose = false
	p77.flyPend = nil
	p77.lastFloor = nil
	p77.probeFrom = nil
	p77.probeTo = nil
	p77.lastFreshSpeed = 0
	p77.lastFreshAt = p78
	local v83
	if p79 == p79 and p79 > (-1 / 0) then
		v83 = p79 < (1 / 0)
	else
		v83 = false
	end
	if v83 and p79 > 0 then
		local v84 = p77.excuseUntil
		local v85 = p78 + p79
		p77.excuseUntil = math.max(v84, v85)
	end
	if p80 then
		local v86 = {
			["x"] = p80.x,
			["y"] = p80.y,
			["z"] = p80.z,
			["sup"] = p80.sup == true
		}
		p77.good = v86
		if v86.sup then
			p77.ground = v86
			p77.lastFloor = v86.y
		else
			p77.ground = nil
		end
	else
		p77.good = nil
		p77.ground = nil
		return
	end
end
function v_u_17.allow(p87, p88, p89, p90, p91, p92) -- name: allow
	local v93
	if p88 == p88 and p88 > (-1 / 0) then
		v93 = p88 < (1 / 0)
	else
		v93 = false
	end
	if v93 then
		local v94
		if p89 == p89 and p89 > (-1 / 0) then
			v94 = p89 < (1 / 0)
		else
			v94 = false
		end
		if v94 then
			local v95
			if p90 == p90 and p90 > (-1 / 0) then
				v95 = p90 < (1 / 0)
			else
				v95 = false
			end
			if v95 then
				local v96
				if p91 == p91 and p91 > (-1 / 0) then
					v96 = p91 < (1 / 0)
				else
					v96 = false
				end
				if v96 then
					if p92 == "dash" then
						if p88 - p87.lastDash < p87.rules.dash.gapS - 1e-6 then
							return false
						end
						p87.lastDash = p88
					end
					local v97 = p87.allows
					local v98 = {
						["at"] = p88,
						["studs"] = math.max(0, p89),
						["rise"] = math.max(0, p90),
						["forS"] = math.max(0, p91)
					}
					table.insert(v97, v98)
					return true
				end
			end
		end
	end
	return false
end
function v_u_17.budget(p99, p100) -- name: budget
	-- upvalues: (copy) v_u_24, (copy) v_u_30
	local v101 = p99.rules.speed.lagMin
	return v_u_24(p99, p100, p100, v101), v_u_30(p99, p100, v101)
end
function v_u_17.push(p102, p103) -- name: push
	-- upvalues: (copy) v_u_39, (copy) v_u_24, (copy) v_u_76, (copy) v_u_30, (copy) v_u_17
	local v104 = p102.rules
	local v105 = v104.speed
	local v106 = p103.t
	local v107 = {}
	p102.probeFrom = nil
	p102.probeTo = nil
	local v108
	if v106 == v106 and v106 > (-1 / 0) then
		v108 = v106 < (1 / 0)
	else
		v108 = false
	end
	if v108 then
		local v109 = p103.x
		local v110
		if v109 == v109 and v109 > (-1 / 0) then
			v110 = v109 < (1 / 0)
		else
			v110 = false
		end
		if v110 then
			local v111 = p103.y
			local v112
			if v111 == v111 and v111 > (-1 / 0) then
				v112 = v111 < (1 / 0)
			else
				v112 = false
			end
			if v112 then
				local v113 = p103.z
				local v114
				if v113 == v113 and v113 > (-1 / 0) then
					v114 = v113 < (1 / 0)
				else
					v114 = false
				end
				if v114 then
					local v115 = p102.samples
					local v116 = v115[#v115]
					local v117
					if v116 == nil or (v116.x ~= p103.x or v116.y ~= p103.y) then
						v117 = false
					else
						v117 = v116.z == p103.z
					end
					if v117 then
						v117 = p102.lastFreshSpeed > v105.staleSpeed
					end
					local v118 = true
					local v119
					if v117 then
						local v120 = v116.f
						local v121 = v106 - v105.stallMaxS
						v119 = math.max(v120, v121)
						v118 = v106 - p102.lastFreshAt > v105.stallMaxS
					else
						if v116 and v106 - v116.t > 1e-6 then
							local v122 = p103.x - v116.x
							local v123 = p103.y - v116.y
							local v124 = p103.z - v116.z
							local v125 = v122 * v122 + v123 * v123 + v124 * v124
							p102.lastFreshSpeed = math.sqrt(v125) / (v106 - v116.t)
						else
							p102.lastFreshSpeed = 0
						end
						p102.lastFreshAt = v106
						v119 = v106
					end
					local v126 = p103.ping
					local v127
					if v126 == v126 and v126 > (-1 / 0) then
						v127 = v126 < (1 / 0)
					else
						v127 = false
					end
					local v128 = (not v127 or p103.ping < 0) and 0 or p103.ping
					local v129 = v128 * 100
					local v130 = math.floor(v129)
					p102.pings[v130] = (p102.pings[v130] or 0) + 1
					p102.pingCount = p102.pingCount + 1
					local v131 = {
						["t"] = v106,
						["x"] = p103.x,
						["y"] = p103.y,
						["z"] = p103.z
					}
					local v132 = p103.cap
					local v133
					if v132 == v132 and v132 > (-1 / 0) then
						v133 = v132 < (1 / 0)
					else
						v133 = false
					end
					v131.cap = (not v133 or p103.cap <= 0) and 0 or p103.cap
					v131.ping = v128
					v131.fresh = v118
					v131.f = v119
					v131.stuck = v117
					v131.sup = p103.sup
					v131.height = p103.height
					table.insert(v115, v131)
					v_u_39(p102, v106)
					local v134 = v106 < p102.excuseUntil
					if p102.good == nil then
						p102.good = {
							["x"] = v131.x,
							["y"] = v131.y,
							["z"] = v131.z,
							["sup"] = v131.sup == true
						}
					end
					local v135 = false
					local v136 = nil
					if v118 then
						local v137 = nil
						for v138 = #v115 - 1, 1, -1 do
							if v115[v138].t > v106 - v105.windowS + 1e-6 then
								continue
							end
							v137 = v115[v138]
						end
						if v137 then
							local v139 = v137.t - v105.lookS - 1e-6
							local v140 = 0
							local v141 = 0
							for _, v142 in v115 do
								if v139 > v142.t then
									continue
								end
								local v143 = v142.cap
								v140 = math.max(v140, v143)
								local v144 = v142.ping
								v141 = math.max(v141, v144)
							end
							local v145 = v104.speed.lagMin
							local v146 = v104.speed.lagMax
							local v147 = math.clamp(v141, v145, v146)
							local v148 = v140 * (v106 - v137.f + v147) + v105.slack + v_u_24(p102, v137.f, v106, v147)
							local v149 = v137.x
							local v150 = v137.z
							local v151 = v131.x
							local v152 = v131.z
							local v153 = v151 - v149
							local v154 = v152 - v150
							local v155 = v153 * v153 + v154 * v154
							local v156 = math.sqrt(v155) - v148
							local v157 = p102.worst
							p102.worst = math.max(v157, v156)
							p102.judged = p102.judged + 1
							v135 = v156 > 0
							if not v134 then
								local v158 = p102.overs
								table.insert(v158, v135)
								while #p102.overs > v105.of do
									table.remove(p102.overs, 1)
								end
								local v159 = 0
								for _, v160 in p102.overs do
									if not v160 then
										continue
									end
									v159 = v159 + 1
								end
								local v161 = v105.severeMin
								local v162 = v105.severeShare * v148
								if math.max(v161, v162) < v156 then
									local v163 = p102.counts
									v163.tp = v163.tp + 1
									local v164 = p102.good
									v136 = {
										["kind"] = "teleport",
										["t"] = nil,
										["excess"] = nil,
										["correct"] = nil,
										["to"] = nil,
										["t"] = v106,
										["excess"] = v156,
										["correct"] = v164 ~= nil,
										["to"] = v164
									}
									table.insert(v107, v136)
									local v165 = p102.overs
									table.clear(v165)
								elseif v105.over <= v159 and v106 - p102.lastSpeedAt >= v105.gapS - 1e-6 then
									p102.lastSpeedAt = v106
									local v166 = p102.counts
									v166.sp = v166.sp + 1
									table.insert(v107, {
										["kind"] = "speed",
										["t"] = nil,
										["excess"] = nil,
										["correct"] = false,
										["to"] = nil,
										["t"] = v106,
										["excess"] = v156
									})
								end
							end
							if not v135 then
								p102.good = {
									["x"] = v131.x,
									["y"] = v131.y,
									["z"] = v131.z,
									["sup"] = v131.sup == true
								}
							end
						end
						if v116 and (v116.fresh and not (v135 or v134)) then
							local v167 = v131.x - v116.x
							local v168 = v131.y - v116.y
							local v169 = v131.z - v116.z
							local v170 = v167 * v167 + v168 * v168 + v169 * v169
							if math.sqrt(v170) > v104.noclip.minStep then
								p102.probeFrom = {
									["x"] = v116.x,
									["y"] = v116.y,
									["z"] = v116.z,
									["sup"] = v116.sup == true
								}
								p102.probeTo = {
									["x"] = v131.x,
									["y"] = v131.y,
									["z"] = v131.z
								}
							end
						end
					end
					local v171 = nil
					if p103.sup == true then
						p102.airSince = nil
						p102.hovering = false
						p102.rose = false
						p102.flyPend = nil
						p102.lastFloor = v131.y
						p102.ground = {
							["x"] = v131.x,
							["y"] = v131.y,
							["z"] = v131.z,
							["sup"] = v131.sup == true
						}
					elseif p103.sup == false then
						if p102.airSince == nil then
							p102.airSince = v106
						end
						if not v134 then
							local v172 = v_u_76(p102, v106)
							local v173 = p102.flyPend
							if v172 then
								local v174 = v_u_30
								local v175 = v104.speed.lagMin
								local v176 = v104.speed.lagMax
								local v177 = v174(p102, v106, (math.clamp(v128, v175, v176)))
								local v178 = v131.y - v172 - (v104.flyUp.over + v177)
								if v173 then
									local v179 = v173.excess
									v173.excess = math.max(v179, v178)
								elseif v178 > 0 and v106 - p102.lastFlyAt >= v104.flyUp.gapS - 1e-6 then
									v173 = {
										["t"] = v106,
										["excess"] = v178
									}
									p102.flyPend = v173
									p102.rose = true
								end
							end
							if v173 and v106 - v173.t >= v104.air.confirmS - 1e-6 then
								local v180 = {}
								for _, v181 in v115 do
									if v181.t < v173.t - 1e-6 then
										continue
									end
									table.insert(v180, v181)
								end
								local v182, v183 = v_u_17.bend(v180, v104.air.minSamples)
								local v184
								if v182 == nil or v183 == nil then
									v184 = nil
								else
									v184 = v182 - v104.air.sure * v183 > -v104.air.heldShare * v104.air.gravity
								end
								if v184 ~= nil then
									p102.flyPend = nil
									if v184 then
										p102.lastFlyAt = v106
										local v185 = p102.counts
										v185.fu = v185.fu + 1
										v171 = p102.ground
										local v186 = {
											["kind"] = "flyup",
											["t"] = nil,
											["excess"] = nil,
											["correct"] = nil,
											["to"] = nil,
											["t"] = v106,
											["excess"] = v173.excess,
											["correct"] = v171 ~= nil,
											["to"] = v171
										}
										table.insert(v107, v186)
									end
								end
							end
							local v187 = p102.airSince
							local v188 = v104.hover
							if v106 - v187 >= v188.minS - 1e-6 then
								local v189 = nil
								local v190 = 0
								local v191 = {}
								for _, v192 in v115 do
									if v192.t < v106 - v188.minS - 1e-6 then
										continue
									end
									v189 = v189 or v192
									v190 = v190 + 1
									if not v192.fresh or v192.stuck and not p102.rose then
										continue
									end
									table.insert(v191, v192)
								end
								local v193 = p103.height
								if v193 ~= nil and (v193 == v193 and (v189.y - v131.y < v188.maxDrop and (v188.minHeight <= v193 and (v190 > 0 and #v191 / v190 >= v188.minFresh - 1e-6)))) then
									local v194, v195 = v_u_17.bend(v191, v104.air.minSamples)
									local v196
									if v194 == nil or v195 == nil then
										v196 = nil
									else
										v196 = v194 - v104.air.sure * v195 > -v104.air.heldShare * v104.air.gravity
									end
									if v196 == true then
										if p102.hovering then
											local v197 = p102.counts
											v197.hv = v197.hv + (v106 - p102.hoverAt)
										else
											p102.hovering = true
											local v198 = p102.counts
											v198.hv = v198.hv + (v106 - v187)
											local v199 = p102.counts
											v199.hc = v199.hc + 1
											local v200 = p102.ground
											local v201 = {
												["kind"] = "hover",
												["t"] = nil,
												["excess"] = nil,
												["correct"] = nil,
												["to"] = nil,
												["t"] = v106,
												["excess"] = v189.y - v131.y,
												["correct"] = v200 ~= nil,
												["to"] = v200
											}
											table.insert(v107, v201)
											v171 = v171 or v200
										end
									end
								end
							end
							if p102.hovering then
								p102.hoverAt = v106
							end
						end
					end
					if v171 == nil and (v136 and v136.correct) then
						v171 = v136.to
					end
					if v171 then
						local v202 = p102.counts
						v202.co = v202.co + 1
						v_u_17.rebase(p102, v106, v104.excuse.corrected, v171)
					end
					return v107
				end
			end
		end
	end
	return v107
end
function v_u_17.probe(p203) -- name: probe
	return p203.probeFrom, p203.probeTo
end
function v_u_17.count(p204, p205, p206, p207, p208, p209) -- name: count
	local v210 = p208.noclip
	local v211 = 0
	for _, v212 in p204 do
		if v212.skip or ((v212.edge or (1 / 0)) < v210.edge or p206 <= v212.d) then
			continue
		end
		local v213 = p207.x
		local v214 = p207.y
		local v215 = p207.z
		local v216 = v212.nx
		local v217 = v212.ny
		local v218 = v212.nz
		local v219 = v213 * v216 + v214 * v217 + v215 * v218
		local v220 = math.abs(v219)
		local v221 = nil
		for _, v222 in p205 do
			if v222.id ~= v212.id then
				continue
			end
			v221 = v222
		end
		if v221 then
			if v221.skip or (v221.edge or (1 / 0)) < v210.edge then
				break
			end
			local v223 = p206 - v212.d - v221.d
			local v224 = v212.nx
			local v225 = v212.ny
			local v226 = v212.nz
			local v227 = v221.nx
			local v228 = v221.ny
			local v229 = v221.nz
			if v224 * v227 + v225 * v228 + v226 * v229 > v210.opposite or v223 * v220 < v210.minThick - 1e-6 then
				break
			end
			v211 = v211 + 1
		else
			if p209 or (p206 - v212.d) * v220 < v210.minThick - 1e-6 then
				break
			end
			v211 = v211 + 1
		end
	end
	return v211
end
function v_u_17.crossings(p230, p231, p232) -- name: crossings
	-- upvalues: (copy) v_u_17
	if p231 ~= p231 or p231 < 1 then
		return nil
	end
	local v233 = p230.rules.noclip
	local v234 = p230.crossingsAt
	for v235 = #v234, 1, -1 do
		if p232 - v234[v235] <= v233.withinS + 1e-6 then
			continue
		end
		table.remove(v234, v235)
	end
	local v236 = math.floor(p231)
	for _ = 1, v236 do
		table.insert(v234, p232)
	end
	local v237 = p230.counts
	v237.nc = v237.nc + v236
	local v238 = p230.probeFrom or p230.good
	p230.good = v238
	local v239
	if #v234 >= v233.correctAfter then
		v239 = v238 ~= nil
	else
		v239 = false
	end
	local v240 = {
		["kind"] = "noclip",
		["t"] = nil,
		["excess"] = nil,
		["correct"] = nil,
		["to"] = nil,
		["t"] = p232,
		["correct"] = v239
	}
	local v241
	if v239 then
		v241 = v238
	else
		v241 = nil
	end
	v240.to = v241
	if v239 then
		local v242 = p230.counts
		v242.co = v242.co + 1
		v_u_17.rebase(p230, p232, p230.rules.excuse.corrected, v238)
	end
	p230.probeFrom = nil
	p230.probeTo = nil
	return v240
end
local function v_u_250(p243) -- name: medianPing
	if p243.pingCount <= 0 then
		return 0
	end
	local v244 = {}
	for v245 in p243.pings do
		table.insert(v244, v245)
	end
	table.sort(v244)
	local v246 = p243.pingCount / 2
	local v247 = math.ceil(v246)
	local v248 = 0
	for _, v249 in v244 do
		v248 = v248 + p243.pings[v249]
		if v247 > v248 then
			continue
		end
		return v249 * 10 + 5
	end
	return v244[#v244] * 10 + 5
end
function v_u_17.summary(p251) -- name: summary
	-- upvalues: (copy) v_u_250
	local v252 = p251.counts
	local v253 = {
		["m"] = "",
		["at"] = 0,
		["fu"] = nil,
		["hv"] = nil,
		["hc"] = nil,
		["sp"] = nil,
		["tp"] = nil,
		["nc"] = nil,
		["co"] = nil,
		["pg"] = nil,
		["br"] = 0,
		["cr"] = 0,
		["rx"] = 0,
		["fu"] = v252.fu
	}
	local v254 = v252.hv * 10 + 0.5
	v253.hv = math.floor(v254) / 10
	v253.hc = v252.hc
	v253.sp = v252.sp
	v253.tp = v252.tp
	v253.nc = v252.nc
	v253.co = v252.co
	v253.pg = v_u_250(p251)
	return v253
end
function v_u_17.severe(p255, p256) -- name: severe
	return p255.fu + p255.hc >= p256.flyIncidents and true or p255.hv >= p256.hoverS - 1e-6
end
function v_u_17.incidents(p257) -- name: incidents
	return p257.fu + p257.hc + p257.sp + p257.tp + p257.nc
end
function v_u_17.kind(p258) -- name: kind
	local v259 = {}
	if p258.fu + p258.hc > 0 then
		table.insert(v259, "fly")
	end
	if p258.sp > 0 then
		table.insert(v259, "speed")
	end
	if p258.tp > 0 then
		table.insert(v259, "tp")
	end
	if p258.nc > 0 then
		table.insert(v259, "noclip")
	end
	if #v259 == 0 then
		return nil
	else
		return #v259 ~= 1 and "mixed" or v259[1]
	end
end
function v_u_17.act(p260, p261) -- name: act
	-- upvalues: (copy) v_u_17
	return v_u_17.severe(p260, p261) and "severe" or (p260.co > 0 and "correct" or "flag")
end
return v_u_17