local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Dressed)
local v_u_3 = require(v1.Shared.Sets.Construct.Kit)
local v_u_4 = require(v1.Shared.Config.Map.Looks)
require(v1.Shared.Logic.MapGen.Types)
local v_u_5 = require(v1.Shared.Meshes.MeshFactory)
local v_u_6 = {}
local v_u_7 = v_u_4.blockers
function v_u_6.head(p8, p9) -- name: head
	local v10
	if p9 then
		v10 = p9.model
	else
		v10 = nil
	end
	if type(v10) == "string" and v10 ~= "" then
		return v10
	else
		return p8
	end
end
function v_u_6.parts(p11, p12) -- name: parts
	-- upvalues: (copy) v_u_6, (copy) v_u_5, (copy) v_u_2
	local v13 = v_u_6.head(p11, p12)
	if not v_u_5.has(v13) then
		return 0
	end
	local v14
	if p12 then
		v14 = p12.except
	else
		v14 = nil
	end
	local v15 = 0
	for _, v16 in v_u_5.data(v13).parts do
		if not v_u_2.wants(v16.name, nil, v14) then
			continue
		end
		v15 = v15 + #(v16.prims or {})
	end
	return v15
end
function v_u_6.build(p17, p18, p19, p20) -- name: build
	-- upvalues: (copy) v_u_4, (copy) v_u_6, (copy) v_u_2, (copy) v_u_3, (copy) v_u_7
	local v21 = p20[p18.kind]
	local v22 = ("Blockers: no builder for %*"):format(p18.kind)
	assert(v21, v22)
	local v23 = CFrame.new(p18.x, p18.y, p18.z)
	local v24 = CFrame.Angles
	local v25 = p18.yaw
	local v26 = v23 * v24(0, math.rad(v25), 0)
	local v27, v28
	if v21.leafy then
		v27 = {}
		v28 = {}
		for _, v29 in v21.leafy do
			v27[v29] = v_u_4.nature.dressed.canopyMaterial
			v28[v29] = true
		end
	else
		v27 = nil
		v28 = nil
	end
	local v30 = v_u_6.head(p18.kind, v21)
	local v31 = v_u_2.place
	local v32 = {
		["name"] = p18.kind
	}
	local v33 = {
		["Foliage"] = v_u_3.color(p19.foliage),
		["Trunk"] = v_u_3.color(p19.trunk)
	}
	local v34 = p18.zone
	local v35 = v_u_7.ruinWall.tints
	v33.Stone = v_u_3.color(v35.byZone[v34] or v35.default)
	v32.tints = v33
	v32.decor = v21.decor
	v32.materials = v27
	v32.except = v21.except
	v32.leaves = v28
	v32.leafPrims = v21.leaves
	local v36 = v31(p17, v30, v26, v32)
	local v37 = ("Blockers: no Meshes/Data for %* (%*)"):format(v30, p18.kind)
	assert(v36, v37)
	v36:SetAttribute("Kind", p18.kind)
	v36:SetAttribute("Id", p18.id)
	v36:AddTag("Blocker")
	if v21.seeThrough then
		v36:AddTag("CameraFade")
	end
	return v36
end
return v_u_6