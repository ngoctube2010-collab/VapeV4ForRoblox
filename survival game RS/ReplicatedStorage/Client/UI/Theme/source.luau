local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1.Shared.Config.Halftone)
require(v1.Shared.Types.Items)
local v3 = require(v1.Shared.Config.Palette)
local v4 = {}
local v5 = table.freeze
local v6 = {}
local v7 = v3.Soot
v6.Soot = Color3.fromHex(v7)
local v8 = v3.SootSoft
v6.SootSoft = Color3.fromHex(v8)
local v9 = v3.Line
v6.Line = Color3.fromHex(v9)
local v10 = v3.Bone
v6.Bone = Color3.fromHex(v10)
local v11 = v3.BoneDim
v6.BoneDim = Color3.fromHex(v11)
local v12 = v3.Ash
v6.Ash = Color3.fromHex(v12)
local v13 = v3.Ember
v6.Ember = Color3.fromHex(v13)
local v14 = v3.EmberDark
v6.EmberDark = Color3.fromHex(v14)
local v15 = v3.Ally
v6.Ally = Color3.fromHex(v15)
local v16 = v3.Hostile
v6.Hostile = Color3.fromHex(v16)
local v17 = v3.Good
v6.Good = Color3.fromHex(v17)
local v18 = v3.Health
v6.Health = Color3.fromHex(v18)
local v19 = v3.Food
v6.Food = Color3.fromHex(v19)
local v20 = v3.ConstructWhite
v6.ConstructWhite = Color3.fromHex(v20)
local v21 = v3.ConstructInk
v6.ConstructInk = Color3.fromHex(v21)
local v22 = v3.SignalRed
v6.SignalRed = Color3.fromHex(v22)
local v23 = v3.SignalRedInk
v6.SignalRedInk = Color3.fromHex(v23)
local v24 = v3.HazardAmber
v6.HazardAmber = Color3.fromHex(v24)
local v25 = v3.ScanCyan
v6.ScanCyan = Color3.fromHex(v25)
local v26 = v3.ClearGreen
v6.ClearGreen = Color3.fromHex(v26)
local v27 = v3.ConcreteWall
v6.ConcreteWall = Color3.fromHex(v27)
local v28 = v3.ConcreteDark
v6.ConcreteDark = Color3.fromHex(v28)
local v29 = v3.Steel
v6.Steel = Color3.fromHex(v29)
local v30 = v3.SteelDeck
v6.SteelDeck = Color3.fromHex(v30)
local v31 = v3.HazardInk
v6.HazardInk = Color3.fromHex(v31)
local v32 = v3.BeaconAmber
v6.BeaconAmber = Color3.fromHex(v32)
local v33 = v3.Searchlight
v6.Searchlight = Color3.fromHex(v33)
local v34 = v3.GlassTube
v6.GlassTube = Color3.fromHex(v34)
v4.Color = v5(v6)
local v35 = table.freeze
local v36 = {}
local v37 = v3.Rarity.COMMON
v36.COMMON = Color3.fromHex(v37)
local v38 = v3.Rarity.UNCOMMON
v36.UNCOMMON = Color3.fromHex(v38)
local v39 = v3.Rarity.RARE
v36.RARE = Color3.fromHex(v39)
local v40 = v3.Rarity.EPIC
v36.EPIC = Color3.fromHex(v40)
local v41 = v3.Rarity.LEGENDARY
v36.LEGENDARY = Color3.fromHex(v41)
local v42 = v3.Rarity.SECRET
v36.SECRET = Color3.fromHex(v42)
v4.Rarity = v35(v36)
v4.Tiers = table.freeze({
	"COMMON",
	"UNCOMMON",
	"RARE",
	"EPIC",
	"LEGENDARY",
	"SECRET"
})
v4.Font = table.freeze({
	["Heading"] = Font.new("rbxasset://fonts/families/Oswald.json", Enum.FontWeight.Bold),
	["Body"] = Font.new("rbxasset://fonts/families/RobotoCondensed.json", Enum.FontWeight.Bold),
	["BodyRegular"] = Font.new("rbxasset://fonts/families/RobotoCondensed.json", Enum.FontWeight.Medium),
	["Display"] = Font.new("rbxasset://fonts/families/Michroma.json", Enum.FontWeight.Regular),
	["Data"] = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Medium),
	["DataBold"] = Font.new("rbxasset://fonts/families/RobotoMono.json", Enum.FontWeight.Bold),
	["Letter"] = Font.new("rbxasset://fonts/families/SpecialElite.json", Enum.FontWeight.Regular),
	["Simple"] = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold)
})
local v43 = table.freeze
local v44 = {
	["Display"] = {
		["font"] = nil,
		["size"] = 56,
		["color"] = nil,
		["font"] = v4.Font.Heading,
		["color"] = v4.Color.Bone
	},
	["Number"] = {
		["font"] = nil,
		["size"] = 44,
		["color"] = nil,
		["font"] = v4.Font.Heading,
		["color"] = v4.Color.Bone
	},
	["Title"] = {
		["font"] = nil,
		["size"] = 28,
		["color"] = nil,
		["font"] = v4.Font.Heading,
		["color"] = v4.Color.Bone
	},
	["Label"] = {
		["font"] = nil,
		["size"] = 18,
		["color"] = nil,
		["font"] = v4.Font.Heading,
		["color"] = v4.Color.Bone
	},
	["Body"] = {
		["font"] = nil,
		["size"] = 16,
		["color"] = nil,
		["font"] = v4.Font.Body,
		["color"] = v4.Color.Bone
	},
	["Small"] = {
		["font"] = nil,
		["size"] = 13,
		["color"] = nil,
		["font"] = v4.Font.BodyRegular,
		["color"] = v4.Color.BoneDim
	},
	["Tiny"] = {
		["font"] = nil,
		["size"] = 11,
		["color"] = nil,
		["font"] = v4.Font.BodyRegular,
		["color"] = v4.Color.BoneDim
	},
	["ConstructDisplay"] = {
		["font"] = nil,
		["size"] = 56,
		["color"] = nil,
		["font"] = v4.Font.Display,
		["color"] = v4.Color.ConstructWhite
	},
	["ConstructTitle"] = {
		["font"] = nil,
		["size"] = 28,
		["color"] = nil,
		["font"] = v4.Font.Display,
		["color"] = v4.Color.ConstructWhite
	},
	["ConstructData"] = {
		["font"] = nil,
		["size"] = 16,
		["color"] = nil,
		["font"] = v4.Font.Data,
		["color"] = v4.Color.ConstructWhite
	},
	["ConstructSmall"] = {
		["font"] = nil,
		["size"] = 13,
		["color"] = nil,
		["font"] = v4.Font.Data,
		["color"] = v4.Color.ConcreteWall
	},
	["Letter"] = {
		["font"] = nil,
		["size"] = 22,
		["color"] = nil,
		["font"] = v4.Font.Letter,
		["color"] = v4.Color.ConstructInk
	}
}
v4.Text = v43(v44)
v4.Space = table.freeze({
	["Xs"] = 4,
	["Sm"] = 8,
	["Md"] = 12,
	["Lg"] = 20,
	["Edge"] = 20
})
v4.Size = table.freeze({
	["Target"] = 56,
	["Bar"] = 4,
	["Hairline"] = 1,
	["Stroke"] = 2,
	["Corner"] = 2,
	["Slot"] = 64
})
v4.Slant = 0.21255656167002213
v4.Alpha = table.freeze({
	["Panel"] = nil,
	["Soft"] = 0.4,
	["Faint"] = 0.7,
	["Construct"] = 0.08,
	["Panel"] = 1 - v3.PanelOpacity
})
v4.Motion = table.freeze({
	["Snap"] = 0.08,
	["Fast"] = 0.12,
	["Slam"] = 0.12,
	["Medium"] = 0.22,
	["Slow"] = 0.4,
	["Slide"] = 0.16,
	["Pop"] = 0.09,
	["FeedHold"] = 6,
	["BannerHold"] = 2.4,
	["AnnounceHold"] = 2.2,
	["Overshoot"] = 1.1
})
local v45 = {}
for v46, v47 in v2.presets do
	local v48 = v3[v47.tint]
	local v49 = table.freeze
	local v50 = {
		["direction"] = v47.direction,
		["from"] = v47.from,
		["to"] = v47.to,
		["min"] = v47.min,
		["max"] = v47.max,
		["curve"] = v47.curve,
		["pitch"] = v47.pitch,
		["budget"] = v47.budget,
		["grid"] = v47.grid
	}
	local v51
	if type(v48) == "string" then
		v51 = Color3.fromHex(v48)
	else
		local v52 = v47.tint
		v51 = Color3.fromHex(v52)
	end
	v50.color = v51
	v50.transparency = v47.alpha
	v50.band = v47.band
	v50.share = v47.share
	v45[v46] = v49(v50)
end
v4.Dots = table.freeze(v45)
v4.Layer = table.freeze({
	["Hud"] = 10,
	["Touch"] = 20,
	["Menus"] = 30,
	["Prompts"] = 40,
	["Overlay"] = 50
})
return v4