local v_u_1 = require("../Config/Execute")
local v_u_2 = require("./Damage")
require("../Types/Roles")
local v_u_154 = {
	["threshold"] = function(p3) -- name: threshold
		local v4
		if p3 then
			v4 = p3.execute
		else
			v4 = nil
		end
		local v5
		if type(v4) == "number" and (v4 == v4 and v4 > (-1 / 0)) then
			v5 = v4 < (1 / 0)
		else
			v5 = false
		end
		return (not v5 or v4 <= 0) and 0 or v4
	end,
	["marked"] = function(p6, p7) -- name: marked
		local v8
		if type(p6) == "number" and (p6 == p6 and p6 > (-1 / 0)) then
			v8 = p6 < (1 / 0)
		else
			v8 = false
		end
		if v8 then
			local v9
			if type(p7) == "number" and (p7 == p7 and p7 > (-1 / 0)) then
				v9 = p7 < (1 / 0)
			else
				v9 = false
			end
			if v9 then
				local v10
				if p6 > 0 and p7 > 0 then
					v10 = p7 <= p6 + 1e-6
				else
					v10 = false
				end
				return v10
			end
		end
		return false
	end,
	["reaps"] = function(p11) -- name: reaps
		-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_154
		if v_u_1.kinds[p11.kind] and p11.quake ~= true then
			local v12 = p11.by
			if v12 == nil or v12 == p11.on then
				return false
			elseif v_u_2.perksApply(v12, p11.on) then
				return v_u_154.marked(p11.threshold, p11.health)
			else
				return false
			end
		else
			return false
		end
	end,
	["lunge"] = function(p13) -- name: lunge
		-- upvalues: (copy) v_u_1
		local v14 = p13.range or v_u_1.range
		local v15 = p13.cone or v_u_1.cone
		local v16 = p13.rise or v_u_1.rise
		local v17 = p13.from
		local v18 = p13.to
		local v19 = p13.look
		local v20 = v18.x - v17.x
		local v21 = v18.y - v17.y
		local v22 = v18.z - v17.z
		local v23
		if type(v20) == "number" and (v20 == v20 and v20 > (-1 / 0)) then
			v23 = v20 < (1 / 0)
		else
			v23 = false
		end
		if v23 then
			local v24
			if type(v21) == "number" and (v21 == v21 and v21 > (-1 / 0)) then
				v24 = v21 < (1 / 0)
			else
				v24 = false
			end
			if v24 then
				local v25
				if type(v22) == "number" and (v22 == v22 and v22 > (-1 / 0)) then
					v25 = v22 < (1 / 0)
				else
					v25 = false
				end
				if v25 then
					local v26 = v20 * v20 + v21 * v21 + v22 * v22
					if math.sqrt(v26) > v14 + 1e-6 then
						return false, "Far"
					end
					if math.abs(v21) > v16 + 1e-6 then
						return false, "High"
					end
					local v27 = v20 * v20 + v22 * v22
					if math.sqrt(v27) > 0.5 then
						local v28 = v19.x
						local v29 = v19.z
						local v30 = v28 * v28 + v29 * v29
						local v31 = math.sqrt(v30)
						local v32 = v20 * v20 + v22 * v22
						local v33 = math.sqrt(v32)
						local v34
						if v31 < 1e-6 or v33 < 1e-6 then
							v34 = 0
						else
							local v35 = (v28 * v20 + v29 * v22) / (v31 * v33)
							local v36 = math.clamp(v35, -1, 1)
							local v37 = math.acos(v36)
							v34 = math.deg(v37)
						end
						if v15 + 1e-6 < v34 then
							return false, "Aim"
						end
					end
					return true, nil
				end
			end
		end
		return false, "Far"
	end,
	["dashes"] = function(p38, p39) -- name: dashes
		-- upvalues: (copy) v_u_1
		local v40
		if type(p38) == "number" and (p38 == p38 and p38 > (-1 / 0)) then
			v40 = p38 < (1 / 0)
		else
			v40 = false
		end
		if v40 then
			v40 = p38 <= (p39 or v_u_1.range) + 1e-6
		end
		return v40
	end,
	["dashesTo"] = function(p41, p42, p43, p44) -- name: dashesTo
		-- upvalues: (copy) v_u_1, (copy) v_u_154
		local v45 = p42.x - p41.x
		local v46 = p42.y - p41.y
		local v47 = p42.z - p41.z
		local v48
		if type(v45) == "number" and (v45 == v45 and v45 > (-1 / 0)) then
			v48 = v45 < (1 / 0)
		else
			v48 = false
		end
		if v48 then
			local v49
			if type(v46) == "number" and (v46 == v46 and v46 > (-1 / 0)) then
				v49 = v46 < (1 / 0)
			else
				v49 = false
			end
			if v49 then
				local v50
				if type(v47) == "number" and (v47 == v47 and v47 > (-1 / 0)) then
					v50 = v47 < (1 / 0)
				else
					v50 = false
				end
				if v50 then
					if math.abs(v46) > (p44 or v_u_1.rise) + 1e-6 then
						return false
					end
					local v51 = v_u_154.dashes
					local v52 = v45 * v45 + v46 * v46 + v47 * v47
					return v51(math.sqrt(v52), p43)
				end
			end
		end
		return false
	end,
	["dashEnd"] = function(p53, p54, p55) -- name: dashEnd
		-- upvalues: (copy) v_u_1
		local v56 = p55 or v_u_1.stop
		local v57 = p54.x - p53.x
		local v58 = p54.z - p53.z
		local v59 = v57 * v57 + v58 * v58
		local v60 = math.sqrt(v59)
		if v60 <= v56 + 1e-6 then
			return {
				["x"] = p53.x,
				["y"] = p53.y,
				["z"] = p53.z
			}
		end
		local v61 = v57 / v60
		local v62 = v58 / v60
		return {
			["x"] = p54.x - v61 * v56,
			["y"] = p54.y,
			["z"] = p54.z - v62 * v56
		}
	end,
	["ready"] = function(p63, p64, p65, p66) -- name: ready
		-- upvalues: (copy) v_u_1
		return p63 == nil and true or p64 - p63 >= (p65 or v_u_1.cooldownS) - (p66 or 0) - 1e-6
	end,
	["pick"] = function(p67, p68, p69, p70, p71) -- name: pick
		-- upvalues: (copy) v_u_154
		if p70 <= 0 then
			return nil
		end
		local v72 = (1 / 0)
		local v73 = (1 / 0)
		local v74 = nil
		for v75, v76 in p69 do
			if v76.shy == true or not v_u_154.marked(p70, v76.health) then
				continue
			end
			local v77 = {
				["x"] = v76.x,
				["y"] = v76.y,
				["z"] = v76.z
			}
			local v78 = v_u_154.lunge
			local v79 = {
				["from"] = p67,
				["to"] = v77,
				["look"] = p68
			}
			local v80
			if p71 then
				v80 = p71.range
			else
				v80 = p71
			end
			v79.range = v80
			local v81
			if p71 then
				v81 = p71.cone
			else
				v81 = p71
			end
			v79.cone = v81
			local v82
			if p71 then
				v82 = p71.rise
			else
				v82 = p71
			end
			v79.rise = v82
			if not v78(v79) then
				continue
			end
			local v83 = v77.x - p67.x
			local v84 = v77.y - p67.y
			local v85 = v77.z - p67.z
			local v86 = p68.x
			local v87 = p68.z
			local v88 = v86 * v86 + v87 * v87
			local v89 = math.sqrt(v88)
			local v90 = v83 * v83 + v85 * v85
			local v91 = math.sqrt(v90)
			local v92
			if v89 < 1e-6 or v91 < 1e-6 then
				v92 = 0
			else
				local v93 = (v86 * v83 + v87 * v85) / (v89 * v91)
				local v94 = math.clamp(v93, -1, 1)
				local v95 = math.acos(v94)
				v92 = math.deg(v95)
			end
			local v96 = v83 * v83 + v84 * v84 + v85 * v85
			local v97 = math.sqrt(v96)
			if v92 >= v73 - 1e-6 then
				local v98 = v92 - v73
				if math.abs(v98) > 1e-6 or v97 >= v72 then
					continue
				end
			end
			v74 = v75
			v73 = v92
			v72 = v97
		end
		return v74
	end,
	["fresh"] = function(p99, p100, p101) -- name: fresh
		-- upvalues: (copy) v_u_1
		local v102
		if type(p99) == "number" and (p99 == p99 and p99 > (-1 / 0)) then
			v102 = p99 < (1 / 0)
		else
			v102 = false
		end
		if v102 then
			local v103
			if type(p100) == "number" and (p100 == p100 and p100 > (-1 / 0)) then
				v103 = p100 < (1 / 0)
			else
				v103 = false
			end
			if v103 then
				return p100 - p99 <= (p101 or v_u_1.lateS) + 1e-6
			end
		end
		return false
	end,
	["lanes"] = function(p104, p105, p106) -- name: lanes
		-- upvalues: (copy) v_u_1
		local v107 = p106 or v_u_1.path
		local v108 = p105.x - p104.x
		local v109 = p105.z - p104.z
		local v110 = v108 * v108 + v109 * v109
		local v111 = math.sqrt(v110)
		local v112 = 0
		local v113 = 0
		local v114
		if type(v111) == "number" and (v111 == v111 and v111 > (-1 / 0)) then
			v114 = v111 < (1 / 0)
		else
			v114 = false
		end
		if v114 and v111 > 1e-6 then
			v112 = -v109 / v111 * v107.halfWidth
			v113 = v108 / v111 * v107.halfWidth
		end
		local v115 = {}
		for _, v116 in { 0, v107.knee } do
			for _, v117 in { 0, -1, 1 } do
				if v117 ~= 0 and (v112 == 0 and v113 == 0) then
					continue
				end
				local v118 = {
					["from"] = {
						["x"] = p104.x + v112 * v117,
						["y"] = p104.y - v116,
						["z"] = p104.z + v113 * v117
					},
					["to"] = {
						["x"] = p105.x + v112 * v117,
						["y"] = p105.y - v116,
						["z"] = p105.z + v113 * v117
					}
				}
				table.insert(v115, v118)
			end
		end
		return v115
	end,
	["rooted"] = function(p119, p120) -- name: rooted
		local v121
		if type(p119) == "number" and (p119 == p119 and p119 > (-1 / 0)) then
			v121 = p119 < (1 / 0)
		else
			v121 = false
		end
		if v121 then
			if type(p120) == "number" and (p120 == p120 and p120 > (-1 / 0)) then
				v121 = p120 < (1 / 0)
			else
				v121 = false
			end
			if v121 then
				v121 = p120 < p119
			end
		end
		return v121
	end,
	["struckAs"] = function(p122, p123) -- name: struckAs
		if p122 == "execute" and (type(p123) == "string" and p123 ~= "execute") then
			return p123
		else
			return p122
		end
	end,
	["fit"] = function(p124, p125, p126) -- name: fit
		local v127
		if type(p124) == "number" and (p124 == p124 and p124 > (-1 / 0)) then
			v127 = p124 < (1 / 0)
		else
			v127 = false
		end
		if not v127 then
			return 0
		end
		local v128 = 2 * (p124 - (p126 or 0))
		if p125 then
			local v129
			if type(p125) == "number" and (p125 == p125 and p125 > (-1 / 0)) then
				v129 = p125 < (1 / 0)
			else
				v129 = false
			end
			if v129 and p125 > 0 then
				local v130 = p124 * 2
				local v131 = math.min(p125, 179)
				local v132 = math.rad(v131) / 2
				local v133 = v130 * math.sin(v132)
				v128 = math.min(v128, v133)
			end
		end
		return math.max(0, v128)
	end,
	["ease"] = function(p134) -- name: ease
		local v135
		if type(p134) == "number" and (p134 == p134 and p134 > (-1 / 0)) then
			v135 = p134 < (1 / 0)
		else
			v135 = false
		end
		return 1 - (1 - math.clamp(not v135 and 1 or p134, 0, 1)) ^ 3
	end,
	["at"] = function(p136, p137, p138) -- name: at
		-- upvalues: (copy) v_u_154
		local v139 = v_u_154.ease(p138)
		return {
			["x"] = p136.x + (p137.x - p136.x) * v139,
			["y"] = p136.y + (p137.y - p136.y) * v139,
			["z"] = p136.z + (p137.z - p136.z) * v139
		}
	end,
	["tier"] = function(p140) -- name: tier
		-- upvalues: (copy) v_u_1
		local v141 = v_u_1.tiers
		local v142
		if p140 then
			v142 = v141[p140]
		else
			v142 = nil
		end
		return v142 or v141.Mid
	end,
	["readFx"] = function(p143, p144) -- name: readFx
		if type(p143) ~= "table" then
			return nil
		end
		local v145 = p143.u
		local v146
		if type(v145) == "number" and (v145 == v145 and v145 > (-1 / 0)) then
			v146 = v145 < (1 / 0)
		else
			v146 = false
		end
		if v146 then
			local v147 = p143.v
			local v148
			if type(v147) == "number" and (v147 == v147 and v147 > (-1 / 0)) then
				v148 = v147 < (1 / 0)
			else
				v148 = false
			end
			if v148 then
				local v149 = p143.t
				local v150
				if type(v149) == "number" and (v149 == v149 and v149 > (-1 / 0)) then
					v150 = v149 < (1 / 0)
				else
					v150 = false
				end
				if v150 and p144(p143.at) then
					local v151 = p143.a
					local v152 = p143.b
					if v151 ~= nil and not p144(v151) or v152 ~= nil and not p144(v152) or v151 == nil ~= (v152 == nil) then
						return nil
					end
					local v153 = p143.l
					return (v153 == nil or type(v153) == "boolean") and {
						["u"] = p143.u,
						["v"] = p143.v,
						["at"] = p143.at,
						["a"] = v151,
						["b"] = v152,
						["t"] = p143.t,
						["l"] = v153
					} or nil
				end
			end
		end
		return nil
	end
}
return table.freeze(v_u_154)