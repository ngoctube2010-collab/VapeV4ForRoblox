local v_u_1 = require("../Config/Cards")
local v_u_2 = require("./Cards")
require("../Types/Cards")
local v_u_3 = require("./DeckText")
local v4 = require("../Config/Roles")
local v_u_5 = require("./RolesText")
local v_u_6 = require("../Config/RolesUi")
local v_u_7 = {}
local v_u_8 = v_u_1.ui.chest
local v_u_9 = v_u_8.odds.words
local v_u_10 = v_u_2.MAX_LEVEL
local v_u_11 = v4.ids
local v_u_12 = v_u_1.rarity
local v_u_13 = {
	"COMMON",
	"RARE",
	"EPIC",
	"LEGENDARY"
}
local v_u_14 = v4.startLevel
local function v_u_19(p15) -- name: number
	local v16 = math.floor(p15)
	local v17 = tostring(v16)
	repeat
		local v18
		v17, v18 = string.gsub(v17, "^(%d+)(%d%d%d)", "%1,%2")
	until v18 == 0
	return v17
end
local function v_u_27(p20, p21, p22, p23) -- name: newShare
	-- upvalues: (copy) v_u_2
	local v24 = 0
	for v25, v26 in v_u_2.pickOdds(p20, p21, p23) do
		if v_u_2.theirs(p21, p22, v25) then
			continue
		end
		v24 = v24 + v26
	end
	return v24
end
local function v_u_32(p28, p29) -- name: ownedLegends
	-- upvalues: (copy) v_u_2
	local v30 = {}
	for _, v31 in v_u_2.poolOf("LEGENDARY") do
		if not v_u_2.theirs(p28, p29, v31) then
			continue
		end
		table.insert(v30, v31)
	end
	return v30
end
local function v_u_35() -- name: acc
	-- upvalues: (copy) v_u_13
	local v33 = {
		["none"] = {},
		["mean"] = {},
		["sure"] = {}
	}
	for _, v34 in v_u_13 do
		v33.none[v34] = 1
		v33.mean[v34] = 0
	end
	return v33
end
local function v_u_48(p36, p37, p38) -- name: finish
	-- upvalues: (copy) v_u_13, (copy) v_u_2, (copy) v_u_10
	local v39 = {}
	for _, v40 in v_u_13 do
		local v41
		if p38 and p38[v40] then
			v41 = p38[v40]
		else
			v41 = v_u_2.poolOf(v40)
		end
		local v42 = false
		for _, v43 in v41 do
			local v44 = p37[v43]
			if v44 ~= nil and v44 >= v_u_10 then
				continue
			end
			v42 = true
		end
		local v45 = 1 - p36.none[v40]
		local v46 = math.clamp(v45, 0, 1)
		local v47 = {
			["chance"] = v46,
			["mean"] = v46 <= 0 and 0 or p36.mean[v40] / v46,
			["classes"] = v41
		}
		if v42 or #v41 <= 0 then
			if p36.sure[v40] then
				v47.sure = true
			end
		else
			v47.max = true
			v47.chance = 0
			v47.mean = 0
		end
		v39[v40] = v47
	end
	return v39
end
local function v_u_53(p49) -- name: mixed
	-- upvalues: (copy) v_u_11, (copy) v_u_12
	local v50 = false
	local v51 = false
	for _, v52 in v_u_11 do
		if v_u_12[v52] == "LIMITED" or v_u_12[v52] == "LEGENDARY" then
			continue
		end
		if p49[v52] == nil then
			v51 = true
		else
			v50 = true
		end
	end
	return v50 and v51
