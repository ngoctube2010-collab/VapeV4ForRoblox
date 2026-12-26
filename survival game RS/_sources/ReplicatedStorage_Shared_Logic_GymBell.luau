local v_u_1 = require("../Config/Gym")
local v_u_2 = {}
local v_u_3 = v_u_1.bell
local v_u_4 = v_u_3.ladder
local v_u_5 = v_u_3.looks
local v_u_6 = v_u_1.text
local v_u_7 = v_u_3.mark .. "."
function v_u_2.top() -- name: top
	-- upvalues: (copy) v_u_4
	return #v_u_4
end
function v_u_2.step(p8) -- name: step
	-- upvalues: (copy) v_u_4
	local v9 = v_u_4
	local v10
	if type(p8) == "number" and (p8 == p8 and (p8 >= 0 and p8 ~= (1 / 0))) then
		local v11 = math.floor(p8)
		v10 = math.min(v11, 1099511627776)
	else
		v10 = 0
	end
	return v9[v10 + 1]
end
function v_u_2.settle(p12, p13) -- name: settle
	-- upvalues: (copy) v_u_2
	local v14 = {}
	local v15 = p13.kills
	local v16
	if type(v15) == "number" and (v15 == v15 and (v15 >= 0 and v15 ~= (1 / 0))) then
		local v17 = math.floor(v15)
		v16 = math.min(v17, 1099511627776)
	else
		v16 = 0
	end
	v14.kills = v16
	local v18 = p13.wins
	local v19
	if type(v18) == "number" and (v18 == v18 and (v18 >= 0 and v18 ~= (1 / 0))) then
		local v20 = math.floor(v18)
		v19 = math.min(v20, 1099511627776)
	else
		v19 = 0
	end
	v14.wins = v19
	if p12 == nil then
		return {
			["level"] = 0,
			["kills"] = nil,
			["wins"] = nil,
			["kills"] = v14.kills,
			["wins"] = v14.wins
		}, true
	end
	local v21 = p12.level
	local v22
	if type(v21) == "number" and (v21 == v21 and (v21 >= 0 and v21 ~= (1 / 0))) then
		local v23 = math.floor(v21)
		v22 = math.min(v23, 1099511627776)
	else
		v22 = 0
	end
	local v24 = v_u_2.top
	local v25 = math.clamp(v22, 0, v24())
	local v26 = {
		["level"] = v25
	}
	local v27 = p12.kills
	local v28
	if type(v27) == "number" and (v27 == v27 and (v27 >= 0 and v27 ~= (1 / 0))) then
		local v29 = math.floor(v27)
		v28 = math.min(v29, 1099511627776)
	else
		v28 = 0
	end
	v26.kills = v28
	local v30 = p12.wins
	local v31
	if type(v30) == "number" and (v30 == v30 and (v30 >= 0 and v30 ~= (1 / 0))) then
		local v32 = math.floor(v30)
		v31 = math.min(v32, 1099511627776)
	else
		v31 = 0
	end
	v26.wins = v31
	return v26, v25 ~= p12.level
end
function v_u_2.ready(p33, p34) -- name: ready
	-- upvalues: (copy) v_u_2
	local v35 = p33.level
	local v36
	if type(v35) == "number" and (v35 == v35 and (v35 >= 0 and v35 ~= (1 / 0))) then
		local v37 = math.floor(v35)
		v36 = math.min(v37, 1099511627776)
	else
		v36 = 0
	end
	local v38 = v_u_2.top
	local v39 = math.clamp(v36, 0, v38())
	local v40 = v_u_2.step(v39)
	local v41
	if v40 == nil then
		v41 = false
	else
		local v42 = v40.kind
		local v43 = {}
		local v44 = p34.kills
		local v45
		if type(v44) == "number" and (v44 == v44 and (v44 >= 0 and v44 ~= (1 / 0))) then
			local v46 = math.floor(v44)
			v45 = math.min(v46, 1099511627776)
		else
			v45 = 0
		end
		v43.kills = v45
		local v47 = p34.wins
		local v48
		if type(v47) == "number" and (v47 == v47 and (v47 >= 0 and v47 ~= (1 / 0))) then
			local v49 = math.floor(v47)
			v48 = math.min(v49, 1099511627776)
		else
			v48 = 0
		end
		v43.wins = v48
		local v50
		if v42 == "kills" then
			v50 = v43.kills - p33.kills
		else
			v50 = v43.wins - p33.wins
		end
		v41 = v40.n <= v50
	end
	return v41
