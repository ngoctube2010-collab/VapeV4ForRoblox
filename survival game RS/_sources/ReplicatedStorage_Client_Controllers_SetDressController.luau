local v_u_1 = game:GetService("CollectionService")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("Workspace")
local v_u_5 = require(v2.Shared.Sets.Dressed)
local v_u_6 = require(v2.Shared.Models.ItemRig)
local v7 = require(v2.Shared.Config.Look.Lighting)
local v_u_8 = require(v2.Shared.Config.Map.Looks)
local v_u_9 = require(v2.Shared.Meshes.MeshFactory)
local v_u_10 = require(v2.Shared.Logic.Quality)
local v_u_11 = require(v2.Shared.Util.Sandbox)
local v_u_12 = require(v2.Shared.Util.Trove)
local v_u_13 = require(v2.Shared.Sets.Nature.Trees)
local v_u_14 = require(script.Parent.Parent.Quality)
local v_u_15 = v_u_12.new()
local v_u_16 = v_u_8.nature.dressed
local v_u_17 = {}
local v_u_18 = {
	["Name"] = "SetDressController",
	["Priority"] = 56
}
local v_u_19 = {}
local v_u_20 = false
for v21, v22 in v_u_16.kinds do
	v_u_17[v22.model] = v21
end
local v_u_23 = 0
local v_u_24 = {}
local v_u_25 = v7.phoneShadows
local v_u_26 = nil
local v_u_27 = false
local v_u_28 = {
	["near"] = v_u_16.near,
	["far"] = v_u_16.far
}
local function v_u_37() -- name: readReach
	-- upvalues: (ref) v_u_27, (copy) v_u_16, (copy) v_u_14, (copy) v_u_10
	if not v_u_27 then
		return {
			["near"] = v_u_16.near,
			["far"] = v_u_16.far
		}
	end
	local v29 = v_u_14.setting
	local v30, v31 = pcall(v29)
	local v32 = v_u_10.dress
	if not v30 then
		v31 = nil
	end
	local v33, v34 = pcall(function()
		return UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value
	end)
	if not v33 or type(v34) ~= "number" then
		v34 = nil
	end
	local v35 = v32(v31, v34, true)
	local v36 = v_u_16.phone[v35]
	return v36 and {
		["near"] = v36.near,
		["far"] = v36.far
	} or {
		["near"] = v_u_16.near,
		["far"] = v_u_16.far
	}
end
local function v_u_42(p38, p39, p40) -- name: setHidden
	for _, v41 in p38:GetDescendants() do
		if not v41:IsA("BasePart") or p39 and v41:IsDescendantOf(p39.model) or v41:GetAttribute("SetDressKeep") == true then
			continue
		end
		v41.LocalTransparencyModifier = p40 and 1 or 0
	end
end
local function v_u_44(p43) -- name: fadeOf
	-- upvalues: (copy) v_u_4
	while p43 ~= nil and p43 ~= v_u_4 do
		if p43:IsA("Model") and p43:HasTag("CameraFade") then
			return p43
		end
		p43 = p43.Parent
	end
	return nil
end
local function v_u_47(p_u_45, p_u_46) -- name: hidePrim
	if p_u_46:GetAttribute("SetDressKeep") == true then
		return
	elseif p_u_45.fade and (not p_u_46.CanCollide and p_u_46.CanQuery) then
		if not p_u_45.covers[p_u_46] then
			p_u_45.covers[p_u_46] = p_u_46:GetPropertyChangedSignal("LocalTransparencyModifier"):Connect(function()
				-- upvalues: (copy) p_u_46, (copy) p_u_45
				if p_u_46.LocalTransparencyModifier ~= 1 and p_u_45.covers[p_u_46] then
					p_u_46.LocalTransparencyModifier = 1
				end
			end)
		end
		p_u_46.LocalTransparencyModifier = 1
	elseif p_u_45.hidden[p_u_46] == nil then
		p_u_45.hidden[p_u_46] = p_u_46.Transparency
		p_u_46.Transparency = 1
	end
