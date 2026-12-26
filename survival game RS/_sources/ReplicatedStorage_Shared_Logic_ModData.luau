local v_u_1 = require("../Config/Moderation")
require("../Types/Moderation")
local v_u_2 = v_u_1.keep
local v_u_3 = {}
local v_u_4 = {
	["VERSION"] = 1
}
for _, v5 in v_u_1.report.reasons do
	v_u_3[v5] = true
end
local v_u_6 = {
	["command"] = true,
	["spectate"] = true,
	["panel"] = true,
	["auto"] = true
}
local v_u_7 = {
	["open"] = true,
	["upheld"] = true,
	["lifted"] = true
}
local v_u_8 = {
	["arena"] = true,
	["lobby"] = true
}
local v_u_9 = {
	["lifted"] = true,
	["ended"] = true
}
local v_u_10 = {
	"fu",
	"hv",
	"hc",
	"sp",
	"tp",
	"nc",
	"co",
	"pg",
	"br",
	"cr",
	"rx",
	"re",
	"rs",
	"rw"
}
function v_u_4.capReports(p11, p12, p13) -- name: capReports
	while true do
		if p12 >= #p11 then
			return
		end
		local v14 = (1 / 0)
		local v15 = 1
		for v16, v17 in p11 do
			local v18 = v17.c and (table.find(p13, v17.r) == nil and 1 or 2) or 0
			if v18 >= v14 then
				continue
			end
			if v18 == 0 then
				v15 = v16
				break
			end
			v15 = v16
			v14 = v18
		end
		table.remove(p11, v15)
	end
end
function v_u_4.key(p19) -- name: key
	-- upvalues: (copy) v_u_1
	return ("%*%*"):format(v_u_1.store.prefix, p19)
end
function v_u_4.fresh() -- name: fresh
	-- upvalues: (copy) v_u_4
	return {
		["v"] = nil,
		["ban"] = nil,
		["history"] = nil,
		["flags"] = nil,
		["reports"] = nil,
		["autoBans"] = 0,
		["clearedAt"] = 0,
		["notice"] = nil,
		["platform"] = nil,
		["v"] = v_u_4.VERSION,
		["history"] = {},
		["flags"] = {},
		["reports"] = {}
	}
end
local function v_u_35(p20) -- name: appealOf
	-- upvalues: (copy) v_u_1, (copy) v_u_7
	if type(p20) ~= "table" then
		p20 = nil
	end
	if p20 == nil then
		return nil
	end
	local v21 = p20.at
	local v22
	if type(v21) == "number" and (v21 == v21 and v21 ~= (1 / 0)) then
		v22 = v21 ~= (-1 / 0)
	else
		v22 = false
	end
	local v23
	if v22 and v21 >= 0 then
		v23 = math.floor(v21)
	else
		v23 = nil
	end
	local v24 = p20.text
	local v25 = v_u_1.appeal.max
	if type(v24) == "string" then
		if v25 < #v24 then
			v24 = string.sub(v24, 1, v25)
		end
	else
		v24 = nil
	end
	local v26 = p20.state
	if v23 == nil or (v24 == nil or (type(v26) ~= "string" or not v_u_7[v26])) then
		return nil
	end
	local v27 = {
		["at"] = v23,
		["text"] = v24,
		["state"] = v26
	}
	local v28 = p20.by
	local v29
	if type(v28) == "number" and (v28 == v28 and v28 ~= (1 / 0)) then
		v29 = v28 ~= (-1 / 0)
	else
		v29 = false
	end
	local v30
	if v29 then
		local v31 = p20.by
		v30 = math.floor(v31)
	else
		v30 = nil
	end
	v27.by = v30
	local v32 = p20.decidedAt
	local v33
	if type(v32) == "number" and (v32 == v32 and v32 ~= (1 / 0)) then
		v33 = v32 ~= (-1 / 0)
	else
		v33 = false
	end
	local v34
	if v33 and v32 >= 0 then
		v34 = math.floor(v32)
	else
		v34 = nil
	end
	v27.decidedAt = v34
	return v27
