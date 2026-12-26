local v_u_1 = game:GetService("RunService")
local v_u_2 = require(script.Parent.ItemRig)
local v_u_3 = require(script.Parent.Parent.Meshes.MeshFactory)
local v_u_4 = require(script.Looks)
local v_u_5 = {}
local v_u_6 = {
	["SmoothPlastic"] = Enum.Material.SmoothPlastic,
	["Metal"] = Enum.Material.Metal,
	["Fabric"] = Enum.Material.Fabric,
	["Wood"] = Enum.Material.Wood,
	["WoodPlanks"] = Enum.Material.WoodPlanks,
	["Neon"] = Enum.Material.Neon
}
local v_u_7 = {
	"standard",
	"landmark",
	"cache",
	"vault",
	"supply"
}
local v_u_8 = {
	["Light"] = Enum.Material.Neon
}
local v_u_9 = {
	["Light"] = true
}
function v_u_5.look(p10) -- name: look
	-- upvalues: (copy) v_u_4
	return v_u_4[p10] or v_u_4.standard
end
function v_u_5.model(p11) -- name: model
	-- upvalues: (copy) v_u_5, (copy) v_u_3
	local v12 = v_u_5.look(p11).model
	if v12 and v_u_3.has(v12) then
		return v12
	else
		return nil
	end
end
local function v_u_26(p13) -- name: part
	-- upvalues: (copy) v_u_6
	local v14
	if p13.wedge then
		v14 = Instance.new("WedgePart")
	else
		v14 = Instance.new("Part")
	end
	local v15 = p13.size
	local v16 = v15[1]
	local v17 = v15[2]
	local v18 = v15[3]
	v14.Size = Vector3.new(v16, v17, v18)
	local v19 = CFrame.new
	local v20 = p13.at
	local v21 = v20[1]
	local v22 = v20[2]
	local v23 = v20[3]
	v14.CFrame = v19((Vector3.new(v21, v22, v23)))
	v14.Color = Color3.fromHex(p13.color)
	local v24
	if p13.neon then
		v24 = Enum.Material.Neon
	else
		v24 = v_u_6[p13.material or ""] or Enum.Material.SmoothPlastic
	end
	v14.Material = v24
	v14.TopSurface = Enum.SurfaceType.Smooth
	v14.BottomSurface = Enum.SurfaceType.Smooth
	v14.CanTouch = false
	local v25 = p13.size[1] * p13.size[2] * p13.size[3] < 0.5
	v14.CanCollide = not (p13.neon or (p13.glow or v25))
	v14.CanQuery = not (p13.neon or p13.glow)
	v14.CastShadow = not (p13.neon or (p13.glow or v25))
	v14.Anchored = not p13.lid
	if p13.lid then
		v14.Massless = true
	end
	return v14
end
local function v_u_35(p27) -- name: newModel
	local v28 = Instance.new("Model")
	v28.Name = "Chest"
	v28.ModelStreamingMode = Enum.ModelStreamingMode.Atomic
	local v29 = Instance.new("Part")
	v29.Name = "Hinge"
	v29.Size = Vector3.new(0.2, 0.2, 0.2)
	local v30 = CFrame.new
	local v31 = p27.hinge
	local v32 = v31[1]
	local v33 = v31[2]
	local v34 = v31[3]
	v29.CFrame = v30((Vector3.new(v32, v33, v34)))
	v29.Transparency = 1
	v29.Anchored = true
	v29.CanCollide = false
	v29.CanQuery = false
	v29.CanTouch = false
	v29.CastShadow = false
	v29:SetAttribute("LidAngle", p27.lidAngle)
	v29.Parent = v28
	return v28, v29
