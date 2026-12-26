local v1 = require(script.Parent.Brookway)
local v_u_2 = require(script.Parent.Common)
local v3 = require(script.Parent.Eggs)
local v4 = require(script.Parent.Falls)
local v_u_5 = require(script.Parent.Fenmarsh)
local v_u_6 = require(script.Parent.Goldfields)
local v7 = require(script.Parent.Greyrock)
local v8 = require(script.Parent.Hidden)
local v9 = require(script.Parent.Lake)
local v10 = require(script.Parent.Monuments)
local v11 = require(script.Parent.Obvious)
local v12 = require(script.Parent.Outpost)
local v13 = require(script.Parent.Pinewood)
local v14 = require(script.Parent.Ruins)
local v15 = game:GetService("ReplicatedStorage")
require(v15.Shared.Logic.MapGen.Plan)
require(v15.Shared.Logic.MapGen.Types)
local v16 = {}
local v_u_17 = {
	["RangerTower"] = v13.RangerTower,
	["WoodcutterHut"] = v13.WoodcutterHut,
	["HollowOak"] = v13.HollowOak,
	["Overlook"] = v4.Overlook,
	["Falls"] = v4.Falls,
	["Boathouse"] = v9.Boathouse,
	["IslandShrine"] = v9.IslandShrine,
	["SunkenBoat"] = v9.SunkenBoat,
	["Farmstead"] = v_u_6.Farmstead,
	["Barn"] = v_u_6.Barn,
	["Windmill"] = v_u_6.Windmill,
	["Outpost"] = v12.Outpost,
	["StiltHut"] = v_u_5.StiltHut,
	["SunkenCart"] = v_u_5.SunkenCart,
	["Mine"] = v7.Mine,
	["MineOffice"] = v7.MineOffice,
	["Lookout"] = v7.Lookout,
	["Cairn"] = v7.Cairn,
	["Amphitheatre"] = v14.Amphitheatre,
	["BrokenArch"] = v14.BrokenArch,
	["OldBridge"] = v1.OldBridge,
	["Footbridge"] = v1.Footbridge,
	["CaughtCrate"] = v11.CaughtCrate,
	["DownedDrone"] = v11.DownedDrone,
	["MarkedStone"] = v11.MarkedStone,
	["BrokenSpeaker"] = v11.BrokenSpeaker,
	["Unrecorded"] = v10.Unrecorded,
	["RelayMast"] = v10.RelayMast,
	["Tally"] = v10.Tally,
	["IvyLocker"] = v8.IvyLocker,
	["LastCamp"] = v8.LastCamp,
	["DrownedCart"] = v8.DrownedCart,
	["BellHouse"] = v3.BellHouse
}
v16.kinds = v_u_17
function v16.build(p18, p19, p20) -- name: build
	-- upvalues: (copy) v_u_17, (copy) v_u_2
	local v21 = v_u_17[p19.kind]
	if v21 == nil then
		return nil
	end
	local v22 = v21(p18, p19, p20)
	v22.Name = p19.id
	v22:SetAttribute("Landmark", p19.id)
	v22:SetAttribute("Zone", p19.zone)
	v22.WorldPivot = v_u_2.origin(p19)
	return v22
end
function v16.dressing(p23, p24) -- name: dressing
	-- upvalues: (copy) v_u_6, (copy) v_u_5
	v_u_6.fields(p23, p24)
	v_u_5.boardwalk(p23, p24)
end
return v16