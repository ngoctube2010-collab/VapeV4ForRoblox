local v_u_1 = game:GetService("RunService")
local v_u_2 = require(script.Parent.Parent.Util.Sandbox)
local v3 = require(script.Parent.Parent.Util.Signal)
local v_u_4 = require(script.Parent.Parent.Models.ItemRig)
local v_u_5 = require(script.Parent.MeshCodec)
local v6 = require(script.Parent.Parent.Config.Viewmodel)
local v_u_7 = require(script.Parent.Uploaded)
local v_u_8 = {
	["Ready"] = v3.new(),
	["preloadPerFrame"] = 2,
	["preloadGroups"] = { "Cards", "Items" }
}
local v_u_9 = {}
for _, v10 in v_u_7 do
	for v11, v12 in v10 do
		v_u_9[v11] = v12
	end
end
local v_u_13 = script.Parent.Data
local v_u_14 = CFrame.Angles(0, 3.141592653589793, 0)
local v_u_15 = v6.meshes
local v_u_16 = {}
local v_u_17 = {}
local v_u_18 = {}
local v_u_19 = {}
local v_u_20 = {}
local v_u_21 = {}
local v_u_22 = {}
local v_u_23 = 0
local v_u_24 = {
	["Block"] = true,
	["Wedge"] = true,
	["Cylinder"] = true,
	["Ball"] = true,
	["CornerWedge"] = true
}
local function v_u_26(p25) -- name: cframe
	if #p25 == 3 then
		return CFrame.new(p25[1], p25[2], p25[3])
	else
		return CFrame.new(p25[1], p25[2], p25[3], p25[4], p25[5], p25[6], p25[7], p25[8], p25[9], p25[10], p25[11], p25[12]):Orthonormalize()
	end
end
local function v_u_32(p27) -- name: dataModule
	-- upvalues: (copy) v_u_17, (copy) v_u_13
	local v28 = v_u_17[p27]
	if v28 == false then
		return nil
	end
	if v28 then
		return v28
	end
	local v29 = nil
	for _, v30 in v_u_13:GetChildren() do
		local v31 = v30:FindFirstChild(p27)
		if not (v31 and v31:IsA("ModuleScript")) then
			continue
		end
		v29 = v31
	end
	v_u_17[p27] = v29 or false
	return v29
end
function v_u_8.has(p33) -- name: has
	-- upvalues: (copy) v_u_32
	return v_u_32(p33) ~= nil
end
function v_u_8.data(p34) -- name: data
	-- upvalues: (copy) v_u_18, (copy) v_u_32
	local v35 = v_u_18[p34]
	if v35 then
		return v35
	end
	local v36 = v_u_32(p34)
	local v37 = ("no mesh data for %*"):format(p34)
	assert(v36, v37)
	local v38 = require(v36)
	v_u_18[p34] = v38
	return v38
end
function v_u_8.group(p39) -- name: group
	-- upvalues: (copy) v_u_32, (copy) v_u_13
	local v40 = v_u_32(p39)
	local v41
	if v40 then
		v41 = v40.Parent
	else
		v41 = nil
	end
	if v41 and v41 ~= v_u_13 then
		return v41.Name
	else
		return nil
	end
end
local function v_u_50(p42, p43) -- name: payloadModule
	-- upvalues: (copy) v_u_1
	local v44 = { script.Parent:FindFirstChild("Payload") }
	if v_u_1:IsServer() then
		local v45 = game:GetService("ServerScriptService"):FindFirstChild("Meshes")
		local v46
		if v45 then
			v46 = v45:FindFirstChild("Payload")
		else
			v46 = nil
		end
		table.insert(v44, v46)
	end
	for _, v47 in v44 do
		local v48
		if v47 then
			v48 = v47:FindFirstChild(p43)
		else
			v48 = nil
		end
		local v49
		if v48 then
			v49 = v48:FindFirstChild(p42)
		else
			v49 = nil
		end
		if not (v49 and v49:IsA("ModuleScript")) then
			continue
		end
		return v49
	end
	return nil
