require("../Types/Net")
local v_u_1 = {}
local v_u_2 = {
	["Event"] = "RemoteEvent",
	["UnreliableEvent"] = "UnreliableRemoteEvent",
	["Function"] = "RemoteFunction"
}
local v_u_3 = {
	["ClientToServer"] = true,
	["ServerToClient"] = true,
	["Both"] = true
}
local v_u_4 = {
	["lobby"] = true,
	["arena"] = true
}
local v_u_5 = {
	["NotReady"] = "NotReady",
	["BadRequest"] = "BadRequest",
	["TooFast"] = "TooFast",
	["NotFound"] = "NotFound",
	["NotAllowed"] = "NotAllowed",
	["InTransit"] = "InTransit",
	["Dead"] = "Dead",
	["TooFar"] = "TooFar",
	["Disabled"] = "Disabled",
	["Error"] = "Error"
}
v_u_1.Reason = table.freeze(table.clone(v_u_5))
function v_u_1.merge(p6) -- name: merge
	-- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_3, (copy) v_u_4
	local v7 = table.clone(v_u_5)
	local v8 = {}
	local v9 = {}
	for v10, v11 in p6 do
		local v12, v13, v14, v15, v16, v17, v18, v19, v20, v21, v22, v23, v24, v25, v26, v27, v28, v29, v30
		if type(v11) == "table" then
			local v31 = v11.domain
			if type(v31) == "string" then
				local v32 = v11.remotes
				if type(v32) == "table" then
					v12 = v11.domain
					for v51, v52 in v11.remotes do
						if type(v51) ~= "string" or v51 == "" then
							error(("a remote of %* has a name that is not a string"):format(v12), 2)
						end
						v13 = ("remote %* (%*)"):format(v51, v12)
						v14 = v8[v51]
						if v14 ~= nil then
							error(("%* is declared twice (also in %*): remote names are unique across domains"):format(v13, v14), 2)
						end
						if type(v52) ~= "table" then
							error(("%* must be a RemoteDef table"):format(v13), 2)
						end
						v15 = v52.kind
						v16 = v52.direction
						if type(v15) ~= "string" or v_u_2[v15] == nil then
							error(("%* has kind %* (Event, UnreliableEvent or Function)"):format(v13, (tostring(v15))), 2)
						end
						if type(v16) ~= "string" or not v_u_3[v16] then
							error(("%* has direction %* (ClientToServer, ServerToClient or Both)"):format(v13, (tostring(v16))), 2)
						end
						v17 = v16 ~= "ServerToClient"
						if v15 == "Function" and v16 ~= "ClientToServer" then
							error(("%*: functions are client-to-server only"):format(v13), 2)
						end
						if v17 then
							v18 = v52.rate
							if type(v18) == "table" then
								v19 = v18.n
								if type(v19) == "number" and v18.n >= 1 then
									v20 = v18.perS
									if type(v20) == "number" then
										v21 = v18.perS > 0
									else
										v21 = false
									end
								else
									v21 = false
								end
							else
								v21 = false
							end
							if not v21 then
								error(("%* can be fired by clients but has no rate { n >= 1, perS > 0 }"):format(v13), 2)
							end
						end
						if v52.rate ~= nil then
							v22 = v52.rate
							if type(v22) == "table" then
								v23 = v22.n
								if type(v23) == "number" and v22.n >= 1 then
									v24 = v22.perS
									if type(v24) == "number" then
										v25 = v22.perS > 0
									else
										v25 = false
									end
								else
									v25 = false
								end
							else
								v25 = false
							end
							if not v25 then
								error(("%* has a malformed rate ({ n >= 1, perS > 0 })"):format(v13), 2)
							end
						end
						v26 = v52.places
						if type(v26) == "table" and #v26 ~= 0 then
							for v53, v54 in v26 do
								if v_u_4[v54] then
									continue
								end
								v27 = false
							end
							v27 = true
						else
							v27 = false
						end
						if not v27 then
							error(("%* must list its places (\"lobby\", \"arena\")"):format(v13), 2)
						end
						v28 = v52.doc
						if type(v28) ~= "string" then
							error(("%* has no doc string"):format(v13), 2)
						end
						if v52.studioOnly ~= nil then
							v29 = v52.studioOnly
							if type(v29) ~= "boolean" then
								error(("%*: studioOnly must be a boolean"):format(v13), 2)
							end
						end
						v8[v51] = v12
						v9[v51] = v52
					end
					v30 = v11.Reason
					if v30 == nil then
						break
					end
					if type(v30) ~= "table" then
						error(("%*.Reason must be a table of reason codes"):format(v12), 2)
					end
					for v55, v56 in v30 do
						if type(v55) ~= "string" or type(v56) ~= "string" then
							error(("%*.Reason must map names to string codes"):format(v12), 2)
						end
						if v7[v55] ~= nil and v7[v55] ~= v56 then
							error(("reason %* of %* conflicts with an earlier one (%*)"):format(v55, v12, v7[v55]), 2)
						end
						v7[v55] = v56
					end
				else
					error(("Net/Defs module #%* must return { domain: string, remotes: { [Name]: RemoteDef } }"):format(v10), 2)
					v12 = v11.domain
					for v51, v52 in v11.remotes do
						if type(v51) ~= "string" or v51 == "" then
							error(("a remote of %* has a name that is not a string"):format(v12), 2)
						end
						v13 = ("remote %* (%*)"):format(v51, v12)
						v14 = v8[v51]
						if v14 ~= nil then
							error(("%* is declared twice (also in %*): remote names are unique across domains"):format(v13, v14), 2)
						end
						if type(v52) ~= "table" then
							error(("%* must be a RemoteDef table"):format(v13), 2)
						end
						v15 = v52.kind
						v16 = v52.direction
						if type(v15) ~= "string" or v_u_2[v15] == nil then
							error(("%* has kind %* (Event, UnreliableEvent or Function)"):format(v13, (tostring(v15))), 2)
						end
						if type(v16) ~= "string" or not v_u_3[v16] then
							error(("%* has direction %* (ClientToServer, ServerToClient or Both)"):format(v13, (tostring(v16))), 2)
						end
						v17 = v16 ~= "ServerToClient"
						if v15 == "Function" and v16 ~= "ClientToServer" then
							error(("%*: functions are client-to-server only"):format(v13), 2)
						end
						if v17 then
							v18 = v52.rate
							if type(v18) == "table" then
								v19 = v18.n
								if type(v19) == "number" and v18.n >= 1 then
									v20 = v18.perS
									if type(v20) == "number" then
										v21 = v18.perS > 0
									else
										v21 = false
									end
								else
									v21 = false
								end
							else
								v21 = false
							end
							if not v21 then
								error(("%* can be fired by clients but has no rate { n >= 1, perS > 0 }"):format(v13), 2)
							end
						end
						if v52.rate ~= nil then
							v22 = v52.rate
							if type(v22) == "table" then
								v23 = v22.n
								if type(v23) == "number" and v22.n >= 1 then
									v24 = v22.perS
									if type(v24) == "number" then
										v25 = v22.perS > 0
									else
										v25 = false
									end
								else
									v25 = false
								end
							else
								v25 = false
							end
							if not v25 then
								error(("%* has a malformed rate ({ n >= 1, perS > 0 })"):format(v13), 2)
							end
						end
						v26 = v52.places
						if type(v26) == "table" and #v26 ~= 0 then
							for v53, v54 in v26 do
								if v_u_4[v54] then
									continue
								end
								v27 = false
							end
							v27 = true
						else
							v27 = false
						end
						if not v27 then
							error(("%* must list its places (\"lobby\", \"arena\")"):format(v13), 2)
						end
						v28 = v52.doc
						if type(v28) ~= "string" then
							error(("%* has no doc string"):format(v13), 2)
						end
						if v52.studioOnly ~= nil then
							v29 = v52.studioOnly
							if type(v29) ~= "boolean" then
								error(("%*: studioOnly must be a boolean"):format(v13), 2)
							end
						end
						v8[v51] = v12
						v9[v51] = v52
					end
					v30 = v11.Reason
					if v30 == nil then
						break
					end
					if type(v30) ~= "table" then
						error(("%*.Reason must be a table of reason codes"):format(v12), 2)
					end
					for v55, v56 in v30 do
						if type(v55) ~= "string" or type(v56) ~= "string" then
							error(("%*.Reason must map names to string codes"):format(v12), 2)
						end
						if v7[v55] ~= nil and v7[v55] ~= v56 then
							error(("reason %* of %* conflicts with an earlier one (%*)"):format(v55, v12, v7[v55]), 2)
						end
						v7[v55] = v56
					end
				end
			else
				error(("Net/Defs module #%* must return { domain: string, remotes: { [Name]: RemoteDef } }"):format(v10), 2)
				v12 = v11.domain
				for v51, v52 in v11.remotes do
					if type(v51) ~= "string" or v51 == "" then
						error(("a remote of %* has a name that is not a string"):format(v12), 2)
					end
					v13 = ("remote %* (%*)"):format(v51, v12)
					v14 = v8[v51]
					if v14 ~= nil then
						error(("%* is declared twice (also in %*): remote names are unique across domains"):format(v13, v14), 2)
					end
					if type(v52) ~= "table" then
						error(("%* must be a RemoteDef table"):format(v13), 2)
					end
					v15 = v52.kind
					v16 = v52.direction
					if type(v15) ~= "string" or v_u_2[v15] == nil then
						error(("%* has kind %* (Event, UnreliableEvent or Function)"):format(v13, (tostring(v15))), 2)
					end
					if type(v16) ~= "string" or not v_u_3[v16] then
						error(("%* has direction %* (ClientToServer, ServerToClient or Both)"):format(v13, (tostring(v16))), 2)
					end
					v17 = v16 ~= "ServerToClient"
					if v15 == "Function" and v16 ~= "ClientToServer" then
						error(("%*: functions are client-to-server only"):format(v13), 2)
					end
					if v17 then
						v18 = v52.rate
						if type(v18) == "table" then
							v19 = v18.n
							if type(v19) == "number" and v18.n >= 1 then
								v20 = v18.perS
								if type(v20) == "number" then
									v21 = v18.perS > 0
								else
									v21 = false
								end
							else
								v21 = false
							end
						else
							v21 = false
						end
						if not v21 then
							error(("%* can be fired by clients but has no rate { n >= 1, perS > 0 }"):format(v13), 2)
						end
					end
					if v52.rate ~= nil then
						v22 = v52.rate
						if type(v22) == "table" then
							v23 = v22.n
							if type(v23) == "number" and v22.n >= 1 then
								v24 = v22.perS
								if type(v24) == "number" then
									v25 = v22.perS > 0
								else
									v25 = false
								end
							else
								v25 = false
							end
						else
							v25 = false
						end
						if not v25 then
							error(("%* has a malformed rate ({ n >= 1, perS > 0 })"):format(v13), 2)
						end
					end
					v26 = v52.places
					if type(v26) == "table" and #v26 ~= 0 then
						for v53, v54 in v26 do
							if v_u_4[v54] then
								continue
							end
							v27 = false
						end
						v27 = true
					else
						v27 = false
					end
					if not v27 then
						error(("%* must list its places (\"lobby\", \"arena\")"):format(v13), 2)
					end
					v28 = v52.doc
					if type(v28) ~= "string" then
						error(("%* has no doc string"):format(v13), 2)
					end
					if v52.studioOnly ~= nil then
						v29 = v52.studioOnly
						if type(v29) ~= "boolean" then
							error(("%*: studioOnly must be a boolean"):format(v13), 2)
						end
					end
					v8[v51] = v12
					v9[v51] = v52
				end
				v30 = v11.Reason
				if v30 == nil then
					break
				end
				if type(v30) ~= "table" then
					error(("%*.Reason must be a table of reason codes"):format(v12), 2)
				end
				for v55, v56 in v30 do
					if type(v55) ~= "string" or type(v56) ~= "string" then
						error(("%*.Reason must map names to string codes"):format(v12), 2)
					end
					if v7[v55] ~= nil and v7[v55] ~= v56 then
						error(("reason %* of %* conflicts with an earlier one (%*)"):format(v55, v12, v7[v55]), 2)
					end
					v7[v55] = v56
				end
			end
		else
			error(("Net/Defs module #%* must return { domain: string, remotes: { [Name]: RemoteDef } }"):format(v10), 2)
			v12 = v11.domain
			for v51, v52 in v11.remotes do
				if type(v51) ~= "string" or v51 == "" then
					error(("a remote of %* has a name that is not a string"):format(v12), 2)
				end
				v13 = ("remote %* (%*)"):format(v51, v12)
				v14 = v8[v51]
				if v14 ~= nil then
					error(("%* is declared twice (also in %*): remote names are unique across domains"):format(v13, v14), 2)
				end
				if type(v52) ~= "table" then
					error(("%* must be a RemoteDef table"):format(v13), 2)
				end
				v15 = v52.kind
				v16 = v52.direction
				if type(v15) ~= "string" or v_u_2[v15] == nil then
					error(("%* has kind %* (Event, UnreliableEvent or Function)"):format(v13, (tostring(v15))), 2)
				end
				if type(v16) ~= "string" or not v_u_3[v16] then
					error(("%* has direction %* (ClientToServer, ServerToClient or Both)"):format(v13, (tostring(v16))), 2)
				end
				v17 = v16 ~= "ServerToClient"
				if v15 == "Function" and v16 ~= "ClientToServer" then
					error(("%*: functions are client-to-server only"):format(v13), 2)
				end
				if v17 then
					v18 = v52.rate
					if type(v18) == "table" then
						v19 = v18.n
						if type(v19) == "number" and v18.n >= 1 then
							v20 = v18.perS
							if type(v20) == "number" then
								v21 = v18.perS > 0
							else
								v21 = false
							end
						else
							v21 = false
						end
					else
						v21 = false
					end
					if not v21 then
						error(("%* can be fired by clients but has no rate { n >= 1, perS > 0 }"):format(v13), 2)
					end
				end
				if v52.rate ~= nil then
					v22 = v52.rate
					if type(v22) == "table" then
						v23 = v22.n
						if type(v23) == "number" and v22.n >= 1 then
							v24 = v22.perS
							if type(v24) == "number" then
								v25 = v22.perS > 0
							else
								v25 = false
							end
						else
							v25 = false
						end
					else
						v25 = false
					end
					if not v25 then
						error(("%* has a malformed rate ({ n >= 1, perS > 0 })"):format(v13), 2)
					end
				end
				v26 = v52.places
				if type(v26) == "table" and #v26 ~= 0 then
					for v53, v54 in v26 do
						if v_u_4[v54] then
							continue
						end
						v27 = false
					end
					v27 = true
				else
					v27 = false
				end
				if not v27 then
					error(("%* must list its places (\"lobby\", \"arena\")"):format(v13), 2)
				end
				v28 = v52.doc
				if type(v28) ~= "string" then
					error(("%* has no doc string"):format(v13), 2)
				end
				if v52.studioOnly ~= nil then
					v29 = v52.studioOnly
					if type(v29) ~= "boolean" then
						error(("%*: studioOnly must be a boolean"):format(v13), 2)
					end
				end
				v8[v51] = v12
				v9[v51] = v52
			end
			v30 = v11.Reason
			if v30 == nil then
				break
			end
			if type(v30) ~= "table" then
				error(("%*.Reason must be a table of reason codes"):format(v12), 2)
			end
			for v55, v56 in v30 do
				if type(v55) ~= "string" or type(v56) ~= "string" then
					error(("%*.Reason must map names to string codes"):format(v12), 2)
				end
				if v7[v55] ~= nil and v7[v55] ~= v56 then
					error(("reason %* of %* conflicts with an earlier one (%*)"):format(v55, v12, v7[v55]), 2)
				end
				v7[v55] = v56
			end
		end
	end
	return v9, v7