end
function v_u_2.upgrade(p51, p52) -- name: upgrade
	-- upvalues: (copy) v_u_2
	local v53 = {}
	local v54 = p52.kills
	local v55
	if type(v54) == "number" and (v54 == v54 and (v54 >= 0 and v54 ~= (1 / 0))) then
		local v56 = math.floor(v54)
		v55 = math.min(v56, 1099511627776)
	else
		v55 = 0
	end
	v53.kills = v55
	local v57 = p52.wins
	local v58
	if type(v57) == "number" and (v57 == v57 and (v57 >= 0 and v57 ~= (1 / 0))) then
		local v59 = math.floor(v57)
		v58 = math.min(v59, 1099511627776)
	else
		v58 = 0
	end
	v53.wins = v58
	local v60 = p51.level
	local v61
	if type(v60) == "number" and (v60 == v60 and (v60 >= 0 and v60 ~= (1 / 0))) then
		local v62 = math.floor(v60)
		v61 = math.min(v62, 1099511627776)
	else
		v61 = 0
	end
	local v63 = v_u_2.top
	local v64 = math.clamp(v61, 0, v63())
	local v65 = v_u_2.step(v64)
	if v65 == nil then
		return nil, "Top"
	end
	if not v_u_2.ready(p51, v53) then
		return nil, "NotReady"
	end
	local v66 = v65.kind
	local v67 = {
		["level"] = v64 + 1
	}
	local v68
	if v66 == "kills" then
		local v69 = p51.kills
		local v70
		if type(v69) == "number" and (v69 == v69 and (v69 >= 0 and v69 ~= (1 / 0))) then
			local v71 = math.floor(v69)
			v70 = math.min(v71, 1099511627776)
		else
			v70 = 0
		end
		local v72 = v70 + v65.n
		local v73 = v53.kills
		v68 = math.min(v72, v73)
	else
		v68 = v53.kills
	end
	v67.kills = v68
	local v74
	if v66 == "wins" then
		local v75 = p51.wins
		local v76
		if type(v75) == "number" and (v75 == v75 and (v75 >= 0 and v75 ~= (1 / 0))) then
			local v77 = math.floor(v75)
			v76 = math.min(v77, 1099511627776)
		else
			v76 = 0
		end
		local v78 = v76 + v65.n
		local v79 = v53.wins
		v74 = math.min(v78, v79)
	else
		v74 = v53.wins
	end
	v67.wins = v74
	return v67, nil
end
function v_u_2.progress(p80, p81) -- name: progress
	-- upvalues: (copy) v_u_2
	local v82 = {}
	local v83 = p81.kills
	local v84
	if type(v83) == "number" and (v83 == v83 and (v83 >= 0 and v83 ~= (1 / 0))) then
		local v85 = math.floor(v83)
		v84 = math.min(v85, 1099511627776)
	else
		v84 = 0
	end
	v82.kills = v84
	local v86 = p81.wins
	local v87
	if type(v86) == "number" and (v86 == v86 and (v86 >= 0 and v86 ~= (1 / 0))) then
		local v88 = math.floor(v86)
		v87 = math.min(v88, 1099511627776)
	else
		v87 = 0
	end
	v82.wins = v87
	local v89 = p80.level
	local v90
	if type(v89) == "number" and (v89 == v89 and (v89 >= 0 and v89 ~= (1 / 0))) then
		local v91 = math.floor(v89)
		v90 = math.min(v91, 1099511627776)
	else
		v90 = 0
	end
	local v92 = v_u_2.top
	local v93 = math.clamp(v90, 0, v92())
	local v94 = v_u_2.step(v93)
	if v94 == nil then
		return {
			["level"] = nil,
			["top"] = true,
			["kind"] = nil,
			["have"] = 0,
			["need"] = 0,
			["ready"] = false,
			["level"] = v93
		}
	end
	local v95
	if v94.kind == "kills" then
		v95 = v82.kills - p80.kills
	else
		v95 = v82.wins - p80.wins
	end
	local v96 = v94.n
	local v97 = math.clamp(v95, 0, v96)
	return {
		["level"] = nil,
		["top"] = false,
		["kind"] = nil,
		["have"] = nil,
		["need"] = nil,
		["ready"] = nil,
		["level"] = v93,
		["kind"] = v94.kind,
		["have"] = v97,
		["need"] = v94.n,
		["ready"] = v94.n <= v95
	}
