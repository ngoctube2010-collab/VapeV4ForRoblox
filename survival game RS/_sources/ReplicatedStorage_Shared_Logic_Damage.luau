local v1 = require("../Config/Combat")
require("../Types/Combat")
require("../Types/Roles")
local v2 = require("../Config/Roles")
local v_u_3 = require("../Config/Weapons")
local v_u_4 = {}
local v_u_5 = v1.taken
local v_u_6 = {
	["Head"] = true
}
local v_u_7 = {
	["Left Leg"] = true,
	["Right Leg"] = true,
	["LeftUpperLeg"] = true,
	["LeftLowerLeg"] = true,
	["LeftFoot"] = true,
	["RightUpperLeg"] = true,
	["RightLowerLeg"] = true,
	["RightFoot"] = true
}
local v_u_8 = {
	["Torso"] = true,
	["HumanoidRootPart"] = true,
	["Left Arm"] = true,
	["Right Arm"] = true,
	["UpperTorso"] = true,
	["LowerTorso"] = true,
	["LeftUpperArm"] = true,
	["LeftLowerArm"] = true,
	["LeftHand"] = true,
	["RightUpperArm"] = true,
	["RightLowerArm"] = true,
	["RightHand"] = true
}
function v_u_4.zoneOf(p9) -- name: zoneOf
	-- upvalues: (copy) v_u_6, (copy) v_u_7, (copy) v_u_8
	return v_u_6[p9] and "head" or (v_u_7[p9] and "limb" or (v_u_8[p9] and "body" or nil))
end
function v_u_4.zoneMult(p10, p11) -- name: zoneMult
	-- upvalues: (copy) v_u_3
	return p11 == "head" and (v_u_3.headMult[p10] or 1) or (p11 ~= "limb" and 1 or v_u_3.limbMult)
end
function v_u_4.reduce(p12, p13) -- name: reduce
	-- upvalues: (copy) v_u_3
	if p12 ~= p12 then
		return 0
	end
	local v14 = p13 or v_u_3.armourCap
	return math.clamp(p12, 0, v14)
end
function v_u_4.mitigate(p15, p16, p17) -- name: mitigate
	-- upvalues: (copy) v_u_4
	local v18 = p15 ~= p15 and 0 or p15
	local v19 = math.max(0, v18)
	if p17 then
		return v19, 0
	end
	local v20 = v19 * (1 - v_u_4.reduce(p16))
	return v20, v19 - v20
end
function v_u_4.takenMult(p21) -- name: takenMult
	-- upvalues: (copy) v_u_5
	if p21 ~= nil and v_u_5.exempt[p21] == true then
		return 1
	end
	local v22 = v_u_5.mult
	return (v22 ~= v22 or (v22 <= 0 or v22 == (1 / 0))) and 1 or v22
end
function v_u_4.taken(p23, p24) -- name: taken
	-- upvalues: (copy) v_u_4
	return p23 * v_u_4.takenMult(p24)
end
function v_u_4.glance(p25, p26, p27) -- name: glance
	local v28
	if p25 > 0 then
		v28 = p27 < p26 / p25
	else
		v28 = false
	end
	return v28
end
function v_u_4.melee(p29, p30) -- name: melee
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v31
	if p29 then
		v31 = v_u_3.rows[p29]
	else
		v31 = nil
	end
	if v31 then
		v31 = v31.melee
	end
	local v32
	if v31 then
		v32 = v31.damage
	else
		v32 = v_u_3.hands.damage
	end
	return v32 * v_u_4.zoneMult("melee", p30)
end
function v_u_4.drawOf(p33, p34) -- name: drawOf
	if p34 <= 0 then
		return 1
	end
	local v35 = p33 / p34
	return math.clamp(v35, 0, 1)
end
function v_u_4.bowSpeed(p36, p37) -- name: bowSpeed
	-- upvalues: (copy) v_u_3
	local v38 = v_u_3.rows[p36]
	if v38 then
		v38 = v38.bow
	end
	if v38 == nil then
		return 0
	end
	local v39 = math.clamp(p37, 0, 1)
	return v38.speedMin + (v38.speedMax - v38.speedMin) * v39
