local v1 = {}
local v2 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			0,
			44,
			-21,
			0.006
		},
		{
			21,
			44,
			-3,
			-89.994
		},
		{
			-21,
			44,
			-10.48,
			90.005
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Chest1"] = {
			6,
			44,
			6,
			90
		},
		["1:Chest2"] = {
			10,
			20,
			10,
			0
		},
		["1:Switch"] = {
			-17.42,
			45.5,
			5.7,
			-90
		}
	},
	["cables"] = {
		["zip:1"] = { 0, 51.5, -21 },
		["zip:2"] = { 21, 51.5, -3 },
		["zip:3"] = { -21, 51.5, -10.48 }
	},
	["footprint"] = {
		-23,
		23,
		-23,
		18.6
	},
	["fit"] = {
		"deck deckLanding10 -13.71 10 -5.6 0 7.22 7 4",
		"deck deckLanding20 -13.71 20 -5.6 0 7.22 7 4",
		"deck deckLanding30 -13.71 30 -5.6 0 7.22 7 4",
		"deck deckMid15 -14 15 5.335 0 6.64 7 4.13",
		"deck deckMid25 -14 25 5.335 0 6.64 7 4.13",
		"deck deckMid35 -14 35 5.335 0 6.64 7 4.13",
		"deck deckMid40 -14 40 -5.6 0 6.64 7 4",
		"deck deckMid5 -14 5 5.335 0 6.64 7 4.13",
		"deck deckRoofEast 4.06 44 -4.16 0 26.52 7 26.32",
		"deck deckRoofHead -13.71 44 5.625 0 7.22 7 4.71",
		"deck deckRoofSouthWest -13.31 44 -13 0 8.02 7 8.64",
		"door doorBayBack101 -15 9.96 17.71 0 4 7 0.98",
		"door doorBayBack102 -9 9.96 17.71 0 4 7 0.98",
		"door doorBayBack104 3 9.96 17.71 0 4 7 0.98",
		"door doorBayBack201 -15 19.96 17.71 0 4 7 0.98",
		"door doorBayBack202 -9 19.96 17.71 0 4 7 0.98",
		"door doorBayBack203 -3 19.96 17.71 0 4 7 0.98",
		"door doorBayBack205 9 19.96 17.71 0 4 7 0.98",
		"door doorBayBack301 -15 29.96 17.71 0 4 7 0.98",
		"door doorBayBack302 -9 29.96 17.71 0 4 7 0.98",
		"door doorBayBack303 -3 29.96 17.71 0 4 7 0.98",
		"door doorBayBack304 3 29.96 17.71 0 4 7 0.98",
		"door doorBayBack305 9 29.96 17.71 0 4 7 0.98",
		"door doorBayBack306 15 29.96 17.71 0 4 7 0.98",
		"door doorBayEast101 17.71 9.96 -15 90 4 7 0.98",
		"door doorBayEast102 17.71 9.96 -9 90 4 7 0.98",
		"door doorBayEast104 17.71 9.96 3 90 4 7 0.98",
		"door doorBayEast106 17.71 9.96 15 90 4 7 0.98",
		"door doorBayEast201 17.71 19.96 -15 90 4 7 0.98",
		"door doorBayEast202 17.71 19.96 -9 90 4 7 0.98",
		"door doorBayEast204 17.71 19.96 3 90 4 7 0.98",
		"door doorBayEast301 17.71 29.96 -15 90 4 7 0.98",
		"door doorBayEast302 17.71 29.96 -9 90 4 7 0.98",
		"door doorBayEast303 17.71 29.96 -3 90 4 7 0.98",
		"door doorBayEast304 17.71 29.96 3 90 4 7 0.98",
		"door doorBayEast305 17.71 29.96 9 90 4 7 0.98",
		"door doorBayEast306 17.71 29.96 15 90 4 7 0.98",
		"door doorGlass1 -3 9.96 17.71 0 4 7 0.98",
		"door doorGlass10 17.71 19.96 15 90 4 7 0.98",
		"door doorGlass2 9 9.96 17.71 0 4 7 0.98",
		"door doorGlass3 15 9.96 17.71 0 4 7 0.98",
		"door doorGlass4 3 19.96 17.71 0 4 7 0.98",
		"door doorGlass5 15 19.96 17.71 0 4 7 0.98",
		"door doorGlass6 17.71 9.96 -3 90 4 7 0.98",
		"door doorGlass7 17.71 9.96 9 90 4 7 0.98",
		"door doorGlass8 17.71 19.96 -3 90 4 7 0.98",
		"door doorGlass9 17.71 19.96 9 90 4 7 0.98",
		"door doorLobbyBack1 -15 0 17.71 0 4 7 1.2",
		"door doorLobbyBack2 -9 0 17.71 0 4 7 1.2",
		"door doorLobbyBack3 -3 0 17.71 0 4 7 1.2",
		"door doorLobbyBack4 3 0 17.71 0 4 7 1.2",
		"door doorLobbyBack5 9 0 17.71 0 4 7 1.2",
		"door doorLobbyBack6 15 0 17.71 0 4 7 1.2",
		"door doorLobbyEast1 17.71 0 -15 90 4 7 1.2",
		"door doorLobbyEast2 17.71 0 -9 90 4 7 1.2",
		"door doorLobbyEast3 17.71 0 -3 90 4 7 1.2",
		"door doorLobbyEast4 17.71 0 3 90 4 7 1.2",
		"door doorLobbyEast5 17.71 0 9 90 4 7 1.2",
		"door doorLobbyEast6 17.71 0 15 90 4 7 1.2",
		"door doorZipGantry1 0 43.96 -18 0 4 7 1.2",
		"door doorZipGantry2 18 43.96 -3 90 4 7 1.2",
		"door doorZipGantry3 -18 43.96 -10.48 90 4 7 1.2",
		"room roomFloor10 3.71 10 1.46 0 27.02 7 31.52",
		"room roomFloor20 3.71 20 1.46 0 27.02 7 31.52",
		"room roomFloor30 3.86 30 1.46 0 26.72 7 31.52",
		"room roomLobby 3.71 0 2.61 0 27.02 7 29.22",
		"stair stairFlight1 -15.71 0 -3.5 0 2.6 7 0 -15.71 5 3.17",
		"stair stairFlight2 -12.29 5 3.17 0 2.6 7 0 -12.29 10 -3.5",
		"stair stairFlight3 -15.71 10 -3.5 0 2.6 7 0 -15.71 15 3.17",
		"stair stairFlight4 -12.29 15 3.17 0 2.6 7 0 -12.29 20 -3.5",
		"stair stairFlight5 -15.71 20 -3.5 0 2.6 7 0 -15.71 25 3.17",
		"stair stairFlight6 -12.29 25 3.17 0 2.6 7 0 -12.29 30 -3.5",
		"stair stairFlight7 -15.71 30 -3.5 0 2.6 7 0 -15.71 35 3.17",
		"stair stairFlight8 -12.29 35 3.17 0 2.6 7 0 -12.29 40 -3.5",
		"stair stairFlight9 -15.71 40 -3.5 0 2.6 7 0 -15.71 44 3.17",
		"deck ZipGantry1.deckDeck 0 44 -18.95 0.006 3.8 7 1.8",
		"door ZipGantry1.doorGap 0 44 -18.4 0.006 4 7 0.7",
		"deck ZipGantry2.deckDeck 18.95 44 -3 -89.994 3.8 7 1.8",
		"door ZipGantry2.doorGap 18.4 44 -3 -89.994 4 7 0.7",
		"deck ZipGantry3.deckDeck -18.95 44 -10.48 90.005 3.8 7 1.8",
		"door ZipGantry3.doorGap -18.4 44 -10.48 90.005 4 7 0.7"
	}
}
v1.spire = v2
local v3 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			-15,
			30,
			-4,
			90.006
		},
		{
			8.4,
			30,
			20,
			0
		}
	},
	["rails"] = {
		{
			8.4,
			31.75,
			-7.71,
			0,
			6.6
		},
		{
			11.71,
			31.75,
			-4,
			-90,
			4.4
		}
	},
	["sockets"] = {
		["1:Chest"] = {
			-6,
			30,
			-3.41,
			180
		}
	},
	["cables"] = {
		["zip:2"] = { -15, 37.5, -4 }
	},
	["footprint"] = {
		-18.5,
		12.4,
		-8.4,
		32.4
	},
	["fit"] = {
		"deck deckBridge 8.435 30 3.71 0 5.77 7 7.22",
		"deck deckLandingEast 8.26 10 3.71 0 6.12 7 7.22",
		"deck deckLandingWest -9.825 20 3.71 90 7.22 7 2.99",
		"deck deckRoofEast 8.135 30 -3.96 0 6.37 7 6.72",
		"deck deckRoofWest -7.26 30 -4.51 0 8.12 7 5.62",
		"door doorArcade1 -8 0 -7.71 0 4 7 1.2",
		"door doorArcade2 0 0 -7.71 0 4 7 1.2",
		"door doorArcade3 8 0 -7.71 0 4 7 1.2",
		"door doorBack -4 0 7.71 0 4 7 1.2",
		"door doorCatwalkBack 8.4 29.96 7.71 0 4 7 1.2",
		"door doorEast 11.71 0 4 90 4 7 1.2",
		"door doorGlass1 -4 9.96 -7.71 0 4 7 0.98",
		"door doorGlass2 4 9.96 -7.71 0 4 7 0.98",
		"door doorGlass3 -4 19.96 -7.71 0 4 7 0.98",
		"door doorGlass4 4 19.96 -7.71 0 4 7 0.98",
		"door doorZipLanding -12 29.96 -4 90 4 7 1.2",
		"room roomArcade 0 0 -3.71 0 22.64 7 7.22",
		"room roomFloor10 0 10 -3.71 0 22.64 7 7.22",
		"room roomFloor20 0 20 -3.71 0 22.64 7 7.22",
		"stair stairFlight1 -8.23 0 1.9 0 2.6 7 0 5.1 10 1.9",
		"stair stairFlight2 5.1 10 5.5 0 2.6 7 0 -8.23 20 5.5",
		"stair stairFlight3 -8.23 20 1.9 0 2.6 7 0 5.1 30 1.9",
		"deck ZipLanding.deckDeck -14.975 30 -4 90.006 5.4 7 5.85",
		"door ZipLanding.doorGap -12.4 30 -4 90.006 4 7 0.7",
		"deck deckCatwalk 8.4 30 20 0 5.4 7 22"
	}
}
v1.stackA = v3
local v4 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			15,
			30,
			-4,
			-89.992
		}
	},
	["rails"] = {
		{
			8.4,
			31.75,
			7.71,
			180,
			6
		},
		{
			-11.71,
			31.75,
			-4,
			90,
			4.4
		}
	},
	["sockets"] = {
		["1:Chest"] = {
			-6,
			30,
			-3.41,
			180
		}
	},
	["cables"] = {
		["zip:4"] = { 15, 37.5, -4 }
	},
	["footprint"] = {
		-12.4,
		17,
		-8.4,
		8.4
	},
	["fit"] = {
		"deck deckBridge 8.435 30 3.71 0 5.77 7 7.22",
		"deck deckLandingEast 8.26 10 3.71 0 6.12 7 7.22",
		"deck deckLandingWest -9.825 20 3.71 90 7.22 7 2.99",
		"deck deckRoofEast 8.135 30 -3.96 0 6.37 7 6.72",
		"deck deckRoofWest -7.26 30 -4.51 0 8.12 7 5.62",
		"door doorArcade1 -8 0 -7.71 0 4 7 1.2",
		"door doorArcade2 0 0 -7.71 0 4 7 1.2",
		"door doorArcade3 8 0 -7.71 0 4 7 1.2",
		"door doorBack -4 0 7.71 0 4 7 1.2",
		"door doorCatwalkFront 8.4 29.96 -7.71 0 4 7 1.2",
		"door doorEast 11.71 0 4 90 4 7 1.2",
		"door doorGlass1 -4 9.96 -7.71 0 4 7 0.98",
		"door doorGlass2 4 9.96 -7.71 0 4 7 0.98",
		"door doorGlass3 -4 19.96 -7.71 0 4 7 0.98",
		"door doorGlass4 4 19.96 -7.71 0 4 7 0.98",
		"door doorZipGantry 12 29.96 -4 90 4 7 1.2",
		"room roomArcade 0 0 -3.71 0 22.64 7 7.22",
		"room roomFloor10 0 10 -3.71 0 22.64 7 7.22",
		"room roomFloor20 0 20 -3.71 0 22.64 7 7.22",
		"stair stairFlight1 -8.23 0 1.9 0 2.6 7 0 5.1 10 1.9",
		"stair stairFlight2 5.1 10 5.5 0 2.6 7 0 -8.23 20 5.5",
		"stair stairFlight3 -8.23 20 1.9 0 2.6 7 0 5.1 30 1.9",
		"deck ZipGantry.deckDeck 12.95 30 -4 -89.992 3.8 7 1.8",
		"door ZipGantry.doorGap 12.4 30 -4 -89.992 4 7 0.7"
	}
}
v1.stackB = v4
local v5 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			-7.77,
			30,
			-3.75,
			-90
		}
	},
	["rails"] = {
		{
			8.4,
			31.75,
			-7.71,
			0,
			6.6
		},
		{
			8.4,
			31.75,
			7.71,
			180,
			6
		},
		{
			11.71,
			31.75,
			-4,
			-90,
			4.4
		},
		{
			-11.71,
			31.75,
			-4,
			90,
			4.4
		}
	},
	["sockets"] = {
		["1:Hatch"] = {
			-7.77,
			30,
			-3.75,
			-90
		}
	},
	["footprint"] = {
		-12.4,
		12.4,
		-8.6,
		8.4
	},
	["fit"] = {
		"deck deckBridge 8.435 30 3.71 0 5.77 7 7.22",
		"deck deckHatchFront -0.7 30 -3.75 0 6.8 7 8.02",
		"deck deckLandingEast 8.26 10 3.71 0 6.12 7 7.22",
		"deck deckLandingWest -9.825 20 3.71 90 7.22 7 2.99",
		"deck deckRoofEast 8.135 30 -3.96 0 6.37 7 6.72",
		"door doorArcade1 -8 0 -7.71 0 4 7 1.2",
		"door doorArcade2 0 0 -7.71 0 4 7 1.2",
		"door doorArcade3 8 0 -7.71 0 4 7 1.2",
		"door doorBack -4 0 7.71 0 4 7 1.2",
		"door doorEast 11.71 0 4 90 4 7 1.2",
		"door doorGlass1 -4 9.96 -7.71 0 4 7 0.98",
		"door doorGlass2 4 9.96 -7.71 0 4 7 0.98",
		"door doorGlass3 -4 19.96 -7.71 0 4 7 0.98",
		"door doorGlass4 4 19.96 -7.71 0 4 7 0.98",
		"room roomArcade 0 0 -3.71 0 22.64 7 7.22",
		"room roomFloor10 0 10 -3.71 0 22.64 7 7.22",
		"room roomFloor20 0 20 -3.71 0 22.64 7 7.22",
		"stair stairFlight1 -8.23 0 1.9 0 2.6 7 0 5.1 10 1.9",
		"stair stairFlight2 5.1 10 5.5 0 2.6 7 0 -8.23 20 5.5",
		"stair stairFlight3 -8.23 20 1.9 0 2.6 7 0 5.1 30 1.9"
	}
}
v1.tenement1 = v5
local v6 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			0,
			18,
			-1.75,
			-180
		}
	},
	["rails"] = {},
	["sockets"] = {
		["2:Cache"] = {
			0,
			28.7,
			-2.05,
			-180
		}
	},
	["footprint"] = {
		-15.4,
		15.6,
		-6.8,
		6.5
	},
	["fit"] = {
		"deck deckLandingHead 14.25 18 4.1 0 1.1 7 3",
		"deck deckLandingMid -0.4 9 4.1 0 3.84 7 3",
		"deck deckRoofEast 11.41 18 -1.75 0 5.82 7 7.14",
		"deck deckRoofWest -9.185 18 -1.75 0 10.27 7 7.14",
		"door doorBroken -14.71 9 -1.7 90 4 7 1.2",
		"door doorGlass1 -10.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass2 -3.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass3 3.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass4 10.5 8.96 -5.71 0 4 7 0.98",
		"door doorLanding -0.4 8.96 2.21 0 4 7 1.2",
		"door doorShop1 -10 0 -5.71 0 4 7 1.2",
		"door doorShop2 0 0 -5.71 0 4 7 0.58",
		"door doorShop3 10 0 -5.71 0 4 7 1.2",
		"door doorStairHead 12.31 17.96 2.21 0 4 7 1.2",
		"door doorZipLanding 15 17.96 -1.75 90 4 7 1.2",
		"room roomShopsEast 9.295 0 -1.75 0 10.05 7 7.14",
		"room roomShopsWest -9.295 0 -1.75 0 10.05 7 7.14",
		"room roomUpper 0 9 -1.75 0 28.64 7 7.14",
		"stair stairFlight1 -14.4 0 4.25 0 2.6 7 0 -2.42 9 4.25",
		"stair stairFlight2 1.62 9 4.25 0 2.6 7 0 13.6 18 4.25",
		"deck TankDeck.deckPlatform 0 28.7 0.3 -180 2.8 7 1.1"
	}
}
v1.highline = v6
local v7 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Cache"] = {
			6.5,
			-10,
			0,
			90
		}
	},
	["footprint"] = {
		-6.4,
		4.9,
		-20.6,
		20.6
	},
	["fit"] = {
		"door doorHeadN 0 0 19.8 0 4 7 0.6",
		"door doorHeadS 0 0 -19.8 0 4 7 0.6",
		"door doorMouthN 0 -10 6.1 0 4 7 1",
		"door doorMouthS 0 -10 -6.1 0 4 7 1",
		"room roomTunnel 0 -10 0 0 7.6 7 13.2",
		"stair stairStairN 0 -10 6.7 0 6.6 7 0 0 0 19.7",
		"stair stairStairS 0 -10 -6.7 0 6.6 7 0 0 0 -19.7"
	}
}
v1.underpass = v7
local v8 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			18,
			18,
			-1.75,
			-89.995
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Chest"] = {
			-10.6,
			18,
			-1.75,
			-90
		}
	},
	["cables"] = {
		["zip:3"] = { 18, 25.5, -1.75 }
	},
	["footprint"] = {
		-15.4,
		21.5,
		-6.8,
		6.5
	},
	["fit"] = {
		"deck deckLandingHead 14.25 18 4.1 0 1.1 7 3",
		"deck deckLandingMid -0.4 9 4.1 0 3.84 7 3",
		"deck deckRoofEast 11.41 18 -1.75 0 5.82 7 7.14",
		"deck deckRoofWest -9.185 18 -1.75 0 10.27 7 7.14",
		"door doorBroken -14.71 9 -1.7 90 4 7 1.2",
		"door doorGlass1 -10.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass2 -3.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass3 3.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass4 10.5 8.96 -5.71 0 4 7 0.98",
		"door doorLanding -0.4 8.96 2.21 0 4 7 1.2",
		"door doorShop1 -10 0 -5.71 0 4 7 1.2",
		"door doorShop2 0 0 -5.71 0 4 7 0.58",
		"door doorShop3 10 0 -5.71 0 4 7 1.2",
		"door doorStairHead 12.31 17.96 2.21 0 4 7 1.2",
		"door doorZipLanding 15 17.96 -1.75 90 4 7 1.2",
		"room roomShopsEast 9.295 0 -1.75 0 10.05 7 7.14",
		"room roomShopsWest -9.295 0 -1.75 0 10.05 7 7.14",
		"room roomUpper 0 9 -1.75 0 28.64 7 7.14",
		"stair stairFlight1 -14.4 0 4.25 0 2.6 7 0 -2.42 9 4.25",
		"stair stairFlight2 1.62 9 4.25 0 2.6 7 0 13.6 18 4.25",
		"deck ZipLanding.deckDeck 17.975 18 -1.75 -89.995 5.4 7 5.85",
		"door ZipLanding.doorGap 15.4 18 -1.75 -89.995 4 7 0.7"
	}
}
v1.shops1 = v8
v1.array = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			-46,
			0,
			0,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {},
	["footprint"] = {
		-57.7,
		30.4,
		-21.2,
		20.4
	},
	["fit"] = {}
}
local v9 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			0,
			12,
			-7,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {},
	["cables"] = {
		["zip:5"] = { 0, 19.5, -7 }
	},
	["footprint"] = {
		-4.5,
		4.5,
		-9,
		15.9
	},
	["fit"] = {
		"deck deckDeck 0 12 0 0 7.3 7 7.3",
		"deck deckLanding 0 6 13.45 0 7.1 7 3.2",
		"door doorGap 0 12 -3.6 0 4 7 0.8",
		"room roomUnder 0 0 0 0 6.4 7 6.4",
		"stair stairFlightA 2 0 4 0 3.2 7 0 2 6 11.8",
		"stair stairFlightB -2 6 11.8 0 3.2 7 0 -2 12 4",
		"deck ZipGantry.deckDeck 0 12 -4.95 0 3.8 7 1.8",
		"door ZipGantry.doorGap 0 12 -4.4 0 4 7 0.7"
	}
}
v1.ziptower = v9
local v10 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Chest"] = {
			0.5,
			0,
			10.9,
			-90
		}
	},
	["footprint"] = {
		-10,
		10,
		-8.5,
		13.8
	},
	["fit"] = {
		"door doorArchEndN 8.6 0 3.2 90 4.2 7 1.4",
		"door doorArchEndS 8.6 0 -3.2 90 4.2 7 1.4",
		"door doorArchFrontE 4 0 -6.6 0 4.8 7 1.4",
		"door doorArchFrontW -4 0 -6.6 0 4.8 7 1.4",
		"room roomBay 4.35 0 0 0 7.5 7 12.2"
	}
}
v1.pumphouse = v10
local v11 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			-25,
			14.02,
			0,
			90.006
		},
		{
			-17.185,
			0,
			10.77,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Case"] = {
			-17.185,
			0,
			10.77,
			0
		},
		["1:Chest"] = {
			-1,
			0,
			-1.6,
			0
		}
	},
	["cables"] = {
		["zip:9"] = { -25, 21.52, 0 }
	},
	["footprint"] = {
		-28.5,
		22.5,
		-16.1,
		16.1
	},
	["fit"] = {
		"deck deckCatwalk -3.7 14.02 0 0 36.4 7 2.6",
		"deck deckPlatform 18.225 14.02 3.025 0 7.05 7 8.65",
		"door doorArcadeBack2 -7 0 14.65 0 4 7 1.2",
		"door doorArcadeBack3 3 0 14.65 0 4 7 1.2",
		"door doorArcadeBack4 13.31 0 14.65 0 4 7 1.2",
		"door doorArcadeFront1 -17.01 0 -14.65 0 4 7 1.2",
		"door doorArcadeFront2 -7 0 -14.65 0 4 7 1.2",
		"door doorArcadeFront3 3 0 -14.65 0 4 7 1.2",
		"door doorArcadeFront4 13.31 0 -14.65 0 4 7 1.2",
		"door doorGable -21.71 0 0 90 4 7 1.2",
		"door doorOffice -17 0 3.29 0 4 7 1.2",
		"door doorZipLanding -22 13.98 0 90 4 7 1.2",
		"room roomHallEast 14.46 0 2.1 0 6.92 7 24.2",
		"room roomHallMiddle -2 0 -1.95 0 14 7 7.1",
		"room roomHallWest -18.16 0 -5.7 0 6.32 7 17",
		"room roomOffice -17.185 0 5.35 0 8.27 7 3.34",
		"stair stairFlight 20.3 0 -14.6 0 2.6 7 0 20.3 14 4.067",
		"deck ZipLanding.deckDeck -24.975 14.02 0 90.006 5.4 7 5.85",
		"door ZipLanding.doorGap -22.4 14.02 0 90.006 4 7 0.7"
	}
}
v1.market = v11
local v12 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			18,
			18,
			-1.75,
			-90
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Chest"] = {
			-10.6,
			18,
			-1.75,
			-90
		}
	},
	["cables"] = {
		["zip:5"] = { 18, 25.5, -1.75 }
	},
	["footprint"] = {
		-15.4,
		21.5,
		-6.8,
		6.5
	},
	["fit"] = {
		"deck deckLandingHead 14.25 18 4.1 0 1.1 7 3",
		"deck deckLandingMid -0.4 9 4.1 0 3.84 7 3",
		"deck deckRoofEast 11.41 18 -1.75 0 5.82 7 7.14",
		"deck deckRoofWest -9.185 18 -1.75 0 10.27 7 7.14",
		"door doorBroken -14.71 9 -1.7 90 4 7 1.2",
		"door doorGlass1 -10.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass2 -3.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass3 3.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass4 10.5 8.96 -5.71 0 4 7 0.98",
		"door doorLanding -0.4 8.96 2.21 0 4 7 1.2",
		"door doorShop1 -10 0 -5.71 0 4 7 1.2",
		"door doorShop2 0 0 -5.71 0 4 7 0.58",
		"door doorShop3 10 0 -5.71 0 4 7 1.2",
		"door doorStairHead 12.31 17.96 2.21 0 4 7 1.2",
		"door doorZipLanding 15 17.96 -1.75 90 4 7 1.2",
		"room roomShopsEast 9.295 0 -1.75 0 10.05 7 7.14",
		"room roomShopsWest -9.295 0 -1.75 0 10.05 7 7.14",
		"room roomUpper 0 9 -1.75 0 28.64 7 7.14",
		"stair stairFlight1 -14.4 0 4.25 0 2.6 7 0 -2.42 9 4.25",
		"stair stairFlight2 1.62 9 4.25 0 2.6 7 0 13.6 18 4.25",
		"deck ZipLanding.deckDeck 17.975 18 -1.75 -90 5.4 7 5.85",
		"door ZipLanding.doorGap 15.4 18 -1.75 -90 4 7 0.7"
	}
}
v1.shops2 = v12
local v13 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			15,
			30,
			-4,
			-89.994
		}
	},
	["rails"] = {
		{
			8.4,
			31.75,
			-7.71,
			0,
			6.6
		},
		{
			8.4,
			31.75,
			7.71,
			180,
			6
		},
		{
			-11.71,
			31.75,
			-4,
			90,
			4.4
		}
	},
	["sockets"] = {
		["1:Chest"] = {
			-6,
			30,
			-3.41,
			180
		}
	},
	["cables"] = {
		["zip:9"] = { 15, 37.5, -4 }
	},
	["footprint"] = {
		-12.4,
		17,
		-8.4,
		8.4
	},
	["fit"] = {
		"deck deckBridge 8.435 30 3.71 0 5.77 7 7.22",
		"deck deckLandingEast 8.26 10 3.71 0 6.12 7 7.22",
		"deck deckLandingWest -9.825 20 3.71 90 7.22 7 2.99",
		"deck deckRoofEast 8.135 30 -3.96 0 6.37 7 6.72",
		"deck deckRoofWest -7.26 30 -4.51 0 8.12 7 5.62",
		"door doorArcade1 -8 0 -7.71 0 4 7 1.2",
		"door doorArcade2 0 0 -7.71 0 4 7 1.2",
		"door doorArcade3 8 0 -7.71 0 4 7 1.2",
		"door doorBack -4 0 7.71 0 4 7 1.2",
		"door doorEast 11.71 0 4 90 4 7 1.2",
		"door doorGlass1 -4 9.96 -7.71 0 4 7 0.98",
		"door doorGlass2 4 9.96 -7.71 0 4 7 0.98",
		"door doorGlass3 -4 19.96 -7.71 0 4 7 0.98",
		"door doorGlass4 4 19.96 -7.71 0 4 7 0.98",
		"door doorZipGantry 12 29.96 -4 90 4 7 1.2",
		"room roomArcade 0 0 -3.71 0 22.64 7 7.22",
		"room roomFloor10 0 10 -3.71 0 22.64 7 7.22",
		"room roomFloor20 0 20 -3.71 0 22.64 7 7.22",
		"stair stairFlight1 -8.23 0 1.9 0 2.6 7 0 5.1 10 1.9",
		"stair stairFlight2 5.1 10 5.5 0 2.6 7 0 -8.23 20 5.5",
		"stair stairFlight3 -8.23 20 1.9 0 2.6 7 0 5.1 30 1.9",
		"deck ZipGantry.deckDeck 12.95 30 -4 -89.994 3.8 7 1.8",
		"door ZipGantry.doorGap 12.4 30 -4 -89.994 4 7 0.7"
	}
}
v1.tenement4 = v13
local v14 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Cache"] = {
			0,
			0,
			5.95,
			0
		},
		["1:Chest"] = {
			-9.5,
			0,
			5.4,
			0
		}
	},
	["footprint"] = {
		-15.6,
		15.4,
		-10.4,
		10.4
	},
	["fit"] = {
		"door doorDoorEast 14.6 0 0 90 4.4 7 1.4",
		"door doorDoorFront 0 0 -9.6 0 4.4 7 1.4",
		"door doorDoorWest -14.6 0 0 90 4.4 7 1.4",
		"door doorLocker 0 0 2.7 0 4 7 1.2",
		"room roomEast 10.25 0 2.5 0 7.7 7 8.6",
		"room roomFront 0.9 0 -3.65 0 11 7 10.9"
	}
}
v1.warehouse = v14
local v15 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Cache"] = {
			6.77,
			1,
			15.83,
			90
		},
		["1:Chest"] = {
			-7.5,
			1,
			-15,
			-90
		}
	},
	["footprint"] = {
		-12.4,
		12.6,
		-20.1,
		20.7
	},
	["fit"] = { "deck deckWalkway 0 1 0 0 4.3 7 20", "deck deckWest -7.5 1 -12.7 0 8.4 7 2.6", "door doorWinch 3.7 1 15.8 90 4 7 1.2" }
}
v1.lock = v15
v1.ironbridge = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {},
	["footprint"] = {
		-4.8,
		4.8,
		-20.4,
		20.4
	},
	["fit"] = { "deck deckDeck 0 1 0 0 6.9 7 39.6" }
}
local v16 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Cache"] = {
			0,
			-6,
			-4.75,
			0
		}
	},
	["footprint"] = {
		-3.5,
		4.5,
		-9.2,
		9.4
	},
	["fit"] = { "deck deckRoof -1.55 3.6 5.575 0 2.1 7 1.55" }
}
v1.tram = v16
local v17 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Chest"] = {
			0,
			0.4,
			24.4,
			0
		}
	},
	["footprint"] = {
		-6.4,
		10.8,
		-5.4,
		28.4
	},
	["fit"] = {
		"deck deckHead -3.875 0.4 25 0 2.05 7 5.8",
		"deck deckPier 0 0.4 13.3 0 4.1 7 17.2",
		"door doorDoorFront -2 0.4 -3.75 0 4 7 1.2",
		"door doorDoorPier 0 0.4 3.75 0 4 7 1.2",
		"room roomHut -0.475 0.4 0.65 0 7.95 7 5.6"
	}
}
v1.ferry = v17
local v18 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			0,
			0,
			-1.75,
			0
		},
		{
			-10.77,
			18,
			-1.75,
			-90
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Case"] = {
			0,
			0,
			-1.75,
			0
		},
		["1:Hatch"] = {
			-10.77,
			18,
			-1.75,
			-90
		}
	},
	["footprint"] = {
		-15.4,
		15.6,
		-6.8,
		6.5
	},
	["fit"] = {
		"deck deckHatchFront -3.7 18 -1.75 0 6.8 7 8.02",
		"deck deckLandingHead 14.25 18 4.1 0 1.1 7 3",
		"deck deckLandingMid -0.4 9 4.1 0 3.84 7 3",
		"deck deckRoofEast 11.41 18 -1.75 0 5.82 7 7.14",
		"door doorBroken -14.71 9 -1.7 90 4 7 1.2",
		"door doorGlass1 -10.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass2 -3.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass3 3.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass4 10.5 8.96 -5.71 0 4 7 0.98",
		"door doorLanding -0.4 8.96 2.21 0 4 7 1.2",
		"door doorShop1 -10 0 -5.71 0 4 7 1.2",
		"door doorShop2 0 0 -5.71 0 4 7 0.58",
		"door doorShop3 10 0 -5.71 0 4 7 1.2",
		"door doorStairHead 12.31 17.96 2.21 0 4 7 1.2",
		"door doorZipLanding 15 17.96 -1.75 90 4 7 1.2",
		"room roomShopsEast 9.295 0 -1.75 0 10.05 7 7.14",
		"room roomShopsWest -9.295 0 -1.75 0 10.05 7 7.14",
		"room roomUpper 0 9 -1.75 0 28.64 7 7.14",
		"stair stairFlight1 -14.4 0 4.25 0 2.6 7 0 -2.42 9 4.25",
		"stair stairFlight2 1.62 9 4.25 0 2.6 7 0 13.6 18 4.25"
	}
}
v1.shops3 = v18
local v19 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			-12,
			24,
			-6,
			90
		},
		{
			12,
			24,
			-6,
			-90
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Chest"] = {
			0,
			24,
			0.6,
			0
		},
		["1:Vault1"] = {
			-3.4,
			0,
			24.1,
			180
		},
		["1:Vault2"] = {
			3.4,
			0,
			24.1,
			180
		}
	},
	["cables"] = {
		["zip:7"] = { -12, 31.5, -6 },
		["zip:8"] = { 12, 31.5, -6 }
	},
	["footprint"] = {
		-30.4,
		30.4,
		-48,
		31
	},
	["fit"] = {
		"deck deckGantryE 7 24 -6.8 0 2.6 7 3.4",
		"deck deckGantryW -7 24 -6.8 0 2.6 7 3.4",
		"door doorVaultDoor 0 0 29.3 0 5 7 1.6",
		"room roomShrine 0 24 0 0 6.3 7 9.9",
		"room roomVault 0 0 24.55 0 13.6 7.95 7.7",
		"stair stairFlightE1 28 0 -4.2 0 3.4 7 0 28 6 4.2",
		"stair stairFlightE2 21 6 4.2 0 3.4 7 0 21 12 -4.2",
		"stair stairFlightE3 14 12 -4.2 0 3.4 7 0 14 18 4.2",
		"stair stairFlightE4 7 18 4.2 0 3.4 7 0 7 24 -4.2",
		"stair stairFlightW1 -28 0 -4.2 0 3.4 7 0 -28 6 4.2",
		"stair stairFlightW2 -21 6 4.2 0 3.4 7 0 -21 12 -4.2",
		"stair stairFlightW3 -14 12 -4.2 0 3.4 7 0 -14 18 4.2",
		"stair stairFlightW4 -7 18 4.2 0 3.4 7 0 -7 24 -4.2",
		"stair stairGrand 0 0 -45.96 0 7.6 7 0 0 24 -9",
		"deck ZipGantry1.deckDeck -9.95 24 -6 90 3.8 7 1.8",
		"door ZipGantry1.doorGap -9.4 24 -6 90 4 7 0.7",
		"deck ZipGantry2.deckDeck 9.95 24 -6 -90 3.8 7 1.8",
		"door ZipGantry2.doorGap 9.4 24 -6 -90 4 7 0.7"
	}
}
v1.temple = v19
local v20 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			18,
			18,
			-1.75,
			-89.998
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Chest"] = {
			-10.6,
			18,
			-1.75,
			-90
		}
	},
	["cables"] = {
		["zip:7"] = { 18, 25.5, -1.75 }
	},
	["footprint"] = {
		-15.4,
		21.5,
		-6.8,
		6.5
	},
	["fit"] = {
		"deck deckLandingHead 14.25 18 4.1 0 1.1 7 3",
		"deck deckLandingMid -0.4 9 4.1 0 3.84 7 3",
		"deck deckRoofEast 11.41 18 -1.75 0 5.82 7 7.14",
		"deck deckRoofWest -9.185 18 -1.75 0 10.27 7 7.14",
		"door doorBroken -14.71 9 -1.7 90 4 7 1.2",
		"door doorGlass1 -10.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass2 -3.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass3 3.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass4 10.5 8.96 -5.71 0 4 7 0.98",
		"door doorLanding -0.4 8.96 2.21 0 4 7 1.2",
		"door doorShop1 -10 0 -5.71 0 4 7 1.2",
		"door doorShop2 0 0 -5.71 0 4 7 0.58",
		"door doorShop3 10 0 -5.71 0 4 7 1.2",
		"door doorStairHead 12.31 17.96 2.21 0 4 7 1.2",
		"door doorZipLanding 15 17.96 -1.75 90 4 7 1.2",
		"room roomShopsEast 9.295 0 -1.75 0 10.05 7 7.14",
		"room roomShopsWest -9.295 0 -1.75 0 10.05 7 7.14",
		"room roomUpper 0 9 -1.75 0 28.64 7 7.14",
		"stair stairFlight1 -14.4 0 4.25 0 2.6 7 0 -2.42 9 4.25",
		"stair stairFlight2 1.62 9 4.25 0 2.6 7 0 13.6 18 4.25",
		"deck ZipLanding.deckDeck 17.975 18 -1.75 -89.998 5.4 7 5.85",
		"door ZipLanding.doorGap 15.4 18 -1.75 -89.998 4 7 0.7"
	}
}
v1.shops4 = v20
local v21 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Cache"] = {
			5,
			22,
			1,
			0
		},
		["1:Chest"] = {
			-2.6,
			9,
			-1,
			0
		}
	},
	["footprint"] = {
		-13.3,
		20.8,
		-15.4,
		16.9
	},
	["fit"] = {
		"deck deckLanding 4.3 9 7.3 0 4.4 7 3.6",
		"deck deckPerch 5 22 -3 0 8.6 7 1.8",
		"door doorArchFront 0 0 -4.6 0 4.3 7 1.6",
		"door doorArchLeft -6.6 0 0 90 4.3 7 1.6",
		"door doorArchRight 6.6 0 0 90 4.3 7 1.6",
		"door doorBreach 3 9 -4.6 0 4 7 1.2",
		"door doorDoorBack 4 9 4.6 0 4 7 1.2",
		"room roomGround 0 0 0 0 12.2 7 8.2",
		"room roomUpper 0 9 0 0 12.2 7 8.2",
		"stair stairRamp -11.5 0 7.4 0 3.4 7 0 2 9 7.4"
	}
}
v1.fig = v21
local v22 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			-7.77,
			30,
			-3.75,
			-90
		}
	},
	["rails"] = {
		{
			8.4,
			31.75,
			-7.71,
			0,
			6.6
		},
		{
			8.4,
			31.75,
			7.71,
			180,
			6
		},
		{
			11.71,
			31.75,
			-4,
			-90,
			4.4
		},
		{
			-11.71,
			31.75,
			-4,
			90,
			4.4
		}
	},
	["sockets"] = {
		["1:Hatch"] = {
			-7.77,
			30,
			-3.75,
			-90
		}
	},
	["footprint"] = {
		-12.4,
		12.4,
		-8.6,
		8.4
	},
	["fit"] = {
		"deck deckBridge 8.435 30 3.71 0 5.77 7 7.22",
		"deck deckHatchFront -0.7 30 -3.75 0 6.8 7 8.02",
		"deck deckLandingEast 8.26 10 3.71 0 6.12 7 7.22",
		"deck deckLandingWest -9.825 20 3.71 90 7.22 7 2.99",
		"deck deckRoofEast 8.135 30 -3.96 0 6.37 7 6.72",
		"door doorArcade1 -8 0 -7.71 0 4 7 1.2",
		"door doorArcade2 0 0 -7.71 0 4 7 1.2",
		"door doorArcade3 8 0 -7.71 0 4 7 1.2",
		"door doorBack -4 0 7.71 0 4 7 1.2",
		"door doorEast 11.71 0 4 90 4 7 1.2",
		"door doorGlass1 -4 9.96 -7.71 0 4 7 0.98",
		"door doorGlass2 4 9.96 -7.71 0 4 7 0.98",
		"door doorGlass3 -4 19.96 -7.71 0 4 7 0.98",
		"door doorGlass4 4 19.96 -7.71 0 4 7 0.98",
		"room roomArcade 0 0 -3.71 0 22.64 7 7.22",
		"room roomFloor10 0 10 -3.71 0 22.64 7 7.22",
		"room roomFloor20 0 20 -3.71 0 22.64 7 7.22",
		"stair stairFlight1 -8.23 0 1.9 0 2.6 7 0 5.1 10 1.9",
		"stair stairFlight2 5.1 10 5.5 0 2.6 7 0 -8.23 20 5.5",
		"stair stairFlight3 -8.23 20 1.9 0 2.6 7 0 5.1 30 1.9"
	}
}
v1.tenement3 = v22
local v23 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			-19.77,
			0,
			2.6,
			-90
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Case"] = {
			-19.77,
			0,
			2.6,
			-90
		}
	},
	["footprint"] = {
		-24.7,
		24.7,
		-14.9,
		14.4
	},
	["fit"] = {
		"door doorArch1 -12 0 -13.71 0 4 7 1.2",
		"door doorArch2 0 0 -13.71 0 4 7 1.2",
		"door doorArch3 12 0 -13.71 0 4 7 1.2",
		"door doorEast 23.71 0 0 90 4 7 1.2",
		"door doorOffice -12.29 0 0 90 4 7 1.2",
		"door doorPlatform1 -19.96 0 13.6 0 4 7 1.2",
		"door doorPlatform2 -12 0 13.6 0 4 7 1.2",
		"door doorPlatform3 -4 0 13.6 0 4 7 1.2",
		"door doorPlatform4 4 0 13.6 0 4 7 1.2",
		"door doorPlatform5 12 0 13.6 0 4 7 1.2",
		"door doorPlatform6 19.96 0 13.6 0 4 7 1.2",
		"room roomConcourse -0.4 0 -9.95 0 22.8 7 5.9",
		"room roomEast 19.16 0 0 0 8.32 7 25.8",
		"room roomMiddle 0 0 0 0 5.2 7 25.8",
		"room roomOffice -14.34 0 -0.5 90 14.64 7 3.32"
	}
}
v1.station = v23
v1.carriage1 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {},
	["footprint"] = {
		-4,
		4,
		-15.6,
		15.7
	},
	["fit"] = {
		"door doorDoorEnd 0 0.8 -14.85 0 4 7 1.2",
		"door doorDoorL -3.35 0.8 -3 90 4 7 1.2",
		"door doorDoorR 3.35 0.8 -3 90 4 7 1.2",
		"room roomAisle 0 0.8 -6.85 0 4.1 7 15.6"
	}
}
local v24 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Chest"] = {
			0,
			0.8,
			2.8,
			0
		}
	},
	["footprint"] = {
		-4,
		4,
		-15.6,
		15.7
	},
	["fit"] = {
		"door doorDoorEnd 0 0.8 -14.85 0 4 7 1.2",
		"door doorDoorL -3.35 0.8 -3 90 4 7 1.2",
		"door doorDoorR 3.35 0.8 -3 90 4 7 1.2",
		"room roomAisle 0 0.8 -6.85 0 4.1 7 15.6"
	}
}
v1.carriage2 = v24
local v25 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Cache"] = {
			0.05,
			0.8,
			10.75,
			-90
		}
	},
	["footprint"] = {
		-4,
		4,
		-15.6,
		15.7
	},
	["fit"] = {
		"door doorDoorEnd 0 0.8 -14.85 0 4 7 1.2",
		"door doorDoorL -3.35 0.8 -3 90 4 7 1.2",
		"door doorDoorR 3.35 0.8 -3 90 4 7 1.2",
		"door doorGuardDoor 3.35 0.8 10.75 90 4 7 1.2",
		"room roomAisle 0 0.8 -6.85 0 4.1 7 15.6"
	}
}
v1.carriage3 = v25
local v26 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Switch"] = {
			-2.95,
			8.5,
			2.6,
			0
		}
	},
	["footprint"] = {
		-5.4,
		9.7,
		-4.3,
		12.8
	},
	["fit"] = {
		"deck deckLanding 6.75 7 0.2 0 4.3 7 4.6",
		"door doorDoor 4.3 7 0 90 4 7 1.2",
		"door doorGlass1 0 7 -2.8 0 4 7 1.2",
		"door doorGlass2 -4.3 7 0 90 4 7 1.2",
		"door doorGlass3 0 7 2.8 0 4 7 1.2",
		"room roomCabin 1 7 0 0 6.1 7 5.1",
		"stair stairStair 6.95 0 12.4 0 3.9 7 0 6.95 7 2.6"
	}
}
v1.signalbox = v26
local v27 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			-9,
			28,
			0,
			90.002
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Cache"] = {
			0,
			28,
			-0.8,
			0
		}
	},
	["cables"] = {
		["zip:6"] = { -9, 35.5, 0 }
	},
	["footprint"] = {
		-11,
		6.8,
		-6.8,
		6.4
	},
	["fit"] = {
		"deck deckShaft -3.96 28 3.21 -90 4.22 7 2.72",
		"door doorDoor 0 0 -5.71 0 4 7 1.2",
		"door doorGlass1 0 27.96 -5.71 0 4 7 0.98",
		"door doorGlass2 -5.71 27.96 0 90 4 7 0.98",
		"door doorGlass3 5.71 27.96 0 90 4 7 0.98",
		"door doorGlass4 0 27.96 5.71 0 4 7 0.98",
		"door doorZipGantry -6 27.96 0 90 4 7 1.2",
		"ladder ladderLadder 4.02 0 4.02 0 2 28 2 -90",
		"room roomBase 0 0 -1.475 0 10.64 7 7.69",
		"room roomClock 0 28 -1.3 0 10.64 7 8.04",
		"deck ZipGantry.deckDeck -6.95 28 0 90.002 3.8 7 1.8",
		"door ZipGantry.doorGap -6.4 28 0 90.002 4 7 0.7"
	}
}
v1.clocktower = v27
local v28 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			18,
			18,
			-1.75,
			-89.998
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Chest"] = {
			-10.6,
			18,
			-1.75,
			-90
		}
	},
	["cables"] = {
		["zip:6"] = { 18, 25.5, -1.75 }
	},
	["footprint"] = {
		-15.4,
		21.5,
		-6.8,
		6.5
	},
	["fit"] = {
		"deck deckLandingHead 14.25 18 4.1 0 1.1 7 3",
		"deck deckLandingMid -0.4 9 4.1 0 3.84 7 3",
		"deck deckRoofEast 11.41 18 -1.75 0 5.82 7 7.14",
		"deck deckRoofWest -9.185 18 -1.75 0 10.27 7 7.14",
		"door doorBroken -14.71 9 -1.7 90 4 7 1.2",
		"door doorGlass1 -10.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass2 -3.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass3 3.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass4 10.5 8.96 -5.71 0 4 7 0.98",
		"door doorLanding -0.4 8.96 2.21 0 4 7 1.2",
		"door doorShop1 -10 0 -5.71 0 4 7 1.2",
		"door doorShop2 0 0 -5.71 0 4 7 0.58",
		"door doorShop3 10 0 -5.71 0 4 7 1.2",
		"door doorStairHead 12.31 17.96 2.21 0 4 7 1.2",
		"door doorZipLanding 15 17.96 -1.75 90 4 7 1.2",
		"room roomShopsEast 9.295 0 -1.75 0 10.05 7 7.14",
		"room roomShopsWest -9.295 0 -1.75 0 10.05 7 7.14",
		"room roomUpper 0 9 -1.75 0 28.64 7 7.14",
		"stair stairFlight1 -14.4 0 4.25 0 2.6 7 0 -2.42 9 4.25",
		"stair stairFlight2 1.62 9 4.25 0 2.6 7 0 13.6 18 4.25",
		"deck ZipLanding.deckDeck 17.975 18 -1.75 -89.998 5.4 7 5.85",
		"door ZipLanding.doorGap 15.4 18 -1.75 -89.998 4 7 0.7"
	}
}
v1.shops5 = v28
local v29 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Chest"] = {
			5,
			0,
			-4.4,
			0
		},
		["1:Switch"] = {
			0,
			1.5,
			11.6,
			0
		}
	},
	["footprint"] = {
		-20.4,
		20.4,
		-12.4,
		12.6
	},
	["fit"] = {
		"door doorEast 19.8 0 0 90 4 7 1",
		"door doorGlass1 -17.5 -0.04 -11.8 0 4 7 0.8",
		"door doorGlass10 -12.5 -0.04 11.8 0 4 7 0.8",
		"door doorGlass11 -7.5 -0.04 11.8 0 4 7 0.8",
		"door doorGlass12 7.5 -0.04 11.8 0 4 7 0.8",
		"door doorGlass13 12.5 -0.04 11.8 0 4 7 0.8",
		"door doorGlass14 17.5 -0.04 11.8 0 4 7 0.8",
		"door doorGlass15 -19.8 -0.04 -7 90 4 7 0.8",
		"door doorGlass16 -19.8 -0.04 7 90 4 7 0.8",
		"door doorGlass17 19.8 -0.04 -7 90 4 7 0.8",
		"door doorGlass18 19.8 -0.04 7 90 4 7 0.8",
		"door doorGlass2 -12.5 -0.04 -11.8 0 4 7 0.8",
		"door doorGlass27 -2.4 -0.04 4.2 0 4 7 0.8",
		"door doorGlass28 2.4 -0.04 4.2 0 4 7 0.8",
		"door doorGlass29 -4.6 -0.04 8 90 4 7 0.8",
		"door doorGlass3 -7.5 -0.04 -11.8 0 4 7 0.8",
		"door doorGlass30 4.6 -0.04 8 90 4 7 0.8",
		"door doorGlass4 -2.5 -0.04 -11.8 0 4 7 0.8",
		"door doorGlass5 2.5 -0.04 -11.8 0 4 7 0.8",
		"door doorGlass6 7.5 -0.04 -11.8 0 4 7 0.8",
		"door doorGlass7 12.5 -0.04 -11.8 0 4 7 0.8",
		"door doorGlass8 17.5 -0.04 -11.8 0 4 7 0.8",
		"door doorGlass9 -17.5 -0.04 11.8 0 4 7 0.8",
		"door doorWest -19.8 0 0 90 4 7 1",
		"room roomAisle 0 0 -3.3 0 21.6 7 4.2",
		"room roomNaveBack -7.9 0 6.55 0 5.8 7 9.9",
		"room roomNaveFront 0 0 -10.65 0 39 7 1.7",
		"room roomNaveMiddle -13.85 0 -2.1 0 11.3 7 6.6",
		"room roomPotting 0 0 7.25 0 8.6 7 5.5"
	}
}
v1.glasshouse = v29
local v30 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		},
		{
			18,
			18,
			-1.75,
			-89.992
		},
		{
			-10.77,
			18,
			-1.75,
			-90
		}
	},
	["rails"] = {},
	["sockets"] = {
		["1:Hatch"] = {
			-10.77,
			18,
			-1.75,
			-90
		}
	},
	["cables"] = {
		["zip:4"] = { 18, 25.5, -1.75 }
	},
	["footprint"] = {
		-15.4,
		21.5,
		-6.8,
		6.5
	},
	["fit"] = {
		"deck deckHatchFront -3.7 18 -1.75 0 6.8 7 8.02",
		"deck deckLandingHead 14.25 18 4.1 0 1.1 7 3",
		"deck deckLandingMid -0.4 9 4.1 0 3.84 7 3",
		"deck deckRoofEast 11.41 18 -1.75 0 5.82 7 7.14",
		"door doorBroken -14.71 9 -1.7 90 4 7 1.2",
		"door doorGlass1 -10.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass2 -3.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass3 3.5 8.96 -5.71 0 4 7 0.98",
		"door doorGlass4 10.5 8.96 -5.71 0 4 7 0.98",
		"door doorLanding -0.4 8.96 2.21 0 4 7 1.2",
		"door doorShop1 -10 0 -5.71 0 4 7 1.2",
		"door doorShop2 0 0 -5.71 0 4 7 0.58",
		"door doorShop3 10 0 -5.71 0 4 7 1.2",
		"door doorStairHead 12.31 17.96 2.21 0 4 7 1.2",
		"door doorZipLanding 15 17.96 -1.75 90 4 7 1.2",
		"room roomShopsEast 9.295 0 -1.75 0 10.05 7 7.14",
		"room roomShopsWest -9.295 0 -1.75 0 10.05 7 7.14",
		"room roomUpper 0 9 -1.75 0 28.64 7 7.14",
		"stair stairFlight1 -14.4 0 4.25 0 2.6 7 0 -2.42 9 4.25",
		"stair stairFlight2 1.62 9 4.25 0 2.6 7 0 13.6 18 4.25",
		"deck ZipLanding.deckDeck 17.975 18 -1.75 -89.992 5.4 7 5.85",
		"door ZipLanding.doorGap 15.4 18 -1.75 -89.992 4 7 0.7"
	}
}
v1.shops6 = v30
v1.plaza = {
	["pieces"] = {
		{
			0,
			0,
			0,
			0
		}
	},
	["rails"] = {},
	["sockets"] = {},
	["footprint"] = {
		-16.3,
		16.3,
		-20.1,
		16.3
	},
	["fit"] = { "room roomBasin 0 0.3 0 0 11.314 7 11.314" }
}
local v31 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			2.456
		}
	},
	["rails"] = {},
	["sockets"] = {},
	["cables"] = {
		["zip:1"] = { 0, 9, 0 }
	},
	["footprint"] = {
		-4.3,
		4.4,
		-4.6,
		8.5
	},
	["fit"] = { "deck deckDeck 0.002 1.5 0.05 2.456 5.6 7 7.7", "stair stairRamp 0.343 0 7.993 0 3.6 7 0 0.171 1.5 3.996" }
}
v1.pylon1 = v31
local v32 = {
	["pieces"] = {
		{
			0,
			0,
			0,
			116.565
		}
	},
	["rails"] = {},
	["sockets"] = {},
	["cables"] = {
		["zip:8"] = { 0, 9, 0 }
	},
	["footprint"] = {
		-5.4,
		8.5,
		-5.8,
		4.9
	},
	["fit"] = { "deck deckDeck 0.045 1.5 -0.022 116.565 5.6 7 7.7", "stair stairRamp 7.155 0 -3.578 0 3.6 7 0 3.578 1.5 -1.789" }
}
v1.pylon8 = v32
return v1