end
local function v_u_62(p36) -- name: evidenceOf
	-- upvalues: (copy) v_u_3
	if type(p36) ~= "table" then
		p36 = nil
	end
	if p36 == nil then
		return nil
	end
	local v37 = {}
	local v38 = p36.reasons
	if type(v38) ~= "table" then
		v38 = nil
	end
	if v38 then
		for v39 in v_u_3 do
			local v40 = v38[v39]
			local v41
			if type(v40) == "number" and (v40 == v40 and v40 ~= (1 / 0)) then
				v41 = v40 ~= (-1 / 0)
			else
				v41 = false
			end
			local v42 = (not v41 or v40 < 0) and 0 or v40
			if v42 <= 0 then
				continue
			end
			v37[v39] = v42
		end
	end
	local v43 = {}
	local v44 = p36.severe
	local v45
	if type(v44) == "number" and (v44 == v44 and v44 ~= (1 / 0)) then
		v45 = v44 ~= (-1 / 0)
	else
		v45 = false
	end
	v43.severe = (not v45 or v44 < 0) and 0 or v44
	local v46 = p36.reach
	local v47
	if type(v46) == "number" and (v46 == v46 and v46 ~= (1 / 0)) then
		v47 = v46 ~= (-1 / 0)
	else
		v47 = false
	end
	v43.reach = (not v47 or v46 < 0) and 0 or v46
	local v48 = p36.suspect
	local v49
	if type(v48) == "number" and (v48 == v48 and v48 ~= (1 / 0)) then
		v49 = v48 ~= (-1 / 0)
	else
		v49 = false
	end
	v43.suspect = (not v49 or v48 < 0) and 0 or v48
	local v50 = p36.worst
	local v51
	if type(v50) == "number" and (v50 == v50 and v50 ~= (1 / 0)) then
		v51 = v50 ~= (-1 / 0)
	else
		v51 = false
	end
	v43.worst = (not v51 or v50 < 0) and 0 or v50
	local v52 = p36.hoverS
	local v53
	if type(v52) == "number" and (v52 == v52 and v52 ~= (1 / 0)) then
		v53 = v52 ~= (-1 / 0)
	else
		v53 = false
	end
	v43.hoverS = (not v53 or v52 < 0) and 0 or v52
	local v54 = p36.speed
	local v55
	if type(v54) == "number" and (v54 == v54 and v54 ~= (1 / 0)) then
		v55 = v54 ~= (-1 / 0)
	else
		v55 = false
	end
	v43.speed = (not v55 or v54 < 0) and 0 or v54
	local v56 = p36.noclip
	local v57
	if type(v56) == "number" and (v56 == v56 and v56 ~= (1 / 0)) then
		v57 = v56 ~= (-1 / 0)
	else
		v57 = false
	end
	v43.noclip = (not v57 or v56 < 0) and 0 or v56
	local v58 = p36.rejects
	local v59
	if type(v58) == "number" and (v58 == v58 and v58 ~= (1 / 0)) then
		v59 = v58 ~= (-1 / 0)
	else
		v59 = false
	end
	v43.rejects = (not v59 or v58 < 0) and 0 or v58
	local v60 = p36.reporters
	local v61
	if type(v60) == "number" and (v60 == v60 and v60 ~= (1 / 0)) then
		v61 = v60 ~= (-1 / 0)
	else
		v61 = false
	end
	v43.reporters = (not v61 or v60 < 0) and 0 or v60
	v43.reasons = v37
	return v43