end
function v_u_4.bow(p40, p41, p42, p43) -- name: bow
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v44 = v_u_3.rows[p40]
	if v44 then
		v44 = v44.bow
	end
	if v44 == nil then
		return 0
	end
	local v45 = math.clamp(p42, 0, 1)
	local v46 = v44.baseDamage + v44.drawDamage * v45
	local v47
	if p41 then
		v47 = v_u_3.ammo[p41]
	else
		v47 = nil
	end
	local v48
	if v47 then
		local v49 = v47.damageMult
		v48 = type(v49) ~= "number" and 1 or v47.damageMult
	else
		v48 = 1
	end
	return v46 * v48 * v_u_4.zoneMult("arrow", p43)
end
function v_u_4.thrown(p50, p51) -- name: thrown
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v52 = v_u_3.rows[p50]
	if v52 then
		v52 = v52.thrown
	end
	return v52 == nil and 0 or v52.damage * v_u_4.zoneMult("spear", p51)
end
function v_u_4.dart(p53, p54, p55) -- name: dart
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v56 = v_u_3.rows[p55 or "blowgun"]
	if v56 then
		v56 = v56.blowgun
	end
	if v56 == nil then
		return 0
	end
	local v57 = v56.damage
	local v58
	if p53 then
		v58 = v_u_3.ammo[p53]
	else
		v58 = nil
	end
	local v59
	if v58 then
		local v60 = v58.damageMult
		v59 = type(v60) ~= "number" and 1 or v58.damageMult
	else
		v59 = 1
	end
	return v57 * v59 * v_u_4.zoneMult("dart", p54)
end
function v_u_4.rank(p61) -- name: rank
	-- upvalues: (copy) v_u_3
	if p61 == nil or p61 == "" then
		return v_u_3.hands.damage / v_u_3.hands.interval
	end
	local v62 = v_u_3.rows[p61]
	if v62 == nil then
		return 0
	end
	if v62.melee then
		return v62.melee.damage / v62.melee.interval
	end
	if not v62.bow then
		return not v62.blowgun and 0 or v62.blowgun.damage / v62.blowgun.interval
	end
	local v63 = v62.bow
	return (v63.baseDamage + v63.drawDamage) / (v63.drawS + v63.nockS)
end
local v_u_64 = v1.bonus
local v_u_65 = v_u_64.outright
local v_u_66 = {}
for _, v67 in v2.sharpClasses do
	v_u_66[v67] = true
end
function v_u_4.behindAngle(p68, p69, p70, p71) -- name: behindAngle
	local v72 = p68 * p68 + p69 * p69
	local v73 = math.sqrt(v72)
	local v74 = p70 * p70 + p71 * p71
	local v75 = math.sqrt(v74)
	if v73 <= 1e-6 or v75 <= 1e-6 then
		return 0
	end
	local v76 = (p68 * p70 + p69 * p71) / (v73 * v75)
	local v77 = math.clamp(v76, -1, 1)
	local v78 = math.acos(v77)
	return math.deg(v78)
end
function v_u_4.backstab(p79, p80, p81) -- name: backstab
	-- upvalues: (copy) v_u_64
	if p79 == "dagger" then
		local v82
		if p80 == nil or (p80 ~= p80 or p80 <= (-1 / 0)) then
			v82 = false
		else
			v82 = p80 < (1 / 0)
		end
		if v82 then
			if p80 < 180 - v_u_64.backstab.behindDeg then
				return 1
			end
			local v83
			if p81 then
				v83 = p81.backstab
			else
				v83 = nil
			end
			if v83 ~= nil then
				local v84
				if v83 == nil or (v83 ~= v83 or v83 <= (-1 / 0)) then
					v84 = false
				else
					v84 = v83 < (1 / 0)
				end
				if v84 and v83 > 0 then
					return v83
				end
			end
			return v_u_64.backstab.mult
		end
	end
	return 1
end
function v_u_4.tip(p85, p86, p87) -- name: tip
	-- upvalues: (copy) v_u_64
	if p85 == "melee" and p86 == "spear" then
		local v88
		if p87 == nil or (p87 ~= p87 or p87 <= (-1 / 0)) then
			v88 = false
		else
			v88 = p87 < (1 / 0)
		end
		if v88 then
			return v_u_64.tip.share > p87 and 1 or v_u_64.tip.mult
		end
	end
	return 1