end
local function v_u_64(p51, p52) -- name: fillMeshes
	-- upvalues: (copy) v_u_50, (copy) v_u_8, (copy) v_u_21
	local v53 = false
	for _, v54 in p52.parts do
		if v54.mesh ~= nil and v54.mesh ~= "" then
			continue
		end
		v53 = true
	end
	if not v53 then
		return true
	end
	local v55 = v_u_50(p51, p52.group or (v_u_8.group(p51) or ""))
	local v56, v57
	if v55 then
		local v58 = require
		v56, v57 = pcall(v58, v55)
		if not v56 then
			local v59 = ("payload:%*"):format(p51)
			local v60 = ("the payload of %* did not load: %*"):format(p51, v57)
			if not v_u_21[v59] then
				v_u_21[v59] = true
				warn((("[MeshFactory] %*"):format(v60)))
			end
		end
	else
		v56 = false
		v57 = nil
	end
	if not v56 or type(v57) ~= "table" then
		v57 = nil
	end
	local v61
	if v57 then
		v61 = v57.parts
	else
		v61 = nil
	end
	local v62 = true
	for _, v63 in p52.parts do
		if v63.mesh == nil or v63.mesh == "" then
			v63.mesh = v61 and (v61[v63.name] or "") or ""
		end
		if v63.mesh ~= "" then
			continue
		end
		v62 = false
	end
	return v62
end
function v_u_8.hasMeshData(p65) -- name: hasMeshData
	-- upvalues: (copy) v_u_8, (copy) v_u_64
	if not v_u_8.has(p65) then
		return false
	end
	local v66 = v_u_8.data(p65)
	for _, v67 in v66.parts do
		if v67.mesh ~= "" then
			continue
		end
		v67.mesh = nil
	end
	return v_u_64(p65, v66)
end
function v_u_8.liveMeshes() -- name: liveMeshes
	-- upvalues: (ref) v_u_23
	return v_u_23
end
local function v_u_72(p68) -- name: palette
	local v69 = {}
	for v70, v71 in p68.colors do
		v69[v70] = Color3.fromHex(v71)
	end
	return v69
end
local function v_u_78(p73) -- name: restFrames
	-- upvalues: (copy) v_u_26
	local v74 = {}
	for _, v75 in p73.joints do
		local v76
		if v75.parent then
			v76 = v74[v75.parent]
		else
			v76 = CFrame.identity
		end
		local v77 = ("joint %*: parent %* is not listed before it"):format(v75.name, v75.parent)
		assert(v76, v77)
		v74[v75.name] = v76 * v_u_26(v75.pivot)
	end
	return v74
end
local function v_u_81(p79) -- name: primitivePart
	if p79 == "Wedge" then
		return Instance.new("WedgePart")
	elseif p79 == "CornerWedge" then
		return Instance.new("CornerWedgePart")
	else
		local v80 = Instance.new("Part")
		if p79 == "Cylinder" then
			v80.Shape = Enum.PartType.Cylinder
			return v80
		else
			if p79 == "Ball" then
				v80.Shape = Enum.PartType.Ball
			end
			return v80
		end
	end
