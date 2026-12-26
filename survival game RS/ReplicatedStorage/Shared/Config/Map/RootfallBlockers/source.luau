local function v12(p1, p2, p3) -- name: polar
	local v4 = math.rad(p3)
	local v5 = p2 * math.sin(v4)
	local v6 = -p2 * math.cos(v4)
	local v7 = {
		["kind"] = p1
	}
	local v8 = v5 * 100 + 0.5
	v7.x = math.floor(v8) / 100
	local v9 = v6 * 100 + 0.5
	v7.z = math.floor(v9) / 100
	local v10 = math.atan2(v5, v6)
	local v11 = math.deg(v10) % 360 * 100 + 0.5
	v7.yaw = math.floor(v11) / 100
	return v7
end
local v13 = {}
local v14 = {
	["FacadeWall"] = {
		["shape"] = "box",
		["l"] = 14,
		["t"] = 1.8,
		["h"] = 9,
		["sink"] = 0.4
	},
	["RubblePile"] = {
		["shape"] = "round",
		["r"] = 5.5,
		["h"] = 6,
		["sink"] = 1
	},
	["CarWreck"] = {
		["shape"] = "box",
		["l"] = 9,
		["t"] = 4.4,
		["h"] = 5.8,
		["sink"] = 0.2,
		["streets"] = true
	},
	["Planter"] = {
		["shape"] = "box",
		["l"] = 8,
		["t"] = 8,
		["h"] = 7,
		["sink"] = 0.3,
		["streets"] = true
	},
	["Thicket"] = {
		["shape"] = "round",
		["r"] = 4.5,
		["h"] = 10,
		["sink"] = 0.3
	},
	["RuinWall"] = {
		["shape"] = "box",
		["l"] = 14,
		["t"] = 1.8,
		["h"] = 7,
		["sink"] = 0.4
	},
	["RockStack"] = {
		["shape"] = "round",
		["r"] = 5,
		["h"] = 8,
		["sink"] = 1
	},
	["Hedge"] = {
		["shape"] = "box",
		["l"] = 16,
		["t"] = 3.6,
		["h"] = 6.5,
		["sink"] = 0.3
	},
	["ClimbOak"] = {
		["shape"] = "round",
		["r"] = 3,
		["clearR"] = 9.5,
		["h"] = 23,
		["sink"] = 0.3
	},
	["HideBush"] = {
		["shape"] = "round",
		["r"] = 3.5,
		["h"] = 5.8,
		["sink"] = 0.3
	}
}
for v15 = 0, 7 do
	local v16 = v12("Planter", 133.4, v15 * 45 + 22.5)
	table.insert(v13, v16)
end
for v17 = 0, 7 do
	local v18 = v17 % 2 == 0 and 9 or -9
	local v19 = v12(v17 % 2 == 0 and "RubblePile" or "CarWreck", 172.5, v17 * 45 + 22.5 + v18)
	table.insert(v13, v19)
end
for _, v20 in {
	{
		["kind"] = "FacadeWall",
		["x"] = -2.4,
		["z"] = -199.12,
		["yaw"] = 176.01
	},
	{
		["kind"] = "CarWreck",
		["x"] = 148.19,
		["z"] = -134.26,
		["yaw"] = 135
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 177.51,
		["z"] = -243.68,
		["yaw"] = 155
	},
	{
		["kind"] = "CarWreck",
		["x"] = 193.56,
		["z"] = -9.88,
		["yaw"] = 90
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 134.41,
		["z"] = 148.29,
		["yaw"] = 45
	},
	{
		["kind"] = "CarWreck",
		["x"] = 13.6,
		["z"] = 199.29,
		["yaw"] = 2
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -38.6,
		["z"] = 296.4,
		["yaw"] = 342.03
	},
	{
		["kind"] = "CarWreck",
		["x"] = -135.66,
		["z"] = 149.59,
		["yaw"] = 315
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -243.27,
		["z"] = 178.11,
		["yaw"] = 295.02
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -199.73,
		["z"] = -9.85,
		["yaw"] = 270
	},
	{
		["kind"] = "CarWreck",
		["x"] = -297.77,
		["z"] = 46.75,
		["yaw"] = 289.98
	},
	{
		["kind"] = "CarWreck",
		["x"] = -148.19,
		["z"] = -134.26,
		["yaw"] = 225
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -177.41,
		["z"] = -243.54,
		["yaw"] = 205
	}
} do
	table.insert(v13, v20)