end
local function v_u_57(p48) -- name: undress
	-- upvalues: (copy) v_u_6, (copy) v_u_42
	local v49 = p48.rig
	p48.rig = nil
	if p48.follow then
		p48.follow:Disconnect()
		p48.follow = nil
	end
	if v49 then
		v_u_6.destroy(v49)
	end
	if p48.tree or p48.fade then
		for v50, v51 in p48.hidden do
			v50.Transparency = v51
		end
		local v52 = p48.hidden
		table.clear(v52)
		for v53, v54 in p48.covers do
			v54:Disconnect()
			v53.LocalTransparencyModifier = 0
		end
		local v55 = p48.covers
		table.clear(v55)
		if v49 then
			local v56 = p48.fade or p48.model
			if v56:HasTag("CameraFade") and v56.Parent ~= nil then
				v56:RemoveTag("CameraFade")
				v56:AddTag("CameraFade")
				return
			end
		end
	else
		v_u_42(p48.model, nil, false)
	end
end
local function v_u_68(p58, p59) -- name: treeStyle
	-- upvalues: (copy) v_u_8, (copy) v_u_13
	local v60 = v_u_8.tints[type(p58) ~= "string" and "meadow" or p58] or v_u_8.tints.meadow
	local v61 = v_u_8.nature.dressed.canopyShade
	local v62 = Color3.fromHex(v60.foliage)
	local v63 = {
		["Canopy"] = Enum.Material[v_u_8.nature.dressed.canopyMaterial]
	}
	if p59 then
		local v64 = v_u_13.dressed(p59)
		local v65 = not (v64 and v64.materials) and {} or v64.materials
		for v66, v67 in v_u_13.meshMaterials(p59) do
			if v66 == "Canopy" and not v65[v66] then
				continue
			end
			v63[v66] = Enum.Material[v67]
		end
	end
	return {
		["tints"] = {
			["Trunk"] = Color3.fromHex(v60.trunk),
			["Foliage"] = Color3.new(v62.R * v61, v62.G * v61, v62.B * v61)
		},
		["materials"] = v63
	}
end
local function v_u_81(p69) -- name: attributeStyle
	-- upvalues: (copy) v_u_5
	local v70 = {}
	local v71 = {}
	local v72 = false
	for v73, v_u_74 in p69:GetAttributes() do
		if typeof(v_u_74) == "Color3" then
			local v75 = #v_u_5.TINT
			if string.sub(v73, 1, v75) ~= v_u_5.TINT then
				goto l4
			end
			local v76 = #v_u_5.TINT + 1
			v71[string.sub(v73, v76)] = v_u_74
			v72 = true
		else
			::l4::
			if type(v_u_74) ~= "string" then
				continue
			end
			local v77 = #v_u_5.MATERIAL
			if string.sub(v73, 1, v77) ~= v_u_5.MATERIAL then
				continue
			end
			local v78, v79 = pcall(function()
				-- upvalues: (copy) v_u_74
				return Enum.Material[v_u_74]
			end)
			if not (v78 and v79) then
				continue
			end
			local v80 = #v_u_5.MATERIAL + 1
			v70[string.sub(v73, v80)] = v79
			v72 = true
		end
	end
	return v72 and {
		["tints"] = v71,
		["materials"] = v70
	} or nil
end
local function v_u_91(p82, p83) -- name: grow
	if p83 ~= 1 then
		for v84, v85 in p82.frameRest do
			p82.frameRest[v84] = v85.Rotation + v85.Position * p83
		end
		for _, v86 in p82.joints do
			local v87 = v86.pivot
			v86.pivot = v87.Rotation + v87.Position * p83
			for v88, v89 in v86.rest do
				v86.rest[v88] = v89.Rotation + v89.Position * p83
			end
		end
		for _, v90 in p82.model:GetDescendants() do
			if not v90:IsA("BasePart") then
				continue
			end
			v90.Size = v90.Size * p83
		end
	end