end
function v_u_1.newBucket(p57, p58) -- name: newBucket
	return {
		["tokens"] = p57.n,
		["at"] = p58
	}
end
function v_u_1.take(p59, p60, p61) -- name: take
	local v62 = p61 - p59.at
	local v63 = math.max(0, v62)
	local v64 = p60.n
	local v65 = p59.tokens + v63 * p60.n / p60.perS
	p59.tokens = math.min(v64, v65)
	p59.at = p61
	if p59.tokens < 1 then
		return false
	end
	p59.tokens = p59.tokens - 1
	return true
end
local v_u_66 = nil
local v_u_67 = nil
local v_u_68 = nil
local function v_u_81() -- name: defsModules
	local v69 = script.Parent:FindFirstChild("Defs")
	if v69 == nil then
		return {}
	end
	local v70 = {}
	for _, v71 in v69:GetDescendants() do
		if not v71:IsA("ModuleScript") then
			continue
		end
		local v72 = v71.Parent
		local v73 = false
		while v72 and v72 ~= v69 do
			if v72:IsA("ModuleScript") then
				v73 = true
				break
			end
			v72 = v72.Parent
		end
		if v73 then
			break
		end
		table.insert(v70, v71)
	end
	table.sort(v70, function(p74, p75)
		return p74:GetFullName() < p75:GetFullName()
	end)
	local v76 = require
	local v77 = {}
	for _, v78 in v70 do
		local v79, v80 = pcall(v76, v78)
		if not v79 then
			error(("Net/Defs: %* failed to load: %*"):format(v78:GetFullName(), v80), 0)
		end
		table.insert(v77, v80)
	end
	return v77