end
function v_u_2.text(p98) -- name: text
	-- upvalues: (copy) v_u_6
	if p98.top or p98.kind == nil then
		return v_u_6.top
	end
	local v99 = p98.need == 1
	local v100
	if p98.kind == "kills" then
		if v99 then
			v100 = v_u_6.kill
		else
			v100 = v_u_6.kills
		end
	elseif v99 then
		v100 = v_u_6.win
	else
		v100 = v_u_6.wins
	end
	return string.format(v100, p98.have, p98.need)
end
function v_u_2.bonus(p101) -- name: bonus
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v102 = 1
	local v103 = v_u_3.bonus
	local v104
	if type(p101) == "number" and (p101 == p101 and (p101 >= 0 and p101 ~= (1 / 0))) then
		local v105 = math.floor(p101)
		v104 = math.min(v105, 1099511627776)
	else
		v104 = 0
	end
	local v106 = v_u_2.top
	return v102 + v103 * math.clamp(v104, 0, v106())
end
function v_u_2.look(p107) -- name: look
	-- upvalues: (copy) v_u_5
	local v108 = v_u_5
	local v109
	if type(p107) == "number" and (p107 == p107 and (p107 >= 0 and p107 ~= (1 / 0))) then
		local v110 = math.floor(p107)
		v109 = math.min(v110, 1099511627776)
	else
		v109 = 0
	end
	local v111 = #v_u_5 - 1
	return v108[math.clamp(v109, 0, v111) + 1]
end
function v_u_2.pieces(p112) -- name: pieces
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_3
	local v113 = v_u_2.look(p112)
	local v114 = v_u_1.station.bar.home
	local v115 = v_u_1.station.bar.diameter
	local v116 = {}
	local v117 = {
		["name"] = "Shaft",
		["shape"] = "cylinder",
		["at"] = nil,
		["size"] = nil,
		["color"] = nil,
		["material"] = "Metal",
		["collide"] = false,
		["at"] = {
			["x"] = v114[1],
			["y"] = v114[2],
			["z"] = v114[3]
		},
		["size"] = {
			["x"] = v113.length,
			["y"] = v115,
			["z"] = v115
		},
		["color"] = v113.bar
	}
	__set_list(v116, 1, {v117})
	for _, v118 in {
		{
			["tag"] = "L",
			["sign"] = 1
		},
		{
			["tag"] = "R",
			["sign"] = -1
		}
	} do
		local v119 = v_u_3.x0
		for v120, v121 in v113.plates do
			local v122 = {
				["name"] = nil,
				["shape"] = "cylinder",
				["at"] = nil,
				["size"] = nil,
				["color"] = nil,
				["material"] = "SmoothPlastic",
				["collide"] = false,
				["name"] = ("Plate%*%*"):format(v120, v118.tag),
				["at"] = {
					["x"] = v114[1] + v118.sign * (v119 + v121.t / 2),
					["y"] = v114[2],
					["z"] = v114[3]
				},
				["size"] = {
					["x"] = v121.t,
					["y"] = v121.d,
					["z"] = v121.d
				},
				["color"] = v121.c
			}
			table.insert(v116, v122)
			v119 = v119 + (v121.t + v_u_3.gap)
		end
		if not v113.collar then
			break
		end
		local v123 = v_u_3.collar
		local v124 = {
			["name"] = nil,
			["shape"] = "cylinder",
			["at"] = nil,
			["size"] = nil,
			["color"] = nil,
			["material"] = "Metal",
			["collide"] = false,
			["name"] = ("Collar%*"):format(v118.tag),
			["at"] = {
				["x"] = v114[1] + v118.sign * (v119 + v123.t / 2),
				["y"] = v114[2],
				["z"] = v114[3]
			},
			["size"] = {
				["x"] = v123.t,
				["y"] = v123.d,
				["z"] = v123.d
			},
			["color"] = v113.collar
		}
		table.insert(v116, v124)
	end
	return v116
