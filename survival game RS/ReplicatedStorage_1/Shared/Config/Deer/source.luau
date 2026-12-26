local function v5(p1, p2, p3, p4) -- name: rect
	return table.freeze({
		["x0"] = p1,
		["x1"] = p2,
		["z0"] = p3,
		["z1"] = p4
	})
end
local v6 = {
	{
		["name"] = "gate",
		["rects"] = nil,
		["rects"] = { table.freeze({
				["x0"] = 132,
				["x1"] = 172,
				["z0"] = -112,
				["z1"] = -30
			}), v5(70, 162, -126, -90) }
	},
	{
		["name"] = "lane",
		["rects"] = nil,
		["rects"] = { v5(20, 150, -128, -90) }
	},
	{
		["name"] = "north",
		["rects"] = nil,
		["rects"] = { v5(-150, 10, -128, -90) }
	},
	{
		["name"] = "west",
		["rects"] = nil,
		["rects"] = { v5(-172, -132, -110, 110) }
	},
	{
		["name"] = "south",
		["rects"] = nil,
		["rects"] = { v5(-150, 150, 90, 128) }
	}
}
for _, v7 in v6 do
	table.freeze(v7.rects)
	table.freeze(v7)
end
table.freeze(v6)
local v8 = table.freeze
local v9 = {
	["count"] = nil,
	["ranges"] = nil,
	["seed"] = 50,
	["tickS"] = 0.25,
	["model"] = "Deer",
	["folder"] = "IntakeDeer",
	["view"] = "IntakeDeerView",
	["fenceGap"] = 11,
	["treeGap"] = 4,
	["outcropGap"] = 10,
	["blockGap"] = 3,
	["walk"] = 4.2,
	["leg"] = nil,
	["graze"] = nil,
	["look"] = nil,
	["grazeShare"] = 0.6,
	["tries"] = 14,
	["startle"] = nil,
	["hit"] = nil,
	["death"] = nil,
	["sound"] = "DeerThud",
	["draw"] = nil,
	["gait"] = nil,
	["count"] = #v6,
	["ranges"] = v6,
	["leg"] = table.freeze({ 10, 28 }),
	["graze"] = table.freeze({ 4, 10 }),
	["look"] = table.freeze({ 2, 5 }),
	["startle"] = table.freeze({
		["radius"] = 15,
		["speed"] = 10,
		["distance"] = nil,
		["alert"] = nil,
		["cooldownS"] = 3,
		["turns"] = nil,
		["distance"] = table.freeze({ 14, 22 }),
		["alert"] = table.freeze({ 2.5, 4.5 }),
		["turns"] = table.freeze({
			0,
			30,
			-30,
			60,
			-60,
			90,
			-90
		})
	})
}
local v10 = table.freeze
local v11 = {
	["capsuleA"] = nil,
	["capsuleB"] = nil,
	["radius"] = 0.8,
	["legs"] = nil,
	["slack"] = 0.6,
	["chordS"] = 0.05,
	["reach"] = 8,
	["capsuleA"] = table.freeze({ 0, 2.62, 1.2 }),
	["capsuleB"] = table.freeze({ 0, 3.9, -2.3 }),
	["legs"] = table.freeze({
		["centre"] = table.freeze({ 0, 1.25, -0.05 }),
		["size"] = table.freeze({ 1, 2.5, 2.6 })
	})
}
v9.hit = v10(v11)
v9.death = table.freeze({
	["zoneMargin"] = 0,
	["fallS"] = 0.55,
	["stayS"] = 4,
	["fadeS"] = 1.4,
	["respawnS"] = 60,
	["enterInset"] = 10
})
v9.draw = table.freeze({
	["poseNear"] = 140,
	["poseEvery"] = 3,
	["turnRate"] = 4,
	["fadeInS"] = 1,
	["doeShare"] = 0.5,
	["shade"] = nil,
	["shade"] = table.freeze({ 0.9, 1.06 })
})
v9.gait = table.freeze({
	["swing"] = 0.42,
	["bob"] = 0.07,
	["stride"] = 3.6,
	["lift"] = 0.3,
	["trotAt"] = 0.7,
	["grazeS"] = 0.8,
	["alertS"] = 0.35,
	["breathHz"] = 0.35,
	["breath"] = 0.012,
	["tailHz"] = 0.9,
	["earFlickEvery"] = nil,
	["earFlickEvery"] = table.freeze({ 2.5, 6 })
})
return v8(v9)