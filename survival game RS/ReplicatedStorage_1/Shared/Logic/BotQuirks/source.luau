local v_u_1 = require("../Config/Bots")
local v_u_2 = require("./BotDodge")
local v_u_3 = require("./BotHands")
local v_u_4 = require("./Rng")
local v_u_5 = {}
local v_u_6 = v_u_1.quirks
local v_u_7 = v_u_1.brain
local v_u_8 = v_u_1.sense.react
local v_u_9 = v_u_1.start
local v_u_10 = v_u_1.grudge
local v_u_11 = v_u_1.likePlayer
local v_u_12 = v_u_1.formidable
local v_u_13 = {
	"best",
	"sword",
	"spear",
	"bow",
	"blowgun"
}
local v_u_14 = { "never", "low", "greedy" }
local function v_u_24(p15, p16, p17) -- name: option
	local v18 = {}
	local v19 = 0
	for v20, v21 in p16 do
		local v22 = p17[v21] or 0
		local v23 = math.max(v22, 0)
		v18[v20] = v23
		v19 = v19 + v23
	end
	if v19 <= 0 then
		return p16[1]
	else
		return p16[p15:weighted(v18)]
	end
end
local function v_u_49(p25) -- name: deck
	-- upvalues: (copy) v_u_6
	local v26 = v_u_6.archetypes
	local v27 = 0
	for _, v28 in v26 do
		v27 = v27 + v28.weight
	end
	local v29 = v_u_6.deckSize
	local v30 = {}
	local v31 = 0
	local v32 = {}
	for v33, v34 in v26 do
		local v35 = v27 <= 0 and 0 or v34.weight / v27 * v29
		v30[v33] = math.floor(v35)
		v31 = v31 + v30[v33]
		local v36 = {
			["i"] = v33,
			["rest"] = v35 - v30[v33]
		}
		table.insert(v32, v36)
	end
	table.sort(v32, function(p37, p38)
		if p37.rest == p38.rest then
			return p37.i < p38.i
		else
			return p37.rest > p38.rest
		end
	end)
	for v39 = 1, v29 - v31 do
		local v40 = v32[(v39 - 1) % #v32 + 1].i
		v30[v40] = v30[v40] + 1
	end
	local v41 = {}
	for v42, v43 in v26 do
		for _ = 1, v30[v42] do
			local v44 = v43.name
			table.insert(v41, v44)
		end
	end
	for v45 = #v41, 2, -1 do
		local v46 = p25:int(1, v45)
		local v47 = v41[v46]
		local v48 = v41[v45]
		v41[v45] = v47
		v41[v46] = v48
	end
	return v41
end
function v_u_5.archetypeFor(p50, p51) -- name: archetypeFor
	-- upvalues: (copy) v_u_6, (copy) v_u_49, (copy) v_u_4
	local v52 = v_u_6.deckSize
	local v53 = math.floor(p51)
	local v54 = math.max(v53, 1)
	local v55 = (v54 - 1) // v52
	return v_u_49(v_u_4.new((p50 + v55 * 7919) % 9007199254740992))[(v54 - 1) % v52 + 1]
end
function v_u_5.deal(p56, p57) -- name: deal
	-- upvalues: (copy) v_u_6
	local v58 = {}
	for v59 in string.gmatch(p56, "[^,%s]+") do
		local v61
		if v59 == nil then
			v61 = nil
		else
			for _, v61 in v_u_6.archetypes do
				if v61.name ~= v59 then
					continue
				end
			end
			v61 = nil
		end
		if not v61 then
			continue
		end
		table.insert(v58, v59)
	end
	if #v58 == 0 then
		return nil
	end
	local v62 = math.floor(p57)
	return v58[(math.max(v62, 1) - 1) % #v58 + 1]
end
function v_u_5.roll(p63, p64) -- name: roll
	-- upvalues: (copy) v_u_6, (copy) v_u_24, (copy) v_u_14, (copy) v_u_13, (copy) v_u_7, (copy) v_u_8, (copy) v_u_10, (copy) v_u_5, (copy) v_u_11, (copy) v_u_12, (copy) v_u_2, (copy) v_u_1, (copy) v_u_3
	local v66
	if p64 == nil then
		v66 = nil
	else
		for _, v66 in v_u_6.archetypes do
			if v66.name ~= p64 then
				continue
			end
		end
		v66 = nil
	end
	if v66 == nil then
		local v67 = {}
		for v68, v69 in v_u_6.archetypes do
			v67[v68] = v69.weight
		end
		v66 = v_u_6.archetypes[p63:weighted(v67)]
	end
	local v70 = v66.shy
	local v71 = p63:range(v70[1], v70[2])
	local v72 = math.clamp(v71, 0, 1)
	local v73 = v66.aggression
	local v74 = p63:range(v73[1], v73[2])
	local v75 = math.clamp(v74, 0, 1)
	local v76 = v_u_6.keepAway
	local v77
	if v76.from <= v72 then
		local v78 = v76.near
		local v79 = v76.far
		local v80 = v72 - v76.from
		local v81 = 1 - v76.from
		local v82 = v80 / math.max(v81, 1e-6)
		v77 = v78 + (v79 - v78) * v82
	else
		v77 = 0
	end
	local v83 = v_u_24(p63, v_u_14, v66.heal)
	local v84 = 0
	local v85 = 0
	if v83 == "low" then
		local v86 = v_u_6.eatBelow.low
		v84 = p63:range(v86[1], v86[2])
		local v87 = v_u_6.safeStuds.low
		v85 = p63:range(v87[1], v87[2])
	elseif v83 == "greedy" then
		local v88 = v_u_6.eatBelow.greedy
		v84 = p63:range(v88[1], v88[2])
		local v89 = v_u_6.safeStuds.greedy
		v85 = p63:range(v89[1], v89[2])
	end
	local v90 = {
		["archetype"] = v66.name,
		["shy"] = v72,
		["keepAway"] = v77
	}
	local v91 = v_u_6.hide * v72 * v72
	v90.hideChance = math.clamp(v91, 0, 1)
	local v92 = v_u_6.fleeBelow[1]
	v90.fleeBelow = (v92 + (v_u_6.fleeBelow[2] - v92) * v72) * (v66.fleeScale or 1)
	local v93 = v_u_6.keepRange[1]
	v90.keepRange = (v93 + (v_u_6.keepRange[2] - v93) * v72) * (v66.rangeScale or 1)
	local v94 = p63:int(v66.lootFirst[1], v66.lootFirst[2])
	v90.lootFirst = math.max(v94, 1)
	local v95 = v66.seekChests or v_u_6.seekChests
	v90.seekChests = math.max(v95, 0)
	local v96 = v_u_6.openS
	v90.openS = p63:range(v96[1], v96[2])
	local v97 = v_u_6.watch
	local v98 = p63:range(v97[1], v97[2])
	v90.watch = math.clamp(v98, 0, 1)
	local v99 = v66.lootS
	v90.lootS = p63:range(v99[1], v99[2])
	v90.groundLoot = p63:next() < v66.groundLoot
	v90.bold = p63:next() < v66.bold
	v90.aggression = v75
	local v100 = v_u_6.sightMult[1]
	v90.sightMult = (v100 + (v_u_6.sightMult[2] - v100) * v75) * (v66.sightScale or 1)
	local v101 = v_u_6.chaseStuds[1]
	v90.chaseStuds = v101 + (v_u_6.chaseStuds[2] - v101) * v75 + (v66.chaseExtra or 0)
	v90.starts = p63:next() < v66.starts
	v90.thirdParty = p63:next() < v66.thirdParty
	v90.weapon = v_u_24(p63, v_u_13, v66.weapon)
	v90.heal = v83
	v90.eatBelow = v84
	v90.safeStuds = v85
	local v102 = v66.cover
	local v103 = p63:range(v102[1], v102[2])
	v90.cover = math.clamp(v103, 0, 1)
	local v104 = v_u_6.coverS
	v90.coverS = p63:range(v104[1], v104[2])
	local v105 = v_u_6.react
	v90.react = p63:range(v105[1], v105[2])
	local v106 = v_u_6.aim
	v90.aim = p63:range(v106[1], v106[2])
	local v107 = v_u_6.hitShare
	local v108 = p63:range(v107[1], v107[2])
	v90.hitShare = math.clamp(v108, 0, 1)
	local v109 = v_u_6.lead
	local v110 = p63:range(v109[1], v109[2])
	v90.lead = math.clamp(v110, 0, 1)
	local v111 = v_u_6.jumpy
	v90.jumpy = p63:range(v111[1], v111[2])
	local v112 = v_u_6.strafe
	local v113 = p63:range(v112[1], v112[2])
	v90.strafe = math.clamp(v113, 0, 1)
	local v114 = v_u_6.sprint
	local v115 = p63:range(v114[1], v114[2])
	v90.sprint = math.clamp(v115, 0, 1)
	local v116 = v_u_6.lookAround
	v90.lookAround = p63:range(v116[1], v116[2])
	local v117 = v_u_6.weave
	v90.weave = p63:range(v117[1], v117[2])
	local v118 = v_u_6.pause
	v90.pause = p63:range(v118[1], v118[2])
	local v119 = v_u_6.slide
	v90.slide = p63:range(v119[1], v119[2])
	local v120 = v_u_6.alertness
	v90.alertness = p63:range(v120[1], v120[2])
	local v121 = v_u_6.coverBelow[1]
	local v122 = v_u_6.coverBelow[2]
	local v123 = v72 * 0.5 + 0.5 * p63:next()
	v90.coverBelow = v121 + (v122 - v121) * v123
	local v124 = v66.shelter
	local v125 = p63:range(v124[1], v124[2])
	v90.shelter = math.clamp(v125, 0, 1)
	local v126 = v_u_6.evade
	local v127 = p63:range(v126[1], v126[2])
	v90.evade = math.clamp(v127, 0, 1)
	local v128 = v_u_6.panic[1]
	local v129 = v_u_6.panic[2]
	local v130 = v72 * 0.6 + 0.4 * p63:next()
	v90.panic = v128 + (v129 - v128) * v130
	local v131 = v_u_6.late
	v90.late = p63:range(v131[1], v131[2])
	local v132 = v_u_6.hesitate
	v90.hesitate = p63:range(v132[1], v132[2])
	local v133 = v_u_6.flick
	v90.flick = p63:range(v133[1], v133[2])
	local v134 = v_u_6.fidget
	v90.fidget = p63:range(v134[1], v134[2])
	local v135 = v_u_6.hop
	v90.hop = p63:range(v135[1], v135[2])
	local v136 = v_u_6.burst
	local v137 = p63:range(v136[1], v136[2])
	v90.burst = math.clamp(v137, 0, 1)
	local v138 = v_u_6.fuss
	local v139 = p63:range(v138[1], v138[2])
	v90.fuss = math.clamp(v139, 0, 1)
	local v140 = v_u_6.curious
	local v141 = p63:range(v140[1], v140[2])
	v90.curious = math.clamp(v141, 0, 1)
	local v142
	if p63:next() >= 0 then
		v142 = p63:next() < (v66.raid or 0)
	else
		v142 = false
	end
	v90.raid = v142
	v90.hunts = p63:next() < (v66.hunt or 0)
	local v143 = {}
	local v144 = v66.reply.fight
	local v145 = p63:range(v144[1], v144[2])
	v143.fight = math.max(v145, 0)
	local v146 = v66.reply.eat
	local v147 = p63:range(v146[1], v146[2])
	v143.eat = math.max(v147, 0)
	local v148 = v66.reply.cover
	local v149 = p63:range(v148[1], v148[2])
	v143.cover = math.max(v149, 0)
	local v150 = v66.reply.flee
	local v151 = p63:range(v150[1], v150[2])
	v143.flee = math.max(v151, 0)
	v90.reply = v143
	v90.graceS = v66.graceS or v_u_7.graceS
	v90.huntArmed = v66.huntArmed == true
	v90.spareRunners = v66.spareRunners ~= false
	v90.noiseStuds = v66.noiseStuds or v_u_8.lookStuds
	v90.searchScale = v66.searchScale or 1
	v90.boostChase = v66.boostChase or 1
	v90.truceScale = v66.truceScale or 1
	v90.pressScale = v66.pressScale or 1
	v90.breaks = v66.breaks
	local v152 = v66.ambush or 0
	v90.ambush = math.clamp(v152, 0, 1)
	local v153 = v66.traps or 0
	v90.traps = math.clamp(v153, 0, 1)
	v90.pocket = false
	v90.wantsTools = v66.wantsTools == true
	local v154 = v66.grudge or v_u_10.chance
	v90.grudge = math.clamp(v154, 0, 1)
	v90.startDelay = 0
	local v155 = v66.lateHunt or 0
	v90.lateHunt = math.clamp(v155, 0, 1)
	v90.charge = v66.charge == true
	v90.pocketBush = false
	v90.threat = 0
	v90.caution = 0
	v90.firstChest = false
	v90.form = 0
	v90.dodge = 0
	v90.dodgeS = 0
	v90.decent = 0
	v90.hands = nil
	v90.hesitate = v90.hesitate * (v66.hesitateScale or 1)
	v90.jumpy = v90.jumpy * (v66.jumpScale or 1)
	v90.slide = v90.slide * (v66.slideScale or 1)
	v90.pocket = p63:next() < (v66.pocket or 0)
	v90.startDelay = v_u_5.startDelay(p63:next(), p63:next())
	local v156 = v66.grace
	local v157 = p63:next()
	if v156 then
		local v158 = v156[1]
		v90.graceS = v158 + (v156[2] - v158) * v157
	end
	v90.pocketBush = p63:next() < (v66.pocketBush or 0)
	local v159 = p63:next()
	local v160 = p63:next()
	local v161
	if v159 < v_u_11.threat.share then
		local v162 = v_u_11.threat.pace[1]
		v161 = v162 + (v_u_11.threat.pace[2] - v162) * v160
	else
		v161 = 0
	end
	v90.threat = v161
	local v163 = v_u_11.caution.span
	local v164 = v163[1]
	local v165 = v163[2]
	local v166 = v72 * 0.5 + 0.5 * p63:next()
	v90.caution = v164 + (v165 - v164) * v166
	v90.firstChest = p63:next() < v_u_11.first.share
	local v167 = v_u_12.scale[1]
	local v168 = v_u_12.scale[2]
	local v169 = p63:next()
	v90.form = v167 + (v168 - v167) * v169
	local v170 = p63:next()
	local v171 = p63:next()
	local v172 = p63:next()
	local v173, v174 = v_u_2.roll(v170, v171, v172, v_u_1.dodge)
	v90.dodge = v173
	v90.dodgeS = v174
	local v175 = v_u_1.gear
	local v176 = v175.decent * (v66.decentScale or 1)
	local v177 = v175.decentVary[1]
	local v178 = v175.decentVary[2]
	local v179 = p63:next()
	v90.decent = v176 * (v177 + (v178 - v177) * v179)
	local v180 = v_u_3.roll(p63, v66.name, v72)
	v90.hands = v180
	if v180.jumps == "none" then
		v90.jumpy = v90.jumpy * 0.1
		v90.hop = 0
	end
	return v90
end
function v_u_5.startDelay(p181, p182) -- name: startDelay
	-- upvalues: (copy) v_u_9
	if p181 < v_u_9.slowShare then
		return v_u_9.slowS[1] + (v_u_9.slowS[2] - v_u_9.slowS[1]) * p182
	else
		return p181 >= v_u_9.slowShare + v_u_9.lateShare and 0 or v_u_9.lateS[1] + (v_u_9.lateS[2] - v_u_9.lateS[1]) * p182
	end
end
function v_u_5.plain() -- name: plain
	-- upvalues: (copy) v_u_7, (copy) v_u_6, (copy) v_u_8
	local v183 = (v_u_7.ranged.leadFrom + v_u_7.ranged.leadTo) / 2
	return {
		["archetype"] = "plain",
		["shy"] = 0,
		["keepAway"] = 0,
		["hideChance"] = 0,
		["fleeBelow"] = v_u_7.fleeBelow,
		["keepRange"] = 1,
		["lootFirst"] = v_u_7.lootFirst,
		["seekChests"] = v_u_6.seekChests,
		["openS"] = 0,
		["watch"] = 0,
		["lootS"] = v_u_7.chestPauseS,
		["groundLoot"] = true,
		["bold"] = false,
		["aggression"] = 0.5,
		["sightMult"] = 1,
		["chaseStuds"] = 0,
		["starts"] = true,
		["thirdParty"] = false,
		["weapon"] = "best",
		["heal"] = "low",
		["eatBelow"] = v_u_7.eatBelow,
		["safeStuds"] = v_u_7.safeStuds,
		["cover"] = 0,
		["coverS"] = 0,
		["react"] = 1,
		["aim"] = 1,
		["hitShare"] = v_u_7.meleeHitShare,
		["lead"] = v183,
		["jumpy"] = 0,
		["strafe"] = 0,
		["sprint"] = 0,
		["lookAround"] = 0,
		["weave"] = 0,
		["pause"] = 0,
		["slide"] = 0,
		["alertness"] = 1,
		["coverBelow"] = 0,
		["shelter"] = 0,
		["evade"] = 0,
		["panic"] = 0,
		["late"] = 0,
		["hesitate"] = 0,
		["flick"] = 0,
		["fidget"] = 0,
		["hop"] = 0,
		["burst"] = 0,
		["fuss"] = 0,
		["curious"] = 0,
		["raid"] = false,
		["hunts"] = false,
		["reply"] = {
			["fight"] = 0,
			["eat"] = 0,
			["cover"] = 0,
			["flee"] = 0
		},
		["graceS"] = v_u_7.graceS,
		["huntArmed"] = false,
		["spareRunners"] = true,
		["noiseStuds"] = v_u_8.lookStuds,
		["searchScale"] = 1,
		["boostChase"] = 1,
		["truceScale"] = 1,
		["pressScale"] = 1,
		["breaks"] = nil,
		["ambush"] = 0,
		["traps"] = 0,
		["pocket"] = false,
		["wantsTools"] = false,
		["grudge"] = 0,
		["startDelay"] = 0,
		["lateHunt"] = 0,
		["charge"] = false,
		["pocketBush"] = false,
		["threat"] = 0,
		["caution"] = 0,
		["firstChest"] = false,
		["form"] = 0,
		["dodge"] = 0,
		["dodgeS"] = 0,
		["decent"] = 0,
		["hands"] = nil
	}
end
return v_u_5