end
for _, v21 in {
	{
		["kind"] = "Planter",
		["x"] = -178,
		["z"] = -174,
		["yaw"] = 225
	},
	{
		["kind"] = "Planter",
		["x"] = 170,
		["z"] = -192,
		["yaw"] = 240
	},
	{
		["kind"] = "Planter",
		["x"] = -192,
		["z"] = 172,
		["yaw"] = 210
	},
	{
		["kind"] = "Planter",
		["x"] = -242,
		["z"] = 60,
		["yaw"] = 0
	},
	{
		["kind"] = "Planter",
		["x"] = -178,
		["z"] = -188,
		["yaw"] = 150
	},
	{
		["kind"] = "CarWreck",
		["x"] = -250,
		["z"] = 4,
		["yaw"] = 90
	},
	{
		["kind"] = "RubblePile",
		["x"] = 344,
		["z"] = 68,
		["yaw"] = 0
	},
	{
		["kind"] = "Planter",
		["x"] = 10,
		["z"] = 176,
		["yaw"] = 0
	},
	{
		["kind"] = "RubblePile",
		["x"] = -8,
		["z"] = -164,
		["yaw"] = 0
	},
	{
		["kind"] = "Planter",
		["x"] = 322,
		["z"] = 90,
		["yaw"] = 5
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 254,
		["z"] = 188,
		["yaw"] = 65
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 20,
		["z"] = -272,
		["yaw"] = 240
	},
	{
		["kind"] = "Planter",
		["x"] = 196,
		["z"] = -166,
		["yaw"] = 210
	},
	{
		["kind"] = "Planter",
		["x"] = 100,
		["z"] = 122,
		["yaw"] = 245
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 160,
		["z"] = 214,
		["yaw"] = 330
	},
	{
		["kind"] = "Planter",
		["x"] = 320,
		["z"] = 12,
		["yaw"] = 0
	},
	{
		["kind"] = "Planter",
		["x"] = 54,
		["z"] = 252,
		["yaw"] = 90
	},
	{
		["kind"] = "Planter",
		["x"] = 242,
		["z"] = -60,
		["yaw"] = 180
	},
	{
		["kind"] = "RubblePile",
		["x"] = -342,
		["z"] = 58,
		["yaw"] = 0
	},
	{
		["kind"] = "Planter",
		["x"] = -108,
		["z"] = 216,
		["yaw"] = 240
	},
	{
		["kind"] = "CarWreck",
		["x"] = 326,
		["z"] = 224,
		["yaw"] = 30
	},
	{
		["kind"] = "Planter",
		["x"] = 326,
		["z"] = 162,
		["yaw"] = 5
	},
	{
		["kind"] = "Planter",
		["x"] = 306,
		["z"] = -24,
		["yaw"] = 150
	},
	{
		["kind"] = "Planter",
		["x"] = 240,
		["z"] = 62,
		["yaw"] = 245
	},
	{
		["kind"] = "CarWreck",
		["x"] = -158,
		["z"] = -204,
		["yaw"] = 10
	},
	{
		["kind"] = "Planter",
		["x"] = 254,
		["z"] = 52,
		["yaw"] = 0
	},
	{
		["kind"] = "Planter",
		["x"] = -292,
		["z"] = -2,
		["yaw"] = 210
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 154,
		["z"] = 162,
		["yaw"] = 45
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -162,
		["z"] = 166,
		["yaw"] = 315
	},
	{
		["kind"] = "RubblePile",
		["x"] = -244,
		["z"] = -108,
		["yaw"] = 0
	},
	{
		["kind"] = "CarWreck",
		["x"] = 218,
		["z"] = -162,
		["yaw"] = 25
	},
	{
		["kind"] = "CarWreck",
		["x"] = 327.1,
		["z"] = -81,
		["yaw"] = 90
	},
	{
		["kind"] = "Planter",
		["x"] = 248,
		["z"] = -78,
		["yaw"] = 180
	},
	{
		["kind"] = "Planter",
		["x"] = -240,
		["z"] = -66,
		["yaw"] = 225
	},
	{
		["kind"] = "Planter",
		["x"] = 4,
		["z"] = 240,
		["yaw"] = 0
	},
	{
		["kind"] = "Planter",
		["x"] = 190,
		["z"] = 176,
		["yaw"] = 15
	},
	{
		["kind"] = "Planter",
		["x"] = 74,
		["z"] = -248,
		["yaw"] = 240
	},
	{
		["kind"] = "Planter",
		["x"] = -116,
		["z"] = 128,
		["yaw"] = 115
	},
	{
		["kind"] = "CarWreck",
		["x"] = -120,
		["z"] = -106,
		["yaw"] = 240
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 164,
		["z"] = -164,
		["yaw"] = 105
	},
	{
		["kind"] = "Planter",
		["x"] = 62,
		["z"] = 240,
		["yaw"] = 135
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -264,
		["z"] = 38,
		["yaw"] = 90
	},
	{
		["kind"] = "Planter",
		["x"] = 316,
		["z"] = -94,
		["yaw"] = 225
	},
	{
		["kind"] = "CarWreck",
		["x"] = -176,
		["z"] = 170,
		["yaw"] = 280
	},
	{
		["kind"] = "Planter",
		["x"] = 256,
		["z"] = -46,
		["yaw"] = 45
	},
	{
		["kind"] = "CarWreck",
		["x"] = 176,
		["z"] = 170,
		["yaw"] = 85
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -164,
		["z"] = -164,
		["yaw"] = 255
	},
	{
		["kind"] = "CarWreck",
		["x"] = 232,
		["z"] = 100,
		["yaw"] = 345
	},
	{
		["kind"] = "RubblePile",
		["x"] = 344,
		["z"] = 208,
		["yaw"] = 0
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 232,
		["z"] = 0,
		["yaw"] = 120
	},
	{
		["kind"] = "Planter",
		["x"] = -28,
		["z"] = 278,
		["yaw"] = 225
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -232,
		["z"] = 0,
		["yaw"] = 240
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 10,
		["z"] = 216,
		["yaw"] = 30
	},
	{
		["kind"] = "Planter",
		["x"] = -254,
		["z"] = 194,
		["yaw"] = 340
	},
	{
		["kind"] = "CarWreck",
		["x"] = 248,
		["z"] = 98,
		["yaw"] = 90
	},
	{
		["kind"] = "RubblePile",
		["x"] = 310,
		["z"] = 30,
		["yaw"] = 0
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 8,
		["z"] = -216,
		["yaw"] = 175
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 80,
		["z"] = 68,
		["yaw"] = 45
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -110,
		["z"] = 94,
		["yaw"] = 315
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -5,
		["z"] = 152,
		["yaw"] = 0
	},
	{
		["kind"] = "RubblePile",
		["x"] = -159,
		["z"] = -15,
		["yaw"] = 0
	},
	{
		["kind"] = "CarWreck",
		["x"] = 321,
		["z"] = -45,
		["yaw"] = 90
	},
	{
		["kind"] = "Planter",
		["x"] = 166,
		["z"] = 179,
		["yaw"] = 90
	},
	{
		["kind"] = "CarWreck",
		["x"] = -178,
		["z"] = 185,
		["yaw"] = 150
	},
	{
		["kind"] = "CarWreck",
		["x"] = 250,
		["z"] = 22,
		["yaw"] = 0
	},
	{
		["kind"] = "CarWreck",
		["x"] = -334,
		["z"] = 48,
		["yaw"] = 320
	},
	{
		["kind"] = "CarWreck",
		["x"] = 116,
		["z"] = -219,
		["yaw"] = 330
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -289,
		["z"] = 240,
		["yaw"] = 315
	},
	{
		["kind"] = "CarWreck",
		["x"] = -190,
		["z"] = -250,
		["yaw"] = 240
	},
	{
		["kind"] = "Planter",
		["x"] = -82,
		["z"] = -242,
		["yaw"] = 300
	},
	{
		["kind"] = "Planter",
		["x"] = -45,
		["z"] = -253,
		["yaw"] = 315
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -247,
		["z"] = -143,
		["yaw"] = 150
	},
	{
		["kind"] = "CarWreck",
		["x"] = -9,
		["z"] = 250,
		["yaw"] = 90
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -209,
		["z"] = 158,
		["yaw"] = 105
	},
	{
		["kind"] = "CarWreck",
		["x"] = 126,
		["z"] = -118,
		["yaw"] = 0
	},
	{
		["kind"] = "CarWreck",
		["x"] = 244,
		["z"] = 75,
		["yaw"] = 240
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 212,
		["z"] = 162,
		["yaw"] = 150
	},
	{
		["kind"] = "CarWreck",
		["x"] = -171,
		["z"] = -7,
		["yaw"] = 75
	},
	{
		["kind"] = "CarWreck",
		["x"] = -259,
		["z"] = -40,
		["yaw"] = 180
	},
	{
		["kind"] = "CarWreck",
		["x"] = 338,
		["z"] = 196,
		["yaw"] = 210
	},
	{
		["kind"] = "CarWreck",
		["x"] = -164,
		["z"] = -184,
		["yaw"] = 120
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -223,
		["z"] = 40,
		["yaw"] = 120
	},
	{
		["kind"] = "Planter",
		["x"] = 187,
		["z"] = -177,
		["yaw"] = 210
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 342,
		["z"] = 106,
		["yaw"] = 210
	},
	{
		["kind"] = "CarWreck",
		["x"] = 320,
		["z"] = 41,
		["yaw"] = 105
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -92,
		["z"] = 246,
		["yaw"] = 240
	},
	{
		["kind"] = "CarWreck",
		["x"] = 29,
		["z"] = -238,
		["yaw"] = 60
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 112,
		["z"] = -25,
		["yaw"] = 255
	},
	{
		["kind"] = "Planter",
		["x"] = -126,
		["z"] = 137,
		["yaw"] = 120
	},
	{
		["kind"] = "CarWreck",
		["x"] = -249,
		["z"] = 48,
		["yaw"] = 270
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -321,
		["z"] = 277,
		["yaw"] = 285
	},
	{
		["kind"] = "CarWreck",
		["x"] = -92,
		["z"] = -250,
		["yaw"] = 300
	},
	{
		["kind"] = "RockStack",
		["x"] = 259,
		["z"] = 40,
		["yaw"] = 0
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 313,
		["z"] = -63,
		["yaw"] = 330
	},
	{
		["kind"] = "CarWreck",
		["x"] = 67,
		["z"] = 253,
		["yaw"] = 60
	},
	{
		["kind"] = "CarWreck",
		["x"] = 222,
		["z"] = -99,
		["yaw"] = 285
	},
	{
		["kind"] = "CarWreck",
		["x"] = -61,
		["z"] = 252,
		["yaw"] = 90
	},
	{
		["kind"] = "CarWreck",
		["x"] = 331,
		["z"] = -14,
		["yaw"] = 150
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 44,
		["z"] = 98,
		["yaw"] = 210
	},
	{
		["kind"] = "CarWreck",
		["x"] = -131,
		["z"] = -113,
		["yaw"] = 60
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -170,
		["z"] = 201,
		["yaw"] = 60
	},
	{
		["kind"] = "CarWreck",
		["x"] = -294,
		["z"] = 29,
		["yaw"] = 315
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 142,
		["z"] = -251,
		["yaw"] = 240
	},
	{
		["kind"] = "CarWreck",
		["x"] = 157,
		["z"] = 190,
		["yaw"] = 30
	},
	{
		["kind"] = "CarWreck",
		["x"] = -35,
		["z"] = -105,
		["yaw"] = 330
	},
	{
		["kind"] = "CarWreck",
		["x"] = -134,
		["z"] = -212,
		["yaw"] = 270
	},
	{
		["kind"] = "Planter",
		["x"] = -243,
		["z"] = -80,
		["yaw"] = 330
	},
	{
		["kind"] = "Planter",
		["x"] = -235,
		["z"] = 194,
		["yaw"] = 180
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 172,
		["z"] = -59,
		["yaw"] = 300
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -225,
		["z"] = -319,
		["yaw"] = 180
	},
	{
		["kind"] = "Planter",
		["x"] = 0,
		["z"] = 227,
		["yaw"] = 165
	},
	{
		["kind"] = "Planter",
		["x"] = -244,
		["z"] = 79,
		["yaw"] = 210
	},
	{
		["kind"] = "CarWreck",
		["x"] = 4,
		["z"] = -285,
		["yaw"] = 90
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 94,
		["z"] = 246,
		["yaw"] = 120
	},
	{
		["kind"] = "Planter",
		["x"] = 172,
		["z"] = -177,
		["yaw"] = 240
	},
	{
		["kind"] = "CarWreck",
		["x"] = -29,
		["z"] = 239,
		["yaw"] = 240
	},
	{
		["kind"] = "Planter",
		["x"] = -230,
		["z"] = 85,
		["yaw"] = 210
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 247,
		["z"] = -170,
		["yaw"] = 150
	},
	{
		["kind"] = "CarWreck",
		["x"] = 213,
		["z"] = 126,
		["yaw"] = 240
	},
	{
		["kind"] = "CarWreck",
		["x"] = -212,
		["z"] = -134,
		["yaw"] = 330
	},
	{
		["kind"] = "CarWreck",
		["x"] = 26,
		["z"] = -253,
		["yaw"] = 300
	},
	{
		["kind"] = "Planter",
		["x"] = 9,
		["z"] = 162,
		["yaw"] = 0
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 223,
		["z"] = -80,
		["yaw"] = 240
	},
	{
		["kind"] = "Planter",
		["x"] = -204,
		["z"] = 7,
		["yaw"] = 285
	},
	{
		["kind"] = "Planter",
		["x"] = -33,
		["z"] = 312,
		["yaw"] = 180
	},
	{
		["kind"] = "Planter",
		["x"] = -152,
		["z"] = 152,
		["yaw"] = 120
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 11,
		["z"] = -232,
		["yaw"] = 240
	},
	{
		["kind"] = "CarWreck",
		["x"] = 322,
		["z"] = -172,
		["yaw"] = 0
	},
	{
		["kind"] = "CarWreck",
		["x"] = 145,
		["z"] = -203,
		["yaw"] = 150
	},
	{
		["kind"] = "CarWreck",
		["x"] = 333,
		["z"] = -54,
		["yaw"] = 90
	},
	{
		["kind"] = "Planter",
		["x"] = -122,
		["z"] = -129,
		["yaw"] = 225
	},
	{
		["kind"] = "CarWreck",
		["x"] = 203,
		["z"] = 173,
		["yaw"] = 90
	},
	{
		["kind"] = "Planter",
		["x"] = -30,
		["z"] = 184,
		["yaw"] = 180
	},
	{
		["kind"] = "Planter",
		["x"] = 122,
		["z"] = 5,
		["yaw"] = 90
	},
	{
		["kind"] = "Planter",
		["x"] = -353,
		["z"] = 30,
		["yaw"] = 135
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 156,
		["z"] = -146,
		["yaw"] = 105
	},
	{
		["kind"] = "Planter",
		["x"] = -4,
		["z"] = 130,
		["yaw"] = 0
	},
	{
		["kind"] = "Planter",
		["x"] = -4,
		["z"] = 178,
		["yaw"] = 0
	},
	{
		["kind"] = "Planter",
		["x"] = -236,
		["z"] = -15,
		["yaw"] = 180
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -336,
		["z"] = 299,
		["yaw"] = 345
	},
	{
		["kind"] = "CarWreck",
		["x"] = 18,
		["z"] = 293,
		["yaw"] = 60
	},
	{
		["kind"] = "CarWreck",
		["x"] = 234,
		["z"] = -92,
		["yaw"] = 120
	},
	{
		["kind"] = "Planter",
		["x"] = -74,
		["z"] = 247,
		["yaw"] = 240
	},
	{
		["kind"] = "CarWreck",
		["x"] = 329,
		["z"] = -98,
		["yaw"] = 160
	},
	{
		["kind"] = "Planter",
		["x"] = 169,
		["z"] = 159,
		["yaw"] = 45
	},
	{
		["kind"] = "Planter",
		["x"] = 137,
		["z"] = -146,
		["yaw"] = 135
	},
	{
		["kind"] = "CarWreck",
		["x"] = 329,
		["z"] = 233,
		["yaw"] = 5
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 205,
		["z"] = -9.5,
		["yaw"] = 120
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 13.5,
		["z"] = 228.5,
		["yaw"] = 0
	},
	{
		["kind"] = "RockStack",
		["x"] = 161,
		["z"] = 167,
		["yaw"] = 0
	},
	{
		["kind"] = "RockStack",
		["x"] = -220,
		["z"] = -4.5,
		["yaw"] = 0
	},
	{
		["kind"] = "CarWreck",
		["x"] = -256.5,
		["z"] = -122,
		["yaw"] = 180
	},
	{
		["kind"] = "FacadeWall",
		["x"] = -159,
		["z"] = -145,
		["yaw"] = 225
	},
	{
		["kind"] = "CarWreck",
		["x"] = 311.5,
		["z"] = 211.5,
		["yaw"] = 95
	},
	{
		["kind"] = "CarWreck",
		["x"] = 233,
		["z"] = 82.5,
		["yaw"] = 240
	},
	{
		["kind"] = "CarWreck",
		["x"] = -158,
		["z"] = 189.5,
		["yaw"] = 330
	},
	{
		["kind"] = "CarWreck",
		["x"] = 328,
		["z"] = -111,
		["yaw"] = 180
	},
	{
		["kind"] = "RockStack",
		["x"] = 41.5,
		["z"] = 259,
		["yaw"] = 0
	},
	{
		["kind"] = "Planter",
		["x"] = 172,
		["z"] = 194,
		["yaw"] = 165
	},
	{
		["kind"] = "CarWreck",
		["x"] = 329,
		["z"] = 22,
		["yaw"] = 270
	},
	{
		["kind"] = "Planter",
		["x"] = -214,
		["z"] = 131.5,
		["yaw"] = 210
	},
	{
		["kind"] = "CarWreck",
		["x"] = 122,
		["z"] = -92,
		["yaw"] = 0
	},
	{
		["kind"] = "CarWreck",
		["x"] = 131.5,
		["z"] = -202,
		["yaw"] = 60
	},
	{
		["kind"] = "FacadeWall",
		["x"] = 127.5,
		["z"] = -18,
		["yaw"] = 255
	},
	{
		["kind"] = "CarWreck",
		["x"] = 324,
		["z"] = 101,
		["yaw"] = 90
	},
	{
		["kind"] = "Planter",
		["x"] = 320,
		["z"] = -9,
		["yaw"] = 180
	},
	{
		["kind"] = "CarWreck",
		["x"] = -24,
		["z"] = -116.5,
		["yaw"] = 330
	},
	{
		["kind"] = "CarWreck",
		["x"] = 341.5,
		["z"] = 121,
		["yaw"] = 180
	},
	{
		["kind"] = "Planter",
		["x"] = 78.5,
		["z"] = -232,
		["yaw"] = 240
	},
	{
		["kind"] = "CarWreck",
		["x"] = -53.5,
		["z"] = 242,
		["yaw"] = 0
	},
	{
		["kind"] = "Planter",
		["x"] = 262.5,
		["z"] = -35,
		["yaw"] = 75
	},
	{
		["kind"] = "CarWreck",
		["x"] = 108,
		["z"] = 227,
		["yaw"] = 285
	},
	{
		["kind"] = "RockStack",
		["x"] = 250.5,
		["z"] = 85.5,
		["yaw"] = 0
	},
	{
		["kind"] = "RockStack",
		["x"] = -8.5,
		["z"] = -288,
		["yaw"] = 0
	},
	{
		["kind"] = "Planter",
		["x"] = 233,
		["z"] = -77,
		["yaw"] = 30
	},
	{
		["kind"] = "CarWreck",
		["x"] = -157.5,
		["z"] = -215.5,
		["yaw"] = 15
	},
	{
		["kind"] = "CarWreck",
		["x"] = -185.5,
		["z"] = 158,
		["yaw"] = 225
	},
	{
		["kind"] = "CarWreck",
		["x"] = -100.5,
		["z"] = -220,
		["yaw"] = 120
	},
	{
		["kind"] = "CarWreck",
		["x"] = 328,
		["z"] = -69,
		["yaw"] = 270
	},
	{
		["kind"] = "CarWreck",
		["x"] = 320,
		["z"] = -159,
		["yaw"] = 210
	},
	{
		["kind"] = "CarWreck",
		["x"] = 113,
		["z"] = 124,
		["yaw"] = 210
	},
	{
		["kind"] = "CarWreck",
		["x"] = -20,
		["z"] = -250.5,
		["yaw"] = 285
	},
	{
		["kind"] = "Planter",
		["x"] = -128,
		["z"] = 4,
		["yaw"] = 270
	},
	{
		["kind"] = "CarWreck",
		["x"] = 176,
		["z"] = -9.5,
		["yaw"] = 280
	},
	{
		["kind"] = "CarWreck",
		["x"] = -28,
		["z"] = -240.5,
		["yaw"] = 70
	},
	{
		["kind"] = "CarWreck",
		["x"] = 63,
		["z"] = -240,
		["yaw"] = 110
	}
} do
	table.insert(v13, v21)
