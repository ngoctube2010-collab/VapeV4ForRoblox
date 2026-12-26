require("../Types/Inventory")
require("../Types/Items")
local v_u_1 = require("../Config/Items")
local v_u_2 = require("./Loot")
local v_u_3 = require("./Rng")
local v_u_204 = {
	["spec"] = table.freeze({
		["inner"] = 1.2,
		["outer"] = 5,
		["grow"] = 0.75,
		["maxOuter"] = 12,
		["gap"] = 0.4,
		["apart"] = 1.6,
		["tries"] = 32,
		["jitter"] = 0.45,
		["pick"] = 3,
		["checks"] = 480
	}),
	["pick"] = function(p4, p5) -- name: pick
		-- upvalues: (copy) v_u_1, (copy) v_u_2
		local v6 = {}
		local v7 = {}
		for v8, v9 in p4 do
			local v10
			if type(v9) == "table" then
				local v11 = v9.item
				if type(v11) == "string" then
					v10 = v_u_1.def(v9.item)
				else
					v10 = nil
				end
			else
				v10 = nil
			end
			if not v10 then
				continue
			end
			local v12 = v9.count
			local v13
			if type(v12) == "number" and (v12 == v12 and (v12 % 1 == 0 and v12 >= 1)) then
				v13 = v12 <= 1000000
			else
				v13 = false
			end
			if not v13 then
				continue
			end
			local v14
			if v10.category == "food" and true or v10.category == "ammo" then
				v14 = v6[v10.id]
			else
				v14 = nil
			end
			if v14 then
				v14.count = v14.count + v9.count
			else
				local v15 = {
					["item"] = nil,
					["count"] = nil,
					["oneIn"] = 0,
					["order"] = nil,
					["item"] = v10.id,
					["count"] = v9.count,
					["order"] = v8
				}
				table.insert(v7, v15)
				if v10.category ~= "food" and v10.category ~= "ammo" then
					continue
				end
				v6[v10.id] = v15
			end
		end
		for _, v16 in v7 do
			v16.oneIn = v_u_2.cardFor(v16.item, v16.count).oneIn
		end
		table.sort(v7, function(p17, p18)
			if p17.oneIn == p18.oneIn then
				return p17.order < p18.order
			else
				return p17.oneIn > p18.oneIn
			end
		end)
		local v19 = {}
		local v20
		if type(p5) == "number" and p5 == p5 then
			local v21 = math.floor(p5)
			v20 = math.max(0, v21)
		else
			v20 = 0
		end
		local v22 = #v7
		for v23 = 1, math.min(v22, v20) do
			local v24 = {
				["item"] = v7[v23].item,
				["count"] = v7[v23].count
			}
			table.insert(v19, v24)
		end
		return v19
	end,
	["reach"] = function(p25, p26, p27, p28) -- name: reach
		local v29 = {
			["x"] = 0,
			["z"] = 0,
			["yaw"] = nil,
			["foot"] = nil,
			["yaw"] = p26,
			["foot"] = p25
		}
		local v30 = v29.yaw
		local v31 = math.cos(v30)
		local v32 = v29.yaw
		local v33 = math.sin(v32)
		local v34 = v29.foot.x / 2 + 0
		local v35 = v29.foot.z / 2 + 0
		local v36 = v31 * p27 - v33 * p28
		local v37 = v34 * math.abs(v36)
		local v38 = v33 * p27 + v31 * p28
		return v37 + v35 * math.abs(v38)
	end,
	["overlaps"] = function(p39, p40, p41) -- name: overlaps
		local v42 = math.max(p41, 0) / 2
		local v43 = p40.x - p39.x
		local v44 = p40.z - p39.z
		for _, v45 in { p39, p40 } do
			local v46 = v45.yaw
			local v47 = math.cos(v46)
			local v48 = v45.yaw
			local v49 = math.sin(v48)
			for _, v50 in {
				{ v47, -v49 },
				{ v49, v47 }
			} do
				local v51 = v50[1]
				local v52 = v50[2]
				local v53 = v43 * v51 + v44 * v52
				local v54 = math.abs(v53)
				local v55 = p39.yaw
				local v56 = math.cos(v55)
				local v57 = p39.yaw
				local v58 = math.sin(v57)
				local v59 = p39.foot.x / 2 + v42
				local v60 = p39.foot.z / 2 + v42
				local v61 = v56 * v51 - v58 * v52
				local v62 = v59 * math.abs(v61)
				local v63 = v58 * v51 + v56 * v52
				local v64 = v62 + v60 * math.abs(v63)
				local v65 = p40.yaw
				local v66 = math.cos(v65)
				local v67 = p40.yaw
				local v68 = math.sin(v67)
				local v69 = p40.foot.x / 2 + v42
				local v70 = p40.foot.z / 2 + v42
				local v71 = v66 * v51 - v68 * v52
				local v72 = v69 * math.abs(v71)
				local v73 = v68 * v51 + v66 * v52
				if v64 + (v72 + v70 * math.abs(v73)) >= v54 then
					continue
				end
				return false
			end
		end
		return true
	end,
	["free"] = function(p74, p75, p76) -- name: free
		-- upvalues: (copy) v_u_204
		local v77 = p76 or v_u_204.spec
		for _, v78 in p75 do
			local v79 = p74.x - v78.x
			local v80 = p74.z - v78.z
			if v79 * v79 + v80 * v80 >= v77.apart * v77.apart and not v_u_204.overlaps(p74, v78, v77.gap) then
				continue
			end
			return false
		end
		return true
	end,
	["scatter"] = function(p_u_81, p82, p83, p_u_84, p85) -- name: scatter
		-- upvalues: (copy) v_u_204, (copy) v_u_3
		local v_u_86 = p85 or v_u_204.spec
		local v87 = {}
		if type(p_u_81) ~= "table" then
			return v87
		end
		local v88 = v_u_3.new
		local v89
		if type(p82) == "number" and p82 == p82 then
			v89 = math.abs(p82) < (1 / 0)
		else
			v89 = false
		end
		local v90 = v88(not v89 and 0 or p82)
		local v_u_91 = {}
		for _, v92 in p83 or {} do
			if type(v92) ~= "table" then
				continue
			end
			local v93 = v92.x
			local v94
			if type(v93) == "number" and v93 == v93 then
				v94 = math.abs(v93) < (1 / 0)
			else
				v94 = false
			end
			if not v94 then
				continue
			end
			local v95 = v92.z
			local v96
			if type(v95) == "number" and v95 == v95 then
				v96 = math.abs(v95) < (1 / 0)
			else
				v96 = false
			end
			if not v96 then
				continue
			end
			local v97 = v92.yaw
			local v98
			if type(v97) == "number" and v97 == v97 then
				v98 = math.abs(v97) < (1 / 0)
			else
				v98 = false
			end
			if not v98 then
				continue
			end
			local v99 = v92.foot
			local v100
			if type(v99) == "table" then
				local v101 = v99.x
				if type(v101) == "number" and v101 == v101 then
					v100 = math.abs(v101) < (1 / 0)
				else
					v100 = false
				end
				if v100 then
					local v102 = v99.z
					if type(v102) == "number" and v102 == v102 then
						v100 = math.abs(v102) < (1 / 0)
					else
						v100 = false
					end
					if v100 then
						if v99.x >= 0 then
							v100 = v99.z >= 0
						else
							v100 = false
						end
					end
				end
			else
				v100 = false
			end
			if not v100 then
				continue
			end
			table.insert(v_u_91, v92)
		end
		local v_u_103 = {}
		local v_u_104 = 0
		local v_u_105 = 0
		local function v114(p106, p107, p108, p109) -- name: ask
			-- upvalues: (copy) p_u_84, (ref) v_u_104, (copy) v_u_86, (ref) v_u_105, (copy) v_u_103
			if p_u_84 == nil then
				return 2
			end
			if v_u_104 >= v_u_86.checks or v_u_105 <= 0 then
				return 0
			end
			v_u_104 = v_u_104 + 1
			v_u_105 = v_u_105 - 1
			local v110 = p_u_84(p106, p107, p108, p109)
			local v111
			if v110 == true then
				v111 = 2
			elseif type(v110) == "number" and v110 == v110 then
				local v112 = math.floor(v110)
				v111 = math.clamp(v112, 0, 2)
			else
				v111 = 0
			end
			if v111 > 0 then
				local v113 = v_u_103
				table.insert(v113, {
					["x"] = p106,
					["z"] = p107,
					["yaw"] = p108
				})
			end
			return v111
		end
		local v115 = v_u_104
		local v116 = {}
		for v117 = 1, #p_u_81 do
			table.insert(v116, v117)
		end
		table.sort(v116, function(p118, p119)
			-- upvalues: (copy) p_u_81
			local v120 = p_u_81[p118]
			local v121
			if type(v120) == "table" then
				local v122 = v120.x
				if type(v122) == "number" and v122 == v122 then
					v121 = math.abs(v122) < (1 / 0)
				else
					v121 = false
				end
				if v121 then
					local v123 = v120.z
					if type(v123) == "number" and v123 == v123 then
						v121 = math.abs(v123) < (1 / 0)
					else
						v121 = false
					end
					if v121 then
						if v120.x >= 0 then
							v121 = v120.z >= 0
						else
							v121 = false
						end
					end
				end
			else
				v121 = false
			end
			local v124 = not v121 and 0 or v120.x * v120.z
			local v125 = p_u_81[p119]
			local v126
			if type(v125) == "table" then
				local v127 = v125.x
				if type(v127) == "number" and v127 == v127 then
					v126 = math.abs(v127) < (1 / 0)
				else
					v126 = false
				end
				if v126 then
					local v128 = v125.z
					if type(v128) == "number" and v128 == v128 then
						v126 = math.abs(v128) < (1 / 0)
					else
						v126 = false
					end
					if v126 then
						if v125.x >= 0 then
							v126 = v125.z >= 0
						else
							v126 = false
						end
					end
				end
			else
				v126 = false
			end
			local v129 = not v126 and 0 or v125.x * v125.z
			if v124 == v129 then
				return p118 < p119
			else
				return v129 < v124
			end
		end)
		for v130, v131 in v116 do
			local v132 = p_u_81[v131]
			local v133
			if type(v132) == "table" then
				local v134 = v132.x
				if type(v134) == "number" and v134 == v134 then
					v133 = math.abs(v134) < (1 / 0)
				else
					v133 = false
				end
				if v133 then
					local v135 = v132.z
					if type(v135) == "number" and v135 == v135 then
						v133 = math.abs(v135) < (1 / 0)
					else
						v133 = false
					end
					if v133 then
						if v132.x >= 0 then
							v133 = v132.z >= 0
						else
							v133 = false
						end
					end
				end
			else
				v133 = false
			end
			local v_u_136 = not v133 and {
				["x"] = 0,
				["z"] = 0
			} or p_u_81[v131]
			local v_u_137 = v_u_136.x >= v_u_136.z
			local v138 = v_u_86.checks - v115
			local v139 = math.max(v138, 0) / (#v116 - v130 + 1)
			v_u_105 = math.ceil(v139)
			local v140 = v_u_86.outer
			local v141 = v_u_86.inner
			local v142 = math.max(v140, v141)
			local v143 = v_u_105
			local v144 = nil
			local v145 = nil
			local v146 = nil
			while true do
				if v144 ~= nil then
					v148 = v146
					break
				end
				local v147 = {}
				local v148 = nil
				for _ = 1, v_u_86.tries do
					local v149 = v90:range(v_u_86.inner * v_u_86.inner, v142 * v142)
					local v150 = math.sqrt(v149)
					local v151 = v90:range(0, 6.283185307179586)
					local v152 = v150 * math.cos(v151)
					local v153 = v150 * math.sin(v151)
					local v154
					if v_u_137 then
						v154 = -v151
					else
						v154 = 1.5707963267948966 - v151
					end
					local v155 = v154 + v90:range(-v_u_86.jitter, v_u_86.jitter)
					local v156 = {
						["x"] = v152,
						["z"] = v153,
						["yaw"] = v155
					}
					if v_u_204.free({
						["x"] = v152,
						["z"] = v153,
						["yaw"] = v155,
						["foot"] = v_u_136
					}, v_u_91, v_u_86) then
						table.insert(v147, v156)
					end
					if v148 ~= nil and v152 * v152 + v153 * v153 >= v148.x * v148.x + v148.z * v148.z then
						continue
					end
					v148 = v156
				end
				table.sort(v147, function(p157, p158)
					return p157.x * p157.x + p157.z * p157.z < p158.x * p158.x + p158.z * p158.z
				end)
				if #v147 > 1 then
					local v159 = v_u_86.pick
					local v160 = #v147
					local v161 = v90:int(1, (math.min(v159, v160)))
					local v162 = v147[v161]
					local v163 = v147[1]
					v147[1] = v162
					v147[v161] = v163
				end
				for _, v164 in v147 do
					if v143 <= 0 then
						break
					end
					local v165 = v114(v164.x, v164.z, v164.yaw, v131)
					if v165 >= 2 then
						v144 = v164
						break
					end
					if v165 ~= 1 or v145 ~= nil then
						continue
					end
					v145 = v164
				end
				if v144 == nil and (v145 == nil and (v146 == nil and v148)) then
					if v114(v148.x, v148.z, v148.yaw, v131) <= 0 then
						v148 = v146
					end
				else
					v148 = v146
				end
				if v144 == nil then
					if v143 <= 0 then
						break
					end
					v142 = v142 + v_u_86.grow
					if v_u_86.maxOuter + 1e-9 < v142 then
						break
					end
				end
				v146 = v148
			end
			local function v186(p166) -- name: fromSpare
				-- upvalues: (copy) v_u_103, (copy) v_u_137, (copy) v_u_136, (ref) v_u_204, (copy) v_u_91, (copy) v_u_86
				local v167 = -1
				local v168 = nil
				for v169, v170 in v_u_103 do
					local v171 = (1 / 0)
					local v172 = {
						["x"] = v170.x,
						["z"] = v170.z
					}
					local v173 = v170.x
					local v174 = v170.z
					local v175 = math.atan2(v174, v173)
					local v176
					if v_u_137 then
						v176 = -v175
					else
						v176 = 1.5707963267948966 - v175
					end
					v172.yaw = v176
					v172.foot = v_u_136
					if not v_u_204.free(v172, v_u_91, v_u_86) then
						if p166 then
							v171 = 0
						else
							local v177 = (1 / 0)
							for _, v178 in v_u_91 do
								local v179 = (v170.x - v178.x) ^ 2 + (v170.z - v178.z) ^ 2
								v177 = math.min(v177, v179)
							end
							v171 = math.min(v177, 1e300)
						end
					end
					if v167 >= v171 or v171 ~= (1 / 0) and (p166 or v171 <= 1e-12) then
						continue
					end
					if v171 == (1 / 0) then
						v168 = v169
						break
					end
					v168 = v169
					v167 = v171
				end
				if v168 == nil then
					return nil
				end
				local v180 = table.remove(v_u_103, v168)
				local v181 = {
					["x"] = v180.x,
					["z"] = v180.z
				}
				local v182 = v180.x
				local v183 = v180.z
				local v184 = math.atan2(v183, v182)
				local v185
				if v_u_137 then
					v185 = -v184
				else
					v185 = 1.5707963267948966 - v184
				end
				v181.yaw = v185
				return v181
			end
			local v187 = v144 or (v145 or (v186(true) or (v148 or v186(false))))
			if v187 == nil and p_u_84 ~= nil then
				v_u_105 = v_u_86.checks - v115
				local v188 = v_u_105
				while v187 == nil and v188 > 0 do
					local v189 = v90:range(v_u_86.inner * v_u_86.inner, v_u_86.maxOuter * v_u_86.maxOuter)
					local v190 = math.sqrt(v189)
					local v191 = v90:range(0, 6.283185307179586)
					local v192 = v190 * math.cos(v191)
					local v193 = v190 * math.sin(v191)
					local v194 = math.atan2(v193, v192)
					local v195
					if v_u_137 then
						v195 = -v194
					else
						v195 = 1.5707963267948966 - v194
					end
					if v114(v192, v193, v195, v131) <= 0 then
						continue
					end
					v187 = {
						["x"] = v192,
						["z"] = v193
					}
					local v196 = math.atan2(v193, v192)
					local v197
					if v_u_137 then
						v197 = -v196
					else
						v197 = 1.5707963267948966 - v196
					end
					v187.yaw = v197
				end
			end
			local v198 = v187 or {
				["x"] = 0,
				["z"] = 0,
				["yaw"] = 0
			}
			v87[v131] = v198
			local v199 = {
				["x"] = v198.x,
				["z"] = v198.z,
				["yaw"] = v198.yaw,
				["foot"] = v_u_136
			}
			table.insert(v_u_91, v199)
			for v200 = #v_u_103, 1, -1 do
				local v201 = v_u_103[v200]
				local v202 = v201.x - v198.x
				if math.abs(v202) >= 1e-9 then
					continue
				end
				local v203 = v201.z - v198.z
				if math.abs(v203) >= 1e-9 then
					continue
				end
				table.remove(v_u_103, v200)
			end
		end
		return v87
	end
}
return v_u_204