end
local function v_u_113(p54, p55) -- name: match
	-- upvalues: (copy) v_u_2, (copy) v_u_35, (copy) v_u_12, (copy) v_u_27, (copy) v_u_1, (copy) v_u_11, (copy) v_u_48, (copy) v_u_32, (copy) v_u_53
	local v56 = v_u_2.chestOdds(p54)
	local v57 = p55.levels
	local v58 = v_u_35()
	local v59, v60 = v_u_2.share(p54, {
		["levels"] = v57,
		["played"] = p55.played
	})
	local v61
	if v59 and v60 > 0 then
		v61 = v_u_12[v59]
	else
		v61 = nil
	end
	if v61 then
		v58.none[v61] = 0
		local v62 = v58.mean
		v62[v61] = v62[v61] + v60
		v58.sure[v61] = true
	end
	local v63 = p55.pityHave or (p55.have or {})
	local v64 = v_u_2.poolOf("EPIC")
	local v65 = 0
	for _, v66 in v_u_2.pickOdds(v64, v57) do
		v65 = v65 + v66
	end
	local v67
	if v65 > 0 and v56.epic.count > 0 then
		local v68 = v56.epic.chance
		v67 = math.clamp(v68, 0, 1)
	else
		v67 = 0
	end
	local v69, v70 = v_u_2.owns("LEGENDARY", v57, v63)
	local v71 = v_u_2.newFind(p54)
	local v72
	if #v69 > 0 and v56.legendary.count > 0 then
		local v73 = v56.legendary.chance
		v72 = math.clamp(v73, 0, 1)
	else
		v72 = 0
	end
	local v74
	if #v70 > 0 and v71.count > 0 then
		local v75 = v71.chance
		v74 = math.clamp(v75, 0, 1)
	else
		v74 = 0
	end
	local v76 = v58.none
	v76.EPIC = v76.EPIC * (1 - v67)
	local v77 = v58.mean
	v77.EPIC = v77.EPIC + v67 * v56.epic.count
	local v78 = v58.none
	v78.LEGENDARY = v78.LEGENDARY * (1 - v72)
	local v79 = v58.mean
	v79.LEGENDARY = v79.LEGENDARY + v72 * v56.legendary.count
	local v80 = v_u_27(v64, v57, v63)
	local v81 = v_u_2.poolOf("COMMON")
	for _, v82 in v_u_2.poolOf("RARE") do
		table.insert(v81, v82)
	end
	local v83 = {}
	local v84 = 0
	local v85 = 0
	for _, v86 in v81 do
		local v87 = v_u_2.weightOf(v57, v86, v_u_1.split.weights[v_u_12[v86]] or 0)
		v83[v86] = v87
		v84 = v84 + v87
		if not v_u_2.theirs(v57, v63, v86) then
			continue
		end
		v85 = v85 + v87
	end
	local v88 = {}
	local v89 = {
		["COMMON"] = {
			["none"] = 0,
			["mean"] = 0
		},
		["RARE"] = {
			["none"] = 0,
			["mean"] = 0
		}
	}
	local v90 = 0
	for _, v91 in {
		{
			["p"] = v67,
			["n"] = v56.epic.count,
			["keep"] = 1 - v80
		},
		{
			["p"] = nil,
			["n"] = 0,
			["keep"] = 1,
			["p"] = 1 - v67
		}
	} do
		for _, v92 in {
			{
				["p"] = nil,
				["n"] = nil,
				["keep"] = 1,
				["p"] = v72,
				["n"] = v56.legendary.count
			},
			{
				["p"] = nil,
				["n"] = 0,
				["keep"] = 1,
				["p"] = 1 - v72
			}
		} do
			for _, v93 in {
				{
					["p"] = nil,
					["n"] = nil,
					["keep"] = 0,
					["p"] = v74,
					["n"] = v71.count
				},
				{
					["p"] = nil,
					["n"] = 0,
					["keep"] = 1,
					["p"] = 1 - v74
				}
			} do
				local v94 = {
					["p"] = v91.p * v92.p * v93.p,
					["n"] = v91.n + v92.n + v93.n,
					["keep"] = v91.keep * v92.keep * v93.keep
				}
				table.insert(v88, v94)
			end
		end
	end
	for _, v95 in v88 do
		local v96 = v95.p
		if v96 <= 0 then
			continue
		end
		local v97 = v56.cards - v60 - v95.n
		local v98 = math.max(0, v97)
		for v99, v100 in v89 do
			local v101 = 0
			if v84 > 0 then
				for _, v102 in v81 do
					if v_u_12[v102] ~= v99 then
						continue
					end
					v101 = v101 + v83[v102] / v84
				end
			end
			v100.none = v100.none + v96 * (1 - v101) ^ v98
			v100.mean = v100.mean + v96 * v101 * v98
		end
		local v103 = (v84 <= 0 or v98 <= 0) and 1 or (v85 / v84) ^ v98
		v90 = v90 + v96 * v95.keep * v103
	end
	for v104, v105 in v89 do
		if not v58.sure[v104] then
			local v106 = v58.none
			v106[v104] = v106[v104] * v105.none
		end
		local v107 = v58.mean
		v107[v104] = v107[v104] + v105.mean
	end
	local v108 = false
	for _, v109 in v_u_11 do
		if v_u_12[v109] == "LIMITED" or v_u_2.theirs(v57, v63, v109) then
			continue
		end
		v108 = true
	end
	local v110 = {
		["rarities"] = v_u_48(v58, v57, {
			["LEGENDARY"] = v_u_32(v57, v63)
		})
	}
	local v111
	if v108 then
		v111 = 1 - v90
	else
		v111 = nil
	end
	v110.fresh = v111
	local v112
	if v_u_53(v57) then
		v112 = v_u_2.OWNED
	else
		v112 = nil
	end
	v110.owned = v112
	v110.total = v56.cards
	v110.newLegendary = #v70 > 0 and {
		["chance"] = v74,
		["mean"] = v74 <= 0 and 0 or v71.count,
		["classes"] = v70
	} or nil
	return v110
