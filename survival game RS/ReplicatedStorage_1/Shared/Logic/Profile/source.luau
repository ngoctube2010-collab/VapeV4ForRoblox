local v_u_1 = require("../Config/Economy")
local v_u_2 = require("./Hash")
local v_u_3 = require("../Config/Profile")
require("../Types/Queue")
local v_u_4 = require("../Config/Roles")
require("../Types/Roles")
local v5 = require("./Relevel")
local v_u_6 = require("./TouchEdit")
local v_u_7 = {
	["VERSION"] = v_u_3.version
}
local v_u_8 = v_u_3.defaults
local v_u_9 = v_u_3.ranges
local v_u_10 = v_u_3.maxCount
local v_u_11 = v_u_3.maxField
local v_u_12 = v_u_3.maps
local v_u_13 = v_u_1.level.max
local v_u_14 = v_u_1.receiptsKept
local v_u_15 = v_u_3.receiptMaxLength
local v_u_16 = v_u_1.veteran
local v_u_17 = v_u_4.base
local v_u_18 = v_u_4.startLevel
local v_u_19 = {
	["coins"] = true,
	["robux"] = true,
	["pass"] = true,
	["starter"] = true,
	["grant"] = true
}
local v_u_38 = {
	[0] = function(p20)
		local v21 = table.clone(p20)
		v21.v = 1
		return v21
	end,
	[1] = function(p22)
		-- upvalues: (copy) v_u_10, (copy) v_u_16
		local v23 = table.clone(p22)
		local v24 = p22.games
		local v25
		if type(v24) == "number" and (v24 == v24 and v24 ~= (1 / 0)) then
			v25 = v24 ~= (-1 / 0)
		else
			v25 = false
		end
		local v26
		if v25 then
			local v27 = math.floor(v24)
			local v28 = v_u_10
			v26 = math.clamp(v27, 0, v28)
		else
			v26 = 0
		end
		local v29 = p22.wins
		local v30
		if type(v29) == "number" and (v29 == v29 and v29 ~= (1 / 0)) then
			v30 = v29 ~= (-1 / 0)
		else
			v30 = false
		end
		local v31
		if v30 then
			local v32 = math.floor(v29)
			local v33 = v_u_10
			v31 = math.clamp(v32, 0, v33)
		else
			v31 = 0
		end
		local v34 = math.max(v26, v31)
		local v35 = v_u_16.cap
		local v36 = v_u_16.perGame * v34
		local v37 = math.min(v35, v36)
		v23.v = 2
		v23.coins = v37
		v23.earned = 0
		v23.roles = {}
		v23.role = ""
		v23.starter = false
		v23.receipts = {}
		v23.vetPay = v37
		v23.vetTold = v37 == 0
		return v23
	end,
	[2] = v5.profile
}
function v_u_7.upgradeSteps() -- name: upgradeSteps
	-- upvalues: (copy) v_u_38
	local v39 = {}
	for v40 in v_u_38 do
		table.insert(v39, v40)
	end
	table.sort(v39)
	return v39
end
local v_u_41 = {
	["v"] = true,
	["wins"] = true,
	["kills"] = true,
	["games"] = true,
	["bestPlace"] = true,
	["lastPlace"] = true,
	["lastOf"] = true,
	["lastAt"] = true,
	["coins"] = true,
	["earned"] = true,
	["roles"] = true,
	["role"] = true,
	["starter"] = true,
	["receipts"] = true,
	["vetPay"] = true,
	["vetTold"] = true,
	["lvTold"] = true,
	["offWins"] = true,
	["offKills"] = true,
	["reported"] = true,
	["maps"] = true,
	["settings"] = true
}
local v_u_42 = {
	["kit"] = true
}
local v_u_43 = {
	["view"] = true,
	["sensitivity"] = true,
	["fov"] = true,
	["volumes"] = true,
	["trajectory"] = true,
	["quality"] = true,
	["reducedMotion"] = true,
	["musicOn"] = true,
	["touchScale"] = true,
	["touchPhone"] = true,
	["touchTablet"] = true
}
local v_u_44 = {
	["level"] = true,
	["via"] = true,
	["at"] = true
}
local function v_u_49(p45) -- name: deepCopy
	-- upvalues: (copy) v_u_49
	if type(p45) ~= "table" then
		return p45
	end
	local v46 = {}
	for v47, v48 in p45 do
		v46[v47] = v_u_49(v48)
	end
	return v46
end
local function v_u_72(p50, p51, p52) -- name: readOwned
	-- upvalues: (copy) v_u_19, (copy) v_u_13, (copy) v_u_44
	local v53 = "grant"
	local v54 = p50.via
	if type(v54) == "string" and v_u_19[p50.via] then
		v53 = p50.via
	else
		local v55 = ("%*.via"):format(p51)
		table.insert(p52, v55)
	end
	local v56 = {}
	local v57 = p50.level
	local v58 = ("%*.level"):format(p51)
	local v59
	if type(v57) == "number" and (v57 == v57 and v57 ~= (1 / 0)) then
		v59 = v57 ~= (-1 / 0)
	else
		v59 = false
	end
	local v60
	if v59 then
		local v61 = math.floor(v57)
		local v62 = v_u_13
		v60 = math.clamp(v61, 1, v62)
		if v60 ~= v57 then
			table.insert(p52, v58)
		end
	else
		table.insert(p52, v58)
		v60 = 1
	end
	v56.level = v60
	v56.via = v53
	local v63 = p50.at
	local v64 = ("%*.at"):format(p51)
	local v65
	if v63 == nil then
		v65 = 0
	else
		local v66
		if type(v63) == "number" and (v63 == v63 and v63 ~= (1 / 0)) then
			v66 = v63 ~= (-1 / 0)
		else
			v66 = false
		end
		if v66 then
			local v67 = math.floor(v63)
			v65 = math.clamp(v67, 0, 1099511627776)
			if v65 ~= v63 then
				table.insert(p52, v64)
			end
		else
			table.insert(p52, v64)
			v65 = 0
		end
	end
	v56.at = v65
	for v68 in p50 do
		if type(v68) == "string" and v_u_44[v68] then
			continue
		end
		local v69 = "%*.%*"
		local v70
		if type(v68) == "string" then
			v70 = string.sub(v68, 1, 32)
		else
			v70 = ("[%*]"):format((type(v68)))
		end
		local v71 = v69:format(p51, v70)
		table.insert(p52, v71)
	end
	return v56