end
local function v_u_122(p82) -- name: primitiveTemplates
	-- upvalues: (copy) v_u_19, (copy) v_u_8, (copy) v_u_72, (copy) v_u_78, (copy) v_u_24, (copy) v_u_81, (copy) v_u_26, (copy) v_u_21
	local v83 = v_u_19[p82]
	if v83 then
		return v83
	end
	local v84 = v_u_8.data(p82)
	local v85 = v_u_72(v84)
	local v86 = v_u_78(v84)
	local v87 = {}
	for _, v88 in v84.parts do
		local v89
		if v88.joint then
			v89 = v86[v88.joint]
		else
			v89 = CFrame.identity
		end
		local v90 = ("part %*: no joint %*"):format(v88.name, v88.joint)
		assert(v89, v90)
		local v91 = v88.prims
		if v91 and #v91 > 0 then
			for _, v92 in v91 do
				local v93 = v_u_24[v92.shape]
				local v94 = ("part %*: unknown shape %*"):format(v88.name, v92.shape)
				assert(v93, v94)
				local v95 = v_u_81(v92.shape)
				local v96 = v92.size[1]
				local v97 = v92.size[2]
				local v98 = v92.size[3]
				v95.Size = Vector3.new(v96, v97, v98)
				local v99 = v85[v92.color] or Color3.new(0.5, 0.5, 0.5)
				v95.Name = v88.name
				v95.Material = Enum.Material.SmoothPlastic
				v95.Color = v99
				v95.Anchored = true
				v95.CanCollide = false
				v95.CanQuery = false
				v95.CanTouch = false
				v95.CastShadow = false
				v95.TopSurface = Enum.SurfaceType.Smooth
				v95.BottomSurface = Enum.SurfaceType.Smooth
				local v100 = {
					["part"] = v95,
					["rest"] = v89 * v_u_26(v92.cframe),
					["joint"] = v88.joint,
					["tint"] = v88.tint,
					["base"] = v99,
					["index"] = v92.color
				}
				table.insert(v87, v100)
			end
		else
			local v101 = ("bounds:%*"):format(p82)
			local v102 = ("%*.%* has no primitives; drawn as its bounds"):format(p82, v88.name)
			if not v_u_21[v101] then
				v_u_21[v101] = true
				warn((("[MeshFactory] %*"):format(v102)))
			end
			local v103 = v88.lo
			local v104 = v88.hi
			local v105 = Instance.new("Part")
			local v106 = v104[1] - v103[1]
			local v107 = math.max(v106, 0.05)
			local v108 = v104[2] - v103[2]
			local v109 = math.max(v108, 0.05)
			local v110 = v104[3] - v103[3]
			local v111 = math.max(v110, 0.05)
			v105.Size = Vector3.new(v107, v109, v111)
			local v112 = -1
			local v113 = nil
			for v114, v115 in v88.areas or {} do
				if v112 >= v115 then
					continue
				end
				v113 = v114
				v112 = v115
			end
			local v116
			if v113 and v85[v113] then
				v116 = v85[v113]
			else
				v116 = Color3.new(0.5, 0.5, 0.5)
			end
			v105.Name = v88.name
			v105.Material = Enum.Material.SmoothPlastic
			v105.Color = v116
			v105.Anchored = true
			v105.CanCollide = false
			v105.CanQuery = false
			v105.CanTouch = false
			v105.CastShadow = false
			v105.TopSurface = Enum.SurfaceType.Smooth
			v105.BottomSurface = Enum.SurfaceType.Smooth
			local v117 = (v103[1] + v104[1]) / 2
			local v118 = (v103[2] + v104[2]) / 2
			local v119 = (v103[3] + v104[3]) / 2
			local v120 = Vector3.new(v117, v118, v119)
			local v121 = {
				["part"] = v105,
				["rest"] = v89 * CFrame.new(v120),
				["joint"] = v88.joint,
				["tint"] = v88.tint,
				["base"] = v116,
				["index"] = v113
			}
			table.insert(v87, v121)
		end
	end
	v_u_19[p82] = v87
	return v87
end
local function v_u_144(p123) -- name: uploadCurrent
	-- upvalues: (copy) v_u_20, (copy) v_u_9, (copy) v_u_8, (copy) v_u_21
	local v124 = v_u_20[p123]
	if v124 ~= nil then
		return v124
	end
	local v125 = v_u_9[p123]
	local v126
	if v125 == nil then
		v126 = false
	else
		v126 = v_u_8.has(p123)
	end
	if v126 and v125 then
		local v127 = v_u_8.data(p123)
		if v125.hash ~= nil and (v127.hash ~= nil and v125.hash ~= v127.hash) then
			local v128 = ("stale:%*"):format(p123)
			local v129 = ("the uploaded meshes of %* are older than its model: drawn as primitives"):format(p123)
			if not v_u_21[v128] then
				v_u_21[v128] = true
				warn((("[MeshFactory] %*"):format(v129)))
			end
			v_u_20[p123] = false
			return false
		end
		local v130 = 0
		for _, v131 in v127.parts do
			local v132 = v131.hi[1] - v131.lo[1]
			local v133 = math.max(v130, v132)
			local v134 = v131.hi[2] - v131.lo[2]
			local v135 = math.max(v133, v134)
			local v136 = v131.hi[3] - v131.lo[3]
			v130 = math.max(v135, v136)
		end
		local v137 = v130 <= 20.5 and 1 or 20.48 / v130
		for _, v138 in v127.parts do
			local v139 = v125.parts[v138.name]
			if v139 == nil then
				v126 = false
				break
			end
			for v140 = 1, 3 do
				local v141 = v139.size[v140] - (v138.hi[v140] - v138.lo[v140]) * v137
				if math.abs(v141) <= 0.02 then
					continue
				end
				v126 = false
			end
		end
		if not v126 then
			local v142 = ("stale:%*"):format(p123)
			local v143 = ("the uploaded meshes of %* do not match its data: drawn as primitives"):format(p123)
			if not v_u_21[v142] then
				v_u_21[v142] = true
				warn((("[MeshFactory] %*"):format(v143)))
			end
		end
	end
	v_u_20[p123] = v126
	return v126
