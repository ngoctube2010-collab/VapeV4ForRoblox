local v_u_1 = {}
local v_u_2 = {
	["Signal RenderStepped"] = "render",
	["Signal PreRender"] = "render",
	["Signal Heartbeat"] = "sim",
	["Signal Stepped"] = "sim",
	["Signal PreAnimation"] = "sim",
	["Signal PreSimulation"] = "sim",
	["Signal PostSimulation"] = "sim"
}
local v_u_3 = false
local v_u_4 = os.clock
local v_u_5 = nil
local v_u_6 = nil
local v_u_7 = 1200
local v_u_8 = {}
local v_u_9 = setmetatable({}, {
	["__mode"] = "k"
})
local v_u_10 = 0
local v_u_11 = 0
local v_u_12 = 0
local v_u_13 = 0
local v_u_14 = {}
local v_u_15 = {}
local v_u_16 = 0
local v_u_17 = 0
function v_u_1.active() -- name: active
	-- upvalues: (ref) v_u_3
	return v_u_3
end
function v_u_1.start(p18) -- name: start
	-- upvalues: (ref) v_u_4, (ref) v_u_5, (ref) v_u_6, (ref) v_u_7, (ref) v_u_3, (copy) v_u_1
	local v19 = p18 or {}
	v_u_4 = v19.clock or os.clock
	local v20 = debug
	local v21 = v19.profileBegin
	if not v21 then
		local v22 = v20.profilebegin
		if type(v22) == "function" then
			v21 = v20.profilebegin
		else
			v21 = nil
		end
	end
	v_u_5 = v21
	local v23 = v19.profileEnd
	if not v23 then
		local v24 = v20.profileend
		if type(v24) == "function" then
			v23 = v20.profileend
		else
			v23 = nil
		end
	end
	v_u_6 = v23
	local v25 = v19.history or 1200
	v_u_7 = math.max(1, v25)
	v_u_3 = true
	v_u_1.reset()
end
function v_u_1.stop() -- name: stop
	-- upvalues: (ref) v_u_3
	v_u_3 = false
end
function v_u_1.reset() -- name: reset
	-- upvalues: (copy) v_u_8, (ref) v_u_11, (ref) v_u_12, (ref) v_u_13, (copy) v_u_14, (copy) v_u_15, (ref) v_u_16, (ref) v_u_10, (ref) v_u_17, (ref) v_u_4
	for _, v26 in v_u_8 do
		v26.total = 0
		v26.calls = 0
		v26.worst = 0
		v26.ticks = 0
		v26.lastTick = -1
	end
	v_u_11 = 0
	v_u_12 = 0
	v_u_13 = 0
	local v27 = v_u_14
	table.clear(v27)
	local v28 = v_u_15
	table.clear(v28)
	v_u_16 = 0
	v_u_10 = 0
	v_u_17 = v_u_4()
end
function v_u_1.wrap(p_u_29, p_u_30, p31) -- name: wrap
	-- upvalues: (ref) v_u_3, (copy) v_u_9, (copy) v_u_2, (copy) v_u_8, (ref) v_u_5, (ref) v_u_6, (ref) v_u_10, (ref) v_u_4, (ref) v_u_12, (ref) v_u_11, (ref) v_u_13
	if not v_u_3 or v_u_9[p_u_30] then
		return p_u_30
	end
	local v32 = p31 ~= "sim" and p31 ~= "render" and (v_u_2[tostring(p31)] or "render") or p31
	local v_u_33 = v_u_8[p_u_29]
	if v_u_33 == nil then
		v_u_33 = {
			["label"] = nil,
			["kind"] = nil,
			["total"] = 0,
			["calls"] = 0,
			["worst"] = 0,
			["ticks"] = 0,
			["lastTick"] = -1,
			["label"] = p_u_29,
			["kind"] = v32
		}
		v_u_8[p_u_29] = v_u_33
	end
	local v_u_34 = v_u_33.kind
	local function v46(...) -- name: timed
		-- upvalues: (ref) v_u_5, (ref) v_u_6, (copy) p_u_29, (ref) v_u_10, (ref) v_u_4, (copy) p_u_30, (copy) v_u_33, (copy) v_u_34, (ref) v_u_12, (ref) v_u_11, (ref) v_u_13
		local v35 = v_u_5
		local v36 = v_u_6
		if v35 then
			v35(p_u_29)
		end
		v_u_10 = v_u_10 + 1
		local v37 = v_u_4()
		local v38 = p_u_30
		local v39, v40 = pcall(v38, ...)
		local v41 = v_u_4() - v37
		v_u_10 = v_u_10 - 1
		if v36 then
			v36()
		end
		local v42 = v_u_33
		v42.total = v42.total + v41
		local v43 = v_u_33
		v43.calls = v43.calls + 1
		if v_u_33.worst < v41 then
			v_u_33.worst = v41
		end
		local v44
		if v_u_34 == "sim" then
			v44 = v_u_12
		else
			v44 = v_u_11
		end
		if v_u_33.lastTick ~= v44 then
			v_u_33.lastTick = v44
			local v45 = v_u_33
			v45.ticks = v45.ticks + 1
		end
		if v_u_10 == 0 then
			v_u_13 = v_u_13 + v41
		end
		if not v39 then
			error(v40, 0)
		end
	end
	v_u_9[v46] = true
	return v46
