local v_u_1 = game:GetService("Workspace")
local v_u_2 = {}
local v_u_3 = RaycastParams.new()
v_u_3.FilterType = Enum.RaycastFilterType.Exclude
v_u_3.RespectCanCollide = true
v_u_3.IgnoreWater = true
local v_u_4 = RaycastParams.new()
v_u_4.FilterType = Enum.RaycastFilterType.Exclude
v_u_4.RespectCanCollide = false
v_u_4.IgnoreWater = true
function v_u_2.origins(p5) -- name: origins
	local v6 = {}
	local v7 = p5:FindFirstChild("Head")
	if v7 and v7:IsA("BasePart") then
		local v8 = v7.Position
		table.insert(v6, v8)
	end
	local v9 = p5:FindFirstChild("HumanoidRootPart")
	if v9 and v9:IsA("BasePart") then
		local v10 = v9.Position
		table.insert(v6, v10)
		if #v6 == 1 then
			local v11 = v9.Position + Vector3.new(0, 1.5, 0)
			table.insert(v6, v11)
		end
	end
	return v6
end
function v_u_2.points(p12, p13) -- name: points
	local v14 = p13.X / 2 * 0.6
	local v15 = p13.Y * 0.35
	local v16 = p13.Z / 2 * 0.6
	return {
		p12.Position,
		p12.Position + p12.UpVector * (p13.Y * 0.4),
		(p12 * CFrame.new(v14, v15, v16)).Position,
		(p12 * CFrame.new(-v14, v15, v16)).Position,
		(p12 * CFrame.new(v14, v15, -v16)).Position,
		(p12 * CFrame.new(-v14, v15, -v16)).Position
	}
end
function v_u_2.box(p17) -- name: box
	local v18 = p17.PrimaryPart
	if v18 == nil then
		return p17:GetBoundingBox()
	end
	local v19 = v18.CFrame
	local v20 = v18.Size
	local v21 = v20.Y / 2
	local v22 = p17:FindFirstChild("Hinge")
	if v22 and v22:IsA("BasePart") then
		local v23 = v19:PointToObjectSpace(v22.CFrame.Position)
		for _, v24 in p17:GetChildren() do
			if v24.Name ~= "Lid" or not v24:IsA("BasePart") then
				continue
			end
			local v25 = v22.CFrame:ToObjectSpace(v24.CFrame)
			local v26 = v25:VectorToWorldSpace(Vector3.new(0, 1, 0))
			local v27 = v25:VectorToWorldSpace(Vector3.new(1, 0, 0))
			local v28 = v25:VectorToWorldSpace(Vector3.new(0, 0, 1))
			local v29 = v27.Y
			local v30 = math.abs(v29) * v24.Size.X
			local v31 = v26.Y
			local v32 = v30 + math.abs(v31) * v24.Size.Y
			local v33 = v28.Y
			local v34 = (v32 + math.abs(v33) * v24.Size.Z) / 2
			local v35 = v23.Y + v25.Position.Y + v34
			v21 = math.max(v21, v35)
		end
	end
	local v36 = v21 - v20.Y / 2
	return v19 * CFrame.new(0, v36 / 2, 0), v20 + Vector3.new(0, v36, 0)
end
local function v_u_54(p37, p38, p39) -- name: toBox
	local v40 = p38:PointToObjectSpace(p37)
	local v41 = p39 / 2
	local v42 = v40.X
	local v43 = -v41.X
	local v44 = v41.X
	local v45 = math.clamp(v42, v43, v44)
	local v46 = v40.Y
	local v47 = -v41.Y
	local v48 = v41.Y
	local v49 = math.clamp(v46, v47, v48)
	local v50 = v40.Z
	local v51 = -v41.Z
	local v52 = v41.Z
	local v53 = math.clamp(v50, v51, v52)
	return (v40 - Vector3.new(v45, v49, v53)).Magnitude