end
local function v_u_178(p145) -- name: uploadedTemplates
	-- upvalues: (copy) v_u_8, (copy) v_u_9, (copy) v_u_78, (copy) v_u_14
	local v_u_146 = game:GetService("AssetService")
	local v147 = v_u_8.data(p145)
	local v148 = v_u_9[p145]
	local v149 = ("%* has no uploaded meshes"):format(p145)
	assert(v148, v149)
	local v150 = v_u_78(v147)
	local v_u_151 = #v147.parts
	local v_u_152 = coroutine.running()
	local v_u_153 = {}
	local v_u_154 = nil
	for v_u_155, v_u_156 in v147.parts do
		local v_u_157 = v148.parts[v_u_156.name]
		task.spawn(function()
			-- upvalues: (copy) v_u_146, (copy) v_u_157, (copy) v_u_153, (copy) v_u_155, (ref) v_u_154, (copy) v_u_156, (ref) v_u_151, (copy) v_u_152
			local function v158()
				-- upvalues: (ref) v_u_146, (ref) v_u_157
				return v_u_146:CreateMeshPartAsync(Content.fromUri(v_u_157.mesh), {
					["CollisionFidelity"] = Enum.CollisionFidelity.Box
				})
			end
			local v159, v160 = pcall(v158)
			if v159 then
				v_u_153[v_u_155] = v160
			else
				v_u_154 = ("%*: %*"):format(v_u_156.name, v160)
			end
			v_u_151 = v_u_151 - 1
			if v_u_151 == 0 and coroutine.status(v_u_152) == "suspended" then
				task.spawn(v_u_152)
			end
		end)
	end
	if v_u_151 > 0 then
		coroutine.yield()
	end
	if v_u_154 then
		for _, v161 in v_u_153 do
			v161:Destroy()
		end
		error(v_u_154, 0)
	end
	local v162 = Color3.new(1, 1, 1)
	local v163 = {}
	for v164, v165 in v147.parts do
		local v166 = v_u_153[v164]
		local v167 = v165.lo
		local v168 = v165.hi
		local v169 = v168[1] - v167[1]
		local v170 = v168[2] - v167[2]
		local v171 = v168[3] - v167[3]
		v166.Size = Vector3.new(v169, v170, v171)
		v166.Name = v165.name
		v166.Material = Enum.Material.SmoothPlastic
		v166.Color = v162
		v166.Anchored = true
		v166.CanCollide = false
		v166.CanQuery = false
		v166.CanTouch = false
		v166.CastShadow = false
		v166.TopSurface = Enum.SurfaceType.Smooth
		v166.BottomSurface = Enum.SurfaceType.Smooth
		local v172 = (v167[1] + v168[1]) / 2
		local v173 = (v167[2] + v168[2]) / 2
		local v174 = (v167[3] + v168[3]) / 2
		local v175 = Vector3.new(v172, v173, v174)
		local v176
		if v165.joint then
			v176 = v150[v165.joint]
		else
			v176 = CFrame.identity
		end
		local v177 = {
			["part"] = nil,
			["rest"] = nil,
			["joint"] = nil,
			["tint"] = nil,
			["base"] = nil,
			["index"] = nil,
			["part"] = v166,
			["rest"] = v176 * CFrame.new(v175) * v_u_14,
			["joint"] = v165.joint,
			["tint"] = v165.tint,
			["base"] = v162
		}
		table.insert(v163, v177)
	end
	return v163