end
local function v_u_112(p_u_92, p_u_93) -- name: wear
	-- upvalues: (copy) v_u_91, (copy) v_u_5, (ref) v_u_27, (copy) v_u_25, (copy) v_u_6, (copy) v_u_44, (copy) v_u_47, (copy) v_u_42
	local v94 = p_u_92.model:GetAttribute("Scale")
	if type(v94) == "number" and v94 > 0 then
		v_u_91(p_u_93, v94)
	end
	p_u_93.model.Name = "Dressed"
	for _, v95 in p_u_93.model:GetDescendants() do
		if not v95:IsA("BasePart") then
			continue
		end
		v95.Anchored = true
		v95.CanCollide = false
		v95.CanQuery = false
		v95.CanTouch = false
	end
	local v96 = v_u_5.setOf(p_u_92.model:GetAttribute("Only"))
	local v97 = v_u_5.setOf(p_u_92.model:GetAttribute("Except"))
	if v96 or v97 then
		for _, v98 in p_u_93.model:GetDescendants() do
			if not v98:IsA("BasePart") or v_u_5.wants(v98.Name, v96, v97) then
				continue
			end
			v98.Transparency = 1
		end
	end
	for _, v99 in p_u_93.model:GetDescendants() do
		if not v99:IsA("BasePart") then
			continue
		end
		local v100
		if v99.Transparency >= 1 then
			v100 = false
		elseif v_u_27 then
			local v101 = v99.Size
			local v102 = v101.X
			local v103 = v101.Y
			local v104 = v101.Z
			v100 = math.max(v102, v103, v104) >= v_u_25.meshMinStuds
		else
			v100 = true
		end
		v99.CastShadow = v100
	end
	p_u_92.rig = p_u_93
	v_u_6.pose(p_u_93, p_u_92.model.WorldPivot)
	if p_u_92.model:GetAttribute("Moves") == true then
		local v105 = v_u_5.restOf(p_u_92.name, type(v94) ~= "number" and 1 or v94, v96, v97)
		local v_u_106 = nil
		for _, v107 in p_u_92.model:GetChildren() do
			if not v107:IsA("BasePart") or (v107:IsA("TrussPart") or v107:GetAttribute("SetDressKeep") == true) then
				continue
			end
			v_u_106 = v107
		end
		if v105 and v_u_106 then
			local v_u_108 = v105:Inverse()
			v_u_6.pose(p_u_93, v_u_106.CFrame * v_u_108)
			p_u_92.follow = v_u_106:GetPropertyChangedSignal("CFrame"):Connect(function()
				-- upvalues: (copy) p_u_92, (copy) p_u_93, (ref) v_u_6, (copy) v_u_106, (copy) v_u_108
				if p_u_92.rig == p_u_93 then
					v_u_6.pose(p_u_93, v_u_106.CFrame * v_u_108)
				end
			end)
		end
	end
	p_u_93.model.Parent = p_u_92.model
	local v109
	if p_u_92.tree then
		v109 = nil
	else
		v109 = v_u_44(p_u_92.model)
	end
	p_u_92.fade = v109
	if p_u_92.tree or p_u_92.fade then
		for _, v110 in p_u_92.model:GetDescendants() do
			if not v110:IsA("BasePart") or v110:IsDescendantOf(p_u_93.model) then
				continue
			end
			v_u_47(p_u_92, v110)
		end
		local v111 = p_u_92.fade or p_u_92.model
		if v111:HasTag("CameraFade") and v111.Parent ~= nil then
			v111:RemoveTag("CameraFade")
			v111:AddTag("CameraFade")
			return
		end
	else
		v_u_42(p_u_92.model, p_u_93, true)
	end
end
local function v_u_125(p_u_113) -- name: devDress
	-- upvalues: (copy) v_u_11, (copy) v_u_4, (copy) v_u_9, (copy) v_u_68, (copy) v_u_13, (copy) v_u_17, (copy) v_u_81, (copy) v_u_19, (copy) v_u_6, (copy) v_u_112
	if v_u_11.studio() and v_u_4:GetAttribute("DevSetDress") == true then
		task.spawn(function()
			-- upvalues: (ref) v_u_9, (copy) p_u_113, (ref) v_u_68, (ref) v_u_13, (ref) v_u_17, (ref) v_u_81, (ref) v_u_19, (ref) v_u_6, (ref) v_u_112
			local v114 = v_u_9.detailed
			local v115 = p_u_113.name
			local v116 = nil
			local v117 = p_u_113
			local v118
			if v117.tree then
				local v119 = v_u_68
				local v120 = v117.model:GetAttribute("Tint")
				local v121 = v_u_13.dressed(v117.model.Name)
				local v122
				if v121 and v121.model == v117.name then
					v122 = v117.model.Name
				else
					v122 = v_u_17[v117.name]
				end
				v118 = v119(v120, v122)
			else
				v118 = v_u_81(v117.model)
			end
			local v123, v124 = v114(v115, v116, v118)
			if v124 and (not p_u_113.rig and (p_u_113.model.Parent and v_u_19[p_u_113.model] == p_u_113)) then
				v_u_112(p_u_113, v123)
			else
				v_u_6.destroy(v123)
			end
		end)
	end