end
function v_u_4.plunging(p89, p90, p91) -- name: plunging
	-- upvalues: (copy) v_u_64
	local v92 = v_u_64.plunge
	local v93
	if p89 == nil or (p89 ~= p89 or p89 <= (-1 / 0)) then
		v93 = false
	else
		v93 = p89 < (1 / 0)
	end
	if v93 then
		if p90 == nil or (p90 ~= p90 or p90 <= (-1 / 0)) then
			v93 = false
		else
			v93 = p90 < (1 / 0)
		end
		if v93 then
			if p91 == nil or (p91 ~= p91 or p91 <= (-1 / 0)) then
				v93 = false
			else
				v93 = p91 < (1 / 0)
			end
			if v93 then
				if v92.minDrop <= p89 and p90 <= -v92.minFall then
					v93 = v92.below <= p91
				else
					v93 = false
				end
			end
		end
	end
	return v93
end
function v_u_4.plunge(p94) -- name: plunge
	-- upvalues: (copy) v_u_64
	local v95 = v_u_64.plunge
	local v96
	if p94 == nil or (p94 ~= p94 or p94 <= (-1 / 0)) then
		v96 = false
	else
		v96 = p94 < (1 / 0)
	end
	if not v96 or p94 < v95.minDrop then
		return 1
	end
	local v97 = (p94 - v95.minDrop) / (v95.fullDrop - v95.minDrop)
	local v98 = math.clamp(v97, 0, 1)
	return v95.minMult + (v95.maxMult - v95.minMult) * v98
end
function v_u_4.range(p99, p100, p101) -- name: range
	local v102
	if p99 then
		v102 = p99.bowRange
	else
		v102 = nil
	end
	if v102 ~= nil and p100 == "arrow" then
		local v103
		if p101 == nil or (p101 ~= p101 or p101 <= (-1 / 0)) then
			v103 = false
		else
			v103 = p101 < (1 / 0)
		end
		if v103 then
			local v104 = v102.to - v102.from
			local v105
			if v104 > 0 then
				local v106 = (p101 - v102.from) / v104
				v105 = math.clamp(v106, 0, 1)
			else
				v105 = 1
			end
			local v107 = v102.mult
			local v108
			if v107 == nil or (v107 ~= v107 or v107 <= (-1 / 0)) then
				v108 = false
			else
				v108 = v107 < (1 / 0)
			end
			return (((not v108 or v107 < 0) and 1 or v107) - 1) * v105 + 1
		end
	end
	return 1
end
function v_u_4.sharp(p109, p110, p111, p112) -- name: sharp
	-- upvalues: (copy) v_u_66
	local v113
	if p109 then
		v113 = p109.sharp
	else
		v113 = nil
	end
	if v113 ~= nil and (p111 == "melee" and (p112 ~= nil and v_u_66[p112])) then
		local v114
		if p110 == nil or (p110 ~= p110 or p110 <= (-1 / 0)) then
			v114 = false
		else
			v114 = p110 < (1 / 0)
		end
		if v114 then
			local v115 = v113.max
			local v116 = math.max(0, v115)
			local v117 = math.clamp(p110, 0, v116)
			local v118 = v113.perKill
			return math.max(0, v118) * v117 + 1
		end
	end
	return 1
end
function v_u_4.roleMult(p119, p120, p121, p122) -- name: roleMult
	-- upvalues: (copy) v_u_4
	if p119 == nil then
		return 1
	end
	local v123 = v_u_4.sharp(p119, p122, p120, p121)
	if p120 ~= "arrow" then
		if p120 == "melee" and p121 == "dagger" then
			local v124 = p119.daggerMult
			local v125
			if v124 == nil or (v124 ~= v124 or v124 <= (-1 / 0)) then
				v125 = false
			else
				v125 = v124 < (1 / 0)
			end
			v123 = v123 * ((not v125 or v124 < 0) and 1 or v124)
		end
		return v123
	end
	local v126 = p119.bowMult
	local v127
	if v126 == nil or (v126 ~= v126 or v126 <= (-1 / 0)) then
		v127 = false
	else
		v127 = v126 < (1 / 0)
	end
	return v123 * ((not v127 or v126 < 0) and 1 or v126)
end
function v_u_4.classMult(_, _) -- name: classMult
	return 1