end
local function v_u_190(p_u_179) -- name: loadUploaded
	-- upvalues: (copy) v_u_16, (copy) v_u_9, (copy) v_u_2, (copy) v_u_144, (copy) v_u_178, (copy) v_u_21, (copy) v_u_8
	local v180 = v_u_16[p_u_179]
	if v180 then
		return v180.state
	end
	if v_u_9[p_u_179] then
		local v181 = v_u_2.studio()
		if v181 then
			v181 = workspace:GetAttribute("DevNoMeshes") == true
		end
		if not v181 and v_u_144(p_u_179) then
			local v_u_182 = {
				["state"] = "loading",
				["templates"] = nil,
				["waiting"] = nil,
				["waiting"] = {}
			}
			v_u_16[p_u_179] = v_u_182
			task.spawn(function()
				-- upvalues: (ref) v_u_178, (copy) p_u_179, (copy) v_u_182, (ref) v_u_21, (ref) v_u_8
				local v183 = v_u_178
				local v184 = p_u_179
				local v185, v186 = pcall(v183, v184)
				if v185 then
					v_u_182.templates = v186
					v_u_182.state = "ready"
				else
					v_u_182.state = "failed"
					local v187 = ("uploaded meshes do not load here (%*: %*); models are drawn as primitives"):format(p_u_179, v186)
					if not v_u_21.upload then
						v_u_21.upload = true
						warn((("[MeshFactory] %*"):format(v187)))
					end
				end
				local v188 = v_u_182.waiting
				v_u_182.waiting = {}
				for _, v189 in v188 do
					if coroutine.status(v189) ~= "suspended" then
						continue
					end
					task.spawn(v189)
				end
				if v185 then
					v_u_8.Ready:Fire(p_u_179)
				end
			end)
			return v_u_182.state
		end
	end
	v_u_16[p_u_179] = {
		["state"] = "failed",
		["templates"] = nil,
		["waiting"] = nil,
		["waiting"] = {}
	}
	return "failed"
end
function v_u_8.hasUploaded(p191) -- name: hasUploaded
	-- upvalues: (copy) v_u_9, (copy) v_u_144
	local v192
	if v_u_9[p191] == nil then
		v192 = false
	else
		v192 = v_u_144(p191)
	end
	return v192
end
function v_u_8.ready(p193) -- name: ready
	-- upvalues: (copy) v_u_190
	return v_u_190(p193) ~= "loading"
end
function v_u_8.awaitUploaded(p194) -- name: awaitUploaded
	-- upvalues: (copy) v_u_190, (copy) v_u_16
	for _, v195 in p194 do
		if v_u_190(v195) ~= "loading" then
			continue
		end
		local v196 = v_u_16[v195].waiting
		local v197 = coroutine.running
		table.insert(v196, v197())
		coroutine.yield()
	end
end
function v_u_8.loadState(p198) -- name: loadState
	-- upvalues: (copy) v_u_16
	local v199 = v_u_16[p198]
	if v199 then
		return v199.state
	else
		return nil
	end
end
function v_u_8.preload(p200) -- name: preload
	-- upvalues: (copy) v_u_122, (copy) v_u_190
	v_u_122(p200)
	v_u_190(p200)
end
local function v_u_217(p201, p202, p203) -- name: assemble
	-- upvalues: (copy) v_u_8, (copy) v_u_4, (copy) v_u_26
	local v204 = v_u_8.data(p201)
	local v205 = v_u_4.new(p201)
	for _, v206 in v204.joints do
		v_u_4.addJoint(v205, v206.name, v206.parent, v_u_26(v206.pivot))
	end
	local v207
	if p203 then
		v207 = p203.palette
	else
		v207 = nil
	end
	local v208
	if p203 then
		v208 = p203.tints
	else
		v208 = nil
	end
	local v209
	if p203 then
		v209 = p203.materials
	else
		v209 = nil
	end
	for _, v210 in p202 do
		local v211 = v210.part:Clone()
		local v212 = v210.base
		local v213 = v210.index
		if v207 and (v213 and v207[v213]) then
			v212 = Color3.fromHex(v207[v213])
		end
		local v214
		if v210.tint and v208 then
			v214 = v208[v210.tint]
		else
			v214 = nil
		end
		if v214 then
			v212 = Color3.new(v212.R * v214.R, v212.G * v214.G, v212.B * v214.B)
		end
		v211.Color = v212
		local v215
		if v209 then
			v215 = v209[v211.Name]
		else
			v215 = nil
		end
		if v215 then
			v211.Material = v215
		end
		v211.CFrame = v210.rest
		v_u_4.addPart(v205, v211, v210.rest, v210.joint)
	end
	for _, v216 in v204.sockets do
		v_u_4.setSocket(v205, v216.name, v_u_26(v216.frame), v216.joint)
	end
	v205.model.WorldPivot = CFrame.identity
	return v205