end
local v_u_82 = nil
local function v_u_86() -- name: place
	-- upvalues: (ref) v_u_82
	local v83 = v_u_82
	if v83 then
		return v83
	end
	if not game:GetService("RunService"):IsServer() then
		local v84 = game:GetService("ReplicatedStorage"):FindFirstChild("Place")
		local v85
		if v84 then
			v85 = v84:GetAttribute("Place")
		else
			v85 = nil
		end
		if v85 == "lobby" or v85 == "arena" then
			v_u_82 = v85
			return v85
		end
	end
	return nil
end
local function v_u_92(p87) -- name: definitionOf
	-- upvalues: (ref) v_u_67, (copy) v_u_1, (copy) v_u_81, (ref) v_u_68, (copy) v_u_86
	local v88 = v_u_67
	if not v88 then
		local v89
		v88, v89 = v_u_1.merge((v_u_81()))
		v_u_67 = v88
		v_u_68 = table.freeze(v89)
	end
	local v90 = v88[p87]
	if v90 == nil then
		error(("unknown remote \"%*\": declare it in Net/Defs"):format(p87), 3)
	end
	if v90.studioOnly and not require(script.Parent.Parent.Util.Sandbox).studio() then
		error(("remote \"%*\" is studio-only"):format(p87), 3)
	end
	local v91 = v_u_86()
	if v91 and not table.find(v90.places, v91) then
		error(("remote \"%*\" is not created in the %* place (its places: %*)"):format(p87, v91, (table.concat(v90.places, ", "))), 3)
	end
	return v90