end
local function v_u_143(p114) -- name: first
	-- upvalues: (copy) v_u_1, (copy) v_u_35, (copy) v_u_2, (copy) v_u_14, (copy) v_u_12, (copy) v_u_13, (copy) v_u_48, (copy) v_u_53
	local v115 = v_u_1.firstChest
	local v116 = v115.role
	local v117 = p114.levels
	local v118 = v_u_35()
	local v119 = v_u_2.toLevel(v116, v_u_14)
	local v120 = v_u_12[v116]
	v118.none[v120] = 0
	local v121 = v118.mean
	v121[v120] = v121[v120] + v119
	local v122, v123 = v_u_2.firstPool(v117, p114.common)
	local v124 = {}
	local v125 = 0
	local v126 = 0
	for _, v127 in v122 do
		local v128 = v123(v127)
		v124[v127] = v128
		v125 = v125 + v128
		if v117[v127] == nil then
			continue
		end
		v126 = v126 + v128
	end
	local v129 = v115.extra
	local v130
	if type(v129) == "number" and (v129 == v129 and v129 ~= (1 / 0)) then
		v130 = v129 ~= (-1 / 0)
	else
		v130 = false
	end
	local v131
	if v130 then
		local v132 = v115.extra
		local v133 = math.floor(v132)
		v131 = math.max(0, v133)
	else
		v131 = 0
	end
	for _, v134 in v_u_13 do
		local v135 = 0
		for v136, v137 in v124 do
			if v_u_12[v136] ~= v134 or v125 <= 0 then
				continue
			end
			v135 = v135 + v137 / v125
		end
		if v134 ~= v120 then
			local v138 = v118.none
			v138[v134] = v138[v134] * (1 - v135) ^ v131
		end
		local v139 = v118.mean
		v139[v134] = v139[v134] + v135 * v131
	end
	local v140 = (v117[v116] == nil and 0 or 1) * (v125 <= 0 and 1 or (v126 / v125) ^ v131)
	local v141 = {
		["rarities"] = v_u_48(v118, {}),
		["fresh"] = 1 - v140
	}
	local v142
	if v_u_53(v117) then
		v142 = v_u_2.OWNED
	else
		v142 = nil
	end
	v141.owned = v142
	v141.total = v119 + v131
	return v141
end
local function v_u_156(p144) -- name: limitedOdds
	-- upvalues: (copy) v_u_2, (copy) v_u_10
	for _, v145 in v_u_2.LIMITED do
		local v146 = v_u_2.limitedRow(v145)
		if not v146 or p144.now ~= nil and not v_u_2.limitedOpen(v145, p144.now) then
			continue
		end
		local v147 = p144.levels[v145]
		if v147 == nil or v_u_10 > v147 then
			local v148 = p144.limited
			if v148 and (v148.role == v145 and v147 == nil) then
				local v149 = v148.n
				local v150 = math.floor(v149)
				local v151 = v146.guarantee - 1
				local v152 = math.max(0, v151)
				local v153 = math.clamp(v150, 0, v152)
				return {
					["role"] = nil,
					["chance"] = nil,
					["count"] = nil,
					["first"] = true,
					["n"] = nil,
					["of"] = nil,
					["endsAt"] = nil,
					["role"] = v145,
					["chance"] = v_u_2.limitedChance(v153, 1, v146),
					["count"] = v_u_2.limitedCount(v145),
					["n"] = v153,
					["of"] = v146.guarantee,
					["endsAt"] = v146.endsAt
				}
			else
				local v154 = {
					["role"] = nil,
					["chance"] = nil,
					["count"] = 1,
					["first"] = false,
					["n"] = 0,
					["of"] = nil,
					["endsAt"] = nil,
					["role"] = v145
				}
				local v155 = v146.again
				v154.chance = math.clamp(v155, 0, 1)
				v154.of = v146.guarantee
				v154.endsAt = v146.endsAt
				return v154
			end
		else
			return nil
		end
	end
	return nil