end
local function v_u_136(p126) -- name: dress
	-- upvalues: (ref) v_u_20, (copy) v_u_9, (copy) v_u_125, (copy) v_u_68, (copy) v_u_13, (copy) v_u_17, (copy) v_u_81, (copy) v_u_6, (copy) v_u_112
	if p126.rig or (not p126.model.Parent or p126.tree and (v_u_20 or not p126.near)) then
		return
	else
		local v127 = p126.name
		if v_u_9.has(v127) then
			if v_u_9.hasUploaded(v127) then
				local v128 = v_u_9.rig
				local v129
				if p126.tree then
					local v130 = v_u_68
					local v131 = p126.model:GetAttribute("Tint")
					local v132 = v_u_13.dressed(p126.model.Name)
					local v133
					if v132 and v132.model == p126.name then
						v133 = p126.model.Name
					else
						v133 = v_u_17[p126.name]
					end
					v129 = v130(v131, v133)
				else
					v129 = v_u_81(p126.model)
				end
				local v134, v135 = v128(v127, v129)
				if v135 then
					v_u_112(p126, v134)
				else
					v_u_6.destroy(v134)
				end
			else
				v_u_125(p126)
				return
			end
		else
			return
		end
	end
end
local function v_u_145(p_u_137, p138) -- name: bind
	-- upvalues: (copy) v_u_19, (copy) v_u_12, (copy) v_u_4, (ref) v_u_28, (copy) v_u_47, (copy) v_u_57, (copy) v_u_136
	if p_u_137:IsA("Model") and not v_u_19[p_u_137] then
		local v139 = p_u_137:GetAttribute("Model")
		if type(v139) == "string" then
			local v140 = v_u_12.new()
			local v_u_141 = {
				["model"] = nil,
				["name"] = nil,
				["rig"] = nil,
				["trove"] = nil,
				["tree"] = nil,
				["fade"] = nil,
				["hidden"] = nil,
				["covers"] = nil,
				["follow"] = nil,
				["near"] = true,
				["model"] = p_u_137,
				["name"] = v139,
				["trove"] = v140,
				["tree"] = p138 == true,
				["hidden"] = {},
				["covers"] = {}
			}
			if v_u_141.tree then
				local v142 = v_u_4.CurrentCamera
				v_u_141.near = v142 == nil and true or (v142.CFrame.Position - p_u_137.WorldPivot.Position).Magnitude <= v_u_28.near
			end
			v_u_19[p_u_137] = v_u_141
			v140:Connect(p_u_137.DescendantAdded, function(p143)
				-- upvalues: (copy) v_u_141, (ref) v_u_47
				local v144 = v_u_141.rig
				if v144 and (p143:IsA("BasePart") and not p143:IsDescendantOf(v144.model)) then
					if v_u_141.tree or v_u_141.fade then
						v_u_47(v_u_141, p143)
						return
					end
					if p143:GetAttribute("SetDressKeep") ~= true then
						p143.LocalTransparencyModifier = 1
					end
				end
			end)
			v140:Add(function()
				-- upvalues: (ref) v_u_57, (copy) v_u_141, (ref) v_u_19, (copy) p_u_137
				v_u_57(v_u_141)
				if v_u_19[p_u_137] == v_u_141 then
					v_u_19[p_u_137] = nil
				end
			end)
			v_u_136(v_u_141)
		end
	else
		return
	end
