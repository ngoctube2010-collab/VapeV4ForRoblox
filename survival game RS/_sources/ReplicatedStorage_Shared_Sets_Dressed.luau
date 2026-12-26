local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Construct.Kit)
local v_u_3 = require(v1.Shared.Util.Leaves)
local v_u_4 = require(v1.Shared.Meshes.MeshFactory)
local v_u_5 = {
	["TAG"] = "SetDress",
	["TINT"] = "Tint_",
	["MATERIAL"] = "Material_"
}
local function v_u_7(p6) -- name: cframeOf
	if #p6 == 3 then
		return CFrame.new(p6[1], p6[2], p6[3])
	else
		return CFrame.new(p6[1], p6[2], p6[3], p6[4], p6[5], p6[6], p6[7], p6[8], p6[9], p6[10], p6[11], p6[12]):Orthonormalize()
	end
end
local function v_u_10(p8) -- name: primitivePart
	if p8 == "Wedge" then
		return Instance.new("WedgePart")
	elseif p8 == "CornerWedge" then
		return Instance.new("CornerWedgePart")
	else
		local v9 = Instance.new("Part")
		if p8 == "Cylinder" then
			v9.Shape = Enum.PartType.Cylinder
			return v9
		else
			if p8 == "Ball" then
				v9.Shape = Enum.PartType.Ball
			end
			return v9
		end
	end
end
local function v_u_15(p11) -- name: restFrames
	-- upvalues: (copy) v_u_7
	local v12 = {}
	for _, v13 in p11.joints do
		local v14
		if v13.parent then
			v14 = v12[v13.parent]
		else
			v14 = CFrame.identity
		end
		v12[v13.name] = (v14 or CFrame.identity) * v_u_7(v13.pivot)
	end
	return v12
end
function v_u_5.clutter(p16) -- name: clutter
	local v17 = p16.X
	local v18 = p16.Y
	local v19 = p16.Z
	local v20
	if math.min(v17, v18, v19) < 0.35 and p16.X * p16.Y * p16.Z < 1.5 then
		v20 = true
	else
		local v21 = p16.X
		local v22 = p16.Y
		local v23 = p16.Z
		v20 = math.max(v21, v22, v23) < 1.2009999999999998
	end
	return v20
end
local function v_u_32(p24, p25, p26, p27) -- name: ladderHeight
	local v28 = p27 and p27.ladders
	if v28 then
		v28 = p27.ladders[p25]
	end
	if type(v28) == "number" then
		return v28
	end
	local v29 = p24.meta
	local v30
	if v29 then
		v30 = v29[("%*Height"):format(p25)]
	else
		v30 = nil
	end
	if type(v30) == "number" then
		return v30
	end
	for _, v31 in p24.parts do
		if v31.name ~= p25 then
			continue
		end
		return v31.hi[2] - p26
	end
	return nil
end
function v_u_5.socket(p33, p34) -- name: socket
	-- upvalues: (copy) v_u_4, (copy) v_u_7
	if not v_u_4.has(p33) then
		return nil
	end
	for _, v35 in v_u_4.data(p33).sockets do
		if v35.name ~= p34 then
			continue
		end
		return v_u_7(v35.frame)
	end
	return nil
end
function v_u_5.wants(p36, p37, p38) -- name: wants
	if p37 and p37[p36] ~= true then
		return false
	end
	if p38 then
		p38 = p38[p36] == true
	end
	return not p38
end
local function v_u_43(p39) -- name: listOf
	local v40 = {}
	for v41, v42 in p39 do
		if not v42 then
			continue
		end
		table.insert(v40, v41)
	end
	table.sort(v40)
	return table.concat(v40, ",")
end
function v_u_5.setOf(p44) -- name: setOf
	if type(p44) ~= "string" or p44 == "" then
		return nil
	end
	local v45 = {}
	for _, v46 in string.split(p44, ",") do
		v45[v46] = true
	end
	return v45