end
return {
	["kinds"] = nil,
	["fixed"] = nil,
	["zones"] = nil,
	["climb"] = nil,
	["hide"] = nil,
	["scatter"] = nil,
	["clear"] = nil,
	["exclude"] = nil,
	["leavesHalf"] = 7.5,
	["hideRadius"] = 3.2,
	["kinds"] = v14,
	["fixed"] = v13,
	["zones"] = {
		["plaza"] = {
			["spacing"] = 50,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "Planter",
					["weight"] = 0.5
				},
				{
					["kind"] = "CarWreck",
					["weight"] = 0.25
				},
				{
					["kind"] = "RubblePile",
					["weight"] = 0.25
				}
			}
		},
		["stacks"] = {
			["spacing"] = 50,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "FacadeWall",
					["weight"] = 0.5
				},
				{
					["kind"] = "RubblePile",
					["weight"] = 0.3
				},
				{
					["kind"] = "CarWreck",
					["weight"] = 0.2
				}
			}
		},
		["heights"] = {
			["spacing"] = 110,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "Thicket",
					["weight"] = 0.25
				},
				{
					["kind"] = "RockStack",
					["weight"] = 0.75
				}
			}
		},
		["market"] = {
			["spacing"] = 50,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "CarWreck",
					["weight"] = 0.4
				},
				{
					["kind"] = "FacadeWall",
					["weight"] = 0.3
				},
				{
					["kind"] = "Planter",
					["weight"] = 0.3
				}
			}
		},
		["canal"] = {
			["spacing"] = 50,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "CarWreck",
					["weight"] = 0.3
				},
				{
					["kind"] = "RubblePile",
					["weight"] = 0.4
				},
				{
					["kind"] = "Planter",
					["weight"] = 0.3
				}
			}
		},
		["lagoon"] = {
			["spacing"] = 56,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "RockStack",
					["weight"] = 0.5
				},
				{
					["kind"] = "Thicket",
					["weight"] = 0.15
				},
				{
					["kind"] = "CarWreck",
					["weight"] = 0.35
				}
			}
		},
		["temple"] = {
			["spacing"] = 54,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "RuinWall",
					["weight"] = 0.75
				},
				{
					["kind"] = "Thicket",
					["weight"] = 0.25
				}
			}
		},
		["rootworks"] = {
			["spacing"] = 54,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "Thicket",
					["weight"] = 0.15
				},
				{
					["kind"] = "RockStack",
					["weight"] = 0.45
				},
				{
					["kind"] = "RubblePile",
					["weight"] = 0.4
				}
			}
		},
		["station"] = {
			["spacing"] = 52,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "CarWreck",
					["weight"] = 0.3
				},
				{
					["kind"] = "RubblePile",
					["weight"] = 0.4
				},
				{
					["kind"] = "FacadeWall",
					["weight"] = 0.3
				}
			}
		},
		["gardens"] = {
			["spacing"] = 50,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "Hedge",
					["weight"] = 0.5
				},
				{
					["kind"] = "RuinWall",
					["weight"] = 0.35
				},
				{
					["kind"] = "Thicket",
					["weight"] = 0.15
				}
			}
		}
	},
	["climb"] = {
		["draws"] = 20000,
		["topUpStep"] = 4,
		["spacing"] = 60,
		["pathFrom"] = 9,
		["pathTo"] = 90,
		["quota"] = nil,
		["quota"] = {
			{
				["zone"] = "heights",
				["count"] = 5
			},
			{
				["zone"] = "gardens",
				["count"] = 4
			},
			{
				["zone"] = "rootworks",
				["count"] = 4
			},
			{
				["zone"] = "temple",
				["count"] = 4
			},
			{
				["zone"] = "lagoon",
				["count"] = 2
			},
			{
				["zone"] = "station",
				["count"] = 2
			},
			{
				["zone"] = "stacks",
				["count"] = 2
			},
			{
				["zone"] = "market",
				["count"] = 1
			}
		}
	},
	["hide"] = {
		["draws"] = 20000,
		["topUpStep"] = 4,
		["spacing"] = 40,
		["pathFrom"] = 9,
		["pathTo"] = 60,
		["quota"] = nil,
		["quota"] = {
			{
				["zone"] = "stacks",
				["count"] = 3
			},
			{
				["zone"] = "heights",
				["count"] = 3
			},
			{
				["zone"] = "market",
				["count"] = 3
			},
			{
				["zone"] = "lagoon",
				["count"] = 3
			},
			{
				["zone"] = "temple",
				["count"] = 3
			},
			{
				["zone"] = "rootworks",
				["count"] = 3
			},
			{
				["zone"] = "station",
				["count"] = 3
			},
			{
				["zone"] = "gardens",
				["count"] = 3
			},
			{
				["zone"] = "plaza",
				["count"] = 4
			}
		}
	},
	["scatter"] = {
		["draws"] = 40000
	},
	["clear"] = {
		["edge"] = 483,
		["minR"] = 104,
		["landmark"] = 4,
		["chest"] = 9,
		["maxRise"] = 3,
		["grow"] = 1.5,
		["fromFixed"] = 30,
		["crossRole"] = 12,
		["hideFromBlocker"] = 10,
		["streetLane"] = 6
	},
	["exclude"] = {}
}