end
local function v_u_165(p157, p158, p159) -- name: stackPick
	-- upvalues: (copy) v_u_2
	if p157.pool ~= "owned" and p157.pool ~= "new" then
		local v160 = v_u_2.poolOf(p157.rarity)
		return v160, v_u_2.pickOdds(v160, p158)
	end
	local v162, v162 = v_u_2.owns(p157.rarity, p158, p159)
	local _ = p157.pool == "owned"
	local v163 = {}
	for _, v164 in v162 do
		v163[v164] = 1 / #v162
	end
	return v162, v163
end
local function v_u_171(p166) -- name: stackCounts
	local v167 = p166.most
	local v168 = {}
	if v167 ~= nil and v167 > p166.count then
		for v169 = p166.count, v167 do
			table.insert(v168, v169)
		end
		return v168
	end
	local v170 = p166.count
	table.insert(v168, v170)
	return v168
end
local function v_u_247(p172) -- name: crate
	-- upvalues: (copy) v_u_2, (copy) v_u_35, (copy) v_u_165, (copy) v_u_171, (copy) v_u_14, (copy) v_u_156, (copy) v_u_11, (copy) v_u_12, (copy) v_u_32, (copy) v_u_48, (copy) v_u_53
	local v173 = v_u_2.crateOdds()
	local v174 = p172.levels
	local v175 = p172.pityHave or (p172.have or {})
	local v176 = v_u_35()
	local v177 = 1
	local v178 = {}
	for _, v179 in v173.stacks do
		if v179.rarity == "LEGENDARY" then
			table.insert(v178, v179)
		else
			local v180, v181 = v_u_165(v179, v174, v175)
			local v182 = 0
			for _, v183 in v181 do
				v182 = v182 + v183
			end
			local v184
			if v182 > 0 and v179.count > 0 then
				local v185 = v179.chance
				v184 = math.clamp(v185, 0, 1)
			else
				v184 = 0
			end
			if v176.none[v179.rarity] ~= nil then
				local v186 = v176.none
				local v187 = v179.rarity
				v186[v187] = v186[v187] * (1 - v184)
				local v188 = v176.mean
				local v189 = v179.rarity
				v188[v189] = v188[v189] + v184 * v_u_2.stackMean(v179)
			end
			local v190 = 0
			for _, v191 in v180 do
				if v_u_2.theirs(v174, v175, v191) then
					continue
				end
				v190 = v190 + (v181[v191] or 0)
			end
			v177 = v177 * (1 - v184 * v190)
		end
	end
	local v192 = v_u_2.poolOf("LEGENDARY")
	local v193 = {
		{
			["p"] = 1,
			["counts"] = nil,
			["counts"] = {}
		}
	}
	for _, v194 in v178 do
		local v195, v196 = v_u_165(v194, v174, v175)
		local v197 = 0
		for _, v198 in v196 do
			v197 = v197 + v198
		end
		local v199
		if v197 > 0 and v194.count > 0 then
			local v200 = v194.chance
			v199 = math.clamp(v200, 0, 1)
		else
			v199 = 0
		end
		local v201 = v_u_171(v194)
		v193 = {}
		for _, v202 in v193 do
			if v199 < 1 then
				local v203 = {
					["p"] = v202.p * (1 - v199),
					["counts"] = v202.counts
				}
				table.insert(v193, v203)
			end
			for _, v204 in v195 do
				local v205 = v196[v204] or 0
				if v199 <= 0 or v205 <= 0 then
					continue
				end
				for _, v206 in v201 do
					local v207 = table.clone(v202.counts)
					v207[v204] = (v207[v204] or 0) + v206
					local v208 = {
						["p"] = v202.p * v199 * v205 / #v201,
						["counts"] = v207
					}
					table.insert(v193, v208)
				end
			end
		end
	end
	local v209 = p172.crates
	local v210
	if type(v209) == "number" and (v209 == v209 and v209 ~= (1 / 0)) then
		v210 = v209 ~= (-1 / 0)
	else
		v210 = false
	end
	local v211
	if v210 then
		local v212 = p172.crates
		local v213 = math.floor(v212)
		v211 = math.max(0, v213)
	else
		v211 = 0
	end
	local v214 = v211 + 1
	local v215 = v173.pity or 0
	local v216 = math.floor(v215)
	local v217 = 0
	local v218 = 0
	local v219 = 0
	local v220 = (1 / 0)
	local v221 = 0
	local v222 = 0
	local v223 = 0
	for _, v224 in v193 do
		local v225 = v224.counts
		if v216 > 0 and (v216 <= v214 and #v192 > 0) then
			local v226 = false
			for _, v227 in v192 do
				if v_u_2.toLevel(v227, v174[v227] or 0) + (v175[v227] or 0) + (v225[v227] or 0) < v_u_2.toLevel(v227, v_u_14) then
					continue
				end
				v226 = true
			end
			if not v226 then
				local v228 = v192[1]
				for _, v229 in v192 do
					if v_u_2.toLevel(v229, v174[v229] or 0) + (v175[v229] or 0) + (v225[v229] or 0) <= v_u_2.toLevel(v228, v174[v228] or 0) + (v175[v228] or 0) + (v225[v228] or 0) then
						continue
					end
					v228 = v229
				end
				local v230 = v_u_2.toLevel(v228, v_u_14) - (v_u_2.toLevel(v228, v174[v228] or 0) + (v175[v228] or 0) + (v225[v228] or 0))
				if v230 > 0 then
					v225 = table.clone(v225)
					v225[v228] = (v225[v228] or 0) + v230
				end
			end
		end
		local v231 = 0
		local v232 = 0
		for v233, v234 in v225 do
			if v234 <= 0 then
				continue
			end
			if v_u_2.theirs(v174, v175, v233) then
				v231 = v231 + v234
			else
				v232 = v232 + v234
			end
		end
		if v231 + v232 > 0 then
			v217 = v217 + v224.p
		end
		if v231 > 0 then
			v218 = v218 + v224.p
			v219 = v219 + v224.p * v231
			v220 = math.min(v220, v231)
			v221 = math.max(v221, v231)
		end
		if v232 <= 0 then
			break
		end
		v222 = v222 + v224.p
		v223 = v223 + v224.p * v232
	end
	v176.none.LEGENDARY = 1 - v218
	v176.mean.LEGENDARY = v219
	local v235 = v177 * (1 - v222)
	local v236 = v_u_156(p172)
	if v236 and v236.first then
		v235 = v235 * (1 - v236.chance)
	end
	local v237
	if v236 == nil then
		v237 = false
	else
		v237 = v236.first
	end
	for _, v238 in v_u_11 do
		if v_u_12[v238] == "LIMITED" or v_u_2.theirs(v174, v175, v238) then
			continue
		end
		v237 = true
	end
	local v239 = nil
	local v240 = v_u_32(v174, v175)
	if v216 > 0 and (v217 < 0.999999999 and #v240 == 0) then
		if v214 - 1 >= v216 then
			v216 = v239
		end
	else
		v216 = v239
	end
	local v241 = v_u_48(v176, v174, {
		["LEGENDARY"] = v240
	})
	if v218 > 0 and v220 < v221 then
		v241.LEGENDARY.range = { v220, v221 }
	end
	local _, v242 = v_u_2.owns("LEGENDARY", v174, v175)
	local v243 = #v242 > 0 and {
		["chance"] = math.clamp(v222, 0, 1),
		["mean"] = v222 <= 0 and 0 or v223 / v222,
		["sure"] = v222 >= 0.999999999 and true or nil,
		["classes"] = v242
	} or nil
	local v244 = {
		["rarities"] = v241
	}
	local v245
	if v237 then
		v245 = 1 - v235
	else
		v245 = nil
	end
	v244.fresh = v245
	local v246
	if v_u_53(v174) then
		v246 = v173.owned
	else
		v246 = nil
	end
	v244.owned = v246
	v244.pity = v216
	v244.total = v173.cards
	v244.limited = v236
	v244.newLegendary = v243
	return v244
end
function v_u_7.kindOf(p248, p249, p250) -- name: kindOf
	return p249 == "crate" and "crate" or (p250 and "first" or p248)
end
function v_u_7.odds(p251, p252) -- name: odds
	-- upvalues: (copy) v_u_247, (copy) v_u_143, (copy) v_u_1, (copy) v_u_113
	if p251 == "crate" then
		return v_u_247(p252)
	elseif p251 == "first" then
		return v_u_143(p252)
	else
		return v_u_113(not v_u_1.chests[p251] and "worn" or p251, p252)
	end
end
function v_u_7.chanceText(p253, p254, p255) -- name: chanceText
	-- upvalues: (copy) v_u_9, (copy) v_u_8, (copy) v_u_19
	if p255 then
		return v_u_9.max
	end
	if p254 then
		return v_u_9.sure
	end
	local v256
	if type(p253) == "number" and (p253 == p253 and p253 ~= (1 / 0)) then
		v256 = p253 ~= (-1 / 0)
	else
		v256 = false
	end
	if not v256 or p253 <= 0 then
		local v257 = v_u_9.pct
		local v_u_258 = {
			["P"] = "0"
		}
		return string.gsub(v257, "{(%w+)}", function(p259)
			-- upvalues: (copy) v_u_258
			return v_u_258[p259] or ("{%*}"):format(p259)
		end)
	end
	if p253 >= 0.999999999 then
		return v_u_9.all
	end
	if p253 < v_u_8.odds.sheet.rareBelow then
		local v260 = v_u_9.rare
		local v_u_261 = {}
		local v262 = v_u_19
		local v263 = 1 / p253 + 0.5
		local v264 = math.floor(v263)
		v_u_261.N = v262((math.max(2, v264)))
		return string.gsub(v260, "{(%w+)}", function(p265)
			-- upvalues: (copy) v_u_261
			return v_u_261[p265] or ("{%*}"):format(p265)
		end)
	end
	local v266 = p253 * 100 + 0.5
	local v267 = math.floor(v266)
	if v267 >= 100 then
		local v268 = v_u_9.pct
		local v_u_269 = {
			["P"] = ">99"
		}
		return string.gsub(v268, "{(%w+)}", function(p270)
			-- upvalues: (copy) v_u_269
			return v_u_269[p270] or ("{%*}"):format(p270)
		end)
	end
	local v271 = v_u_9.pct
	local v_u_272 = {}
	local v273 = math.max(1, v267)
	v_u_272.P = tostring(v273)
	return string.gsub(v271, "{(%w+)}", function(p274)
		-- upvalues: (copy) v_u_272
		return v_u_272[p274] or ("{%*}"):format(p274)
	end)
end
function v_u_7.meanText(p275) -- name: meanText
	-- upvalues: (copy) v_u_19, (copy) v_u_9
	local v276
	if type(p275) == "number" and (p275 == p275 and p275 ~= (1 / 0)) then
		v276 = p275 ~= (-1 / 0)
	else
		v276 = false
	end
	if not v276 or p275 <= 0 then
		return "0"
	end
	local v277 = p275 + 0.5
	local v278 = math.floor(v277)
	local v279 = p275 - v278
	if math.abs(v279) < 1e-6 then
		return v_u_19(v278)
	end
	local v280 = v_u_9.about
	local v_u_281 = {
		["N"] = v_u_19((math.max(1, v278)))
	}
	return string.gsub(v280, "{(%w+)}", function(p282)
		-- upvalues: (copy) v_u_281
		return v_u_281[p282] or ("{%*}"):format(p282)
	end)
end
local function v_u_287(p283) -- name: names
	-- upvalues: (copy) v_u_5
	local v284 = {}
	for _, v285 in p283 do
		local v286 = v_u_5.name
		table.insert(v284, v286(v285))
	end
	return table.concat(v284, " \194\183 ")
end
local function v_u_297(p288, p289) -- name: whenWords
	-- upvalues: (copy) v_u_9, (copy) v_u_3, (copy) v_u_6
	local v290
	if type(p289) == "number" and (p289 == p289 and p289 ~= (1 / 0)) then
		v290 = p289 ~= (-1 / 0)
	else
		v290 = false
	end
	if v290 then
		local v291 = v_u_9.leaves
		local v_u_292 = {
			["LEFT"] = v_u_3.timeLeft(p288, p289)
		}
		return string.gsub(v291, "{(%w+)}", function(p293)
			-- upvalues: (copy) v_u_292
			return v_u_292[p293] or ("{%*}"):format(p293)
		end)
	else
		local v294 = v_u_9.untilDate
		local v_u_295 = {
			["DATE"] = v_u_6.deck.text.limited.date
		}
		return string.gsub(v294, "{(%w+)}", function(p296)
			-- upvalues: (copy) v_u_295
			return v_u_295[p296] or ("{%*}"):format(p296)
		end)
	end
end
function v_u_7.limitedNote(p298, p299) -- name: limitedNote
	-- upvalues: (copy) v_u_2, (copy) v_u_10, (copy) v_u_9, (copy) v_u_5, (copy) v_u_297, (copy) v_u_156
	if p298 ~= "crate" then
		for _, v300 in v_u_2.LIMITED do
			local v301 = v_u_2.limitedRow(v300)
			local v302 = p299.levels[v300]
			if not v301 or p299.now ~= nil and not v_u_2.limitedOpen(v300, p299.now) or v302 ~= nil and v_u_10 <= v302 then
				continue
			end
			local v303 = v_u_9.limitedElse
			local v_u_304 = {
				["NAME"] = v_u_5.name(v300),
				["WHEN"] = v_u_297(v301.endsAt, p299.now)
			}
			return string.gsub(v303, "{(%w+)}", function(p305)
				-- upvalues: (copy) v_u_304
				return v_u_304[p305] or ("{%*}"):format(p305)
			end)
		end
		return nil
	end
	local v306 = v_u_156(p299)
	if v306 == nil then
		return nil
	end
	local v_u_307 = {
		["NAME"] = v_u_5.name(v306.role),
		["WHEN"] = v_u_297(v306.endsAt, p299.now)
	}
	if not v306.first then
		local v308 = v_u_9.limitedOwned
		return string.gsub(v308, "{(%w+)}", function(p309)
			-- upvalues: (copy) v_u_307
			return v_u_307[p309] or ("{%*}"):format(p309)
		end)
	end
	if v306.chance >= 0.999999999 then
		local v310 = v_u_9.limitedNext
		return string.gsub(v310, "{(%w+)}", function(p311)
			-- upvalues: (copy) v_u_307
			return v_u_307[p311] or ("{%*}"):format(p311)
		end)
	end
	v_u_307.ORD = v_u_5.ordinal(v306.of)
	local v312 = v_u_9.limitedFirst
	return string.gsub(v312, "{(%w+)}", function(p313)
		-- upvalues: (copy) v_u_307
		return v_u_307[p313] or ("{%*}"):format(p313)
	end)
end
function v_u_7.sheet(p314, p315) -- name: sheet
	-- upvalues: (copy) v_u_7, (copy) v_u_9, (copy) v_u_8, (copy) v_u_19, (copy) v_u_1, (copy) v_u_287, (copy) v_u_13, (copy) v_u_5
	local v316 = v_u_7.odds(p314, p315)
	local v317
	if p314 == "crate" then
		local v318 = v_u_9.crate
		local v_u_319 = {
			["NAME"] = v_u_8.crate.name,
			["N"] = v_u_19(v316.total)
		}
		v317 = string.gsub(v318, "{(%w+)}", function(p320)
			-- upvalues: (copy) v_u_319
			return v_u_319[p320] or ("{%*}"):format(p320)
		end)
	elseif p314 == "first" then
		local v321 = v_u_9.title
		local v_u_322 = {
			["NAME"] = v_u_8.words.first
		}
		v317 = string.gsub(v321, "{(%w+)}", function(p323)
			-- upvalues: (copy) v_u_322
			return v_u_322[p323] or ("{%*}"):format(p323)
		end)
	else
		local v324 = v_u_8.tiers[p314] or v_u_8.tiers.worn
		local v325 = v_u_9.title
		local v_u_326 = {
			["NAME"] = v324.name
		}
		v317 = string.gsub(v325, "{(%w+)}", function(p327)
			-- upvalues: (copy) v_u_326
			return v_u_326[p327] or ("{%*}"):format(p327)
		end)
	end
	local v_u_328 = {}
	local v329 = v316.newLegendary
	local function v348(p330, p331, p332, p333) -- name: row
		-- upvalues: (ref) v_u_1, (ref) v_u_9, (ref) v_u_19, (ref) v_u_7, (copy) v_u_328, (ref) v_u_287
		local v334 = v_u_1.ui.rarity[p330]
		local v335
		if v334 then
			v335 = v334.name
		else
			v335 = p330
		end
		local v336 = not v334 and "#A9B0B8" or v334.color
		local v337 = p331.max == true
		local v338 = p331.range
		local v339
		if v337 or p331.chance <= 0 then
			v339 = ""
		elseif v338 then
			local v340 = v_u_9.range
			local v_u_341 = {
				["A"] = v_u_19(v338[1]),
				["B"] = v_u_19(v338[2])
			}
			v339 = string.gsub(v340, "{(%w+)}", function(p342)
				-- upvalues: (copy) v_u_341
				return v_u_341[p342] or ("{%*}"):format(p342)
			end)
		else
			v339 = v_u_7.meanText(p331.mean)
		end
		local v343 = v_u_328
		local v344 = {
			["role"] = #p331.classes ~= 1 and "" or p331.classes[1],
			["name"] = v335,
			["rarity"] = p330,
			["word"] = v335
		}
		local v345
		if p332 then
			local v_u_346 = {
				["CLASSES"] = v_u_287(p331.classes)
			}
			v345 = string.gsub(p332, "{(%w+)}", function(p347)
				-- upvalues: (copy) v_u_346
				return v_u_346[p347] or ("{%*}"):format(p347)
			end)
		else
			v345 = v_u_287(p331.classes)
		end
		v344.classes = v345
		v344.color = v336
		v344.chance = v_u_7.chanceText(p331.chance, p331.sure, v337)
		v344.avg = v339
		v344.max = v337
		v344.sure = p331.sure == true
		v344.fresh = p333 and true or nil
		table.insert(v343, v344)
	end
	for _, v349 in v_u_13 do
		local v350 = v316.rarities[v349]
		if #v350.classes > 0 then
			local v351
			if v349 == "LEGENDARY" and v329 then
				v351 = v_u_9.yours
			else
				v351 = nil
			end
			v348(v349, v350, v351)
		end
		if v349 ~= "LEGENDARY" or not v329 then
			continue
		end
		v348(v349, v329, v_u_9.newOnes, true)
	end
	local v352 = v316.limited
	if v352 then
		local v353 = v_u_1.ui.rarity.LIMITED
		local v354 = not v353 and "LIMITED" or v353.name
		local v355 = not v353 and "#A9B0B8" or v353.color
		local v356 = {
			["role"] = nil,
			["name"] = nil,
			["rarity"] = "LIMITED",
			["word"] = nil,
			["classes"] = nil,
			["color"] = nil,
			["chance"] = nil,
			["avg"] = nil,
			["max"] = false,
			["sure"] = false,
			["role"] = v352.role,
			["name"] = v354,
			["word"] = v354,
			["classes"] = v_u_5.name(v352.role),
			["color"] = v355,
			["chance"] = v_u_7.chanceText(v352.chance),
			["avg"] = v_u_7.meanText(v352.count)
		}
		table.insert(v_u_328, v356)
	end
	local v357 = {}
	local v358 = v316.fresh
	if v358 and v358 > 0 then
		local v359 = v_u_9.fresh
		local v_u_360 = {
			["P"] = v_u_7.chanceText(v358)
		}
		local v362 = string.gsub(v359, "{(%w+)}", function(p361)
			-- upvalues: (copy) v_u_360
			return v_u_360[p361] or ("{%*}"):format(p361)
		end)
		table.insert(v357, v362)
	end
	local v363 = v316.owned
	if v363 and v363 > 1 then
		local v364 = v_u_9.owned
		local v_u_365 = {}
		local v366 = v363 + 0.5
		local v367 = math.floor(v366)
		local v368 = v363 - v367
		local v369
		if math.abs(v368) < 1e-9 then
			v369 = tostring(v367)
		else
			v369 = string.format("%.1f", v363)
		end
		v_u_365.N = v369
		local v371 = string.gsub(v364, "{(%w+)}", function(p370)
			-- upvalues: (copy) v_u_365
			return v_u_365[p370] or ("{%*}"):format(p370)
		end)
		table.insert(v357, v371)
	end
	local v372 = v316.pity
	if v372 then
		local v373 = v_u_9.pity
		local v_u_374 = {
			["ORD"] = v_u_5.ordinal(v372)
		}
		local v376 = string.gsub(v373, "{(%w+)}", function(p375)
			-- upvalues: (copy) v_u_374
			return v_u_374[p375] or ("{%*}"):format(p375)
		end)
		table.insert(v357, v376)
	end
	local v377 = v_u_7.limitedNote(p314, p315)
	if v377 then
		table.insert(v357, v377)
	end
	return {
		["kind"] = p314,
		["title"] = v317,
		["heads"] = { v_u_9.rarity, v_u_9.chance, v_u_9.avg },
		["rows"] = v_u_328,
		["notes"] = v357,
		["limited"] = v377 and #v357 or nil
	}
end
function v_u_7.context(p378, p379, p380) -- name: context
	local v381 = {}
	if type(p379) == "table" then
		for v382, v383 in p379 do
			if type(v382) ~= "string" then
				continue
			end
			local v384
			if type(v383) == "number" and (v383 == v383 and v383 ~= (1 / 0)) then
				v384 = v383 ~= (-1 / 0)
			else
				v384 = false
			end
			if not v384 or v383 <= 0 then
				continue
			end
			v381[v382] = v383
		end
	end
	local v385 = {
		["levels"] = v381,
		["have"] = not p378 and {} or table.clone(p378.have)
	}
	local v386
	if p378 then
		v386 = p378.crates
	else
		v386 = nil
	end
	v385.crates = v386
	local v387
	if p378 and p378.pityHave then
		v387 = table.clone(p378.pityHave)
	else
		v387 = nil
	end
	v385.pityHave = v387
	v385.played = p380
	local v388
	if p378 and p378.limited then
		v388 = table.clone(p378.limited)
	else
		v388 = nil
	end
	v385.limited = v388
	v385.common = p378 and p378.firstCommon == true and true or nil
	return v385
end
function v_u_7.fill(p389, p_u_390) -- name: fill
	return string.gsub(p389, "{(%w+)}", function(p391)
		-- upvalues: (copy) p_u_390
		return p_u_390[p391] or ("{%*}"):format(p391)
	end)
end
return v_u_7