end
local v_u_93 = nil
local function v_u_97() -- name: getFolder
	-- upvalues: (ref) v_u_93
	local v94 = v_u_93
	if v94 then
		return v94
	end
	local v95 = game:GetService("ReplicatedStorage")
	local v96
	if game:GetService("RunService"):IsServer() then
		v96 = v95:FindFirstChild("Remotes")
		if not v96 then
			v96 = Instance.new("Folder")
			v96.Name = "Remotes"
			v96.Parent = v95
		end
	else
		v96 = v95:WaitForChild("Remotes")
	end
	v_u_93 = v96
	return v96
end
local function v_u_104(p98, p99) -- name: getRemote
	-- upvalues: (copy) v_u_97, (copy) v_u_2
	local v100 = v_u_97()
	local v101 = v100:FindFirstChild(p98)
	if v101 then
		return v101
	end
	if not game:GetService("RunService"):IsServer() then
		local v102 = v100:WaitForChild(p98, 10)
		if v102 == nil then
			error(("remote \"%*\" did not appear in ReplicatedStorage.Remotes within %* s"):format(p98, 10), 3)
		end
		return v102
	end
	local v103 = Instance.new(v_u_2[p99.kind])
	v103.Name = p98
	v103.Parent = v100
	return v103
end
local function v_u_105() -- name: notReady
	-- upvalues: (copy) v_u_5
	return false, v_u_5.NotReady
end
local v_u_106 = {}
local v_u_107 = {}
local v_u_108 = {}
local v_u_109 = nil
function v_u_1.createAll(p110) -- name: createAll
	-- upvalues: (copy) v_u_4, (ref) v_u_82, (copy) v_u_97, (ref) v_u_67, (copy) v_u_1, (copy) v_u_81, (ref) v_u_68, (copy) v_u_104, (copy) v_u_106, (copy) v_u_105
	local v111 = game:GetService("RunService"):IsServer()
	assert(v111, "Remotes.createAll is server-only")
	local v112 = v_u_4[p110]
	local v113 = ("Remotes.createAll: the place is \"lobby\" or \"arena\", not %*"):format((tostring(p110)))
	assert(v112, v113)
	v_u_82 = p110
	local v114 = v_u_97()
	local v115 = require(script.Parent.Parent.Util.Sandbox).studio()
	local v116 = 0
	local v117 = v_u_67
	local v118, v119
	if v117 then
		v118 = nil
		v119 = nil
	else
		local v120
		v117, v120 = v_u_1.merge((v_u_81()))
		v_u_67 = v117
		v_u_68 = table.freeze(v120)
		v118 = nil
		v119 = nil
	end
	for v121, v122 in v117, v118, v119 do
		if not table.find(v122.places, p110) or v122.studioOnly and not v115 then
			continue
		end
		local v123 = v_u_104(v121, v122)
		if v122.kind == "Function" and not v_u_106[v121] then
			v123.OnServerInvoke = v_u_105
		end
		v116 = v116 + 1
	end
	v114:SetAttribute("Count", v116)
	v114:SetAttribute("Ready", true)
end
local v_u_124 = {}
local v_u_125 = false
local v_u_126 = {}
function v_u_1.onRateExceeded(p127) -- name: onRateExceeded
	-- upvalues: (copy) v_u_126
	local v128 = type(p127) == "function"
	assert(v128, "Remotes.onRateExceeded takes a function")
	local v_u_129 = {
		["fn"] = p127
	}
	local v130 = v_u_126
	table.insert(v130, v_u_129)
	return function()
		-- upvalues: (ref) v_u_126, (copy) v_u_129
		local v131 = table.find(v_u_126, v_u_129)
		if v131 then
			table.remove(v_u_126, v131)
		end
	end