end
function v_u_2.sees(p55, p56, p57, p58) -- name: sees
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_1, (copy) v_u_54
	local v59, v60 = v_u_2.box(p56)
	local v61 = table.clone(p57)
	table.insert(v61, p56)
	v_u_3.FilterDescendantsInstances = v61
	local v62 = v_u_2.points(v59, v60)
	local v63 = p56.PrimaryPart
	local v64
	if v63 == nil or p56:GetAttribute("Kit") == nil then
		v64 = nil
	else
		v64 = v59:PointToObjectSpace((v63.CFrame * v63.PivotOffset).Position).Y
		if -v60.Y / 2 + 0.05 >= v64 then
			v64 = nil
		end
	end
	for _, v65 in p55 do
		if v64 and v59:PointToObjectSpace(v65).Y < v64 then
			continue
		end
		for _, v66 in v62 do
			local v67 = v_u_1:Raycast(v65, v66 - v65, v_u_3)
			if v67 then
				if v_u_54(v67.Position, v59, v60) > p58 then
					continue
				end
				local v68 = v67.Position
				local v69 = -v60.Y / 2
				local v70
				if v59:PointToObjectSpace(v65).Y < v69 then
					v70 = v59:PointToObjectSpace(v68).Y < v69
				else
					v70 = false
				end
				if v70 then
					continue
				end
			end
			return true
		end
	end
	return false
end
function v_u_2.corners(p71, p72, p73) -- name: corners
	local v74 = p72 / 2 * p73
	local v75 = { p71.Position }
	for _, v76 in { 1, -1 } do
		for _, v77 in { -1, 1 } do
			for _, v78 in { -1, 1 } do
				local v79 = v74.X * v77
				local v80 = v74.Y * v76
				local v81 = v74.Z * v78
				local v82 = Vector3.new(v79, v80, v81)
				table.insert(v75, p71:PointToWorldSpace(v82))
			end
		end
	end
	return v75
end
function v_u_2.sunk(p83, p84, p85) -- name: sunkFloor
	local v86 = p83.PrimaryPart
	if v86 == nil or p83:GetAttribute("Kit") == nil then
		return nil
	else
		local v87 = p84:PointToObjectSpace((v86.CFrame * v86.PivotOffset).Position).Y
		if -p85.Y / 2 + 0.05 < v87 then
			return v87
		else
			return nil
		end
	end
end
function v_u_2.shows(p88, p89, p90, p91, p92, p93) -- name: shows
	-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_1, (copy) v_u_54
	-- block 47
	if not (p92 and p93) then
		local v94 = v_u_2.box
		local v95
		v95, p92, p93 = pcall(v94, p89)
		if not v95 then
			return false, 0
		end
	end
	local v96 = p89.PrimaryPart
	local v97
	if v96 == nil or p89:GetAttribute("Kit") == nil then
		v97 = nil
	else
		v97 = p92:PointToObjectSpace((v96.CFrame * v96.PivotOffset).Position).Y
		if -p93.Y / 2 + 0.05 >= v97 then
			v97 = nil
		end
	end
	if v97 and p92:PointToObjectSpace(p88).Y < v97 then
		return false, 0
	end
	local v98 = table.clone(p90)
	table.insert(v98, p89)
	v_u_4.FilterDescendantsInstances = v98
	local v99 = v_u_2.corners(p92, p93, p91.inset)
	local v100 = -p93.Y / 2 + p91.lip.height
	local v101 = p91.passes
	local v102, v103, v104
	-- GenericForInit
v102, v103, v104 = v99, nil, nil
[internal control] = v104
-- end GenericForInit
	local v105 = 0
	local v106 = 0
	local v107, v108
	-- GenericForNext
v107, v108 = v102(v103, [internal control])
if v107 ~= nil
[internal control] = v107
-- end GenericForNext
	-- block 12
	goto l43
	-- block 20
	goto l36
	::l36::
	while true do
		local v109 = v_u_1:Raycast(p88, v108 - p88, v_u_4)
		local v110
		if v109 == nil then
			v110 = true
			break
		end
		local v111 = v109.Instance
		if v101 <= 0 or (v111 == nil or (not v111:IsA("BasePart") or (v111:IsA("Terrain") or v111.Transparency < p91.seeThrough))) then
			local v112 = v109.Position
			if v107 > 5 and (v_u_54(v112, p92, p93) <= p91.lip.studs and p92:PointToObjectSpace(v112).Y <= v100) then
				local v113 = -p93.Y / 2
				local v114
				if p92:PointToObjectSpace(p88).Y < v113 then
					v114 = p92:PointToObjectSpace(v112).Y < v113
				else
					v114 = false
				end
				v110 = not v114
			else
				v110 = false
			end
			break
		end
		v101 = v101 - 1
		table.insert(v98, v111)
		v_u_4.FilterDescendantsInstances = v98
	end
	if v110 then
		v105 = v105 + 1
	else
		v106 = v106 + 1
	end
	if p91.need <= v105 then
		return true, v105
	end
	if #v99 - v106 >= p91.need then
		break
	end
	return false, v105
	::l43::
	return p91.need <= v105, v105
end
return v_u_2