end
local function v_u_82(p63) -- name: banOf
	-- upvalues: (copy) v_u_1, (copy) v_u_6, (copy) v_u_35, (copy) v_u_62
	if type(p63) ~= "table" then
		p63 = nil
	end
	if p63 == nil then
		return nil
	end
	local v64 = p63.id
	local v65 = p63.at
	local v66
	if type(v65) == "number" and (v65 == v65 and v65 ~= (1 / 0)) then
		v66 = v65 ~= (-1 / 0)
	else
		v66 = false
	end
	local v67
	if v66 and v65 >= 0 then
		v67 = math.floor(v65)
	else
		v67 = nil
	end
	local v68 = p63.untilAt
	local v69
	if type(v68) == "number" and (v68 == v68 and v68 ~= (1 / 0)) then
		v69 = v68 ~= (-1 / 0)
	else
		v69 = false
	end
	local v70
	if v69 and v68 >= 0 then
		v70 = math.floor(v68)
	else
		v70 = nil
	end
	local v71 = p63.reason
	local v72 = v_u_1.ban.reasonMax
	if type(v71) == "string" then
		if v72 < #v71 then
			v71 = string.sub(v71, 1, v72)
		end
	else
		v71 = nil
	end
	local v73 = p63.src
	if type(v64) == "string" and (#v64 ~= 0 and (#v64 <= 16 and (v67 ~= nil and (v70 ~= nil and v71 ~= nil)))) then
		local v74 = p63.by
		local v75
		if type(v74) == "number" and (v74 == v74 and v74 ~= (1 / 0)) then
			v75 = v74 ~= (-1 / 0)
		else
			v75 = false
		end
		if v75 and (type(v73) == "string" and v_u_6[v73]) then
			local v76 = {
				["id"] = v64,
				["at"] = v67,
				["untilAt"] = v70,
				["reason"] = v71
			}
			local v77 = p63.note
			if type(v77) == "string" then
				if #v77 > 200 then
					v77 = string.sub(v77, 1, 200)
				end
			else
				v77 = nil
			end
			v76.note = v77
			local v78 = p63.by
			v76.by = math.floor(v78)
			v76.src = v73
			v76.appeal = v_u_35(p63.appeal)
			v76.ev = v_u_62(p63.ev)
			local v79 = p63.endedAt
			local v80
			if type(v79) == "number" and (v79 == v79 and v79 ~= (1 / 0)) then
				v80 = v79 ~= (-1 / 0)
			else
				v80 = false
			end
			local v81
			if v80 and v79 >= 0 then
				v81 = math.floor(v79)
			else
				v81 = nil
			end
			v76.endedAt = v81
			return v76
		end
	end
	return nil
end
local function v_u_92(p83) -- name: flagOf
	-- upvalues: (copy) v_u_10
	if type(p83) ~= "table" then
		p83 = nil
	end
	if p83 == nil then
		return nil
	end
	local v84 = p83.m
	if type(v84) == "string" then
		if #v84 > 64 then
			v84 = string.sub(v84, 1, 64)
		end
	else
		v84 = nil
	end
	local v85 = p83.at
	local v86
	if type(v85) == "number" and (v85 == v85 and v85 ~= (1 / 0)) then
		v86 = v85 ~= (-1 / 0)
	else
		v86 = false
	end
	local v87
	if v86 and v85 >= 0 then
		v87 = math.floor(v85)
	else
		v87 = nil
	end
	if v84 == nil or v87 == nil then
		return nil
	end
	local v88 = {
		["m"] = v84,
		["at"] = v87
	}
	for _, v89 in v_u_10 do
		local v90 = p83[v89]
		local v91
		if type(v90) == "number" and (v90 == v90 and v90 ~= (1 / 0)) then
			v91 = v90 ~= (-1 / 0)
		else
			v91 = false
		end
		v88[v89] = (not v91 or v90 < 0) and 0 or v90
	end
	return v88
end
local function v_u_103(p93) -- name: reportOf
	-- upvalues: (copy) v_u_3, (copy) v_u_8
	if type(p93) ~= "table" then
		p93 = nil
	end
	if p93 == nil then
		return nil
	end
	local v94 = p93.by
	local v95 = p93.at
	local v96
	if type(v95) == "number" and (v95 == v95 and v95 ~= (1 / 0)) then
		v96 = v95 ~= (-1 / 0)
	else
		v96 = false
	end
	local v97
	if v96 and v95 >= 0 then
		v97 = math.floor(v95)
	else
		v97 = nil
	end
	local v98 = p93.r
	local v99
	if type(v94) == "number" and (v94 == v94 and v94 ~= (1 / 0)) then
		v99 = v94 ~= (-1 / 0)
	else
		v99 = false
	end
	if not v99 or (v94 <= 0 or (v94 % 1 ~= 0 or (v97 == nil or (type(v98) ~= "string" or not v_u_3[v98])))) then
		return nil
	end
	local v100 = p93.p
	local v101 = {
		["by"] = v94,
		["at"] = v97,
		["r"] = v98,
		["p"] = (type(v100) ~= "string" or not v_u_8[v100]) and "arena" or v100
	}
	local v102 = p93.m
	if type(v102) == "string" then
		if #v102 > 64 then
			v102 = string.sub(v102, 1, 64)
		end
	else
		v102 = nil
	end
	v101.m = v102
	v101.c = p93.c == true
	return v101
end
local function v_u_110(p104, p105, p106) -- name: listOf
	local v107 = {}
	if type(p104) ~= "table" then
		return v107
	end
	for _, v108 in ipairs(p104) do
		local v109 = p105(v108)
		if v109 == nil then
			continue
		end
		table.insert(v107, v109)
	end
	while p106 < #v107 do
		table.remove(v107, 1)
	end
	return v107
end
function v_u_4.normalize(p111) -- name: normalize
	-- upvalues: (copy) v_u_4, (copy) v_u_82, (copy) v_u_110, (copy) v_u_2, (copy) v_u_92, (copy) v_u_103, (copy) v_u_1, (copy) v_u_9
	local v112 = v_u_4.fresh()
	if type(p111) ~= "table" then
		p111 = nil
	end
	if p111 == nil then
		return v112
	end
	v112.ban = v_u_82(p111.ban)
	v112.history = v_u_110(p111.history, v_u_82, v_u_2.history)
	v112.flags = v_u_110(p111.flags, v_u_92, v_u_2.flags)
	v112.reports = v_u_110(p111.reports, v_u_103, v_u_2.reports * 4)
	v_u_4.capReports(v112.reports, v_u_2.reports, v_u_1.report.movement)
	local v113 = p111.autoBans
	local v114
	if type(v113) == "number" and (v113 == v113 and v113 ~= (1 / 0)) then
		v114 = v113 ~= (-1 / 0)
	else
		v114 = false
	end
	local v115
	if v114 and p111.autoBans >= 0 then
		local v116 = p111.autoBans
		v115 = math.floor(v116)
	else
		v115 = 0
	end
	v112.autoBans = v115
	local v117 = p111.clearedAt
	local v118
	if type(v117) == "number" and (v117 == v117 and v117 ~= (1 / 0)) then
		v118 = v117 ~= (-1 / 0)
	else
		v118 = false
	end
	local v119
	if v118 and v117 >= 0 then
		v119 = math.floor(v117)
	else
		v119 = nil
	end
	v112.clearedAt = v119 or 0
	local v120 = p111.notice
	if type(v120) ~= "string" or not v_u_9[v120] then
		v120 = nil
	end
	v112.notice = v120
	v112.platform = p111.platform == true and true or nil
	return v112
end
function v_u_4.newer(p121) -- name: newer
	-- upvalues: (copy) v_u_4
	if type(p121) ~= "table" then
		p121 = nil
	end
	local v122
	if p121 == nil then
		v122 = false
	else
		local v123 = p121.v
		if type(v123) == "number" and (v123 == v123 and v123 ~= (1 / 0)) then
			v122 = v123 ~= (-1 / 0)
		else
			v122 = false
		end
		if v122 then
			v122 = p121.v > v_u_4.VERSION
		end
	end
	return v122
end
local function v_u_127(p124) -- name: copyBan
	local v125 = table.clone(p124)
	if p124.appeal then
		v125.appeal = table.clone(p124.appeal)
	end
	if p124.ev then
		local v126 = table.clone(p124.ev)
		v126.reasons = table.clone(v126.reasons)
		v125.ev = v126
	end
	return v125
end
function v_u_4.copy(p128) -- name: copy
	-- upvalues: (copy) v_u_127
	local v129 = {}
	for _, v130 in p128.history do
		local v131 = v_u_127(v130)
		table.insert(v129, v131)
	end
	local v132 = {}
	for _, v133 in p128.flags do
		local v134 = table.clone
		table.insert(v132, v134(v133))
	end
	local v135 = {}
	for _, v136 in p128.reports do
		local v137 = table.clone
		table.insert(v135, v137(v136))
	end
	local v138 = {
		["v"] = p128.v
	}
	local v139
	if p128.ban then
		v139 = v_u_127(p128.ban)
	else
		v139 = nil
	end
	v138.ban = v139
	v138.history = v129
	v138.flags = v132
	v138.reports = v135
	v138.autoBans = p128.autoBans
	v138.clearedAt = p128.clearedAt
	v138.notice = p128.notice
	v138.platform = p128.platform
	return v138
end
return v_u_4