end
local function v_u_144(p_u_132, p_u_133, p134) -- name: allow
	-- upvalues: (ref) v_u_125, (copy) v_u_124, (copy) v_u_1, (ref) v_u_66, (copy) v_u_126
	if not v_u_125 then
		v_u_125 = true
		game:GetService("Players").PlayerRemoving:Connect(function(p135)
			-- upvalues: (ref) v_u_124
			v_u_124[p135] = nil
		end)
	end
	local v136 = v_u_124[p_u_132]
	if v136 == nil then
		v136 = {}
		v_u_124[p_u_132] = v136
	end
	local v137 = os.clock()
	local v138 = v136[p_u_133]
	if v138 == nil then
		v138 = v_u_1.newBucket(p134, v137)
		v136[p_u_133] = v138
	end
	if v_u_1.take(v138, p134, v137) then
		return true
	end
	local v139 = v_u_66
	if not v139 then
		v139 = require(script.Parent.Parent.Util.Log).scope("Remotes")
		v_u_66 = v139
	end
	v139.every(("rate:%*"):format(p_u_133), 30, (("%* exceeded the rate of %*"):format(p_u_132.Name, p_u_133)))
	for _, v_u_140 in table.clone(v_u_126) do
		local v141, v142 = pcall(function()
			-- upvalues: (copy) v_u_140, (copy) p_u_132, (copy) p_u_133
			v_u_140.fn(p_u_132, p_u_133)
			return nil
		end)
		if v141 then
			continue
		end
		local v143 = v_u_66
		if not v143 then
			v143 = require(script.Parent.Parent.Util.Log).scope("Remotes")
			v_u_66 = v143
		end
		v143.every(("rateListener:%*"):format(p_u_133), 5, (("a rate listener of %* failed: %*"):format(p_u_133, v142)))
	end
	return false
end
local function v_u_154(p145, p146) -- name: handled
	-- upvalues: (copy) v_u_92
	local v147 = game:GetService("RunService"):IsServer()
	local v148 = ("%*: server handlers are server-only"):format(p145)
	assert(v147, v148)
	local v149 = v_u_92(p145)
	local v150 = v149.kind == p146
	local v151 = ("%* is a %*, not a %*"):format(p145, v149.kind, p146)
	assert(v150, v151)
	local v152 = v149.direction ~= "ServerToClient"
	local v153 = ("%* is server-to-client only"):format(p145)
	assert(v152, v153)
	return v149, v149.rate
end
local function v_u_168(p_u_155, p156, p_u_157) -- name: bindEvent
	-- upvalues: (copy) v_u_154, (copy) v_u_108, (copy) v_u_107, (copy) v_u_104, (copy) v_u_144, (ref) v_u_66
	local v158, v_u_159 = v_u_154(p_u_155, p156)
	if v_u_108[p_u_155] ~= nil then
		error(("%* is bound through a pod scope (Pod.remotes): it cannot also have a global handler"):format(p_u_155), 3)
	end
	local v160 = v_u_107[p_u_155]
	if v160 and v160.Connected then
		error(("%* already has a server handler (one per remote)"):format(p_u_155), 3)
	end
	local v167 = v_u_104(p_u_155, v158).OnServerEvent:Connect(function(p161, ...)
		-- upvalues: (ref) v_u_144, (copy) p_u_155, (copy) v_u_159, (copy) p_u_157, (ref) v_u_66
		if v_u_144(p161, p_u_155, v_u_159) then
			local v162 = p_u_157
			local v163 = debug.traceback
			local v164, v165 = xpcall(v162, v163, p161, ...)
			if not v164 then
				local v166 = v_u_66
				if not v166 then
					v166 = require(script.Parent.Parent.Util.Log).scope("Remotes")
					v_u_66 = v166
				end
				v166.every(("error:%*"):format(p_u_155), 5, (("%* handler failed: %*"):format(p_u_155, v165)))
			end
		end
	end)
	v_u_107[p_u_155] = v167
	return v167
end
function v_u_1.onEvent(p169, p170) -- name: onEvent
	-- upvalues: (copy) v_u_168
	return v_u_168(p169, "Event", p170)
end
function v_u_1.onUnreliable(p171, p172) -- name: onUnreliable
	-- upvalues: (copy) v_u_168
	return v_u_168(p171, "UnreliableEvent", p172)
end
local function v_u_186(p173, p174, p175, ...) -- name: answer
	-- upvalues: (ref) v_u_66, (copy) v_u_5
	local v176 = table.pack
	local v177 = debug.traceback
	local v178 = v176(xpcall(p174, v177, p175, ...))
	if not v178[1] then
		local v179 = v_u_66
		if not v179 then
			v179 = require(script.Parent.Parent.Util.Log).scope("Remotes")
			v_u_66 = v179
		end
		v179.every(("error:%*"):format(p173), 5, (("%* failed: %*"):format(p173, v178[2])))
		return false, v_u_5.Error
	end
	local v180 = v178[2]
	if type(v180) == "boolean" then
		local v181 = v178.n
		return table.unpack(v178, 2, v181)
	end
	local v182 = v_u_66
	if not v182 then
		v182 = require(script.Parent.Parent.Util.Log).scope("Remotes")
		v_u_66 = v182
	end
	local v183 = v182.every
	local v184 = ("answer:%*"):format(p173)
	local v185 = v178[2]
	v183(v184, 5, (("%* answered %*, not (ok, reason?, ...)"):format(p173, (typeof(v185)))))
	return false, v_u_5.Error