end
local function v_u_92(p73, p74, p75) -- name: readRoles
	-- upvalues: (copy) v_u_4, (copy) v_u_72
	local v76 = {}
	if p73 == nil then
		return v76
	end
	if type(p73) ~= "table" then
		table.insert(p74, "roles")
		return v76
	end
	local v77 = {}
	local v78 = {}
	for v79, v80 in p73 do
		local v81 = "roles.%*"
		local v82
		if type(v79) == "string" then
			v82 = string.sub(v79, 1, 32)
		else
			v82 = ("[%*]"):format((type(v79)))
		end
		local v83 = v81:format(v82)
		if p75 == nil then
			if type(v79) == "string" and (v_u_4.def(v79) ~= nil and type(v80) == "table") then
				v76[v79] = v_u_72(v80, v83, p74)
			else
				table.insert(p74, v83)
			end
		else
			local v84
			if type(v79) == "string" and (#v79 <= 24 and string.match(v79, "^%l[%l%d_]*$") ~= nil) then
				v84 = v_u_4.def(v79) == nil
			else
				v84 = false
			end
			if v84 and type(v80) == "table" then
				local v85 = {}
				local v86 = v_u_72(v80, v83, v85)
				if #v85 == 0 then
					v77[v79] = v86
					table.insert(v78, v79)
				elseif type(v79) == "string" and (v_u_4.def(v79) ~= nil and type(v80) == "table") then
					v76[v79] = v_u_72(v80, v83, p74)
				else
					table.insert(p74, v83)
				end
			elseif type(v79) == "string" and (v_u_4.def(v79) ~= nil and type(v80) == "table") then
				v76[v79] = v_u_72(v80, v83, p74)
			else
				table.insert(p74, v83)
			end
		end
	end
	if p75 ~= nil and #v78 > 0 then
		table.sort(v78)
		for v87 = 17, #v78 do
			v77[v78[v87]] = nil
			local v88 = "roles.%*"
			local v89 = v78[v87]
			local v90
			if type(v89) == "string" then
				v90 = string.sub(v89, 1, 32)
			else
				v90 = ("[%*]"):format((type(v89)))
			end
			local v91 = v88:format(v90)
			table.insert(p74, v91)
		end
		p75.roles = v77
	end
	return v76
end
function v_u_7.receiptKey(p93) -- name: receiptKey
	-- upvalues: (copy) v_u_15, (copy) v_u_2
	if type(p93) ~= "string" or #p93 == 0 then
		return nil
	end
	if #p93 <= v_u_15 and string.match(p93, "^[%w%-_]+$") ~= nil then
		return p93
	end
	local v94 = v_u_2.digest()
	v_u_2.str(v94, p93)
	return "h" .. v_u_2.hex(v94)
end
local function v_u_105(p95, p96) -- name: readReceipts
	-- upvalues: (copy) v_u_15, (copy) v_u_14
	local v97 = {}
	if p95 == nil then
		return v97
	end
	if type(p95) ~= "table" then
		table.insert(p96, "receipts")
		return v97
	end
	local v98 = {}
	local v99 = false
	for v100 in p95 do
		if type(v100) == "number" and (v100 >= 1 and v100 % 1 == 0) then
			table.insert(v98, v100)
		else
			v99 = true
		end
	end
	table.sort(v98)
	local v101 = {}
	for _, v102 in v98 do
		local v103 = p95[v102]
		local v104
		if type(v103) == "string" and (#v103 >= 1 and #v103 <= v_u_15) then
			v104 = string.match(v103, "^[%w%-_]+$") ~= nil
		else
			v104 = false
		end
		if v104 and not v101[v103] then
			v101[v103] = true
			table.insert(v97, v103)
		else
			v99 = true
		end
	end
	if v_u_14 < #v97 then
		v97 = table.move(v97, #v97 - v_u_14 + 1, #v97, 1, {})
		v99 = true
	end
	if v99 then
		table.insert(p96, "receipts")
	end
	return v97
end
local function v_u_170(p106, p107) -- name: readSettings
	-- upvalues: (copy) v_u_8, (copy) v_u_9, (copy) v_u_6, (copy) v_u_43
	local v108 = v_u_8.settings
	local v109 = {
		["view"] = nil,
		["sensitivity"] = nil,
		["fov"] = nil,
		["volumes"] = nil,
		["trajectory"] = nil,
		["quality"] = nil,
		["reducedMotion"] = nil,
		["musicOn"] = nil,
		["sensitivity"] = v108.sensitivity,
		["fov"] = v108.fov,
		["volumes"] = {},
		["trajectory"] = v108.trajectory,
		["quality"] = v108.quality,
		["reducedMotion"] = v108.reducedMotion,
		["musicOn"] = v108.musicOn
	}
	if p106 == nil then
		return v109
	end
	if type(p106) ~= "table" then
		table.insert(p107, "settings")
		return v109
	end
	if p106.view ~= nil then
		local v110 = v_u_9.view
		local v111 = p106.view
		local v112
		if type(v111) == "string" then
			v112 = table.find(v110, v111) ~= nil
		else
			v112 = false
		end
		if v112 then
			v109.view = p106.view
		else
			table.insert(p107, "settings.view")
		end
	end
	local v113 = p106.sensitivity
	local v114 = v_u_9.sensitivity
	local v115 = v108.sensitivity
	if v113 ~= nil then
		local v116
		if type(v113) == "number" and (v113 == v113 and v113 ~= (1 / 0)) then
			v116 = v113 ~= (-1 / 0)
		else
			v116 = false
		end
		if v116 then
			local v117 = v114.min
			local v118 = v114.max
			v115 = math.clamp(v113, v117, v118)
			if v115 ~= v113 then
				table.insert(p107, "settings.sensitivity")
			end
		else
			table.insert(p107, "settings.sensitivity")
		end
	end
	v109.sensitivity = v115
	local v119 = p106.fov
	local v120 = v_u_9.fov
	local v121 = v108.fov
	if v119 ~= nil then
		local v122
		if type(v119) == "number" and (v119 == v119 and v119 ~= (1 / 0)) then
			v122 = v119 ~= (-1 / 0)
		else
			v122 = false
		end
		if v122 then
			local v123 = v120.min
			local v124 = v120.max
			v121 = math.clamp(v119, v123, v124)
			if v121 ~= v119 then
				table.insert(p107, "settings.fov")
			end
		else
			table.insert(p107, "settings.fov")
		end
	end
	v109.fov = v121
	local v125, v126, v127, v128, v129, v130, v131, v132, v133, v134, v135, v136, v137, v138, v139, v140, v141, v142, v143, v144, v145
	if p106.volumes == nil then
		v125 = p106.trajectory
		v126 = v108.trajectory
		if type(v125) == "boolean" then
			v126 = v125
		elseif v125 ~= nil then
			table.insert(p107, "settings.trajectory")
		end
		v109.trajectory = v126
		if p106.quality ~= nil then
			v127 = v_u_9.quality
			v128 = p106.quality
			if type(v128) == "string" then
				v129 = table.find(v127, v128) ~= nil
			else
				v129 = false
			end
			if v129 then
				v109.quality = p106.quality
			else
				table.insert(p107, "settings.quality")
			end
		end
		v130 = p106.reducedMotion
		v131 = v108.reducedMotion
		if type(v130) == "boolean" then
			v131 = v130
		elseif v130 ~= nil then
			table.insert(p107, "settings.reducedMotion")
		end
		v109.reducedMotion = v131
		v132 = p106.musicOn
		v133 = v108.musicOn
		if type(v132) == "boolean" then
			v133 = v132
		elseif v132 ~= nil then
			table.insert(p107, "settings.musicOn")
		end
		v109.musicOn = v133
		if p106.touchScale ~= nil then
			v134 = p106.touchScale
			v135 = v_u_9.touchScale
			if v134 == nil then
				v136 = 1
			else
				if type(v134) == "number" and (v134 == v134 and v134 ~= (1 / 0)) then
					v137 = v134 ~= (-1 / 0)
				else
					v137 = false
				end
				if v137 then
					v138 = v135.min
					v139 = v135.max
					v136 = math.clamp(v134, v138, v139)
					if v136 ~= v134 then
						table.insert(p107, "settings.touchScale")
					end
				else
					table.insert(p107, "settings.touchScale")
					v136 = 1
				end
			end
			if v136 == 1 then
				v136 = nil
			end
			v109.touchScale = v136
		end
		for v167, v168 in { "touchPhone", "touchTablet" } do
			v140 = p106[v168]
			if v140 == nil then
				continue
			end
			v141 = v_u_6.clean(v140)
			if v141 ~= v140 then
				v142 = ("settings.%*"):format(v168)
				table.insert(p107, v142)
			end
			if v141 == "" then
				continue
			end
			v109[v168] = v141
		end
		for v169 in p106 do
			if type(v169) == "string" and v_u_43[v169] then
				continue
			end
			v143 = "settings.%*"
			if type(v169) == "string" then
				v144 = string.sub(v169, 1, 32)
			else
				v144 = ("[%*]"):format((type(v169)))
			end
			v145 = v143:format(v144)
			table.insert(p107, v145)
		end
		return v109
	else
		local v149 = p106.volumes
		if type(v149) == "table" then
			for v150, v151 in p106.volumes do
				local v152 = "settings.volumes.%*"
				local v153
				if type(v150) == "string" then
					v153 = string.sub(v150, 1, 32)
				else
					v153 = ("[%*]"):format((type(v150)))
				end
				local v154 = v152:format(v153)
				local v155 = v_u_9.volumeKeys
				local v156
				if type(v150) == "string" then
					v156 = table.find(v155, v150) ~= nil
				else
					v156 = false
				end
				if v156 then
					local v157
					if type(v151) == "number" and (v151 == v151 and v151 ~= (1 / 0)) then
						v157 = v151 ~= (-1 / 0)
					else
						v157 = false
					end
					if v157 then
						local v158 = v109.volumes
						local v159 = v_u_9.volume
						local v160
						if v151 == nil then
							v160 = 1
						else
							local v161
							if type(v151) == "number" and (v151 == v151 and v151 ~= (1 / 0)) then
								v161 = v151 ~= (-1 / 0)
							else
								v161 = false
							end
							if v161 then
								local v162 = v159.min
								local v163 = v159.max
								v160 = math.clamp(v151, v162, v163)
								if v160 ~= v151 then
									table.insert(p107, v154)
								end
							else
								table.insert(p107, v154)
								v160 = 1
							end
						end
						v158[v150] = v160
					else
						table.insert(p107, v154)
					end
				else
					table.insert(p107, v154)
				end
			end
			v125 = p106.trajectory
			v126 = v108.trajectory
			if type(v125) == "boolean" then
				v126 = v125
			elseif v125 ~= nil then
				table.insert(p107, "settings.trajectory")
			end
			v109.trajectory = v126
			if p106.quality ~= nil then
				v127 = v_u_9.quality
				v128 = p106.quality
				if type(v128) == "string" then
					v129 = table.find(v127, v128) ~= nil
				else
					v129 = false
				end
				if v129 then
					v109.quality = p106.quality
				else
					table.insert(p107, "settings.quality")
				end
			end
			v130 = p106.reducedMotion
			v131 = v108.reducedMotion
			if type(v130) == "boolean" then
				v131 = v130
			elseif v130 ~= nil then
				table.insert(p107, "settings.reducedMotion")
			end
			v109.reducedMotion = v131
			v132 = p106.musicOn
			v133 = v108.musicOn
			if type(v132) == "boolean" then
				v133 = v132
			elseif v132 ~= nil then
				table.insert(p107, "settings.musicOn")
			end
			v109.musicOn = v133
			if p106.touchScale ~= nil then
				v134 = p106.touchScale
				v135 = v_u_9.touchScale
				if v134 == nil then
					v136 = 1
				else
					if type(v134) == "number" and (v134 == v134 and v134 ~= (1 / 0)) then
						v137 = v134 ~= (-1 / 0)
					else
						v137 = false
					end
					if v137 then
						v138 = v135.min
						v139 = v135.max
						v136 = math.clamp(v134, v138, v139)
						if v136 ~= v134 then
							table.insert(p107, "settings.touchScale")
						end
					else
						table.insert(p107, "settings.touchScale")
						v136 = 1
					end
				end
				if v136 == 1 then
					v136 = nil
				end
				v109.touchScale = v136
			end
			for v167, v168 in { "touchPhone", "touchTablet" } do
				v140 = p106[v168]
				if v140 == nil then
					continue
				end
				v141 = v_u_6.clean(v140)
				if v141 ~= v140 then
					v142 = ("settings.%*"):format(v168)
					table.insert(p107, v142)
				end
				if v141 == "" then
					continue
				end
				v109[v168] = v141
			end
			for v169 in p106 do
				if type(v169) == "string" and v_u_43[v169] then
					continue
				end
				v143 = "settings.%*"
				if type(v169) == "string" then
					v144 = string.sub(v169, 1, 32)
				else
					v144 = ("[%*]"):format((type(v169)))
				end
				v145 = v143:format(v144)
				table.insert(p107, v145)
			end
			return v109
		else
			table.insert(p107, "settings.volumes")
			v125 = p106.trajectory
			v126 = v108.trajectory
			if type(v125) == "boolean" then
				v126 = v125
			elseif v125 ~= nil then
				table.insert(p107, "settings.trajectory")
			end
			v109.trajectory = v126
			if p106.quality ~= nil then
				v127 = v_u_9.quality
				v128 = p106.quality
				if type(v128) == "string" then
					v129 = table.find(v127, v128) ~= nil
				else
					v129 = false
				end
				if v129 then
					v109.quality = p106.quality
				else
					table.insert(p107, "settings.quality")
				end
			end
			v130 = p106.reducedMotion
			v131 = v108.reducedMotion
			if type(v130) == "boolean" then
				v131 = v130
			elseif v130 ~= nil then
				table.insert(p107, "settings.reducedMotion")
			end
			v109.reducedMotion = v131
			v132 = p106.musicOn
			v133 = v108.musicOn
			if type(v132) == "boolean" then
				v133 = v132
			elseif v132 ~= nil then
				table.insert(p107, "settings.musicOn")
			end
			v109.musicOn = v133
			if p106.touchScale ~= nil then
				v134 = p106.touchScale
				v135 = v_u_9.touchScale
				if v134 == nil then
					v136 = 1
				else
					if type(v134) == "number" and (v134 == v134 and v134 ~= (1 / 0)) then
						v137 = v134 ~= (-1 / 0)
					else
						v137 = false
					end
					if v137 then
						v138 = v135.min
						v139 = v135.max
						v136 = math.clamp(v134, v138, v139)
						if v136 ~= v134 then
							table.insert(p107, "settings.touchScale")
						end
					else
						table.insert(p107, "settings.touchScale")
						v136 = 1
					end
				end
				if v136 == 1 then
					v136 = nil
				end
				v109.touchScale = v136
			end
			for v167, v168 in { "touchPhone", "touchTablet" } do
				v140 = p106[v168]
				if v140 == nil then
					continue
				end
				v141 = v_u_6.clean(v140)
				if v141 ~= v140 then
					v142 = ("settings.%*"):format(v168)
					table.insert(p107, v142)
				end
				if v141 == "" then
					continue
				end
				v109[v168] = v141
			end
			for v169 in p106 do
				if type(v169) == "string" and v_u_43[v169] then
					continue
				end
				v143 = "settings.%*"
				if type(v169) == "string" then
					v144 = string.sub(v169, 1, 32)
				else
					v144 = ("[%*]"):format((type(v169)))
				end
				v145 = v143:format(v144)
				table.insert(p107, v145)
			end
			return v109
		end
	end
end
local function v_u_177(p171) -- name: newestReported
	table.sort(p171, function(p172, p173)
		if p172.at == p173.at then
			return p172.key < p173.key
		else
			return p172.at > p173.at
		end
	end)
	local v174 = #p171
	local v175 = {}
	for v176 = 1, math.min(v174, 64) do
		v175[p171[v176].key] = p171[v176].at
	end
	if next(v175) == nil then
		return nil
	else
		return v175
	end
end
local function v_u_185(p178, p179) -- name: readReported
	-- upvalues: (copy) v_u_177
	if p178 == nil then
		return nil
	end
	if type(p178) ~= "table" then
		table.insert(p179, "reported")
		return nil
	end
	local v180 = {}
	local v181 = false
	for v182, v183 in p178 do
		if type(v182) == "string" and (#v182 <= 20 and string.match(v182, "^[1-9]%d*$")) then
			local v184
			if type(v183) == "number" and (v183 == v183 and v183 ~= (1 / 0)) then
				v184 = v183 ~= (-1 / 0)
			else
				v184 = false
			end
			if v184 then
				if v183 % 1 == 0 and v183 >= 1 then
					v184 = v183 <= 1099511627776
				else
					v184 = false
				end
			end
			if v184 then
				table.insert(v180, {
					["key"] = v182,
					["at"] = v183
				})
			else
				v181 = true
			end
		else
			v181 = true
		end
	end
	if v181 or #v180 > 64 then
		table.insert(p179, "reported")
	end
	return v_u_177(v180)
end
local function v_u_196(p186, p187) -- name: readMaps
	-- upvalues: (copy) v_u_12
	if p186 == nil then
		return nil
	end
	if type(p186) ~= "table" then
		table.insert(p187, "maps")
		return nil
	end
	local v188 = {}
	local v189 = false
	for v190 in p186 do
		if type(v190) == "number" and (v190 >= 1 and v190 % 1 == 0) then
			table.insert(v188, v190)
		else
			v189 = true
		end
	end
	table.sort(v188)
	local v191 = {}
	local v192 = {}
	for _, v193 in v188 do
		local v194 = p186[v193]
		local v195
		if type(v194) == "string" and #v194 <= v_u_12.idMax then
			v195 = string.match(v194, "^%l[%l%d_]*$") ~= nil
		else
			v195 = false
		end
		if v195 and (not v191[v194] and #v192 < v_u_12.kept) then
			v191[v194] = true
			table.insert(v192, v194)
		else
			v189 = true
		end
	end
	if v189 then
		table.insert(p187, "maps")
	end
	return v192
end
local function v_u_275(p197, p198, p199) -- name: clean
	-- upvalues: (copy) v_u_7, (copy) v_u_10, (copy) v_u_11, (copy) v_u_92, (copy) v_u_4, (copy) v_u_105, (copy) v_u_170, (copy) v_u_185, (copy) v_u_196, (copy) v_u_41, (copy) v_u_42
	local v200 = p199 and {} or nil
	local v201 = {
		["v"] = v_u_7.VERSION
	}
	local v202 = p197.wins
	local v203 = v_u_10
	local v204
	if v202 == nil then
		v204 = 0
	else
		local v205
		if type(v202) == "number" and (v202 == v202 and v202 ~= (1 / 0)) then
			v205 = v202 ~= (-1 / 0)
		else
			v205 = false
		end
		if v205 then
			local v206 = math.floor(v202)
			v204 = math.clamp(v206, 0, v203)
			if v204 ~= v202 then
				table.insert(p198, "wins")
			end
		else
			table.insert(p198, "wins")
			v204 = 0
		end
	end
	v201.wins = v204
	local v207 = p197.kills
	local v208 = v_u_10
	local v209
	if v207 == nil then
		v209 = 0
	else
		local v210
		if type(v207) == "number" and (v207 == v207 and v207 ~= (1 / 0)) then
			v210 = v207 ~= (-1 / 0)
		else
			v210 = false
		end
		if v210 then
			local v211 = math.floor(v207)
			v209 = math.clamp(v211, 0, v208)
			if v209 ~= v207 then
				table.insert(p198, "kills")
			end
		else
			table.insert(p198, "kills")
			v209 = 0
		end
	end
	v201.kills = v209
	local v212 = p197.games
	local v213 = v_u_10
	local v214
	if v212 == nil then
		v214 = 0
	else
		local v215
		if type(v212) == "number" and (v212 == v212 and v212 ~= (1 / 0)) then
			v215 = v212 ~= (-1 / 0)
		else
			v215 = false
		end
		if v215 then
			local v216 = math.floor(v212)
			v214 = math.clamp(v216, 0, v213)
			if v214 ~= v212 then
				table.insert(p198, "games")
			end
		else
			table.insert(p198, "games")
			v214 = 0
		end
	end
	v201.games = v214
	local v217 = p197.bestPlace
	local v218 = v_u_11
	local v219
	if v217 == nil then
		v219 = 0
	else
		local v220
		if type(v217) == "number" and (v217 == v217 and v217 ~= (1 / 0)) then
			v220 = v217 ~= (-1 / 0)
		else
			v220 = false
		end
		if v220 then
			local v221 = math.floor(v217)
			v219 = math.clamp(v221, 0, v218)
			if v219 ~= v217 then
				table.insert(p198, "bestPlace")
			end
		else
			table.insert(p198, "bestPlace")
			v219 = 0
		end
	end
	v201.bestPlace = v219
	local v222 = p197.lastPlace
	local v223 = v_u_11
	local v224
	if v222 == nil then
		v224 = 0
	else
		local v225
		if type(v222) == "number" and (v222 == v222 and v222 ~= (1 / 0)) then
			v225 = v222 ~= (-1 / 0)
		else
			v225 = false
		end
		if v225 then
			local v226 = math.floor(v222)
			v224 = math.clamp(v226, 0, v223)
			if v224 ~= v222 then
				table.insert(p198, "lastPlace")
			end
		else
			table.insert(p198, "lastPlace")
			v224 = 0
		end
	end
	v201.lastPlace = v224
	local v227 = p197.lastOf
	local v228 = v_u_11
	local v229
	if v227 == nil then
		v229 = 0
	else
		local v230
		if type(v227) == "number" and (v227 == v227 and v227 ~= (1 / 0)) then
			v230 = v227 ~= (-1 / 0)
		else
			v230 = false
		end
		if v230 then
			local v231 = math.floor(v227)
			v229 = math.clamp(v231, 0, v228)
			if v229 ~= v227 then
				table.insert(p198, "lastOf")
			end
		else
			table.insert(p198, "lastOf")
			v229 = 0
		end
	end
	v201.lastOf = v229
	local v232 = p197.lastAt
	local v233
	if v232 == nil then
		v233 = 0
	else
		local v234
		if type(v232) == "number" and (v232 == v232 and v232 ~= (1 / 0)) then
			v234 = v232 ~= (-1 / 0)
		else
			v234 = false
		end
		if v234 then
			local v235 = math.floor(v232)
			v233 = math.clamp(v235, 0, 1099511627776)
			if v233 ~= v232 then
				table.insert(p198, "lastAt")
			end
		else
			table.insert(p198, "lastAt")
			v233 = 0
		end
	end
	v201.lastAt = v233
	local v236 = p197.coins
	local v237 = v_u_10
	local v238
	if v236 == nil then
		v238 = 0
	else
		local v239
		if type(v236) == "number" and (v236 == v236 and v236 ~= (1 / 0)) then
			v239 = v236 ~= (-1 / 0)
		else
			v239 = false
		end
		if v239 then
			local v240 = math.floor(v236)
			v238 = math.clamp(v240, 0, v237)
			if v238 ~= v236 then
				table.insert(p198, "coins")
			end
		else
			table.insert(p198, "coins")
			v238 = 0
		end
	end
	v201.coins = v238
	local v241 = p197.earned
	local v242 = v_u_10
	local v243
	if v241 == nil then
		v243 = 0
	else
		local v244
		if type(v241) == "number" and (v241 == v241 and v241 ~= (1 / 0)) then
			v244 = v241 ~= (-1 / 0)
		else
			v244 = false
		end
		if v244 then
			local v245 = math.floor(v241)
			v243 = math.clamp(v245, 0, v242)
			if v243 ~= v241 then
				table.insert(p198, "earned")
			end
		else
			table.insert(p198, "earned")
			v243 = 0
		end
	end
	v201.earned = v243
	v201.roles = v_u_92(p197.roles, p198, v200)
	local v246 = p197.role
	local v247
	if v246 == nil or v246 == "" then
		v247 = ""
	else
		local v248 = v_u_4.def(v246)
		if v248 == nil then
			if v200 == nil then
				table.insert(p198, "role")
				v247 = ""
			else
				local v249
				if type(v246) == "string" and (#v246 <= 24 and string.match(v246, "^%l[%l%d_]*$") ~= nil) then
					v249 = v_u_4.def(v246) == nil
				else
					v249 = false
				end
				if v249 then
					v200.role = v246
					v247 = ""
				else
					table.insert(p198, "role")
					v247 = ""
				end
			end
		else
			v247 = v248.id
		end
	end
	v201.role = v247
	local v250 = p197.starter
	if type(v250) ~= "boolean" then
		if v250 == nil then
			v250 = false
		else
			table.insert(p198, "starter")
			v250 = false
		end
	end
	v201.starter = v250
	v201.receipts = v_u_105(p197.receipts, p198)
	local v251 = p197.vetPay
	local v252 = v_u_10
	local v253
	if v251 == nil then
		v253 = 0
	else
		local v254
		if type(v251) == "number" and (v251 == v251 and v251 ~= (1 / 0)) then
			v254 = v251 ~= (-1 / 0)
		else
			v254 = false
		end
		if v254 then
			local v255 = math.floor(v251)
			v253 = math.clamp(v255, 0, v252)
			if v253 ~= v251 then
				table.insert(p198, "vetPay")
			end
		else
			table.insert(p198, "vetPay")
			v253 = 0
		end
	end
	v201.vetPay = v253
	local v256 = p197.vetTold
	if type(v256) ~= "boolean" then
		if v256 == nil then
			v256 = true
		else
			table.insert(p198, "vetTold")
			v256 = true
		end
	end
	v201.vetTold = v256
	local v257 = p197.lvTold
	if type(v257) ~= "boolean" then
		if v257 == nil then
			v257 = true
		else
			table.insert(p198, "lvTold")
			v257 = true
		end
	end
	v201.lvTold = v257
	v201.settings = v_u_170(p197.settings, p198)
	local v258 = p197.offWins
	local v259 = v201.wins
	local v260
	if v258 == nil then
		v260 = nil
	else
		local v261 = v_u_10
		local v262
		if v258 == nil then
			v262 = 0
		else
			local v263
			if type(v258) == "number" and (v258 == v258 and v258 ~= (1 / 0)) then
				v263 = v258 ~= (-1 / 0)
			else
				v263 = false
			end
			if v263 then
				local v264 = math.floor(v258)
				v262 = math.clamp(v264, 0, v261)
				if v262 ~= v258 then
					table.insert(p198, "offWins")
				end
			else
				table.insert(p198, "offWins")
				v262 = 0
			end
		end
		v260 = math.min(v262, v259)
		if v260 <= 0 then
			v260 = nil
		end
	end
	v201.offWins = v260
	local v265 = p197.offKills
	local v266 = v201.kills
	local v267
	if v265 == nil then
		v267 = nil
	else
		local v268 = v_u_10
		local v269
		if v265 == nil then
			v269 = 0
		else
			local v270
			if type(v265) == "number" and (v265 == v265 and v265 ~= (1 / 0)) then
				v270 = v265 ~= (-1 / 0)
			else
				v270 = false
			end
			if v270 then
				local v271 = math.floor(v265)
				v269 = math.clamp(v271, 0, v268)
				if v269 ~= v265 then
					table.insert(p198, "offKills")
				end
			else
				table.insert(p198, "offKills")
				v269 = 0
			end
		end
		v267 = math.min(v269, v266)
		if v267 <= 0 then
			v267 = nil
		end
	end
	v201.offKills = v267
	v201.reported = v_u_185(p197.reported, p198)
	v201.maps = v_u_196(p197.maps, p198)
	if v200 ~= nil and (v200.roles ~= nil or v200.role ~= nil) then
		v201.future = v200
	end
	if v201.games < v201.wins then
		v201.games = v201.wins
		table.insert(p198, "games")
	end
	if v201.lastPlace > v201.lastOf then
		v201.lastPlace = v201.lastOf
		table.insert(p198, "lastPlace")
	end
	if v201.lastPlace > 0 and (v201.bestPlace == 0 or v201.bestPlace > v201.lastPlace) then
		v201.bestPlace = v201.lastPlace
		table.insert(p198, "bestPlace")
	end
	if not v201.starter then
		for _, v272 in v201.roles do
			if v272.via ~= "starter" then
				continue
			end
			v201.starter = true
			table.insert(p198, "starter")
		end
	end
	for v273 in p197 do
		if type(v273) == "string" and (v_u_41[v273] or v_u_42[v273]) then
			continue
		end
		local v274
		if type(v273) == "string" then
			v274 = string.sub(v273, 1, 32)
		else
			v274 = ("[%*]"):format((type(v273)))
		end
		table.insert(p198, v274)
	end
	return v201
end
function v_u_7.key(p276) -- name: key
	-- upvalues: (copy) v_u_3
	return v_u_3.keyPrefix .. string.format("%d", p276)
end
function v_u_7.new() -- name: new
	-- upvalues: (copy) v_u_49, (copy) v_u_8
	return v_u_49(v_u_8)
end
function v_u_7.copy(p277) -- name: copy
	-- upvalues: (copy) v_u_49
	return v_u_49(p277)
end
function v_u_7.read(p278) -- name: read
	-- upvalues: (copy) v_u_7, (copy) v_u_38, (copy) v_u_275
	if p278 == nil then
		return v_u_7.new(), nil
	elseif type(p278) == "table" then
		local v279 = {}
		local v280 = p278.v
		if v280 == nil then
			v280 = 0
		else
			local v281
			if type(v280) == "number" and (v280 == v280 and v280 ~= (1 / 0)) then
				v281 = v280 ~= (-1 / 0)
			else
				v281 = false
			end
			if v281 then
				if v280 % 1 == 0 and v280 >= 0 then
					v281 = v280 <= (1 / 0)
				else
					v281 = false
				end
			end
			if not v281 then
				table.insert(v279, "v")
				v280 = 0
			end
		end
		if v_u_7.VERSION < v280 then
			return nil, "Newer"
		else
			local v282
			if v280 == v_u_7.VERSION then
				v282 = true
			else
				v282 = false
			end
			while v280 < v_u_7.VERSION do
				local v283 = v_u_38[v280]
				if v283 == nil then
					error((("Logic/Profile: no upgrade from version %*"):format(v280)))
				end
				p278 = v283(p278)
				v280 = v280 + 1
			end
			local v284 = v_u_275(p278, v279, v282)
			if #v279 > 0 then
				return v284, ("fixed %*"):format((table.concat(v279, ", ")))
			else
				return v284, nil
			end
		end
	else
		return v_u_7.new(), ("not a profile (%*): reset"):format((type(p278)))
	end
end
function v_u_7.clean(p285) -- name: clean
	-- upvalues: (copy) v_u_275, (copy) v_u_7
	local v286 = {}
	return v_u_275(v_u_7.encode(p285), v286, true), v286
end
function v_u_7.encode(p287) -- name: encode
	-- upvalues: (copy) v_u_49
	local v288 = v_u_49(p287)
	local v289 = v288.future
	if v289 ~= nil then
		v288.future = nil
		if v289.roles ~= nil then
			local v290 = v288.roles
			if type(v290) == "table" then
				for v291, v292 in v289.roles do
					if v288.roles[v291] ~= nil then
						continue
					end
					v288.roles[v291] = v292
				end
			end
		end
		if v289.role ~= nil and (v288.role == nil or v288.role == "") then
			v288.role = v289.role
		end
	end
	return v288
end
local function v_u_302(p293) -- name: checkVolumes
	-- upvalues: (copy) v_u_9
	if type(p293) ~= "table" then
		return nil
	end
	local v294 = 0
	local v295 = {}
	for v296, v297 in p293 do
		v294 = v294 + 1
		if #v_u_9.volumeKeys < v294 then
			return nil
		end
		local v298 = v_u_9.volumeKeys
		local v299
		if type(v296) == "string" then
			v299 = table.find(v298, v296) ~= nil
		else
			v299 = false
		end
		if not v299 then
			return nil
		end
		local v300 = v_u_9.volume
		local v301
		if type(v297) == "number" and (v297 == v297 and v297 ~= (1 / 0)) then
			v301 = v297 ~= (-1 / 0)
		else
			v301 = false
		end
		if v301 then
			if v300.min <= v297 then
				v301 = v297 <= v300.max
			else
				v301 = false
			end
		end
		if not v301 then
			return nil
		end
		v295[v296] = v297
	end
	return v295
end
function v_u_7.checkSettings(p303) -- name: checkSettings
	-- upvalues: (copy) v_u_3, (copy) v_u_9, (copy) v_u_302, (copy) v_u_6
	local v304 = {}
	local v305 = {}
	if type(p303) ~= "table" then
		return v304, { "payload" }
	end
	local v306 = 0
	for _ in p303 do
		v306 = v306 + 1
	end
	if v_u_3.maxSettingsKeys < v306 then
		return v304, { "payload" }
	end
	for v307, v308 in p303 do
		local v309 = false
		if v307 == "view" then
			local v310 = v_u_9.view
			if type(v308) == "string" then
				v309 = table.find(v310, v308) ~= nil
			else
				v309 = false
			end
			if v309 then
				v304.view = v308
			end
		elseif v307 == "sensitivity" then
			local v311 = v_u_9.sensitivity
			if type(v308) == "number" and (v308 == v308 and v308 ~= (1 / 0)) then
				v309 = v308 ~= (-1 / 0)
			else
				v309 = false
			end
			if v309 then
				if v311.min <= v308 then
					v309 = v308 <= v311.max
				else
					v309 = false
				end
			end
			if v309 then
				v304.sensitivity = v308
			end
		elseif v307 == "fov" then
			local v312 = v_u_9.fov
			if type(v308) == "number" and (v308 == v308 and v308 ~= (1 / 0)) then
				v309 = v308 ~= (-1 / 0)
			else
				v309 = false
			end
			if v309 then
				if v312.min <= v308 then
					v309 = v308 <= v312.max
				else
					v309 = false
				end
			end
			if v309 then
				v304.fov = v308
			end
		elseif v307 == "volumes" then
			local v313 = v_u_302(v308)
			v309 = v313 ~= nil
			v304.volumes = v313
		elseif v307 == "trajectory" then
			v309 = type(v308) == "boolean"
			if v309 then
				v304.trajectory = v308
			end
		elseif v307 == "quality" then
			local v314 = v_u_9.quality
			if type(v308) == "string" then
				v309 = table.find(v314, v308) ~= nil
			else
				v309 = false
			end
			if v309 then
				v304.quality = v308
			end
		elseif v307 == "reducedMotion" then
			v309 = type(v308) == "boolean"
			if v309 then
				v304.reducedMotion = v308
			end
		elseif v307 == "musicOn" then
			v309 = type(v308) == "boolean"
			if v309 then
				v304.musicOn = v308
			end
		elseif v307 == "touchScale" then
			local v315 = v_u_9.touchScale
			if type(v308) == "number" and (v308 == v308 and v308 ~= (1 / 0)) then
				v309 = v308 ~= (-1 / 0)
			else
				v309 = false
			end
			if v309 then
				if v315.min <= v308 then
					v309 = v308 <= v315.max
				else
					v309 = false
				end
			end
			if v309 then
				v304.touchScale = v308
			end
		elseif v307 == "touchPhone" or v307 == "touchTablet" then
			local v316 = v_u_6.accept(v308)
			v309 = v316 ~= nil
			if v316 ~= nil then
				if v307 == "touchPhone" then
					v304.touchPhone = v316
				else
					v304.touchTablet = v316
				end
			end
		end
		if v309 then
			continue
		end
		local v317
		if type(v307) == "string" then
			v317 = string.sub(v307, 1, 32)
		else
			v317 = ("[%*]"):format((type(v307)))
		end
		table.insert(v305, v317)
	end
	table.sort(v305)
	return v304, v305
end
function v_u_7.hasChanges(p318) -- name: hasChanges
	return next(p318) ~= nil
end
function v_u_7.setSettings(p319, p320) -- name: setSettings
	if p320.view ~= nil then
		p319.view = p320.view
	end
	if p320.sensitivity ~= nil then
		p319.sensitivity = p320.sensitivity
	end
	if p320.fov ~= nil then
		p319.fov = p320.fov
	end
	local v321 = p320.volumes
	if v321 ~= nil then
		for v322, v323 in v321 do
			p319.volumes[v322] = v323
		end
	end
	if p320.trajectory ~= nil then
		p319.trajectory = p320.trajectory
	end
	if p320.quality ~= nil then
		p319.quality = p320.quality
	end
	if p320.reducedMotion ~= nil then
		p319.reducedMotion = p320.reducedMotion
	end
	if p320.musicOn ~= nil then
		p319.musicOn = p320.musicOn
	end
	if p320.touchScale ~= nil then
		local v324
		if p320.touchScale == 1 then
			v324 = nil
		else
			v324 = p320.touchScale
		end
		p319.touchScale = v324
	end
	if p320.touchPhone ~= nil then
		local v325
		if p320.touchPhone == "" then
			v325 = nil
		else
			v325 = p320.touchPhone
		end
		p319.touchPhone = v325
	end
	if p320.touchTablet ~= nil then
		local v326
		if p320.touchTablet == "" then
			v326 = nil
		else
			v326 = p320.touchTablet
		end
		p319.touchTablet = v326
	end
end
function v_u_7.checkResult(p327) -- name: checkResult
	-- upvalues: (copy) v_u_11, (copy) v_u_1
	if type(p327) ~= "table" then
		return false, "result"
	end
	local v328 = p327.of
	local v329 = v_u_11
	local v330
	if type(v328) == "number" and (v328 == v328 and v328 ~= (1 / 0)) then
		v330 = v328 ~= (-1 / 0)
	else
		v330 = false
	end
	if v330 then
		if v328 % 1 == 0 and v328 >= 1 then
			v330 = v328 <= v329
		else
			v330 = false
		end
	end
	if not v330 then
		return false, "of"
	end
	local v331 = p327.place
	local v332 = p327.of
	local v333
	if type(v331) == "number" and (v331 == v331 and v331 ~= (1 / 0)) then
		v333 = v331 ~= (-1 / 0)
	else
		v333 = false
	end
	if v333 then
		if v331 % 1 == 0 and v331 >= 1 then
			v333 = v331 <= v332
		else
			v333 = false
		end
	end
	if not v333 then
		return false, "place"
	end
	local v334 = p327.kills
	local v335 = v_u_11
	local v336
	if type(v334) == "number" and (v334 == v334 and v334 ~= (1 / 0)) then
		v336 = v334 ~= (-1 / 0)
	else
		v336 = false
	end
	if v336 then
		if v334 % 1 == 0 and v334 >= 0 then
			v336 = v334 <= v335
		else
			v336 = false
		end
	end
	if not v336 then
		return false, "kills"
	end
	local v337 = p327.won
	if type(v337) ~= "boolean" or p327.won and p327.place ~= 1 then
		return false, "won"
	end
	local v338 = p327.at
	local v339
	if type(v338) == "number" and (v338 == v338 and v338 ~= (1 / 0)) then
		v339 = v338 ~= (-1 / 0)
	else
		v339 = false
	end
	if v339 then
		if v338 % 1 == 0 and v338 >= 1 then
			v339 = v338 <= 1099511627776
		else
			v339 = false
		end
	end
	if not v339 then
		return false, "at"
	end
	if p327.coins ~= nil then
		local v340 = p327.coins
		local v341 = v_u_1.maxPerMatch
		local v342
		if type(v340) == "number" and (v340 == v340 and v340 ~= (1 / 0)) then
			v342 = v340 ~= (-1 / 0)
		else
			v342 = false
		end
		if v342 then
			if v340 % 1 == 0 and v340 >= 0 then
				v342 = v340 <= v341
			else
				v342 = false
			end
		end
		if not v342 then
			return false, "coins"
		end
	end
	if p327.off ~= nil then
		local v343 = p327.off
		if type(v343) ~= "boolean" then
			return false, "off"
		end
	end
	return true, nil
end
function v_u_7.recordMatch(p344, p345) -- name: recordMatch
	-- upvalues: (copy) v_u_7, (copy) v_u_10
	local v346, v347 = v_u_7.checkResult(p345)
	if not v346 then
		return false, v347
	end
	if p345.at <= p344.lastAt then
		return false, "Recorded"
	end
	local v348 = p344.games + 1
	local v349 = v_u_10
	p344.games = math.min(v348, v349)
	local v350 = p344.kills + p345.kills
	local v351 = v_u_10
	p344.kills = math.min(v350, v351)
	if p345.won then
		local v352 = p344.wins + 1
		local v353 = v_u_10
		p344.wins = math.min(v352, v353)
	end
	if p345.off then
		if p345.kills > 0 then
			local v354 = (p344.offKills or 0) + p345.kills
			local v355 = p344.kills
			p344.offKills = math.min(v354, v355)
		end
		if p345.won then
			local v356 = (p344.offWins or 0) + 1
			local v357 = p344.wins
			p344.offWins = math.min(v356, v357)
		end
	end
	if p344.bestPlace == 0 or p345.place < p344.bestPlace then
		p344.bestPlace = p345.place
	end
	p344.lastPlace = p345.place
	p344.lastOf = p345.of
	p344.lastAt = p345.at
	local v358 = p345.coins or 0
	local v359 = p344.coins + v358
	local v360 = v_u_10
	p344.coins = math.min(v359, v360)
	local v361 = p344.earned + v358
	local v362 = v_u_10
	p344.earned = math.min(v361, v362)
	return true, nil
end
function v_u_7.select(p363, p364) -- name: select
	-- upvalues: (copy) v_u_4
	local v365 = v_u_4.def(p364)
	if p364 ~= "" and v365 == nil then
		return false
	end
	p363.role = not v365 and "" or v365.id
	local v366 = p363.future
	if v366 then
		v366.role = nil
	end
	return true
end
function v_u_7.buyCoins(p367, p368, p369, p370) -- name: buyCoins
	-- upvalues: (copy) v_u_4, (copy) v_u_10, (copy) v_u_17, (copy) v_u_18
	local v371 = v_u_4.def(p368)
	if v371 ~= nil then
		local v372 = v_u_10
		local v373
		if type(p369) == "number" and (p369 == p369 and p369 ~= (1 / 0)) then
			v373 = p369 ~= (-1 / 0)
		else
			v373 = false
		end
		if v373 then
			if p369 % 1 == 0 and p369 >= 0 then
				v373 = p369 <= v372
			else
				v373 = false
			end
		end
		if v373 then
			if p367.roles[v371.id] ~= nil or v371.id == v_u_17 then
				return false, "Owned"
			end
			if v371.coins == nil then
				return false, "RobuxOnly"
			end
			if p367.coins < p369 then
				return false, "NoCoins"
			end
			p367.coins = p367.coins - p369
			local v374 = v371.id
			local v375 = p367.roles
			local v376 = {
				["level"] = nil,
				["via"] = "coins",
				["at"] = nil,
				["level"] = v_u_18
			}
			local v377
			if type(p370) == "number" and (p370 == p370 and p370 ~= (1 / 0)) then
				v377 = p370 ~= (-1 / 0)
			else
				v377 = false
			end
			if v377 then
				if p370 % 1 == 0 and p370 >= 0 then
					v377 = p370 <= 1099511627776
				else
					v377 = false
				end
			end
			v376.at = not v377 and 0 or p370
			v375[v374] = v376
			return true, nil
		end
	end
	return false, "BadRequest"
end
function v_u_7.provide(p378, p379) -- name: provide
	-- upvalues: (copy) v_u_10, (copy) v_u_17
	local v380 = v_u_10
	local v381
	if type(p379) == "number" and (p379 == p379 and p379 ~= (1 / 0)) then
		v381 = p379 ~= (-1 / 0)
	else
		v381 = false
	end
	if v381 then
		if p379 % 1 == 0 and p379 >= 1 then
			v381 = p379 <= v380
		else
			v381 = false
		end
	end
	if not v381 then
		return 0
	end
	local v382 = p378.starter
	if v382 then
		local v383 = p378.roles[v_u_17]
		if v383 == nil or v383.via ~= "starter" then
			v382 = false
		else
			for v384, v385 in p378.roles do
				if v384 == v_u_17 or v385.via ~= "starter" then
					continue
				end
				v382 = false
			end
			v382 = true
		end
	end
	if p378.starter and not v382 then
		return 0
	end
	local v386 = p378.coins
	local v387 = p378.coins + p379
	local v388 = v_u_10
	p378.coins = math.min(v387, v388)
	p378.starter = true
	if v382 then
		p378.roles[v_u_17].via = "grant"
	end
	return p378.coins - v386
end
function v_u_7.levelUp(p389, p390, p391, p392) -- name: levelUp
	-- upvalues: (copy) v_u_4, (copy) v_u_13, (copy) v_u_10, (copy) v_u_17, (copy) v_u_18
	local v393 = v_u_4.def(p390)
	if v393 ~= nil then
		local v394 = v_u_13
		local v395
		if type(p391) == "number" and (p391 == p391 and p391 ~= (1 / 0)) then
			v395 = p391 ~= (-1 / 0)
		else
			v395 = false
		end
		if v395 then
			if p391 % 1 == 0 and p391 >= 2 then
				v395 = p391 <= v394
			else
				v395 = false
			end
		end
		if v395 then
			local v396 = v_u_10
			local v397
			if type(p392) == "number" and (p392 == p392 and p392 ~= (1 / 0)) then
				v397 = p392 ~= (-1 / 0)
			else
				v397 = false
			end
			if v397 then
				if p392 % 1 == 0 and p392 >= 0 then
					v397 = p392 <= v396
				else
					v397 = false
				end
			end
			if v397 then
				local v398 = p389.roles[v393.id]
				local v399 = v398 == nil and v393.id == v_u_17 and {
					["level"] = nil,
					["via"] = "grant",
					["at"] = 0,
					["level"] = v_u_18
				} or v398
				if v399 == nil then
					return false, "NotOwned"
				end
				if p391 <= v399.level then
					return false, "Done"
				end
				if v399.level ~= p391 - 1 then
					return false, "BadRequest"
				end
				if p389.coins < p392 then
					return false, "NoCoins"
				end
				p389.coins = p389.coins - p392
				v399.level = p391
				p389.roles[v393.id] = v399
				return true, nil
			end
		end
	end
	return false, "BadRequest"
end
function v_u_7.grantPack(p400, p401, p402) -- name: grantPack
	-- upvalues: (copy) v_u_7, (copy) v_u_10, (copy) v_u_14
	local v403 = v_u_7.receiptKey(p401)
	if v403 ~= nil then
		local v404 = v_u_10
		local v405
		if type(p402) == "number" and (p402 == p402 and p402 ~= (1 / 0)) then
			v405 = p402 ~= (-1 / 0)
		else
			v405 = false
		end
		if v405 then
			if p402 % 1 == 0 and p402 >= 1 then
				v405 = p402 <= v404
			else
				v405 = false
			end
		end
		if v405 then
			if table.find(p400.receipts, v403) ~= nil then
				return "Known"
			end
			local v406 = p400.coins + p402
			local v407 = v_u_10
			p400.coins = math.min(v406, v407)
			local v408 = p400.receipts
			table.insert(v408, v403)
			while v_u_14 < #p400.receipts do
				table.remove(p400.receipts, 1)
			end
			return "Granted"
		end
	end
	return "BadRequest"
end
function v_u_7.grantPass(p409, p410, p411) -- name: grantPass
	-- upvalues: (copy) v_u_4, (copy) v_u_18
	local v412 = v_u_4.def(p410)
	if v412 == nil or p409.roles[v412.id] ~= nil then
		return false
	end
	local v413 = v412.id
	local v414 = p409.roles
	local v415 = {
		["level"] = nil,
		["via"] = "pass",
		["at"] = nil,
		["level"] = v_u_18
	}
	local v416
	if type(p411) == "number" and (p411 == p411 and p411 ~= (1 / 0)) then
		v416 = p411 ~= (-1 / 0)
	else
		v416 = false
	end
	if v416 then
		if p411 % 1 == 0 and p411 >= 0 then
			v416 = p411 <= 1099511627776
		else
			v416 = false
		end
	end
	v415.at = not v416 and 0 or p411
	v414[v413] = v415
	return true
end
function v_u_7.dropPasses(p417) -- name: dropPasses
	local v418 = false
	for v419, v420 in p417.roles do
		if v420.via ~= "pass" then
			continue
		end
		p417.roles[v419] = nil
		v418 = true
	end
	return v418
end
function v_u_7.tellVet(p421) -- name: tellVet
	if p421.vetTold then
		return false
	end
	p421.vetTold = true
	return true
end
function v_u_7.tellLevels(p422) -- name: tellLevels
	if p422.lvTold then
		return false
	end
	p422.lvTold = true
	return true
end
function v_u_7.levelsToTell(p423) -- name: levelsToTell
	return not p423.lvTold
end
function v_u_7.grant(p424, p425, p426, p427) -- name: grant
	-- upvalues: (copy) v_u_4, (copy) v_u_13, (copy) v_u_18
	local v428 = v_u_4.def(p425)
	if v428 ~= nil then
		local v429 = v_u_13
		local v430
		if type(p426) == "number" and (p426 == p426 and p426 ~= (1 / 0)) then
			v430 = p426 ~= (-1 / 0)
		else
			v430 = false
		end
		if v430 then
			if p426 % 1 == 0 and p426 >= 1 then
				v430 = p426 <= v429
			else
				v430 = false
			end
		end
		if v430 then
			if p424.roles[v428.id] == nil then
				local v431 = v428.id
				local v432 = p424.roles
				local v433 = {
					["level"] = nil,
					["via"] = "grant",
					["at"] = nil,
					["level"] = v_u_18
				}
				local v434
				if type(p427) == "number" and (p427 == p427 and p427 ~= (1 / 0)) then
					v434 = p427 ~= (-1 / 0)
				else
					v434 = false
				end
				if v434 then
					if p427 % 1 == 0 and p427 >= 0 then
						v434 = p427 <= 1099511627776
					else
						v434 = false
					end
				end
				v433.at = not v434 and 0 or p427
				v432[v431] = v433
			end
			p424.roles[v428.id].level = p426
			return true
		end
	end
	return false
end
function v_u_7.setCoins(p435, p436) -- name: setCoins
	-- upvalues: (copy) v_u_10
	local v437 = v_u_10
	local v438
	if type(p436) == "number" and (p436 == p436 and p436 ~= (1 / 0)) then
		v438 = p436 ~= (-1 / 0)
	else
		v438 = false
	end
	if v438 then
		if p436 % 1 == 0 and p436 >= 0 then
			v438 = p436 <= v437
		else
			v438 = false
		end
	end
	if not v438 then
		return false
	end
	p435.coins = p436
	return true
end
function v_u_7.noteReport(p439, p440, p441, p442) -- name: noteReport
	-- upvalues: (copy) v_u_177
	local v443
	if type(p440) == "number" and (p440 == p440 and p440 ~= (1 / 0)) then
		v443 = p440 ~= (-1 / 0)
	else
		v443 = false
	end
	if v443 then
		if p440 % 1 == 0 and p440 >= 1 then
			v443 = p440 <= 9007199254740992
		else
			v443 = false
		end
	end
	if v443 then
		local v444
		if type(p441) == "number" and (p441 == p441 and p441 ~= (1 / 0)) then
			v444 = p441 ~= (-1 / 0)
		else
			v444 = false
		end
		if v444 then
			if p441 % 1 == 0 and p441 >= 1 then
				v444 = p441 <= 1099511627776
			else
				v444 = false
			end
		end
		if v444 then
			local v445
			if type(p442) == "number" and (p442 == p442 and p442 ~= (1 / 0)) then
				v445 = p442 ~= (-1 / 0)
			else
				v445 = false
			end
			if v445 then
				local v446 = string.format("%d", p440)
				local v447 = {
					{
						["key"] = v446,
						["at"] = p441
					}
				}
				local v448 = p439.reported
				if v448 then
					for v449, v450 in v448 do
						if v449 == v446 or p442 >= v450 then
							continue
						end
						table.insert(v447, {
							["key"] = v449,
							["at"] = v450
						})
					end
				end
				p439.reported = v_u_177(v447)
				return true
			end
		end
	end
	return false
end
function v_u_7.mapsPlayed(p451) -- name: mapsPlayed
	-- upvalues: (copy) v_u_12
	local v452 = p451.maps
	if v452 == nil then
		return p451.games <= 0 and {} or table.clone(v_u_12.legacy)
	else
		return table.clone(v452)
	end
end
function v_u_7.mapKind(p453, p454) -- name: mapKind
	-- upvalues: (copy) v_u_12, (copy) v_u_7
	local v455
	if type(p454) == "string" and #p454 <= v_u_12.idMax then
		v455 = string.match(p454, "^%l[%l%d_]*$") ~= nil
	else
		v455 = false
	end
	if not v455 then
		return nil
	end
	local v456 = v_u_7.mapsPlayed(p453)
	return table.find(v456, p454) == nil and #v456 < v_u_12.kept and (#v456 == 0 and p453.games == 0 and "FirstGame" or "NewMap") or nil
end
function v_u_7.playMap(p457, p458) -- name: playMap
	-- upvalues: (copy) v_u_12, (copy) v_u_7
	local v459
	if type(p458) == "string" and #p458 <= v_u_12.idMax then
		v459 = string.match(p458, "^%l[%l%d_]*$") ~= nil
	else
		v459 = false
	end
	if not v459 then
		return false
	end
	local v460 = p457.maps
	local v461
	if v460 == nil then
		v460 = v_u_7.mapsPlayed(p457)
		p457.maps = v460
		v461 = true
	else
		v461 = false
	end
	if table.find(v460, p458) == nil and #v460 < v_u_12.kept then
		table.insert(v460, p458)
		v461 = true
	end
	return v461
end
function v_u_7.owned(p462) -- name: owned
	-- upvalues: (copy) v_u_17, (copy) v_u_18
	local v463 = {}
	for v464, v465 in p462.roles do
		v463[v464] = v465.level
	end
	if v463[v_u_17] == nil then
		v463[v_u_17] = v_u_18
	end
	return v463
end
function v_u_7.levelOf(p466, p467) -- name: levelOf
	-- upvalues: (copy) v_u_17, (copy) v_u_18
	if type(p467) == "string" then
		local v468 = p466.roles[p467]
		if v468 == nil and p467 == v_u_17 then
			return v_u_18
		elseif v468 then
			return v468.level
		else
			return nil
		end
	else
		return nil
	end
end
function v_u_7.hasReceipt(p469, p470) -- name: hasReceipt
	-- upvalues: (copy) v_u_7
	local v471 = v_u_7.receiptKey(p470)
	local v472
	if v471 == nil then
		v472 = false
	else
		v472 = table.find(p469.receipts, v471) ~= nil
	end
	return v472
end
function v_u_7.vetToTell(p473) -- name: vetToTell
	if p473.vetTold or p473.vetPay <= 0 then
		return nil
	else
		return p473.vetPay
	end
end
function v_u_7.reportedSince(p474, p475, p476) -- name: reportedSince
	local v477 = p474.reported
	local v478
	if v477 then
		v478 = v477[string.format("%d", p475)]
	else
		v478 = nil
	end
	local v479
	if v478 == nil then
		v479 = false
	else
		v479 = p476 < v478
	end
	return v479
end
function v_u_7.view(p480) -- name: view
	return {
		["wins"] = p480.wins,
		["kills"] = p480.kills,
		["games"] = p480.games,
		["bestPlace"] = p480.bestPlace,
		["lastPlace"] = p480.lastPlace,
		["lastOf"] = p480.lastOf
	}
end
function v_u_7.sameSettings(p481, p482) -- name: sameSettings
	if p481.view ~= p482.view or (p481.sensitivity ~= p482.sensitivity or (p481.fov ~= p482.fov or (p481.trajectory ~= p482.trajectory or (p481.quality ~= p482.quality or (p481.reducedMotion ~= p482.reducedMotion or (p481.musicOn ~= p482.musicOn or ((p481.touchScale or 1) ~= (p482.touchScale or 1) or ((p481.touchPhone or "") ~= (p482.touchPhone or "") or (p481.touchTablet or "") ~= (p482.touchTablet or ""))))))))) then
		return false
	end
	for v483, v484 in p481.volumes do
		if p482.volumes[v483] == v484 then
			continue
		end
		return false
	end
	for v485 in p482.volumes do
		if p481.volumes[v485] ~= nil then
			continue
		end
		return false
	end
	return true
end
function v_u_7.sameStats(p486, p487) -- name: sameStats
	local v488
	if p486.wins == p487.wins and (p486.kills == p487.kills and (p486.games == p487.games and (p486.bestPlace == p487.bestPlace and (p486.lastPlace == p487.lastPlace and p486.lastOf == p487.lastOf)))) then
		v488 = p486.lastAt == p487.lastAt
	else
		v488 = false
	end
	return v488
end
function v_u_7.sameRoles(p489, p490) -- name: sameRoles
	if p489.coins ~= p490.coins or (p489.role ~= p490.role or (p489.starter ~= p490.starter or (p489.vetPay ~= p490.vetPay or (p489.vetTold ~= p490.vetTold or p489.lvTold ~= p490.lvTold)))) then
		return false
	end
	for v491, v492 in p489.roles do
		local v493 = p490.roles[v491]
		if v493 ~= nil and (v493.level == v492.level and (v493.via == v492.via and v493.at == v492.at)) then
			continue
		end
		return false
	end
	for v494 in p490.roles do
		if p489.roles[v494] ~= nil then
			continue
		end
		return false
	end
	return true
end
return v_u_7