end
local function v_u_148(p146) -- name: unbind
	-- upvalues: (copy) v_u_19
	local v147
	if p146:IsA("Model") then
		v147 = v_u_19[p146]
	else
		v147 = nil
	end
	if v147 then
		v147.trove:Destroy()
	end
end
local function v_u_156(p149) -- name: checkTrees
	-- upvalues: (ref) v_u_23, (copy) v_u_16, (copy) v_u_4, (ref) v_u_28, (copy) v_u_19, (copy) v_u_136, (copy) v_u_57
	v_u_23 = v_u_23 + p149
	if v_u_23 < v_u_16.every then
		return
	else
		v_u_23 = 0
		local v150 = v_u_4.CurrentCamera
		if v150 ~= nil then
			local v151 = v150.CFrame.Position
			local v152 = v_u_28.near
			local v153 = v_u_28.far
			for _, v154 in v_u_19 do
				if not v154.tree then
					continue
				end
				local v155 = (v151 - v154.model.WorldPivot.Position).Magnitude
				if v154.near or v155 > v152 then
					if not v154.near or v153 >= v155 then
						continue
					end
					v154.near = false
					if not v154.rig then
						continue
					end
					v_u_57(v154)
				else
					v154.near = true
					v_u_136(v154)
				end
			end
		end
	end
end
local function v_u_169() -- name: applyLean
	-- upvalues: (ref) v_u_26, (copy) v_u_14, (ref) v_u_27, (ref) v_u_28, (copy) v_u_37, (copy) v_u_19, (copy) v_u_25
	local v157 = v_u_26
	if v157 == nil then
		local v158 = v_u_14.phone
		local v159
		v157, v159 = pcall(v158)
		if v157 then
			v157 = v159 == true
		end
	end
	local v160 = v157 ~= v_u_27
	v_u_27 = v157
	v_u_28 = v_u_37()
	if v160 then
		for _, v161 in v_u_19 do
			local v162 = v161.rig
			if not v162 then
				continue
			end
			for _, v163 in v162.model:GetDescendants() do
				if not v163:IsA("BasePart") then
					continue
				end
				local v164
				if v163.Transparency >= 1 then
					v164 = false
				elseif v_u_27 then
					local v165 = v163.Size
					local v166 = v165.X
					local v167 = v165.Y
					local v168 = v165.Z
					v164 = math.max(v166, v167, v168) >= v_u_25.meshMinStuds
				else
					v164 = true
				end
				v163.CastShadow = v164
			end
		end
	end
end
local function v_u_172(p170) -- name: onReady
	-- upvalues: (copy) v_u_19, (copy) v_u_136
	for _, v171 in v_u_19 do
		if v171.name ~= p170 or v171.rig ~= nil then
			continue
		end
		v_u_136(v171)
	end
end
function v_u_18.init() -- name: init end
function v_u_18.start() -- name: start
	-- upvalues: (ref) v_u_27, (ref) v_u_26, (copy) v_u_14, (ref) v_u_28, (copy) v_u_37, (copy) v_u_15, (copy) v_u_169, (copy) v_u_9, (copy) v_u_172, (copy) v_u_3, (copy) v_u_156, (copy) v_u_1, (copy) v_u_5, (copy) v_u_145, (copy) v_u_148, (copy) v_u_13, (copy) v_u_19
	local v173 = v_u_26
	if v173 == nil then
		local v174 = v_u_14.phone
		local v175
		v173, v175 = pcall(v174)
		if v173 then
			v173 = v175 == true
		end
	end
	v_u_27 = v173
	v_u_28 = v_u_37()
	v_u_15:Connect(v_u_14.Changed, v_u_169)
	local function v176()
		-- upvalues: (ref) v_u_15, (ref) v_u_169
		v_u_15:Connect(UserSettings():GetService("UserGameSettings"):GetPropertyChangedSignal("SavedQualityLevel"), v_u_169)
	end
	pcall(v176)
	v_u_15:Connect(v_u_9.Ready, v_u_172)
	v_u_15:Connect(v_u_3.Heartbeat, v_u_156)
	v_u_15:Connect(v_u_1:GetInstanceAddedSignal(v_u_5.TAG), v_u_145)
	v_u_15:Connect(v_u_1:GetInstanceRemovedSignal(v_u_5.TAG), v_u_148)
	for _, v177 in v_u_1:GetTagged(v_u_5.TAG) do
		v_u_145(v177)
	end
	local function v179(p178) -- name: bindTree
		-- upvalues: (ref) v_u_145
		v_u_145(p178, true)
	end
	v_u_15:Connect(v_u_1:GetInstanceAddedSignal(v_u_13.TAG), v179)
	v_u_15:Connect(v_u_1:GetInstanceRemovedSignal(v_u_13.TAG), v_u_148)
	for _, v180 in v_u_1:GetTagged(v_u_13.TAG) do
		v_u_145(v180, true)
	end
	v_u_15:Add(function()
		-- upvalues: (ref) v_u_19
		for _, v181 in v_u_19 do
			v181.trove:Destroy()
		end
	end)