end
function v_u_1.onInvoke(p_u_187, p_u_188) -- name: onInvoke
	-- upvalues: (copy) v_u_154, (copy) v_u_108, (copy) v_u_106, (copy) v_u_104, (copy) v_u_144, (copy) v_u_5, (copy) v_u_186
	local v189, v_u_190 = v_u_154(p_u_187, "Function")
	local v191 = v_u_108[p_u_187] == nil
	local v192 = ("%* is bound through a pod scope (Pod.remotes): it cannot also have a global handler"):format(p_u_187)
	assert(v191, v192)
	local v193 = not v_u_106[p_u_187]
	local v194 = ("%* already has a handler (one per function)"):format(p_u_187)
	assert(v193, v194)
	v_u_106[p_u_187] = true
	v_u_104(p_u_187, v189).OnServerInvoke = function(p195, ...)
		-- upvalues: (ref) v_u_144, (copy) p_u_187, (copy) v_u_190, (ref) v_u_5, (ref) v_u_186, (copy) p_u_188
		if v_u_144(p195, p_u_187, v_u_190) then
			return v_u_186(p_u_187, p_u_188, p195, ...)
		else
			return false, v_u_5.TooFast
		end
	end
end
local function v_u_205(p196) -- name: sender
	-- upvalues: (copy) v_u_92, (copy) v_u_104
	local v197 = game:GetService("RunService"):IsServer()
	local v198 = ("%*: sending to clients is server-only"):format(p196)
	assert(v197, v198)
	local v199 = v_u_92(p196)
	local v200 = v199.kind ~= "Function"
	local v201 = ("%* is a function"):format(p196)
	assert(v200, v201)
	local v202 = v199.direction ~= "ClientToServer"
	local v203 = ("%* is client-to-server only"):format(p196)
	assert(v202, v203)
	local v204 = v_u_104(p196, v199)
	if v199.kind == "UnreliableEvent" then
		return nil, v204
	else
		return v204, nil
	end
end
local function v_u_209(p206, p207, p208, ...) -- name: send
	if p206 then
		p206:FireClient(p208, ...)
	elseif p207 then
		p207:FireClient(p208, ...)
	end
end
function v_u_1.fireClient(p210, p211, ...) -- name: fireClient
	-- upvalues: (copy) v_u_205, (copy) v_u_209
	local v212, v213 = v_u_205(p210)
	v_u_209(v212, v213, p211, ...)
end
function v_u_1.fireClients(p214, p215, ...) -- name: fireClients
	-- upvalues: (copy) v_u_205, (copy) v_u_209
	local v216, v217 = v_u_205(p214)
	for _, v218 in p215 do
		v_u_209(v216, v217, v218, ...)
	end
end
function v_u_1.fireAll(p219, ...) -- name: fireAll
	-- upvalues: (copy) v_u_205
	local v220, v221 = v_u_205(p219)
	if v220 then
		v220:FireAllClients(...)
	elseif v221 then
		v221:FireAllClients(...)
	end
end
function v_u_1.fireAllExcept(p222, p223, ...) -- name: fireAllExcept
	-- upvalues: (copy) v_u_205, (copy) v_u_209
	local v224, v225 = v_u_205(p222)
	for _, v226 in game:GetService("Players"):GetPlayers() do
		if v226 == p223 then
			continue
		end
		v_u_209(v224, v225, v226, ...)
	end
end
function v_u_1.fireNear(p227, p228, p229, p230, ...) -- name: fireNear
	-- upvalues: (copy) v_u_205, (copy) v_u_209
	local v231, v232 = v_u_205(p227)
	for _, v233 in game:GetService("Players"):GetPlayers() do
		if v233 == p230 then
			continue
		end
		local v234 = v233.ReplicationFocus
		local v235
		if v234 and v234:IsA("BasePart") then
			v235 = v234.Position
		else
			local v236 = v233.Character
			local v237
			if v236 then
				v237 = v236.PrimaryPart
			else
				v237 = nil
			end
			if v237 then
				v235 = v237.CFrame.Position
			else
				v235 = nil
			end
		end
		if not v235 or (v235 - p228).Magnitude > p229 then
			continue
		end
		v_u_209(v231, v232, v233, ...)
	end