end
function v_u_1.hook(p47, p48, p49) -- name: hook
	-- upvalues: (ref) v_u_3, (copy) v_u_2, (copy) v_u_1
	if not v_u_3 or v_u_2[tostring(p47)] == nil then
		return p48
	end
	local v50 = (p49 or 3) + 1
	local v51, v52 = debug.info(v50, "sl")
	local v53
	if type(v51) == "string" then
		if string.find(v51, "[/\\]") then
			v53 = string.match(v51, "([^/\\]+)$") or v51
		else
			v53 = string.match(v51, "([^%.]+)$") or v51
		end
	else
		v53 = "?"
	end
	return v_u_1.wrap(("%*:%*"):format(v53, v52 or 0), p48, p47)
end
function v_u_1.tick(p54) -- name: tick
	-- upvalues: (ref) v_u_3, (ref) v_u_16, (ref) v_u_7, (copy) v_u_14, (ref) v_u_13, (copy) v_u_15, (ref) v_u_11
	if v_u_3 then
		v_u_16 = v_u_16 % v_u_7 + 1
		v_u_14[v_u_16] = v_u_13
		v_u_15[v_u_16] = p54
		v_u_13 = 0
		v_u_11 = v_u_11 + 1
	end
end
function v_u_1.simTick() -- name: simTick
	-- upvalues: (ref) v_u_3, (ref) v_u_12
	if v_u_3 then
		v_u_12 = v_u_12 + 1
	end