end
function v_u_8.rig(p218, p219) -- name: rig
	-- upvalues: (copy) v_u_190, (copy) v_u_16, (copy) v_u_217, (copy) v_u_122
	local v220
	if p219 then
		v220 = p219.primitives
	else
		v220 = p219
	end
	if not v220 then
		v_u_190(p218)
		local v221 = v_u_16[p218]
		if v221.templates then
			return v_u_217(p218, v221.templates, p219), true
		end
	end
	return v_u_217(p218, v_u_122(p218), p219), false
end
function v_u_8.model(p222, p223) -- name: model
	-- upvalues: (copy) v_u_8
	return v_u_8.rig(p222, p223).model
end
local function v_u_254(p_u_224, p_u_225, p_u_226) -- name: meshPart
	-- upvalues: (copy) v_u_2, (copy) v_u_5
	local v227 = v_u_2.studio()
	if v227 then
		v227 = workspace:GetAttribute("DevNoMeshes") == true
	end
	if v227 then
		error("meshes are off (DevNoMeshes)")
	end
	local v_u_228 = game:GetService("AssetService")
	local v_u_229 = v_u_228:CreateEditableMesh()
	if not v_u_229 then
		error("CreateEditableMesh returned nothing (over the device\'s budget)")
	end
	local function v251()
		-- upvalues: (copy) p_u_224, (copy) v_u_229, (copy) p_u_226, (copy) p_u_225, (ref) v_u_5, (copy) v_u_228
		local v230 = p_u_224.positions
		local v231 = #v230 // 3
		local v232 = table.create(v231)
		for v233 = 1, #v230, 3 do
			local v234 = (v233 + 2) // 3
			local v235 = v_u_229
			local v236 = v230[v233]
			local v237 = v230[v233 + 1]
			local v238 = v230[v233 + 2]
			v232[v234] = v235:AddVertex(Vector3.new(v236, v237, v238) - p_u_226)
		end
		local v239 = p_u_224.triangles
		local v240 = {}
		local v241 = {}
		for v242 = 1, #p_u_224.colors do
			local v243 = v_u_229:AddTriangle(v232[v239[v242 * 3 - 2]], v232[v239[v242 * 3 - 1]], v232[v239[v242 * 3]])
			local v244 = p_u_224.colors[v242]
			local v245 = v240[v244]
			if not v245 then
				v245 = v_u_229:AddColor(p_u_225[v244] or Color3.new(0.5, 0.5, 0.5), 1)
				v240[v244] = v245
			end
			v_u_229:SetFaceColors(v243, { v245, v245, v245 })
			local v246, v247, v248 = v_u_5.normal(p_u_224, v242)
			local v249 = string.format("%.3f,%.3f,%.3f", v246, v247, v248)
			local v250 = v241[v249]
			if not v250 then
				v250 = v_u_229:AddNormal((Vector3.new(v246, v247, v248)))
				v241[v249] = v250
			end
			v_u_229:SetFaceNormals(v243, { v250, v250, v250 })
		end
		return v_u_228:CreateMeshPartAsync(Content.fromObject(v_u_229), {
			["CollisionFidelity"] = Enum.CollisionFidelity.Box
		})
	end
	local v252, v253 = pcall(v251)
	if not v252 then
		v_u_229:Destroy()
		error(v253, 0)
	end
	return v253, v_u_229