end
local function v_u_270(p_u_238, p239, p_u_240, p241) -- name: bindScoped
	-- upvalues: (copy) v_u_154, (copy) v_u_108, (copy) v_u_107, (copy) v_u_106, (copy) v_u_104, (copy) v_u_144, (copy) v_u_5, (ref) v_u_109, (ref) v_u_66, (copy) v_u_186
	local v242, v_u_243 = v_u_154(p_u_238, p239)
	local v244 = type(p_u_240) == "number"
	local v245 = ("%*: a scope\'s id is a number"):format(p_u_238)
	assert(v244, v245)
	local v_u_246 = v_u_108[p_u_238]
	if v_u_246 == nil then
		local v247 = v_u_107[p_u_238]
		if v247 and v247.Connected or v_u_106[p_u_238] then
			error(("%* already has a global handler: it cannot also be bound through a pod scope"):format(p_u_238), 3)
		end
		v_u_246 = {}
		v_u_108[p_u_238] = v_u_246
		local v248 = v_u_104(p_u_238, v242)
		if p239 == "Function" then
			v_u_106[p_u_238] = true
			function v248.OnServerInvoke(p249, ...)
				-- upvalues: (ref) v_u_144, (copy) p_u_238, (copy) v_u_243, (ref) v_u_5, (copy) v_u_246, (ref) v_u_109, (ref) v_u_66, (ref) v_u_186
				if v_u_144(p249, p_u_238, v_u_243) then
					local v250 = v_u_246
					local v251 = v_u_109
					local v252
					if v251 == nil then
						v252 = 1
					else
						local v253
						v253, v252 = pcall(v251, p249)
						if not v253 or type(v252) ~= "number" then
							if v253 then
								v252 = 1
							else
								local v254 = v_u_66
								if not v254 then
									v254 = require(script.Parent.Parent.Util.Log).scope("Remotes")
									v_u_66 = v254
								end
								v254.every("router", 5, (("the pod router errored: %*"):format(v252)))
								v252 = 1
							end
						end
					end
					local v255 = v250[v252]
					if v255 == nil then
						return false, v_u_5.NotAllowed
					else
						return v_u_186(p_u_238, v255.fn, p249, ...)
					end
				else
					return false, v_u_5.TooFast
				end
			end
		else
			v248.OnServerEvent:Connect(function(p256, ...)
				-- upvalues: (ref) v_u_144, (copy) p_u_238, (copy) v_u_243, (ref) v_u_109, (ref) v_u_66, (copy) v_u_246
				if v_u_144(p256, p_u_238, v_u_243) then
					local v257 = v_u_109
					local v258
					if v257 == nil then
						v258 = 1
					else
						local v259
						v259, v258 = pcall(v257, p256)
						if not v259 or type(v258) ~= "number" then
							if v259 then
								v258 = 1
							else
								local v260 = v_u_66
								if not v260 then
									v260 = require(script.Parent.Parent.Util.Log).scope("Remotes")
									v_u_66 = v260
								end
								v260.every("router", 5, (("the pod router errored: %*"):format(v258)))
								v258 = 1
							end
						end
					end
					local v261 = v_u_246[v258]
					if v261 == nil then
						local v262 = v_u_66
						if not v262 then
							v262 = require(script.Parent.Parent.Util.Log).scope("Remotes")
							v_u_66 = v262
						end
						v262.once(("drop:%*:%*"):format(p_u_238, v258), (("%* from %* dropped: pod %* has no handler"):format(p_u_238, p256.Name, v258)))
					else
						local v263 = v261.fn
						local v264 = debug.traceback
						local v265, v266 = xpcall(v263, v264, p256, ...)
						if not v265 then
							local v267 = v_u_66
							if not v267 then
								v267 = require(script.Parent.Parent.Util.Log).scope("Remotes")
								v_u_66 = v267
							end
							v267.every(("error:%*"):format(p_u_238), 5, (("%* handler failed: %*"):format(p_u_238, v266)))
						end
					end
				else
					return
				end
			end)
		end
	end
	if v_u_246[p_u_240] ~= nil then
		error(("%* already has a server handler in pod %* (one per remote)"):format(p_u_238, p_u_240), 3)
	end
	local v_u_268 = {
		["fn"] = p241
	}
	v_u_246[p_u_240] = v_u_268
	local v_u_269 = {
		["Connected"] = true,
		["Disconnect"] = function(_) -- name: Disconnect
			-- upvalues: (copy) v_u_246, (copy) p_u_240, (copy) v_u_268, (copy) v_u_269
			if v_u_246[p_u_240] == v_u_268 then
				v_u_246[p_u_240] = nil
			end
			v_u_269.Connected = false
		end
	}
	return v_u_269
end
function v_u_1.setRouter(p271) -- name: setRouter
	-- upvalues: (ref) v_u_109
	local v272 = p271 == nil and true or type(p271) == "function"
	assert(v272, "Remotes.setRouter takes a function or nil")
	v_u_109 = p271
end
function v_u_1.scope(p_u_273, p_u_274) -- name: scope
	-- upvalues: (copy) v_u_270, (copy) v_u_1, (ref) v_u_109, (copy) v_u_205, (copy) v_u_209
	local v275
	if type(p_u_273) == "function" then
		v275 = type(p_u_274) == "function"
	else
		v275 = false
	end
	assert(v275, "Remotes.scope takes idOf() and member(player)")
	return {
		["onEvent"] = function(p276, p277) -- name: onEvent
			-- upvalues: (ref) v_u_270, (copy) p_u_273
			return v_u_270(p276, "Event", p_u_273(), p277)
		end,
		["onUnreliable"] = function(p278, p279) -- name: onUnreliable
			-- upvalues: (ref) v_u_270, (copy) p_u_273
			return v_u_270(p278, "UnreliableEvent", p_u_273(), p279)
		end,
		["onInvoke"] = function(p280, p281) -- name: onInvoke
			-- upvalues: (ref) v_u_270, (copy) p_u_273
			v_u_270(p280, "Function", p_u_273(), p281)
		end,
		["onRateExceeded"] = function(p_u_282) -- name: onRateExceeded
			-- upvalues: (ref) v_u_1, (copy) p_u_274
			local v283 = type(p_u_282) == "function"
			assert(v283, "onRateExceeded takes a function")
			return v_u_1.onRateExceeded(function(p284, p285)
				-- upvalues: (ref) p_u_274, (copy) p_u_282
				if p_u_274(p284) then
					p_u_282(p284, p285)
				end
			end)
		end,
		["fireClient"] = v_u_1.fireClient,
		["fireClients"] = v_u_1.fireClients,
		["fireNear"] = v_u_1.fireNear,
		["fireAll"] = function(p286, ...) -- name: fireAll
			-- upvalues: (ref) v_u_109, (copy) p_u_273, (ref) v_u_1, (ref) v_u_205, (copy) p_u_274, (ref) v_u_209
			if v_u_109 == nil then
				if p_u_273() == 1 then
					v_u_1.fireAll(p286, ...)
				else
					v_u_205(p286)
				end
			else
				local v287, v288 = v_u_205(p286)
				for _, v289 in game:GetService("Players"):GetPlayers() do
					if not p_u_274(v289) then
						continue
					end
					v_u_209(v287, v288, v289, ...)
				end
				return
			end
		end,
		["fireAllExcept"] = function(p290, p291, ...) -- name: fireAllExcept
			-- upvalues: (ref) v_u_109, (copy) p_u_273, (ref) v_u_1, (ref) v_u_205, (copy) p_u_274, (ref) v_u_209
			if v_u_109 == nil then
				if p_u_273() == 1 then
					v_u_1.fireAllExcept(p290, p291, ...)
				else
					v_u_205(p290)
				end
			else
				local v292, v293 = v_u_205(p290)
				for _, v294 in game:GetService("Players"):GetPlayers() do
					if v294 == p291 or not p_u_274(v294) then
						continue
					end
					v_u_209(v292, v293, v294, ...)
				end
				return
			end
		end,
		["Reason"] = v_u_1.Reason
	}