end
function v_u_4.perksApply(p128, p129) -- name: perksApply
	local v130
	if p128 == nil or (p128 >= 0 or p129 == nil) then
		v130 = false
	else
		v130 = p129 > 0
	end
	return not v130
end
function v_u_4.tankMult(p131, p132, p133, p134) -- name: tankMult
	-- upvalues: (copy) v_u_5, (copy) v_u_4
	local v135
	if p131 then
		v135 = p131.taken
	else
		v135 = nil
	end
	if v135 ~= nil then
		local v136
		if v135 == nil or (v135 ~= v135 or v135 <= (-1 / 0)) then
			v136 = false
		else
			v136 = v135 < (1 / 0)
		end
		if v136 and (v135 > 0 and v135 < 1) then
			return p132 ~= nil and v_u_5.exempt[p132] == true and 1 or (not v_u_4.perksApply(p134, p133) and 1 or v135)
		end
	end
	return 1
end
function v_u_4.bleedOf(p137, p138, p139) -- name: bleedOf
	local v140
	if p137 then
		v140 = p137.bleed
	else
		v140 = nil
	end
	if v140 == nil or (p138 ~= "melee" or p139 ~= "dagger") then
		return nil
	end
	local v141 = v140.perS
	local v142
	if v141 == nil or (v141 ~= v141 or v141 <= (-1 / 0)) then
		v142 = false
	else
		v142 = v141 < (1 / 0)
	end
	if v142 then
		local v143 = v140.seconds
		local v144
		if v143 == nil or (v143 ~= v143 or v143 <= (-1 / 0)) then
			v144 = false
		else
			v144 = v143 < (1 / 0)
		end
		if v144 and (v140.perS > 0 and v140.seconds > 0) then
			return v140
		end
	end
	return nil
end
function v_u_4.bonus(p145) -- name: bonus
	-- upvalues: (copy) v_u_4, (copy) v_u_64
	local v146 = p145.perks
	local v147 = (p145.kind ~= "melee" or not v_u_4.plunging(p145.drop, p145.vy, p145.below)) and 1 or v_u_4.plunge(p145.drop)
	local v148 = p145.kind ~= "melee" and 1 or v_u_4.backstab(p145.class, p145.behindDeg, v146)
	local v149 = p145.kind ~= "melee" and 1 or v_u_4.backstab(p145.class, p145.behindDeg)
	local v150 = v_u_4.tip(p145.kind, p145.class, p145.reachShare)
	local v151 = v_u_4.range(v146, p145.kind, p145.distance)
	local v152 = v_u_4.roleMult(v146, p145.kind, p145.class, p145.sharp)
	local v153 = v_u_64.cap
	local v154 = v147 * v148 * v150 * v151 * v152
	local v155 = math.min(v153, v154)
	local v156 = v_u_64.cap
	local v157 = v147 * v149 * v150
	local v158 = math.min(v156, v157)
	return v155, v147 > 1 and "plunge" or (v148 > 1 and "backstab" or (v150 > 1 and "tip" or (v_u_64.range.tagFrom <= v151 and "range" or nil))), v158
end
function v_u_4.guard(p159, p160, p161) -- name: guard
	-- upvalues: (copy) v_u_65, (copy) v_u_4
	local v162 = p159 * p160
	local v163 = p159 * p161
	if v163 >= v_u_65 / v_u_4.takenMult(nil) or v163 >= v162 then
		return v162
	end
	local v164 = v_u_65 - 1
	local v165 = math.max(v163, v164)
	return math.min(v162, v165)
end
function v_u_4.hit(p166, p167) -- name: hit
	-- upvalues: (copy) v_u_4
	local v168, v169, v170 = v_u_4.bonus(p167)
	return v_u_4.guard(p166, v168, v170), v169
end
local v_u_171 = {
	["fire"] = true,
	["venom"] = true,
	["pit"] = true,
	["bleed"] = true
}
function v_u_4.overTime(p172) -- name: overTime
	-- upvalues: (copy) v_u_171
	return v_u_171[p172] == true