end
local function v_u_141(p125) -- name: parse
	-- upvalues: (copy) v_u_7, (copy) v_u_2
	local v126 = #v_u_7
	if string.sub(p125, 1, v126) ~= v_u_7 then
		return nil
	end
	local v127 = string.match
	local v128 = #v_u_7 + 1
	local v129, v130, v131 = v127(string.sub(p125, v128), "^(%d+)%.(%d+)%.(%d+)$")
	if v129 == nil then
		return nil
	end
	local v132 = {}
	local v133 = tonumber(v129)
	local v134 = v_u_2.top
	v132.level = math.min(v133, v134())
	local v135 = tonumber(v130)
	local v136
	if type(v135) == "number" and (v135 == v135 and (v135 >= 0 and v135 ~= (1 / 0))) then
		local v137 = math.floor(v135)
		v136 = math.min(v137, 1099511627776)
	else
		v136 = 0
	end
	v132.kills = v136
	local v138 = tonumber(v131)
	local v139
	if type(v138) == "number" and (v138 == v138 and (v138 >= 0 and v138 ~= (1 / 0))) then
		local v140 = math.floor(v138)
		v139 = math.min(v140, 1099511627776)
	else
		v139 = 0
	end
	v132.wins = v139
	return v132
end
function v_u_2.merge(p142, p143) -- name: merge
	if p142.level > p143.level then
		return {
			["level"] = p142.level,
			["kills"] = p142.kills,
			["wins"] = p142.wins
		}
	end
	if p143.level > p142.level then
		return {
			["level"] = p143.level,
			["kills"] = p143.kills,
			["wins"] = p143.wins
		}
	end
	local v144 = {
		["level"] = p142.level
	}
	local v145 = p142.kills
	local v146 = p143.kills
	v144.kills = math.max(v145, v146)
	local v147 = p142.wins
	local v148 = p143.wins
	v144.wins = math.max(v147, v148)
	return v144
end
function v_u_2.readMark(p149) -- name: readMark
	-- upvalues: (copy) v_u_141, (copy) v_u_2
	local v150 = nil
	for _, v151 in p149 do
		local v152 = v_u_141(v151)
		if not v152 then
			continue
		end
		if v150 then
			v150 = v_u_2.merge(v150, v152)
		else
			v150 = v152
		end
	end
	return v150
end
function v_u_2.encodeMark(p153) -- name: encodeMark
	-- upvalues: (copy) v_u_7, (copy) v_u_2
	local v154 = string.format
	local v155 = "%s%d.%d.%d"
	local v156 = v_u_7
	local v157 = p153.level
	local v158
	if type(v157) == "number" and (v157 == v157 and (v157 >= 0 and v157 ~= (1 / 0))) then
		local v159 = math.floor(v157)
		v158 = math.min(v159, 1099511627776)
	else
		v158 = 0
	end
	local v160 = v_u_2.top
	local v161 = math.clamp(v158, 0, v160())
	local v162 = p153.kills
	local v163
	if type(v162) == "number" and (v162 == v162 and (v162 >= 0 and v162 ~= (1 / 0))) then
		local v164 = math.floor(v162)
		v163 = math.min(v164, 1099511627776)
	else
		v163 = 0
	end
	local v165 = p153.wins
	local v166
	if type(v165) == "number" and (v165 == v165 and (v165 >= 0 and v165 ~= (1 / 0))) then
		local v167 = math.floor(v165)
		v166 = math.min(v167, 1099511627776)
	else
		v166 = 0
	end
	return v154(v155, v156, v161, v163, v166)
end
function v_u_2.writeMark(p168, p169) -- name: writeMark
	-- upvalues: (copy) v_u_2, (copy) v_u_141
	local v170 = v_u_2.readMark(p168)
	if v170 then
		p169 = v_u_2.merge(v170, p169)
	end
	for v171 = #p168, 1, -1 do
		if v_u_141(p168[v171]) == nil then
			continue
		end
		table.remove(p168, v171)
	end
	local v172 = v_u_2.encodeMark
	table.insert(p168, v172(p169))
end
function v_u_2.change(p173) -- name: change
	-- upvalues: (copy) v_u_2
	local v_u_174 = {
		["level"] = p173.level,
		["kills"] = p173.kills,
		["wins"] = p173.wins
	}
	return function(p175)
		-- upvalues: (ref) v_u_2, (copy) v_u_174
		v_u_2.writeMark(p175.marks, v_u_174)
	end
end
return v_u_2