end
function v_u_1.report(p55) -- name: report
	-- upvalues: (copy) v_u_8, (ref) v_u_4, (ref) v_u_17, (ref) v_u_12, (ref) v_u_11, (copy) v_u_15, (ref) v_u_3, (copy) v_u_14
	local v56 = 0
	local v57 = {}
	for _, v58 in v_u_8 do
		v56 = v56 + v58.total
	end
	local v59 = v_u_4() - v_u_17
	local v60 = math.max(v59, 1e-6)
	local v61 = 0
	for _, v62 in v_u_8 do
		if v62.calls == 0 then
			continue
		end
		local v63
		if v62.kind == "sim" then
			v63 = v_u_12
		else
			v63 = v_u_11
		end
		local v64 = math.max(v63, 1)
		local v65 = v62.total * 1000 / v64
		v61 = v61 + v65
		local v66 = {
			["label"] = v62.label,
			["kind"] = v62.kind
		}
		local v67 = v65 * 10000 + 0.5
		v66.msPerTick = math.floor(v67) / 10000
		local v68 = v62.total * 1000 / v60 * 1000 + 0.5
		v66.msPerSecond = math.floor(v68) / 1000
		local v69 = v62.total * 1000 / v62.calls * 10000 + 0.5
		v66.msPerCall = math.floor(v69) / 10000
		local v70 = v62.calls / v64 * 1000 + 0.5
		v66.callsPerTick = math.floor(v70) / 1000
		local v71 = v62.ticks / v64
		local v72 = math.min(v71, 1) * 1000 + 0.5
		v66.ranShare = math.floor(v72) / 1000
		local v73 = v62.worst * 1000 * 1000 + 0.5
		v66.worstMs = math.floor(v73) / 1000
		local v74
		if v56 > 0 then
			local v75 = v62.total / v56 * 1000 + 0.5
			v74 = math.floor(v75) / 1000
		else
			v74 = 0
		end
		v66.share = v74
		table.insert(v57, v66)
	end
	table.sort(v57, function(p76, p77)
		if p76.msPerTick == p77.msPerTick then
			return p76.label < p77.label
		else
			return p76.msPerTick > p77.msPerTick
		end
	end)
	local v78 = #v57
	local v79 = p55 or 40
	while v79 < #v57 do
		table.remove(v57)
	end
	local v80 = v_u_15
	local v81 = #v80
	local v82
	if v81 == 0 then
		v82 = 0
	else
		local v83 = 0
		for _, v84 in v80 do
			v83 = v83 + v84
		end
		v82 = v83 / v81
	end
	local v85 = v_u_15
	local v86 = #v85
	local v87
	if v86 == 0 then
		v87 = 0
	else
		local v88 = table.clone(v85)
		table.sort(v88)
		local v89 = v86 * 0.9
		local v90 = math.ceil(v89)
		v87 = v88[math.clamp(v90, 1, v86)]
	end
	local v91 = {
		["active"] = v_u_3,
		["frames"] = v_u_11,
		["simSteps"] = v_u_12
	}
	local v92 = v60 * 100 + 0.5
	v91.seconds = math.floor(v92) / 100
	v91.labels = v78
	local v93 = v61 * 1000 + 0.5
	v91.perTickMs = math.floor(v93) / 1000
	local v94 = {}
	local v95 = v_u_14
	local v96 = #v95
	local v97
	if v96 == 0 then
		v97 = 0
	else
		local v98 = 0
		for _, v99 in v95 do
			v98 = v98 + v99
		end
		v97 = v98 / v96
	end
	local v100 = v97 * 1000 * 1000 + 0.5
	v94.meanMs = math.floor(v100) / 1000
	local v101 = v_u_14
	local v102 = #v101
	local v103
	if v102 == 0 then
		v103 = 0
	else
		local v104 = table.clone(v101)
		table.sort(v104)
		local v105 = v102 * 0.5
		local v106 = math.ceil(v105)
		v103 = v104[math.clamp(v106, 1, v102)]
	end
	local v107 = v103 * 1000 * 1000 + 0.5
	v94.p50Ms = math.floor(v107) / 1000
	local v108 = v_u_14
	local v109 = #v108
	local v110
	if v109 == 0 then
		v110 = 0
	else
		local v111 = table.clone(v108)
		table.sort(v111)
		local v112 = v109 * 0.95
		local v113 = math.ceil(v112)
		v110 = v111[math.clamp(v113, 1, v109)]
	end
	local v114 = v110 * 1000 * 1000 + 0.5
	v94.p95Ms = math.floor(v114) / 1000
	local v115 = v_u_14
	local v116 = #v115
	local v117
	if v116 == 0 then
		v117 = 0
	else
		local v118 = table.clone(v115)
		table.sort(v118)
		local v119 = v116 * 1
		local v120 = math.ceil(v119)
		v117 = v118[math.clamp(v120, 1, v116)]
	end
	local v121 = v117 * 1000 * 1000 + 0.5
	v94.worstMs = math.floor(v121) / 1000
	v91.metered = v94
	local v122 = {}
	local v123 = v82 * 1000 * 100 + 0.5
	v122.meanMs = math.floor(v123) / 100
	local v124 = v_u_15
	local v125 = #v124
	local v126
	if v125 == 0 then
		v126 = 0
	else
		local v127 = table.clone(v124)
		table.sort(v127)
		local v128 = v125 * 0.5
		local v129 = math.ceil(v128)
		v126 = v127[math.clamp(v129, 1, v125)]
	end
	local v130 = v126 * 1000 * 100 + 0.5
	v122.p50Ms = math.floor(v130) / 100
	local v131 = v87 * 1000 * 100 + 0.5
	v122.p90Ms = math.floor(v131) / 100
	local v132
	if v82 > 0 then
		local v133 = 1 / v82 * 10 + 0.5
		v132 = math.floor(v133) / 10
	else
		v132 = 0
	end
	v122.fpsMean = v132
	local v134
	if v87 > 0 then
		local v135 = 1 / v87 * 10 + 0.5
		v134 = math.floor(v135) / 10
	else
		v134 = 0
	end
	v122.fpsP10 = v134
	v91.engine = v122
	v91.rows = v57
	return v91
end
function v_u_1.install() -- name: install
	-- upvalues: (copy) v_u_1
	if not require(script.Parent.Sandbox).studio() or game:GetService("Workspace"):GetAttribute("DevFrameMeter") ~= true then
		return false
	end
	local v136 = require(script.Parent.Trove)
	v_u_1.start()
	v136.setConnectHook(function(p137, p138)
		-- upvalues: (ref) v_u_1
		return v_u_1.hook(p137, p138, 3)
	end)
	local v139 = game:GetService("RunService")
	v139.PreRender:Connect(v_u_1.tick)
	v139.PreSimulation:Connect(v_u_1.simTick)
	return true
end
return v_u_1