end
function v_u_5.restOf(p47, p48, p49, p50) -- name: restOf
	-- upvalues: (copy) v_u_4, (copy) v_u_15, (copy) v_u_5, (copy) v_u_7
	if not v_u_4.has(p47) then
		return nil
	end
	local v51 = v_u_4.data(p47)
	local v52 = v_u_15(v51)
	for _, v53 in v51.parts do
		if not v53.prims or (#v53.prims <= 0 or not v_u_5.wants(v53.name, p49, p50)) then
			continue
		end
		local v54
		if v53.joint then
			v54 = v52[v53.joint]
		else
			v54 = CFrame.identity
		end
		local v55 = (v54 or CFrame.identity) * v_u_7(v53.prims[1].cframe)
		local v56 = p48 or 1
		if v56 == 1 then
			return v55
		else
			return v55.Rotation + v55.Position * v56
		end
	end
	return nil
end
function v_u_5.place(p57, p58, p59, p60) -- name: place
	-- upvalues: (copy) v_u_4, (copy) v_u_15, (copy) v_u_5, (copy) v_u_10, (copy) v_u_7, (copy) v_u_3, (copy) v_u_2, (copy) v_u_32, (copy) v_u_43
	if not v_u_4.has(p58) then
		return nil
	end
	local v61 = v_u_4.data(p58)
	local v62
	if p60 then
		local v63 = p60.scale
		v62 = (type(v63) ~= "number" or p60.scale <= 0) and 1 or p60.scale
	else
		v62 = 1
	end
	local v64 = {}
	for v65, v66 in v61.colors do
		v64[v65] = Color3.fromHex(v66)
	end
	local v67 = v_u_15(v61)
	local v68
	if p60 then
		v68 = p60.tints
	else
		v68 = p60
	end
	local v69
	if p60 then
		v69 = p60.cover
	else
		v69 = p60
	end
	local v70
	if p60 then
		v70 = p60.decor
	else
		v70 = p60
	end
	local v71
	if p60 then
		v71 = p60.solid
	else
		v71 = p60
	end
	local v72
	if p60 then
		v72 = p60.materials
	else
		v72 = p60
	end
	local v73
	if p60 then
		v73 = p60.only
	else
		v73 = p60
	end
	local v74
	if p60 then
		v74 = p60.except
	else
		v74 = p60
	end
	local v75
	if p60 then
		v75 = p60.leaves
	else
		v75 = p60
	end
	local v76
	if p60 then
		v76 = p60.leafPrims
	else
		v76 = p60
	end
	local v77 = Instance.new("Model")
	local v78
	if p60 then
		v78 = p60.name or p58
	else
		v78 = p58
	end
	v77.Name = v78
	v77.ModelStreamingMode = Enum.ModelStreamingMode.Atomic
	for _, v79 in v61.parts do
		local v80
		if v79.joint then
			v80 = v67[v79.joint]
		else
			v80 = CFrame.identity
		end
		local v81 = v79.prims
		if v81 == nil or not v_u_5.wants(v79.name, v73, v74) then
			continue
		end
		local v82
		if v68 then
			local v83 = v79.tint
			if type(v83) == "string" then
				v82 = v68[v79.tint]
			else
				v82 = nil
			end
		else
			v82 = nil
		end
		local v84
		if v69 == nil then
			v84 = false
		else
			v84 = v69[v79.name] == true
		end
		local v85
		if v70 == nil then
			v85 = false
		else
			v85 = v70[v79.name] == true
		end
		local v86
		if v71 == nil then
			v86 = false
		else
			v86 = v71[v79.name] == true
		end
		local v87
		if v72 then
			v87 = v72[v79.name]
		else
			v87 = nil
		end
		local v88
		if type(v87) == "string" then
			v88 = Enum.Material[v87]
		else
			v88 = Enum.Material.SmoothPlastic
		end
		local v89
		if v75 == nil then
			v89 = false
		else
			v89 = v75[v79.name] == true
		end
		local v90
		if v76 then
			v90 = v76[v79.name]
		else
			v90 = nil
		end
		for v91, v92 in v81 do
			local v93 = v_u_10(v92.shape)
			local v94 = v92.size[1]
			local v95 = v92.size[2]
			local v96 = v92.size[3]
			local v97 = Vector3.new(v94, v95, v96) * v62
			local v98 = v97.X
			local v99 = v97.Y
			local v100 = v97.Z
			local v101 = math.max(v98, v99, v100) < 1.2009999999999998
			local v102 = not (v84 or v85)
			if v102 then
				v102 = v86 or not v_u_5.clutter(v97)
			end
			local v103 = v64[v92.color] or Color3.new(0.5, 0.5, 0.5)
			if v82 then
				v103 = Color3.new(v103.R * v82.R, v103.G * v82.G, v103.B * v82.B)
			end
			v93.Name = v79.name
			v93.Size = v97
			v93.Color = v103
			v93.Material = v88
			v93.TopSurface = Enum.SurfaceType.Smooth
			v93.BottomSurface = Enum.SurfaceType.Smooth
			v93.Anchored = true
			v93.CanCollide = v102
			v93.CanQuery = not v85
			v93.CanTouch = false
			v93.CastShadow = not v101
			local v104 = (v80 or CFrame.identity) * v_u_7(v92.cframe)
			if v62 ~= 1 then
				v104 = v104.Rotation + v104.Position * v62
			end
			v93.CFrame = p59 * v104
			if not v85 and (v89 or v90 ~= nil and table.find(v90, v91) ~= nil) then
				v93:AddTag(v_u_3.TAG)
			end
			v93.Parent = v77
			v_u_2.counted(1)
		end
	end
	for _, v105 in v61.sockets do
		local v106 = v105.name
		if string.sub(v106, 1, 6) ~= "Ladder" or v73 ~= nil then
			continue
		end
		local v107 = v_u_7(v105.frame)
		local v108 = v_u_32(v61, v105.name, v107.Y, p60)
		if v108 == nil or v108 <= 0 then
			continue
		end
		local v109 = v108 * v62
		local v110 = v109 / 2 - 0.001
		local v111 = math.ceil(v110)
		local v112 = math.max(1, v111) * 2
		local v113 = Instance.new("TrussPart")
		v113.Name = "LadderTruss"
		v113.Size = Vector3.new(2, v112, 2)
		v113.Style = Enum.Style.NoSupports
		v113.Transparency = 1
		v113.Anchored = true
		v113.CanCollide = true
		v113.CanQuery = false
		v113.CanTouch = true
		v113.CastShadow = false
		if v62 ~= 1 then
			v107 = v107.Rotation + v107.Position * v62
		end
		v113.CFrame = p59 * v107 * CFrame.new(0, v109 - v112 / 2, 0)
		v113:SetAttribute("Socket", v105.name)
		v113.Parent = v77
		v_u_2.counted(1)
	end
	v77.WorldPivot = p59
	if v68 then
		for v114, v115 in v68 do
			v77:SetAttribute(v_u_5.TINT .. v114, v115)
		end
	end
	if v72 then
		for v116, v117 in v72 do
			v77:SetAttribute(v_u_5.MATERIAL .. v116, v117)
		end
	end
	if v73 then
		v77:SetAttribute("Only", v_u_43(v73))
	end
	if v74 then
		v77:SetAttribute("Except", v_u_43(v74))
	end
	if p60 and p60.moves then
		v77:SetAttribute("Moves", true)
	end
	v77:SetAttribute("Model", p58)
	if v62 ~= 1 then
		v77:SetAttribute("Scale", v62)
	end
	v77:AddTag(v_u_5.TAG)
	v77.Parent = p57
	return v77
end
return v_u_5