end
function v_u_18.devTrees(p182) -- name: devTrees
	-- upvalues: (copy) v_u_11, (ref) v_u_20, (copy) v_u_19, (copy) v_u_57, (copy) v_u_136, (copy) v_u_18
	if not v_u_11.studio() then
		return {}
	end
	v_u_20 = not p182
	for _, v183 in v_u_19 do
		if not v183.tree then
			continue
		end
		if v_u_20 then
			v_u_57(v183)
		else
			v_u_136(v183)
		end
	end
	return v_u_18.devState()
end
function v_u_18.devLean(p184) -- name: devLean
	-- upvalues: (copy) v_u_11, (ref) v_u_26, (copy) v_u_169, (copy) v_u_18
	if not v_u_11.studio() then
		return {}
	end
	v_u_26 = p184
	v_u_169()
	return v_u_18.devState()
end
function v_u_18.restingModifier(p185) -- name: restingModifier
	-- upvalues: (copy) v_u_4, (copy) v_u_19
	local v186 = p185.Parent
	while v186 ~= nil and v186 ~= v_u_4 do
		local v187 = v186:IsA("Model") and v_u_19[v186]
		if v187 then
			if v187.tree or v187.fade then
				return v187.covers[p185] and 1 or 0
			end
			local v188 = v187.rig
			return (v188 == nil or (p185:IsDescendantOf(v188.model) or p185:GetAttribute("SetDressKeep") == true)) and 0 or 1
		end
		v186 = v186.Parent
	end
	return 0
end
function v_u_18.devState() -- name: devState
	-- upvalues: (copy) v_u_11, (copy) v_u_19, (copy) v_u_9, (ref) v_u_27, (ref) v_u_28
	if not v_u_11.studio() then
		return {}
	end
	local v189 = {}
	local v190 = 0
	local v191 = 0
	for _, v192 in v_u_19 do
		local v193 = v189[v192.name] or {
			["dressed"] = 0,
			["standIn"] = 0
		}
		v189[v192.name] = v193
		if v192.rig then
			v193.dressed = v193.dressed + 1
			v190 = v190 + 1
		else
			v193.standIn = v193.standIn + 1
			v191 = v191 + 1
		end
	end
	local v194 = 0
	local v195 = 0
	local v196 = 0
	for _, v197 in v_u_19 do
		if v197.tree and v197.rig then
			v194 = v194 + 1
		end
		local v198 = v197.rig
		if not v198 then
			continue
		end
		for _, v199 in v198.model:GetDescendants() do
			if not v199:IsA("BasePart") then
				continue
			end
			if v199.CastShadow then
				v195 = v195 + 1
			else
				v196 = v196 + 1
			end
		end
	end
	return {
		["dressed"] = v190,
		["standIn"] = v191,
		["trees"] = v194,
		["byModel"] = v189,
		["live"] = v_u_9.liveMeshes(),
		["lean"] = v_u_27,
		["reach"] = {
			["near"] = v_u_28.near,
			["far"] = v_u_28.far
		},
		["meshesCasting"] = v195,
		["meshesQuiet"] = v196
	}
