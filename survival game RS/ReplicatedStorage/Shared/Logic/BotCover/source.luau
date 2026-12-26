local v1 = require("../Config/Bots")
local v_u_149 = {
	["config"] = v1.cover,
	["evadeConfig"] = v1.evade,
	["lerp"] = function(p2, p3) -- name: lerp
		return p2[1] + (p2[2] - p2[1]) * math.clamp(p3, 0, 1)
	end,
	["candidates"] = function(p4, p5, p6, p7, p8, p9, p10) -- name: candidates
		local v11 = {}
		local v12 = p6 - p4
		local v13 = p7 - p5
		local v14 = v12 * v12 + v13 * v13
		local v15 = math.sqrt(v14)
		if v15 < 0.001 then
			v12 = 1
			v15 = 1
			v13 = 0
		end
		local v16 = v12 / v15
		local v17 = v13 / v15
		local v18 = p9.towardDeg
		local v19 = math.rad(v18)
		local v20 = math.cos(v19)
		local v21 = p9.advanceDeg
		local v22 = math.rad(v21)
		local v23 = math.cos(v22)
		local v24 = p9.weights
		local v25 = math.clamp(p8, 0, 1) * 2147483646
		local v_u_26 = math.floor(v25) + 1
		local function v27()
			-- upvalues: (ref) v_u_26
			v_u_26 = v_u_26 * 48271 % 2147483647
			return v_u_26 / 2147483647
		end
		local v28 = p9.dirs
		local v29 = math.floor(v28)
		local v30 = math.max(v29, 1)
		local v31 = math.clamp(p8, 0, 1) * 6.283185307179586 / v30
		local v32 = p9.ringStuds
		for _, v33 in p9.radii do
			local v34
			if v32 and v32 > 0 then
				local v35 = 6.283185307179586 * v33 / v32
				local v36 = math.ceil(v35)
				v34 = math.max(v30, v36)
			else
				v34 = v30
			end
			for v37 = 0, v34 - 1 do
				local v38 = v31 + v37 * 6.283185307179586 / v34
				local v39 = math.cos(v38)
				local v40 = math.sin(v38)
				local v41 = v39 * v16 + v40 * v17
				local v42 = p4 + v39 * v33
				local v43 = p5 + v40 * v33
				local v44 = p6 - v42
				local v45 = p7 - v43
				local v46 = v44 * v44 + v45 * v45
				local v47 = math.sqrt(v46)
				local v48 = v27()
				if p10 then
					if v23 > v41 or (v47 < 6 or v47 >= v15 - 2) then
						continue
					end
					local v49 = {
						["x"] = v42,
						["z"] = v43,
						["studs"] = v33,
						["score"] = v33 * 0.5 + v47 * 0.8 + v48 * v24.jitter
					}
					table.insert(v11, v49)
				else
					if v41 > v20 or v15 - p9.nearerStuds > v47 then
						continue
					end
					local v50 = {
						["x"] = v42,
						["z"] = v43,
						["studs"] = v33,
						["score"] = v33 + v24.toward * v41 - v24.gain * (v47 - v15) + v48 * v24.jitter
					}
					table.insert(v11, v50)
				end
			end
		end
		table.sort(v11, function(p51, p52)
			return p51.score < p52.score
		end)
		return v11
	end,
	["blocks"] = function(p53, p54, p55) -- name: blocks
		local v56
		if p54 == nil then
			v56 = false
		else
			v56 = p54 <= p53 - p55.backStuds
		end
		return v56
	end,
	["outgunned"] = function(p57, p58) -- name: outgunned
		if p57.armed or not p57.shotAt then
			return false
		end
		local v59 = p57.theirs
		if v59 ~= "bow" and v59 ~= "blowgun" then
			return false
		end
		local v60
		if p57.studs >= p58.outgunFrom then
			v60 = p57.studs <= p58.outgunTo
		else
			v60 = false
		end
		return v60
	end,
	["why"] = function(p61) -- name: why
		if p61.phase == "deathmatch" or not p61.threat then
			return nil
		else
			return p61.share < p61.coverBelow and "low" or (p61.outgunned and "outgunned" or nil)
		end
	end,
	["cap"] = function(p62, p63, p64, p65) -- name: cap
		-- upvalues: (copy) v_u_149
		local v66 = p65.capS
		local v67
		if p62 == "deathmatch" then
			v67 = v66.deathmatch
		elseif p62 == "countdown" then
			v67 = v66.countdown
		elseif p65.lateShare <= p63 then
			v67 = v66.late
		else
			v67 = v66.live
		end
		local v68 = v_u_149.lerp(v67, p64)
		return math.max(v68, 0)
	end,
	["after"] = function(p69) -- name: after
		if p69.heldS >= p69.capS then
			return "out"
		end
		if p69.reason == "locked" then
			return p69.locked and (p69.seen and "move" or "hold") or "out"
		end
		local v70 = p69.armed
		if v70 then
			v70 = p69.share > p69.fleeBelow
		end
		local v71
		if p69.threatStuds == nil then
			v71 = false
		else
			v71 = p69.threatStuds <= p69.closeStuds
		end
		return v71 and (v70 and "fight" or (p69.seen and "flee" or "hold")) or (p69.seen and (v70 and (p69.reason ~= "low" and p69.reason ~= "wary") and "fight" or "move") or (p69.reason == "wary" and (p69.lostS >= p69.lostAfter and "out" or "hold") or (p69.reason == "low" and (p69.share >= p69.coverBelow + p69.regain and "out" or (p69.lostS >= p69.lostAfter and not p69.healing and "out" or "hold")) or "out")))
	end,
	["food"] = function(p72, p73) -- name: food
		local v74 = math.max(p73, 0)
		local v75 = p72.heal
		local v76 = math.max(v75, 0)
		local v77 = math.min(v76, v74)
		local v78 = p72.regen
		if v78 then
			local v79 = v78.perS * v78.seconds
			local v80 = math.max(v79, 0)
			local v81 = v74 - v77
			local v82 = math.max(v81, 0)
			v77 = v77 + math.min(v80, v82) * 0.8
		end
		local v83 = p72.speed
		if v83 and v83.mult > 1 then
			v77 = v77 + (v83.mult - 1) * v83.seconds * 4
		end
		local v84 = p72.shield
		if v84 then
			local v85 = v84.amount
			local v86 = math.max(v85, 0)
			v77 = v77 + math.min(v86, 40) * 0.6
		end
		local v87 = p72.guard
		if v87 then
			local v88 = v87.reduce
			v77 = v77 + math.clamp(v88, 0, 1) * v87.seconds * 4
		end
		if p72.cleanse then
			v77 = v77 + 3
		end
		return v77
	end,
	["evade"] = function(p89, p90, p91, p92, p93) -- name: evade
		-- upvalues: (copy) v_u_149
		local v94 = v_u_149.lerp(p93.reactS, p89[1] or 0) / math.max(p90, 0.1)
		if (p89[2] or 1) < p91 then
			v94 = v94 + v_u_149.lerp(p93.lateS, p89[3] or 0)
		end
		local v95 = (p89[4] or 1) < p92
		local v96 = v_u_149.lerp
		local v97
		if v95 then
			v97 = p93.panicS
		else
			v97 = p93.evadeS
		end
		return {
			["delay"] = v94,
			["length"] = v96(v97, p89[5] or 0),
			["panic"] = v95
		}
	end,
	["reply"] = function(p98, p99) -- name: reply
		local v100 = p98.base
		local v101 = p98.played or {}
		if p98.phase == "deathmatch" then
			local v102 = {
				["fight"] = nil,
				["eat"] = 0,
				["cover"] = 0,
				["flee"] = 0
			}
			local v103
			if v101.fight then
				v103 = 0
			else
				local v104 = v100.fight
				v103 = math.max(v104, 0.001)
			end
			v102.fight = v103
			return v102
		end
		local v105 = p98.share
		local v106
		if p98.food then
			local v107 = v100.eat
			local v108 = math.max(v107, 0)
			local v109 = p99.eatFrom
			local v110 = p99.eatFull
			local v111
			if v109 == v110 then
				v111 = v105 <= v110 and 1 or 0
			else
				local v112 = (v109 - v105) / (v109 - v110)
				v111 = math.clamp(v112, 0, 1)
			end
			v106 = v108 * v111
		else
			v106 = 0
		end
		local v113 = p99.fleeFloor
		local v114 = p99.floorFrom
		local v115 = p99.floorFull
		local v116
		if v114 == v115 then
			v116 = v105 <= v115 and 1 or 0
		else
			local v117 = (v114 - v105) / (v114 - v115)
			v116 = math.clamp(v117, 0, 1)
		end
		local v118 = v113 * v116
		local v119 = v100.flee
		local v120 = math.max(v119, 0)
		local v121 = p99.fleeLow - v118
		local v122 = p99.fleeFrom
		local v123 = p99.fleeFull
		local v124
		if v122 == v123 then
			v124 = v105 <= v123 and 1 or 0
		else
			local v125 = (v122 - v105) / (v122 - v123)
			v124 = math.clamp(v125, 0, 1)
		end
		local v126 = v120 * (v118 + v121 * v124)
		local v127 = v100.cover
		local v128 = math.max(v127, 0) * (not p98.inReach and 1 or p99.coverInReach)
		local v129 = p98.theirs
		local v130
		if v129 == nil then
			v130 = 1
		else
			local v131 = v105 - v129
			local v132 = p99.aheadFull
			local v133 = p99.aheadFrom
			local v134
			if v132 == v133 then
				v134 = v131 <= v133 and 1 or 0
			else
				local v135 = (v132 - v131) / (v132 - v133)
				v134 = math.clamp(v135, 0, 1)
			end
			local v136 = v105 <= 0 and (1 / 0) or v129 / v105
			local v137 = p99.relFull
			local v138 = p99.relFrom
			local v139
			if v137 == v138 then
				v139 = v136 <= v138 and 1 or 0
			else
				local v140 = (v137 - v136) / (v137 - v138)
				v139 = math.clamp(v140, 0, 1)
			end
			local v141 = math.min(v134, v139)
			local v142 = p98.blow
			v130 = v142 ~= nil and (v142 > 0 and v129 <= v142) and 0 or v141
		end
		if p98.instigated and (p98.fleeBelow or 0) <= v105 then
			v130 = v130 * p99.instigated
		end
		local v143 = v106 * v130
		local v144 = v128 * v130
		local v145 = v126 * v130
		local v146 = {}
		local v147
		if v101.fight then
			v147 = 0
		else
			local v148 = v100.fight
			v147 = math.max(v148, 0)
		end
		v146.fight = v147
		v146.eat = v101.eat and 0 or v143
		v146.cover = v101.cover and 0 or v144
		v146.flee = v101.flee and 0 or v145
		return v146
	end
}
local v_u_150 = {
	"fight",
	"eat",
	"cover",
	"flee"
}
function v_u_149.choose(p151, p152) -- name: choose
	-- upvalues: (copy) v_u_150
	local v153 = 0
	for _, v154 in v_u_150 do
		local v155 = p151[v154]
		v153 = v153 + math.max(v155, 0)
	end
	if v153 <= 0 then
		return nil
	end
	local v156 = math.clamp(p152, 0, 1) * v153
	local v157 = nil
	for _, v158 in v_u_150 do
		local v159 = p151[v158]
		local v160 = math.max(v159, 0)
		if v160 <= 0 then
			continue
		end
		if v156 < v160 then
			return v158
		end
		v156 = v156 - v160
		v157 = v158
	end
	return v157
end
function v_u_149.leg(p161, p162, p163) -- name: leg
	-- upvalues: (copy) v_u_149
	if p161 < p163.longLeg then
		return v_u_149.lerp(p163.longLegS, p162)
	else
		return v_u_149.lerp(p163.legS, p162)
	end
end
return v_u_149