end
local function v_u_48(p36, p37, p38) -- name: finish
	local v39 = p38.size
	local v40 = v39[1]
	local v41 = v39[2]
	local v42 = v39[3]
	local v43 = Vector3.new(v40, v41, v42)
	p37.PivotOffset = p37.CFrame:Inverse()
	p36.PrimaryPart = p37
	local v44 = Instance.new("Attachment")
	v44.Name = "PromptAt"
	local v45 = p37.CFrame
	local v46 = v43.Y + 1.1
	local v47 = -v43.Z * 0.15
	v44.Position = v45:PointToObjectSpace((Vector3.new(0, v46, v47)))
	v44.Parent = p37
end
local function v_u_56(p49) -- name: fromParts
	-- upvalues: (copy) v_u_35, (copy) v_u_26, (copy) v_u_48
	local v50, v51 = v_u_35(p49)
	local v52 = nil
	for _, v53 in p49.prims do
		local v54 = v_u_26(v53)
		if v53.glow then
			v54.Name = "Glow"
			v54.Transparency = 1
		elseif v52 == nil and not v53.lid then
			v54.Name = "Base"
			v52 = v54
		elseif v53.lid then
			v54.Name = "Lid"
		else
			v54.Name = "Trim"
		end
		v54.Parent = v50
		if not v53.lid then
			continue
		end
		local v55 = Instance.new("WeldConstraint")
		v55.Part0 = v51
		v55.Part1 = v54
		v55.Parent = v54
	end
	v_u_48(v50, v52, p49)
	return v50
end
local function v_u_72(p57, p58, p59, p60) -- name: dress
	-- upvalues: (copy) v_u_9, (copy) v_u_8
	local v61 = {}
	local v62 = p59.joints.Hinge
	if v62 then
		for _, v63 in v62.parts do
			v61[v63] = true
		end
	end
	for v64, v65 in p59._parts do
		local v66 = v61[v65] == true
		local v67 = v_u_9[v65.Name] == true
		local v68 = v65.Size
		local v69 = v68.X * v68.Y * v68.Z < 0.5
		v65.Material = v_u_8[v65.Name] or v65.Material
		v65.CFrame = p60 * p59._cframes[v64]
		v65.CanCollide = not (v67 or v69)
		v65.CanQuery = not v67
		v65.CanTouch = false
		v65.CastShadow = not (v67 or v69)
		v65.Massless = v66
		v65.Anchored = true
		v65:SetAttribute("Piece", true)
		v65.Parent = p57
		if not v66 then
			continue
		end
		local v70 = Instance.new("WeldConstraint")
		v70.Part0 = p58
		v70.Part1 = v65
		v70.Parent = v65
		v65.Anchored = false
	end
	local v71 = p59.onDestroy
	p59.onDestroy = nil
	p59.model:Destroy()
	if v71 then
		p57.Destroying:Connect(v71)
	end
end
local function v_u_87(p73, p74, p75, p76) -- name: fromModel
	-- upvalues: (copy) v_u_35, (copy) v_u_26, (copy) v_u_72, (copy) v_u_48
	local v77, v78 = v_u_35(p73)
	local v79 = p73.size
	local v80 = v79[1]
	local v81 = v79[2]
	local v82 = v79[3]
	local v83 = Vector3.new(v80, v81, v82)
	local v84 = Instance.new("Part")
	v84.Name = "Base"
	v84.Size = v83
	v84.CFrame = CFrame.new(0, v83.Y / 2, 0)
	v84.Transparency = 1
	v84.Anchored = true
	v84.CanCollide = true
	v84.CanQuery = true
	v84.CanTouch = false
	v84.CastShadow = false
	v84.TopSurface = Enum.SurfaceType.Smooth
	v84.BottomSurface = Enum.SurfaceType.Smooth
	v84.Parent = v77
	for _, v85 in p73.prims do
		if not v85.glow then
			continue
		end
		local v86 = v_u_26(v85)
		v86.Name = "Glow"
		v86.Transparency = 1
		v86.Parent = v77
	end
	v_u_72(v77, v78, p75, CFrame.identity)
	v77:SetAttribute("MeshModel", p74)
	v77:SetAttribute("Mesh", p76)
	v_u_48(v77, v84, p73)
	return v77