end
function v_u_18.devDetail(p200, p201) -- name: devDetail
	-- upvalues: (copy) v_u_11, (copy) v_u_24, (copy) v_u_6, (copy) v_u_4, (copy) v_u_9, (copy) v_u_17, (copy) v_u_68
	if not v_u_11.studio() then
		return false
	end
	if p200 == nil then
		for _, v202 in v_u_24 do
			v_u_6.destroy(v202)
		end
		local v203 = v_u_24
		table.clear(v203)
		local v204 = v_u_4:FindFirstChild("SetDressDetail")
		if v204 then
			v204:Destroy()
		end
		return {
			["live"] = v_u_9.liveMeshes()
		}
	end
	if not v_u_9.has(p200) then
		return {
			["ok"] = false,
			["reason"] = nil,
			["reason"] = ("no Blender model named %*"):format(p200)
		}
	end
	local v205 = v_u_9.data(p200)
	local v206 = v_u_17[p200]
	local v207
	if v205.class == "tree" or v206 then
		v207 = v_u_68(p201, v206)
	else
		v207 = nil
	end
	if v207 == nil then
		local v208 = v_u_68(p201)
		local v209 = {}
		local v210 = {}
		for _, v211 in v205.parts do
			local v212 = v211.tint
			if type(v212) ~= "string" or not (v208.tints and v208.tints[v212]) then
				continue
			end
			v209[v212] = v208.tints[v212]
			if v212 ~= "Foliage" or not (v208.materials and v208.materials.Canopy) then
				continue
			end
			v210[v211.name] = v208.materials.Canopy
		end
		if next(v209) ~= nil then
			v207 = {
				["tints"] = v209,
				["materials"] = v210
			}
		end
	end
	local v213, v214 = v_u_9.detailed(p200, nil, v207)
	local v215 = v_u_24
	table.insert(v215, v213)
	local v216, v217 = v_u_6.extent(v213)
	local v218 = v217.X - v216.X
	local v219 = v217.Y - v216.Y
	local v220 = v217.Z - v216.Z
	local v221 = math.max(v218, v219, v220, 4)
	local v222 = v_u_4.CurrentCamera
	local v223
	if v222 then
		v223 = v222.CFrame
	else
		v223 = CFrame.new(0, 10, 0)
	end
	local v224 = v223.LookVector.X
	local v225 = v223.LookVector.Z
	local v226 = Vector3.new(v224, 0, v225)
	local v227 = v226.Magnitude <= 0.001 and Vector3.new(0, 0, -1) or v226.Unit
	local v228 = v223.Position + v227 * (v221 * 1.4)
	local v229 = RaycastParams.new()
	v229.FilterType = Enum.RaycastFilterType.Include
	v229.FilterDescendantsInstances = { v_u_4.Terrain }
	local v230 = v_u_4:Raycast(v228 + Vector3.new(0, 200, 0), Vector3.new(0, -400, 0), v229)
	local v231
	if v230 then
		v231 = v230.Position.Y
	else
		v231 = v223.Position.Y - 6
	end
	local v232 = CFrame.lookAt
	local v233 = v228.X
	local v234 = v231 - v216.Y
	local v235 = v228.Z
	local v236 = Vector3.new(v233, v234, v235)
	local v237 = v223.X
	local v238 = v231 - v216.Y
	local v239 = v223.Z
	local v240 = v232(v236, (Vector3.new(v237, v238, v239)))
	v_u_6.pose(v213, v240)
	local v241 = v213.model
	local v242 = v_u_4:FindFirstChild("SetDressDetail")
	if v242 == nil then
		v242 = Instance.new("Folder")
		v242.Name = "SetDressDetail"
		v242.Parent = v_u_4
	end
	v241.Parent = v242
	if v222 then
		v222.Focus = v240
	end
	return {
		["ok"] = true,
		["model"] = nil,
		["meshes"] = nil,
		["size"] = nil,
		["at"] = nil,
		["live"] = nil,
		["model"] = p200,
		["meshes"] = v214,
		["size"] = { v217.X - v216.X, v217.Y - v216.Y, v217.Z - v216.Z },
		["at"] = { v240.X, v240.Y, v240.Z },
		["live"] = v_u_9.liveMeshes()
	}
end
return v_u_18