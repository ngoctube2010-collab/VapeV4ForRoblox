local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Common)
local v_u_3 = require(script.Parent.Dress)
local v4 = require(script.Parent.Eggs)
local v_u_5 = require(v1.Shared.Config.Map.DustwaterLooks)
local v_u_6 = require(v1.Shared.Sets.Construct.Kit)
require(v1.Shared.Logic.MapGen.Plan)
require(v1.Shared.Logic.MapGen.Types)
local v7 = {}
local v_u_8 = math.rad
local function v_u_28(p9, p10, p11) -- name: crosses
	-- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_8, (copy) v_u_6
	local v12 = v_u_5.crosses
	local v13 = v_u_2.props(p9)
	for _, v14 in p11 do
		local v15 = v_u_2.at(p10, v14[1], 0, v14[2], v14[3]) * CFrame.Angles(v_u_8(v14[4] or 0), 0, 0)
		local v16 = v12.post
		local v17 = v_u_6.part
		local v18 = v15 * CFrame.new(0, v16[2] / 2 - 0.4, 0)
		local v19 = v16[1]
		local v20 = v16[2]
		local v21 = v16[3]
		v17(v13, "Cross", v18, Vector3.new(v19, v20, v21), "wood", {
			["decor"] = true,
			["color"] = nil,
			["color"] = v12.color
		})
		local v22 = v12.bar
		local v23 = v_u_6.part
		local v24 = v15 * CFrame.new(0, v12.barY, 0)
		local v25 = v22[1]
		local v26 = v22[2]
		local v27 = v22[3]
		v23(v13, "Cross", v24, Vector3.new(v25, v26, v27), "wood", {
			["decor"] = true,
			["color"] = nil,
			["color"] = v12.color
		})
	end
end
local function v35(p29, p30, p31) -- name: dressed
	-- upvalues: (copy) v_u_2, (copy) v_u_6, (copy) v_u_3, (copy) v_u_28
	local v32 = v_u_2.origin(p30)
	local v33 = v_u_6.model(p31.kind, nil, "Atomic")
	v_u_3.place(p29, v33, v32, p31)
	local v34 = p31.dims.stash
	if v34 then
		v_u_3.stash(p29, v33, v_u_2.at(v32, v34.lx, v34.ly, v34.lz, v34.yaw), v34.socket, (("%*:stash"):format(p31.id)))
	end
	if p31.dims.crosses then
		v_u_28(v33, v32, p31.dims.crosses)
	end
	return v33
end
local v_u_49 = {
	["Saloon"] = v35,
	["Jailhouse"] = v35,
	["Bank"] = v35,
	["GeneralStore"] = v35,
	["Hotel"] = v35,
	["Forge"] = v35,
	["Livery"] = v35,
	["Undertaker"] = v35,
	["Chapel"] = v35,
	["TownSquare"] = v35,
	["Depot"] = v35,
	["WaterTower"] = v35,
	["Locomotive"] = v35,
	["BoxCar"] = v35,
	["MailCar"] = v35,
	["TrackRun"] = v35,
	["RopeBridge"] = v35,
	["Camp"] = v35,
	["Mine"] = v35,
	["MineHeadframe"] = v35,
	["MesaStairs"] = v35,
	["MesaShelter"] = v35,
	["MesaLadder"] = v35,
	["RockArch"] = v35,
	["Beast"] = v35,
	["Tomb"] = v35,
	["OpenGrave"] = v35,
	["RanchHouse"] = v35,
	["Barn"] = v35,
	["Windpump"] = v35,
	["Corrals"] = v35,
	["Mission"] = v35,
	["SurveyCamp"] = v35,
	["Stagecoach"] = v35,
	["Butte"] = function(_, p36, p37) -- name: butte
		-- upvalues: (copy) v_u_2, (copy) v_u_6
		local v38 = v_u_2.origin(p36)
		local v39 = v_u_6.model("Butte", nil, "Atomic")
		local v40 = v_u_2.props(v39)
		for _, v41 in p37.dims.rocks do
			local v42 = v_u_6.part
			local v43 = v_u_2.at(v38, v41[1], v41[4] / 2 - 0.3, v41[2], v41[3]) * CFrame.Angles(0.15707963267948966, 0, -0.12217304763960307)
			local v44 = v41[4] * 1.3
			local v45 = v41[4]
			local v46 = v41[4]
			v42(v40, "Rubble", v43, Vector3.new(v44, v45, v46), "stoneMid", {
				["color"] = "#B9784A"
			})
		end
		local v47 = p37.dims.roost
		local v48 = v_u_6.part(v39, "Roost", v_u_2.at(v38, v47[1], v47[2], v47[3], 0), Vector3.new(1, 1, 1), "ink", {
			["decor"] = true,
			["transparency"] = 1
		})
		v48:SetAttribute("Kind", "bat")
		v48:AddTag("Roost")
		return v39
	end,
	["Pyramid"] = v35,
	["Sphinx"] = v35,
	["Dig"] = v35,
	["DigCamp"] = v35,
	["TinCans"] = v4.cans,
	["ExpressSafe"] = v4.express
}
v7.kinds = v_u_49
function v7.build(p50, p51, p52) -- name: build
	-- upvalues: (copy) v_u_49, (copy) v_u_2
	local v53 = v_u_49[p51.kind]
	if v53 == nil then
		return nil
	end
	local v54 = v53(p50, p51, p52)
	v54.Name = p51.id
	v54:SetAttribute("Landmark", p51.id)
	v54:SetAttribute("Zone", p51.zone)
	v54.WorldPivot = v_u_2.origin(p51)
	return v54
end
function v7.dressing(p55, p56) -- name: dressing
	-- upvalues: (copy) v_u_3
	v_u_3.panes(p55, p56)
end
return v7