local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Dressed)
local v_u_3 = require(v1.Shared.Sets.Construct.Kit)
local v_u_4 = require(v1.Shared.Config.Map.Looks)
local v_u_5 = require(v1.Shared.Meshes.MeshFactory)
local v_u_6 = {}
local v_u_7 = v_u_4.climbTree
v_u_6.MODEL = "ClimbOak"
v_u_6.KEEP = "SetDressKeep"
v_u_6.PARTS = (function() -- name: primCount
	-- upvalues: (copy) v_u_5, (copy) v_u_6
	local v8 = 0
	for _, v9 in v_u_5.data(v_u_6.MODEL).parts do
		v8 = v8 + #(v9.prims or {})
	end
	return v8
end)()
local function v_u_21() -- name: deckOf
	-- upvalues: (copy) v_u_7, (copy) v_u_5, (copy) v_u_6
	local v10 = v_u_7.deck.top
	local v11 = Color3.fromHex("8A6C4C")
	local v12 = v_u_5.data(v_u_6.MODEL)
	local v13 = 0
	local v14 = 3
	for _, v15 in v12.parts do
		local v16 = v15.prims
		if v15.name ~= "Deck" or not v16 then
			continue
		end
		for _, v17 in v16 do
			local v18 = v17.size[1] * v17.size[3]
			if v13 >= v18 then
				continue
			end
			local v19 = v17.size[1]
			local v20 = v17.size[3]
			v14 = math.max(v19, v20) / 2
			v10 = v17.cframe[2] + v17.size[2] / 2
			v11 = Color3.fromHex(v12.colors[v17.color] or "8A6C4C")
			v13 = v18
		end
	end
	return v14, v10, v11
end
local function v_u_28() -- name: perchSocket
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_7
	for _, v22 in v_u_5.data(v_u_6.MODEL).sockets do
		if v22.name ~= "Perch" then
			continue
		end
		local v23 = v22.frame[1]
		local v24 = v22.frame[2]
		local v25 = v22.frame[3]
		return Vector3.new(v23, v24, v25)
	end
	local v26 = v_u_7.deck.top
	local v27 = v_u_7.perch.z
	return Vector3.new(0, v26, v27)
end
function v_u_6.build(p29, p30, p31) -- name: build
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_2, (copy) v_u_6, (copy) v_u_21, (copy) v_u_7, (copy) v_u_28
	local v32 = p31.scale or 1
	local v33 = p31.tint or v_u_4.tints.meadow
	local v34 = v_u_4.nature.dressed.canopyShade
	local v35 = v_u_3.color(v33.foliage)
	local v36 = v_u_4.nature.dressed.canopyMaterial
	local v37 = v_u_2.place(p29, v_u_6.MODEL, p30, {
		["name"] = "ClimbTree",
		["scale"] = nil,
		["tints"] = nil,
		["cover"] = nil,
		["leaves"] = nil,
		["decor"] = nil,
		["materials"] = nil,
		["scale"] = v32,
		["tints"] = {
			["Trunk"] = v_u_3.color(v33.trunk),
			["Foliage"] = Color3.new(v35.R * v34, v35.G * v34, v35.B * v34)
		},
		["cover"] = {
			["Leaves"] = true
		},
		["leaves"] = {
			["Leaves"] = true
		},
		["decor"] = {
			["Canopy"] = true,
			["Pegs"] = true
		},
		["materials"] = {
			["Canopy"] = v36,
			["Leaves"] = v36
		}
	})
	assert(v37, "ClimbTree: no Meshes/Data for ClimbOak")
	v37.ModelStreamingMode = Enum.ModelStreamingMode.Atomic
	local v38 = v_u_3.model("Leaves", v37)
	local v39, v40, v41 = v_u_21()
	local v42 = v40 * v32
	local v43 = nil
	local v44 = nil
	for _, v45 in v37:GetChildren() do
		if not v45:IsA("BasePart") then
			continue
		end
		if v45.Name == "Leaves" then
			v45.Name = "Leaf"
			v45.Parent = v38
		elseif v45.Name == "Pegs" then
			v45.Name = "Peg"
		elseif v45.Name == "Deck" then
			local v46 = p30:PointToObjectSpace(v45.CFrame.Position).Y + v45.Size.Y / 2
			if v44 == nil then
				local v47 = v46 - v42
				if math.abs(v47) < 0.05 and (v45.Size.X > 1 and v45.Size.Z > 1) then
					v44 = v45
				else
					v45.Name = "Joist"
				end
			else
				v45.Name = "Joist"
			end
		else
			if v45.Name ~= "Trunk" or v43 ~= nil then
				continue
			end
			v43 = v45
		end
	end
	assert(v44 and v43, "ClimbTree: ClimbOak has no deck slab or trunk")
	local v48 = p31.deck or v39 * 2 * v32
	local v49 = v39 * v32
	local v50 = v48 / 2
	if v49 + 0.05 < v50 then
		v44.Name = "DeckSlab"
		local v51 = v_u_3.part
		local v52 = p30 * CFrame.new(0, v42 - v_u_7.deck.thick / 2, 0)
		local v53 = v_u_7.deck.thick
		v44 = v51(v37, "Deck", v52, Vector3.new(v48, v53, v48), "woodDark", {
			["shadow"] = false,
			["transparency"] = 1
		})
		local v54 = v50 - v49
		for _, v55 in {
			{
				0,
				-(v49 + v54 / 2),
				2 * v50,
				v54
			},
			{
				0,
				v49 + v54 / 2,
				2 * v50,
				v54
			},
			{
				-(v49 + v54 / 2),
				0,
				v54,
				2 * v49
			},
			{
				v49 + v54 / 2,
				0,
				v54,
				2 * v49
			}
		} do
			local v56 = v_u_3.part
			local v57 = p30 * CFrame.new(v55[1], v42 - 0.25, v55[2])
			local v58 = v55[3]
			local v59 = v55[4]
			v56(v37, "DeckRim", v57, Vector3.new(v58, 0.5, v59), "woodDark", {
				["rgb"] = v41
			}):SetAttribute(v_u_6.KEEP, true)
		end
	end
	local v60 = p31.stand
	local v61 = v_u_28()
	local v62
	if v60 then
		v62 = v60[1]
	else
		v62 = v61.X * v32
	end
	local v63
	if v60 then
		v63 = v60[2]
	else
		v63 = v61.Z * v32
	end
	v_u_3.attach(v44, "Perch", p30 * CFrame.new(v62, v42, v63))
	local v64 = v_u_7.stands.side * v32
	for v65, v66 in p31.stands or {
		{ v62 + v64, v63 },
		{ v62 - v64, v63 }
	} do
		v_u_3.attach(v44, ("Perch%*"):format(v65 + 1), p30 * CFrame.new(v66[1], v42, v66[2]))
	end
	local v67 = v_u_7.prompt
	local v68 = v_u_3.attach(v43, "Prompt", p30 * CFrame.new(0, v67.y * v32, v67.z * v32))
	v_u_3.prompt(v68, "CLIMB", "TREE", v67.hold, v67.reach, true)
	v37.WorldPivot = p30
	v37:SetAttribute("ClimbId", p31.id)
	v37:SetAttribute("PerchedBy", 0)
	v37:SetAttribute("Perchers", 0)
	v37:AddTag("ClimbTree")
	v37:AddTag("CameraFade")
	return v37
end
return v_u_6