end
function v_u_1.waitReady() -- name: waitReady
	-- upvalues: (copy) v_u_97
	local v295 = not game:GetService("RunService"):IsServer()
	assert(v295, "Remotes.waitReady is client-only")
	local v296 = v_u_97()
	while v296:GetAttribute("Ready") ~= true do
		v296:GetAttributeChangedSignal("Ready"):Wait()
	end
	local v297 = v296:GetAttribute("Count")
	if type(v297) == "number" then
		while #v296:GetChildren() < v297 do
			v296.ChildAdded:Wait()
		end
	end
end
function v_u_1.fire(p298, ...) -- name: fire
	-- upvalues: (copy) v_u_92, (copy) v_u_104
	local v299 = not game:GetService("RunService"):IsServer()
	assert(v299, "Remotes.fire is client-only")
	local v300 = v_u_92(p298)
	local v301 = v300.kind ~= "Function"
	local v302 = ("%* is a function: use Remotes.invoke"):format(p298)
	assert(v301, v302)
	local v303 = v300.direction ~= "ServerToClient"
	local v304 = ("%* is server-to-client only"):format(p298)
	assert(v303, v304)
	local v305 = v_u_104(p298, v300)
	if v300.kind == "UnreliableEvent" then
		v305:FireServer(...)
	else
		v305:FireServer(...)
	end
end
function v_u_1.invoke(p306, ...) -- name: invoke
	-- upvalues: (copy) v_u_92, (copy) v_u_104, (ref) v_u_66, (copy) v_u_5
	local v307 = not game:GetService("RunService"):IsServer()
	assert(v307, "Remotes.invoke is client-only")
	local v308 = v_u_92(p306)
	local v309 = v308.kind == "Function"
	local v310 = ("%* is not a function"):format(p306)
	assert(v309, v310)
	local v311 = v_u_104(p306, v308)
	local v312 = table.pack
	local v313 = v311.InvokeServer
	local v314 = v312(pcall(v313, v311, ...))
	if v314[1] then
		local v315 = v314[2]
		if type(v315) ~= "boolean" then
			return false, v_u_5.Error
		end
		local v316 = v314.n
		return table.unpack(v314, 2, v316)
	else
		local v317 = v_u_66
		if not v317 then
			v317 = require(script.Parent.Parent.Util.Log).scope("Remotes")
			v_u_66 = v317
		end
		v317.warn((("%* failed: %*"):format(p306, v314[2])))
		return false, v_u_5.Error
	end
end
function v_u_1.onClient(p318, p319) -- name: onClient
	-- upvalues: (copy) v_u_92, (copy) v_u_104
	local v320 = not game:GetService("RunService"):IsServer()
	assert(v320, "Remotes.onClient is client-only")
	local v321 = v_u_92(p318)
	local v322 = v321.kind ~= "Function"
	local v323 = ("%* is a function"):format(p318)
	assert(v322, v323)
	local v324 = v321.direction ~= "ClientToServer"
	local v325 = ("%* is client-to-server only"):format(p318)
	assert(v324, v325)
	local v326 = v_u_104(p318, v321)
	if v321.kind == "UnreliableEvent" then
		return v326.OnClientEvent:Connect(p319)
	else
		return v326.OnClientEvent:Connect(p319)
	end
end
function v_u_1.definition(p327) -- name: definition
	-- upvalues: (ref) v_u_67, (copy) v_u_1, (copy) v_u_81, (ref) v_u_68
	local v328 = v_u_67
	if not v328 then
		local v329
		v328, v329 = v_u_1.merge((v_u_81()))
		v_u_67 = v328
		v_u_68 = table.freeze(v329)
	end
	local v330 = v328[p327]
	local v331 = ("unknown remote \"%*\""):format(p327)
	assert(v330, v331)
	return v330
end
function v_u_1.all() -- name: all
	-- upvalues: (ref) v_u_67, (copy) v_u_1, (copy) v_u_81, (ref) v_u_68
	local v332 = table.clone
	local v333 = v_u_67
	if not v333 then
		local v334
		v333, v334 = v_u_1.merge((v_u_81()))
		v_u_67 = v333
		v_u_68 = table.freeze(v334)
	end
	return v332(v333)
end
function v_u_1.reasons() -- name: reasons
	-- upvalues: (ref) v_u_67, (copy) v_u_1, (copy) v_u_81, (ref) v_u_68
	if not v_u_67 then
		local v335, v336 = v_u_1.merge((v_u_81()))
		v_u_67 = v335
		v_u_68 = table.freeze(v336)
	end
	return v_u_68
end
function v_u_1.folder() -- name: folder
	-- upvalues: (copy) v_u_97
	return v_u_97()
end
return v_u_1