end
function v_u_4.applyStatus(p173, _, p174, p175, p176, p177, p178) -- name: applyStatus
	local v179 = p176 + math.max(0, p175)
	if p173 == nil or p173.untilT <= p176 then
		return {
			["perS"] = p174,
			["untilT"] = v179,
			["by"] = p177,
			["item"] = p178
		}
	end
	local v180 = {}
	local v181 = p173.perS
	v180.perS = math.max(v181, p174)
	local v182 = p173.untilT
	v180.untilT = math.max(v182, v179)
	local v183
	if p177 == nil then
		v183 = p173.by
	else
		v183 = p177
	end
	v180.by = v183
	if p177 == nil then
		p178 = p173.item
	end
	v180.item = p178
	return v180
end
function v_u_4.accrued(p184, p185, p186) -- name: accrued
	local v187 = p184.untilT
	local v188 = math.min(p186, v187)
	return v188 <= p185 and 0 or p184.perS * (v188 - p185)
end
function v_u_4.fallStuds(p189, p190) -- name: fallStuds
	return (p189 <= 0 or p190 <= 0) and 0 or p189 * p189 / (p190 * 2)
end
function v_u_4.dropSpeed(p191, p192) -- name: dropSpeed
	if p191 <= 0 or p192 <= 0 then
		return 0
	end
	local v193 = p192 * 2 * p191
	return math.sqrt(v193)
end
function v_u_4.fall(p194, p195) -- name: fall
	-- upvalues: (copy) v_u_4, (copy) v_u_3
	local v196 = v_u_4.fallStuds(p194, p195) - v_u_3.fall.safeStuds
	return v196 <= 0 and 0 or v196 * v_u_3.fall.perStud
end
function v_u_4.impactSpeed(p197, p198, p199, p200) -- name: impactSpeed
	-- upvalues: (copy) v_u_4
	local v201 = v_u_4.dropSpeed(p198, p199)
	if p197 < 1 then
		return v201
	else
		local v202 = v201 * p200.margin + p200.marginAdd
		local v203 = math.min(p197, v202)
		if v201 * p200.corroborate <= p197 then
			return math.max(v203, v201)
		else
			return v203
		end
	end
end
function v_u_4.fallTrusted(p204, p205, p206) -- name: fallTrusted
	return p205 * p206.trust - p206.trustSlack <= p204
end
function v_u_4.newFall() -- name: newFall
	return {
		["airborne"] = false,
		["top"] = (-1 / 0),
		["descent"] = 0,
		["at"] = 0,
		["samples"] = nil,
		["samples"] = {}
	}
end
function v_u_4.fallStep(p207, p208, p209, p210, p211, p212, p213) -- name: fallStep
	-- upvalues: (copy) v_u_4
	local v214 = p213.window + p213.detectLag
	if p211 then
		if p207.airborne then
			p207.airborne = false
			local v215 = p207.descent
			local v216 = -p210
			local v217 = math.max(0, v216)
			local v218 = p208 - p207.at
			p207.descent = v215 + v217 * math.max(0, v218)
			local v219 = -p210
			local v220 = math.max(0, v219)
			for _, v221 in p207.samples do
				if p208 - v221.t > v214 then
					continue
				end
				local v222 = -v221.vy
				v220 = math.max(v220, v222)
			end
			local v223 = p207.samples
			table.clear(v223)
			local v224 = p207.top - p209
			if v_u_4.fallTrusted(p207.descent, v224, p213) then
				return v_u_4.impactSpeed(v220, v224, p212, p213)
			else
				return v_u_4.dropSpeed(v224, p212)
			end
		else
			return nil
		end
	else
		if not p207.airborne then
			p207.airborne = true
			p207.top = p209
			p207.descent = 0
			p207.at = p208
			local v225 = p207.samples
			table.clear(v225)
		end
		local v226 = p207.descent
		local v227 = -p210
		local v228 = math.max(0, v227)
		local v229 = p208 - p207.at
		p207.descent = v226 + v228 * math.max(0, v229)
		p207.at = p208
		local v230 = p207.top
		p207.top = math.max(v230, p209)
		local v231 = p207.samples
		table.insert(v231, {
			["t"] = p208,
			["vy"] = p210
		})
		while #p207.samples > 1 and v214 < p208 - p207.samples[1].t do
			table.remove(p207.samples, 1)
		end
		return nil
	end
end
function v_u_4.fallReset(p232) -- name: fallReset
	p232.airborne = false
	p232.top = (-1 / 0)
	p232.descent = 0
	local v233 = p232.samples
	table.clear(v233)
end
return table.freeze(v_u_4)