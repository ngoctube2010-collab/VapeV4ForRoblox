local function v17(p1, p2, p3, p4, p5, p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16) -- name: row
	return table.freeze({
		["id"] = p1,
		["foliage"] = p2,
		["trunk"] = p3,
		["atmosphere"] = p4,
		["decay"] = p5,
		["densityAdd"] = p6,
		["tint"] = p7,
		["cloudCover"] = p8,
		["dim"] = p9,
		["ambient"] = p10,
		["ambientGain"] = p11,
		["outdoorGain"] = p12,
		["exposure"] = p13,
		["fogShare"] = p14,
		["dayHold"] = p15,
		["decayHold"] = p16
	})
end
local v18 = table.freeze({
	["color"] = 1.5,
	["decay"] = 2.25
})
local v19 = table.freeze({
	["color"] = 1.25,
	["decay"] = 2.25
})
local v20 = {
	v17("meadow", "#69B24F", "#4A3E34", "#C4E0F4", "#6F9BD0", 0, "#FFFFFF", 0.55),
	v17("forest", "#4C9E49", "#40342B", "#BCDBE8", "#6492BE", 0.03, "#F6FFF4", 0.58),
	v17("crags", "#5B9E4A", "#463B32", "#CCE2F2", "#7A9CC8", -0.02, "#FFFFFF", 0.55),
	v17("marsh", "#669447", "#3C342A", "#BED4D4", "#62848E", 0.09, "#F8F8EC", 0.66),
	v17("fields", "#7AB04A", "#4A3E34", "#D6E2E6", "#7E9CC0", -0.01, "#FFF8EC", 0.5),
	v17("lakeside", "#86A856", "#5A4330", "#CADBE2", "#6C8090", 0.02, "#F6FCFF", 0.6),
	v17("falls", "#5FA44E", "#40342B", "#C2DCE6", "#6890B8", 0.05, "#F2FAFF", 0.6),
	v17("outpost", "#7C7A54", "#3A322B", "#DCC8A0", "#7A6448", 0.07, "#F6F0E2", 0.7),
	v17("cave", "#69B24F", "#4A3E34", "#8E96A0", "#3C4450", 0.08, "#E8ECF4", 0.55, 0.55, "#9AA0AC"),
	v17("pit", "#69B24F", "#4A3E34", "#B4A8B8", "#4A4058", -0.11, "#F0ECF6", 0.55, 0.9, "#FFFAEA", 2.05, 1.25, 0.3, 0),
	v17("jungle", "#3E7A3A", "#5B4632", "#FFAD60", "#A89266", 0.06, "#FFF4E2", 0.72, nil, nil, nil, nil, nil, nil, v18.color, v18.decay),
	v17("stacks", "#3E7A3A", "#5B4632", "#FFA260", "#AE966E", 0.06, "#FFF4E2", 0.72, nil, nil, nil, nil, nil, nil, v18.color, v18.decay),
	v17("temple", "#2F6B3A", "#4A3A2A", "#FFAD60", "#A89266", 0.06, "#FFF4E2", 0.72, nil, nil, nil, nil, nil, nil, v18.color, v18.decay),
	v17("rainforest", "#2F6B3A", "#4A3A2A", "#FFAF53", "#8F9860", 0.1, "#FFF4E2", 0.74, nil, nil, nil, nil, nil, nil, v19.color, v19.decay),
	v17("swamp", "#4E6B3E", "#4A4236", "#FFAF53", "#8F9860", 0.1, "#FFF4E2", 0.74, nil, nil, nil, nil, nil, nil, v19.color, v19.decay),
	v17("desert", "#8A9A52", "#6E5A44", "#F2DDBA", "#C8A27A", -0.04, "#FFF4E2", 0.5, nil, nil, nil, nil, 0.1),
	v17("saltflats", "#8A9A52", "#6E5A44", "#F2DDBA", "#C8A27A", -0.04, "#FFF8EE", 0.5, nil, nil, nil, nil, 0.1),
	v17("canyon", "#8A9A52", "#6E5A44", "#F2DDBA", "#C8A27A", -0.04, "#FFF4E2", 0.5, 0.85, nil, nil, nil, 0.1),
	v17("oasis", "#5E8A3E", "#5A4632", "#E6EED8", "#C8A27A", -0.04, "#FFF4E2", 0.5, nil, nil, nil, nil, 0.1),
	v17("snowfield", "#4C7A68", "#6E5C4C", "#DCE6EE", "#8090A0", -0.02, "#EEF4FF", 0.6),
	v17("spruce", "#4C7A68", "#6E5C4C", "#D2DCE4", "#78889A", 0, "#EAF2FC", 0.62),
	v17("icepeak", "#4C7A68", "#6E5C4C", "#E2EAF2", "#8C9CAC", 0.01, "#EEF4FF", 0.7),
	v17("frozenlake", "#4C7A68", "#6E5C4C", "#DAE8F2", "#7E98B0", -0.02, "#ECF6FF", 0.6),
	v17("kestrel", "#4C7A68", "#6E5C4C", "#D8E0E8", "#7E8C9A", -0.02, "#ECF2FA", 0.6)
}
local v_u_21 = {}
for _, v22 in v20 do
	v_u_21[v22.id] = v22
end
table.freeze(v20)
table.freeze(v_u_21)
local v_u_23 = {
	["cornucopia"] = "meadow",
	["pinewood"] = "forest",
	["falls"] = "falls",
	["lake"] = "lakeside",
	["goldfields"] = "fields",
	["outpost"] = "outpost",
	["fenmarsh"] = "marsh",
	["greyrock"] = "crags",
	["ruins"] = "meadow",
	["brookway"] = "lakeside",
	["cave"] = "cave",
	["pit"] = "pit",
	["plaza"] = "jungle",
	["stacks"] = "stacks",
	["heights"] = "rainforest",
	["market"] = "jungle",
	["canal"] = "jungle",
	["lagoon"] = "jungle",
	["temple"] = "temple",
	["rootworks"] = "swamp",
	["station"] = "jungle",
	["gardens"] = "jungle",
	["town"] = "desert",
	["railyard"] = "desert",
	["dunes"] = "desert",
	["flats"] = "saltflats",
	["canyon"] = "canyon",
	["mine"] = "canyon",
	["mesas"] = "desert",
	["boneyard"] = "desert",
	["ranch"] = "desert",
	["oasis"] = "oasis",
	["basin"] = "snowfield",
	["runs"] = "snowfield",
	["teeth"] = "icepeak",
	["array"] = "snowfield",
	["pinewall"] = "spruce",
	["kestrel"] = "kestrel",
	["deepwood"] = "spruce",
	["glass"] = "frozenlake",
	["drifts"] = "snowfield"
}
table.freeze(v_u_23)
local v_u_26 = {
	["list"] = nil,
	["byId"] = nil,
	["zones"] = nil,
	["baseline"] = "meadow",
	["fallback"] = "meadow",
	["fallbackZone"] = "cornucopia",
	["list"] = v20,
	["byId"] = v_u_21,
	["zones"] = v_u_23,
	["of"] = function(p24) -- name: of
		-- upvalues: (copy) v_u_21, (copy) v_u_26
		return v_u_21[p24] or v_u_21[v_u_26.fallback]
	end,
	["lookOf"] = function(p25) -- name: lookOf
		-- upvalues: (copy) v_u_23, (copy) v_u_26
		return v_u_23[p25] or v_u_26.fallback
	end
}
return table.freeze(v_u_26)