end
local function v_u_278(p255, p256) -- name: meshTemplates
	-- upvalues: (copy) v_u_72, (copy) v_u_78, (copy) v_u_5, (copy) v_u_254
	local v257 = v_u_72(p255)
	local v258 = v_u_78(p255)
	local v259 = Color3.new(1, 1, 1)
	local v260 = {}
	for _, v261 in p255.parts do
		local v262 = v_u_5.decode(v261.mesh or "", v261.vertices or 0, v261.triangles, v261.lo, v261.hi, #v257)
		local v263, v264, v265, v266, v267, v268 = v_u_5.bounds(v262)
		local v269 = (v263 + v266) / 2
		local v270 = (v264 + v267) / 2
		local v271 = (v265 + v268) / 2
		local v272 = Vector3.new(v269, v270, v271)
		local v273
		if v261.joint then
			v273 = v258[v261.joint]
		else
			v273 = CFrame.identity
		end
		local v274 = ("part %*: no joint %*"):format(v261.name, v261.joint)
		assert(v273, v274)
		local v275, v276 = v_u_254(v262, v257, v272)
		table.insert(p256, v276)
		v275.Name = v261.name
		v275.Material = Enum.Material.SmoothPlastic
		v275.Color = v259
		v275.Anchored = true
		v275.CanCollide = false
		v275.CanQuery = false
		v275.CanTouch = false
		v275.CastShadow = false
		v275.TopSurface = Enum.SurfaceType.Smooth
		v275.BottomSurface = Enum.SurfaceType.Smooth
		local v277 = {
			["part"] = nil,
			["rest"] = nil,
			["joint"] = nil,
			["tint"] = nil,
			["base"] = nil,
			["index"] = nil,
			["part"] = v275,
			["rest"] = v273 * CFrame.new(v272),
			["joint"] = v261.joint,
			["tint"] = v261.tint,
			["base"] = v259
		}
		table.insert(v260, v277)
	end
	return v260
end
local function v_u_285(p279) -- name: freeMeshes
	-- upvalues: (ref) v_u_23
	local v280 = p279.templates
	p279.templates = nil
	if v280 then
		for _, v281 in v280 do
			v281.part:Destroy()
		end
	end
	for _, v282 in p279.editables do
		v282:Destroy()
	end
	local v283 = v_u_23 - #p279.editables
	v_u_23 = v283
	script:SetAttribute("LiveMeshes", v283)
	local v284 = p279.editables
	table.clear(v284)
end
local function v_u_288(p286) -- name: meshEntry
	-- upvalues: (copy) v_u_22
	local v287 = v_u_22[p286]
	if not v287 then
		v287 = {
			["templates"] = nil,
			["editables"] = nil,
			["refs"] = 0,
			["building"] = false,
			["waiting"] = nil,
			["editables"] = {},
			["waiting"] = {}
		}
		v_u_22[p286] = v287
	end
	return v287
end
local function v_u_307(p289) -- name: acquireMeshes
	-- upvalues: (copy) v_u_2, (copy) v_u_15, (copy) v_u_8, (copy) v_u_288, (ref) v_u_23, (copy) v_u_21, (copy) v_u_278, (copy) v_u_285
	if not v_u_2.studio() and v_u_15.editable ~= true or not v_u_8.hasMeshData(p289) then
		return nil
	end
	local v290 = v_u_8.data(p289)
	local v291 = v_u_288(p289)
	if v291.building then
		local v292 = v291.waiting
		local v293 = coroutine.running
		table.insert(v292, v293())
		coroutine.yield()
		return v291.templates
	end
	if v291.templates then
		return v291.templates
	end
	local v294 = #v290.parts
	if v_u_23 + v294 > (v_u_15.maxLive or 8) then
		local v295 = ("budget:%*"):format(p289)
		local v296 = ("%* needs %* EditableMeshes, %* of %* are live"):format(p289, v294, v_u_23, v_u_15.maxLive)
		if not v_u_21[v295] then
			v_u_21[v295] = true
			warn((("[MeshFactory] %*"):format(v296)))
		end
		return nil
	end
	local v297 = v_u_23 + v294
	v_u_23 = v297
	script:SetAttribute("LiveMeshes", v297)
	v291.building = true
	local v298 = v291.editables
	local v299 = v_u_278
	local v300, v301 = pcall(v299, v290, v298)
	v291.building = false
	local v302 = v_u_23 + #v298 - v294
	v_u_23 = v302
	script:SetAttribute("LiveMeshes", v302)
	if v300 then
		v291.templates = v301
	else
		local v303 = ("editable:%*"):format(p289)
		local v304 = ("no EditableMeshes for %*: %*"):format(p289, v301)
		if not v_u_21[v303] then
			v_u_21[v303] = true
			warn((("[MeshFactory] %*"):format(v304)))
		end
		v_u_285(v291)
	end
	local v305 = v291.waiting
	v291.waiting = {}
	for _, v306 in v305 do
		if coroutine.status(v306) ~= "suspended" then
			continue
		end
		task.spawn(v306)
	end
	return v291.templates
end
function v_u_8.detailed(p_u_308, p309, p310) -- name: detailed
	-- upvalues: (copy) v_u_190, (copy) v_u_8, (copy) v_u_16, (copy) v_u_307, (copy) v_u_217, (copy) v_u_288, (copy) v_u_22, (copy) v_u_285, (copy) v_u_122
	local v311 = false
	if v_u_190(p_u_308) == "loading" then
		v_u_8.awaitUploaded({ p_u_308 })
	end
	local v312 = v_u_16[p_u_308]
	local v313
	if v312 and v312.templates then
		v313 = nil
	else
		v313 = v_u_307(p_u_308)
	end
	local v314
	if v312 and v312.templates then
		v314 = v_u_217(p_u_308, v312.templates, p310)
		v311 = true
	elseif v313 then
		local v315 = v_u_288(p_u_308)
		v315.refs = v315.refs + 1
		v314 = v_u_217(p_u_308, v313, p310)
		v311 = true
		local v_u_316 = false
		function v314.onDestroy()
			-- upvalues: (ref) v_u_316, (copy) p_u_308, (ref) v_u_22, (ref) v_u_285
			if not v_u_316 then
				v_u_316 = true
				local v317 = v_u_22[p_u_308]
				if not v317 then
					return
				end
				v317.refs = v317.refs - 1
				if v317.refs <= 0 then
					v317.refs = 0
					v_u_285(v317)
				end
			end
		end
	else
		v314 = v_u_217(p_u_308, v_u_122(p_u_308), p310)
	end
	if p309 then
		v314.model.Parent = p309
	end
	return v314, v311
end
function v_u_8.publishPayloads(p318) -- name: publishPayloads
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_15, (copy) v_u_8
	if not v_u_1:IsServer() or not v_u_2.studio() and v_u_15.editable ~= true then
		return 0
	end
	local v_u_319 = p318
	if v_u_319 == nil then
		local v320 = game:GetService("ServerScriptService"):FindFirstChild("Meshes")
		if v320 then
			v_u_319 = v320:FindFirstChild("Payload")
		else
			v_u_319 = nil
		end
	end
	if v_u_319 == nil then
		return 0
	end
	local v_u_321 = v_u_2.studio()
	local function v327()
		-- upvalues: (ref) v_u_319, (ref) v_u_8, (copy) v_u_321
		local v322 = script.Parent:FindFirstChild("Payload")
		if v322 == nil then
			v322 = Instance.new("Folder")
			v322.Name = "Payload"
			v322.Parent = script.Parent
		end
		local v323 = 0
		for _, v324 in v_u_319:GetChildren() do
			for _, v325 in v324:GetChildren() do
				if not v325:IsA("ModuleScript") or (not v_u_8.has(v325.Name) or not v_u_321 and v_u_8.hasUploaded(v325.Name)) then
					continue
				end
				local v326 = v322:FindFirstChild(v324.Name)
				if v326 == nil then
					v326 = Instance.new("Folder")
					v326.Name = v324.Name
					v326.Parent = v322
				end
				if v326:FindFirstChild(v325.Name) ~= nil then
					continue
				end
				v325:Clone().Parent = v326
				v323 = v323 + 1
			end
		end
		return v323
	end
	local v328, v329 = pcall(v327)
	if v328 then
		return v329
	end
	warn((("[MeshFactory] publishing the payloads failed: %*"):format(v329)))
	return 0
end
if v_u_1:IsClient() then
	task.defer(function()
		-- upvalues: (copy) v_u_8, (copy) v_u_7, (copy) v_u_190
		local v330 = {}
		for _, v331 in v_u_8.preloadGroups do
			local v332 = {}
			for v333 in v_u_7[v331] or {} do
				table.insert(v332, v333)
			end
			table.sort(v332)
			table.move(v332, 1, #v332, #v330 + 1, v330)
		end
		for v334, v335 in v330 do
			if v_u_8.has(v335) then
				v_u_190(v335)
			end
			local v336 = v_u_8.preloadPerFrame
			if v334 % math.max(1, v336) ~= 0 then
				continue
			end
			task.wait()
		end
	end)
end
return v_u_8