end
local v_u_88 = {}
local v_u_89 = false
function v_u_5.redress(p90, p91) -- name: redress
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_72
	local v92 = p90:GetAttribute("MeshModel")
	local v93 = p90:FindFirstChild("Hinge")
	if type(v92) ~= "string" or (p90:GetAttribute("Mesh") == true or (p90.PrimaryPart == nil or not (v93 and v93:IsA("BasePart")))) then
		return false
	end
	local v94
	if p91 == nil then
		local v95
		v94, v95 = v_u_3.rig(v92)
		if not v95 then
			v_u_2.destroy(v94)
			return false
		end
	else
		v94 = p91
	end
	for _, v96 in p90:GetChildren() do
		if not v96:IsA("BasePart") or v96:GetAttribute("Piece") ~= true then
			continue
		end
		v96:Destroy()
	end
	local v97 = p90.PrimaryPart
	v_u_72(p90, v93, v94, v97.CFrame * v97.PivotOffset)
	p90:SetAttribute("Mesh", p91 == nil)
	return true
end
local function v_u_104(p98, p99) -- name: later
	-- upvalues: (ref) v_u_89, (copy) v_u_3, (copy) v_u_88, (copy) v_u_5
	if not v_u_89 then
		v_u_89 = true
		v_u_3.Ready:Connect(function(p100)
			-- upvalues: (ref) v_u_88, (ref) v_u_5
			local v101 = v_u_88[p100]
			if v101 ~= nil then
				v_u_88[p100] = nil
				for v102 in v101 do
					if v102.Parent == nil then
						continue
					end
					v_u_5.redress(v102)
				end
			end
		end)
	end
	local v103 = v_u_88[p99]
	if v103 == nil then
		v103 = setmetatable({}, {
			["__mode"] = "k"
		})
		v_u_88[p99] = v103
	end
	v103[p98] = true
end
function v_u_5.build(p105, p106) -- name: build
	-- upvalues: (copy) v_u_5, (copy) v_u_56, (copy) v_u_3, (copy) v_u_87, (copy) v_u_1, (copy) v_u_104
	local v107 = v_u_5.look(p105)
	local v108
	if p106 and p106.parts then
		v108 = nil
	else
		v108 = v_u_5.model(p105)
	end
	if v108 == nil then
		return v_u_56(v107)
	end
	local v109
	if p106 == nil then
		v109 = false
	else
		v109 = p106.primitives == true
	end
	local v110 = v_u_3.rig
	local v111, v112, v113 = pcall(v110, v108, v109 and {
		["primitives"] = true
	} or nil)
	if not v111 then
		warn((("[Chest] %* did not build: %*; drawn as its parts"):format(v108, v112)))
		return v_u_56(v107)
	end
	local v114 = v_u_87(v107, v108, v112, v113 == true)
	if not v113 and (not v109 and (v_u_1:IsServer() and v_u_3.loadState(v108) == "loading")) then
		v_u_104(v114, v108)
	end
	return v114
end
function v_u_5.detailed(p115) -- name: detailed
	-- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_87
	local v116 = v_u_5.look(p115)
	local v117 = v_u_5.model(p115)
	if v117 == nil then
		return v_u_5.build(p115), false
	end
	local v118, v119 = v_u_3.detailed(v117)
	return v_u_87(v116, v117, v118, v119), v119
end
function v_u_5.preload(p120) -- name: preload
	-- upvalues: (copy) v_u_7, (copy) v_u_5, (copy) v_u_3
	for _, v121 in p120 or v_u_7 do
		local v122 = v_u_5.model(v121)
		if not v122 then
			continue
		end
		v_u_3.preload(v122)
	end
end
function v_u_5.lidFrame(p123, p124, p125) -- name: lidFrame
	return p123 * CFrame.Angles(math.rad(p124) * p125, 0, 0)
end
if v_u_1:IsRunning() then
	task.defer(v_u_5.preload, not v_u_1:IsServer() and { "supply" } or nil)
end
return v_u_5