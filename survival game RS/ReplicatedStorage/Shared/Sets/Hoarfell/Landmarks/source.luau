local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Common)
require(v1.Shared.Sets.Dressed)
local v_u_3 = require(v1.Shared.Logic.MapGen.Height)
local v_u_4 = require(v1.Shared.Sets.Construct.Kit)
local v_u_5 = require(v1.Shared.Config.Map.Looks)
require(v1.Shared.Logic.MapGen.Plan)
require(v1.Shared.Logic.MapGen.Types)
local v_u_6 = require(v1.Shared.Config.Map.HoarfellSets)
local v_u_7 = require(v1.Shared.Logic.Sled)
local v_u_8 = require(v1.Shared.Config.Map.HoarfellTerrain)
local v9 = require(script.Parent.ColdStore)
local v10 = require(script.Parent.Rink)
local v11 = require(script.Parent.Bunker)
local v12 = {}
local v_u_13 = Vector3.new
local _ = math.rad
local v_u_14 = {
	["decor"] = true
}
local v_u_15 = {
	["decor"] = true,
	["shadow"] = false
}
local function v_u_26(p16, p17, p18, p19, p20) -- name: hazard
	-- upvalues: (copy) v_u_4, (copy) v_u_13, (copy) v_u_15
	local v21 = p18 / 2.4
	local v22 = math.ceil(v21)
	local v23 = math.max(p19, v22)
	local v24 = p18 / v23
	for v25 = 1, v23 do
		v_u_4.part(p16, "Hazard", p17 * CFrame.new(-p18 / 2 + v24 * (v25 - 0.5), 0, 0), v_u_13(v24, p20 or 0.3, 0.08), v25 % 2 == 0 and "ink" or "hazardAmber", v_u_15)
	end
end
local function v_u_35(p27, p28, p29, p30, p31, p32, p33) -- name: housing
	-- upvalues: (copy) v_u_4, (copy) v_u_13, (copy) v_u_15
	if p33 then
		v_u_4.part(p27, "CabinetFloor", p28 * CFrame.new(0, -0.5, 0), v_u_13(p29 * 2 + 1.2, 1, p30 * 2 + 0.6), "steelDeck")
	end
	v_u_4.part(p27, "CabinetBack", p28 * CFrame.new(0, p32 / 2, p30 - p31 / 2), v_u_13(p29 * 2, p32, p31), "polymer")
	for _, v34 in { -1, 1 } do
		v_u_4.part(p27, "CabinetSide", p28 * CFrame.new(v34 * (p29 - p31 / 2), p32 / 2, -p31 / 2), v_u_13(p31, p32, p30 * 2 - p31), "polymer")
		v_u_4.part(p27, "ShutterRail", p28 * CFrame.new(v34 * (p29 + 0.25), p32 - 0.1, -p30 + 0.2), v_u_13(0.5, p32 * 2 - 0.2, 0.4), "steel")
	end
	v_u_4.part(p27, "CabinetRoof", p28 * CFrame.new(0, p32 - p31 / 2, 0), v_u_13(p29 * 2 - 0.02, p31, p30 * 2 - 0.02), "polymer")
	v_u_4.part(p27, "Stripe", p28 * CFrame.new(0, p32 - 0.6, p30 + 0.04), v_u_13(p29 * 2 - 1, 0.3, 0.08), "ink", v_u_15)
	v_u_4.part(p27, "Lamp", p28 * CFrame.new(p29 - 0.8, p32 + 0.12, -p30 + 0.5), Vector3.new(0.4, 0.24, 0.4), "clearGreen", v_u_15).CanCollide = false
end
local function v_u_58(p36, p37, p38, p39, p40, p41, p42, p43) -- name: cabinet
	-- upvalues: (copy) v_u_6, (copy) v_u_2, (copy) v_u_35, (copy) v_u_4, (copy) v_u_13, (copy) v_u_26, (copy) v_u_14
	local v44 = v_u_6.cabinet
	local v45 = v_u_2.at(p38, p39.lx, p39.ly, p39.lz, p39.yaw)
	local v46 = v44.box[1] / 2 + v44.clear
	local v47 = v44.box[3] / 2 + v44.clear
	local v48 = v44.wall
	local v49 = v44.box[2] + v44.clear
	local v50 = v44.height
	local v51 = math.max(v49, v50, p42 or 0)
	if not p43 then
		v_u_35(p37, v45, v46, v47, v48, v51, p41)
	end
	local v52 = v_u_4.model(p40, p37)
	local v53 = v_u_13((v46 - v48) * 2, v51 - v48, v48)
	local v54 = v_u_4.part(v52, "Shutter", v45 * CFrame.new(0, (v51 - v48) / 2, -v47 + v48 / 2), v53, "steel")
	v_u_26(v52, v45 * CFrame.new(0, v51 - v48 - 0.45, -v47 - 0.04) * CFrame.Angles(0, 3.141592653589793, 0), v53.X - 0.4, 8, 0.4)
	v_u_4.part(v52, "Grip", v45 * CFrame.new(0, 1.3, -v47 - 0.15), Vector3.new(1.6, 0.3, 0.3), "ink", v_u_14)
	local v55 = v_u_4.prompt(v_u_4.attach(v54, "Prompt", v45 * CFrame.new(0, 2.4, -v47 - 0.2)), v44.verb, v44.object, v44.hold, v44.reach)
	local v56 = p36.movers
	local v57 = {
		["id"] = nil,
		["kind"] = "shutter",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = nil,
		["sound"] = nil,
		["id"] = p40,
		["model"] = v52,
		["prompt"] = v55,
		["pivot"] = v45,
		["to"] = CFrame.new(0, v51 - v48 + 0.1, 0),
		["seconds"] = v44.seconds,
		["sound"] = v44.sound
	}
	table.insert(v56, v57)
end
local function v_u_63(p59, p60) -- name: chestsOf
	local v61 = {}
	for _, v62 in p59.chests or {} do
		if v62.kind ~= p60 then
			continue
		end
		table.insert(v61, v62)
	end
	return v61
end
local function v_u_66(p64) -- name: dressing
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_6
	local v65 = {
		["tints"] = {
			["Light"] = v_u_4.color(v_u_5.looks.scanCyan.color)
		},
		["materials"] = {
			["Floor"] = "Concrete",
			["Apron"] = "Concrete",
			["Deck"] = "DiamondPlate",
			["Light"] = "Neon",
			["Mast"] = "Metal",
			["Steel"] = "Metal",
			["Drift"] = nil,
			["Ice"] = nil,
			["Drift"] = v_u_6.drift.material,
			["Ice"] = v_u_6.ice.material
		},
		["decor"] = {
			["Trim"] = true,
			["Light"] = true,
			["Mast"] = nil,
			["Mast"] = not p64
		}
	}
	return v65
end
local v_u_67 = {
	["hx"] = 7.6,
	["z0"] = 21,
	["h"] = 10.5,
	["t"] = 1,
	["doorW"] = 7,
	["doorH"] = 8,
	["slide"] = 7.4
}
local function v_u_78(p68, p69, p70) -- name: strongroom
	-- upvalues: (copy) v_u_67, (copy) v_u_4, (copy) v_u_13, (copy) v_u_15, (copy) v_u_14, (copy) v_u_5
	local v71 = v_u_67
	local v72 = v_u_4.model("VaultDoor", p69)
	local v73 = p70 * CFrame.new(0, 1 + v71.doorH / 2, v71.z0 - 0.45)
	v_u_4.part(v72, "Leaf", v73, v_u_13(v71.doorW + 0.6, v71.doorH, 0.7), "steel")
	for _, v74 in { v71.doorH / 2 - 0.6, -v71.doorH / 2 + 0.6 } do
		v_u_4.part(v72, "LeafBand", v73 * CFrame.new(0, v74, -0.37), v_u_13(v71.doorW + 0.6, 0.5, 0.06), "hazardAmber", v_u_15)
	end
	v_u_4.cylinder(v72, "Wheel", v73 * CFrame.new(0, 0, -0.45) * CFrame.Angles(1.5707963267948966, 0, 0), 0.25, 2.2, "ink", v_u_14)
	v72:SetAttribute("Open", false)
	v72:AddTag("VaultDoor")
	local v75 = {}
	for v76 = 1, 3 do
		local v77 = v_u_4.part(p69, "Lamp", p70 * CFrame.new((v76 - 2) * 1.4, 1 + v71.doorH + 1.1, v71.z0 - 0.2), Vector3.new(0.6, 0.6, 0.35), "lampOff", v_u_15)
		v77:SetAttribute("Index", v76)
		v_u_4.pointLight(v77, v_u_5.lights.vaultLamp).Enabled = false
		v75[v76] = v77
	end
	p68.vault = {
		["door"] = v72,
		["lamps"] = v75,
		["slide"] = p70:VectorToWorldSpace((v_u_13(v71.slide, 0, 0)))
	}
end
local v_u_79 = {
	{
		["Floor"] = true,
		["Shell"] = true,
		["Roof"] = true,
		["Strong"] = true,
		["Mast"] = true,
		["Drift"] = true,
		["Light"] = true
	},
	{
		["Fittings"] = true,
		["Stores"] = true,
		["Trim"] = true,
		["Frame"] = true
	}
}
local v_u_80 = {
	{
		["Shell"] = true,
		["Fittings"] = true,
		["Floor"] = true,
		["Mast"] = true,
		["Trim"] = true
	},
	{
		["Roof"] = true,
		["Porch"] = true,
		["Light"] = true
	}
}
local v_u_81 = {
	{
		["model"] = "TrenchBunkerN",
		["chest"] = "lm:trench:n",
		["lx"] = 154,
		["lz"] = 10.65
	},
	{
		["model"] = "TrenchBunkerS",
		["chest"] = "lm:trench:s",
		["lx"] = -150,
		["lz"] = 10.65
	}
}
local v_u_230 = {
	["Hangar"] = function(p82, p83, _) -- name: hangar
		-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_79, (copy) v_u_66, (copy) v_u_78, (copy) v_u_15, (copy) v_u_5
		local v84 = v_u_4.model("Hangar", nil, "Atomic")
		local v85 = v_u_2.origin(p83)
		for _, v86 in v_u_79 do
			local v87 = v_u_66(true)
			v87.only = v86
			v_u_2.dress(v84, "Hangar", v85, 0, 0, 0, 0, v87)
		end
		v_u_78(p82, v84, v85)
		for _, v88 in { "Flood1", "Flood2" } do
			local v89 = v_u_2.socket("Hangar", v88)
			if not v89 then
				continue
			end
			local v90 = v_u_4.part(v84, "Floodlight", v85 * v89, Vector3.new(2, 0.4, 2), "lens", v_u_15)
			v_u_4.spotLight(v90, v_u_5.lights.floodlight, Enum.NormalId.Bottom)
		end
		local v91 = v_u_2.socket("Hangar", "Lamp")
		if v91 == nil then
			return v84
		end
		local v92 = v_u_4.ball(v84, "Lamp", v85 * v91, 0.6, "signalRed", v_u_15)
		v_u_4.pointLight(v92, v_u_5.lights.beaconRed)
		return v84
	end,
	["Dome"] = function(_, p93, _) -- name: dome
		-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_80, (copy) v_u_66, (copy) v_u_15, (copy) v_u_5
		local v94 = v_u_4.model("Dome", nil, "Atomic")
		local v95 = v_u_2.origin(p93)
		for _, v96 in v_u_80 do
			local v97 = v_u_66()
			v97.only = v96
			v_u_2.dress(v94, "HabitatDome", v95, 0, 0, 0, 0, v97)
		end
		local v98 = v_u_2.socket("HabitatDome", "Lamp")
		if v98 == nil then
			return v94
		end
		local v99 = v_u_4.ball(v94, "Lamp", v95 * v98, 0.6, "signalRed", v_u_15)
		v_u_4.pointLight(v99, v_u_5.lights.beaconRed)
		return v94
	end,
	["ShieldPylon"] = function(_, p100, _) -- name: pylon
		-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_66, (copy) v_u_15, (copy) v_u_5
		local v101 = v_u_4.model("ShieldPylon", nil, "Atomic")
		local v102 = v_u_2.origin(p100)
		v_u_2.dress(v101, "ShieldPylon", v102, 0, 0, 0, 0, (v_u_66(true)))
		local v103 = v_u_2.socket("ShieldPylon", "Lamp")
		if v103 == nil then
			return v101
		end
		local v104 = v_u_4.ball(v101, "Lamp", v102 * v103, 1.2, "signalRed", v_u_15)
		v_u_4.pointLight(v104, v_u_5.lights.beaconRed)
		return v101
	end,
	["RadarArray"] = function(p105, p106, p107) -- name: radar
		-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_66, (copy) v_u_63, (copy) v_u_58, (copy) v_u_15, (copy) v_u_5
		local v108 = v_u_4.model("RadarArray", nil, "Atomic")
		local v109 = v_u_2.origin(p106)
		v_u_2.dress(v108, "RadarArray", v109, 0, 0, 0, 0, (v_u_66(true)))
		local v110 = p107.switch
		if v110 then
			v_u_2.switch(p105, v108, v_u_2.at(v109, v110.lx, v110.ly, v110.lz, v110.yaw), v110.index)
		end
		local v111 = v_u_2.props(v108)
		for _, v112 in v_u_63(p107, "cache") do
			v_u_58(p105, v111, v109, v112, ("locker:%*"):format(p107.id), false, 6.4)
		end
		local v113 = v_u_2.socket("RadarArray", "Lamp")
		if v113 == nil then
			return v108
		end
		local v114 = v_u_4.ball(v108, "Lamp", v109 * v113, 0.6, "signalRed", v_u_15)
		v_u_4.pointLight(v114, v_u_5.lights.beaconRed)
		return v108
	end,
	["TrenchLine"] = function(p115, p116, p117) -- name: trench
		-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_66, (copy) v_u_3, (copy) v_u_13, (copy) v_u_8, (copy) v_u_81, (copy) v_u_15, (copy) v_u_5
		local v118 = v_u_4.model("TrenchLine", nil, "Atomic")
		local v_u_119 = v_u_2.origin(p116)
		local v120 = p115.plan.field
		local v_u_121 = p117.footprint
		local v122 = v_u_66()
		local function v128(p123, p124) -- name: inside
			-- upvalues: (copy) v_u_119, (ref) v_u_13, (copy) v_u_121
			for _, v125 in { -1, 1 } do
				for _, v126 in { -1, 1 } do
					local v127 = v_u_119:PointToObjectSpace(p123 * v_u_13(v125 * p124.X / 2, 0, v126 * p124.Z / 2))
					if v127.X >= v_u_121.x0 + 0.05 and (v127.X <= v_u_121.x1 - 0.05 and (v127.Z >= v_u_121.z0 + 0.05 and v127.Z <= v_u_121.z1 - 0.05)) then
						continue
					end
					return false
				end
			end
			return true
		end
		for _, v129 in v_u_8.canyons do
			local v130 = v129.xs
			local v131 = v129.zs
			local v132 = 0
			for v133 = 1, #v130 - 1 do
				local v134 = v_u_13(v130[v133], 0, v131[v133])
				local v135 = v_u_13(v130[v133 + 1], 0, v131[v133 + 1])
				local v136 = (v135 - v134).Magnitude
				local v137 = (v135 - v134) / v136
				local v138 = v_u_13(-v137.Z, 0, v137.X)
				if v138.X > 0 then
					v138 = -v138
				end
				local v139 = 5
				while v139 < v136 - 2 do
					local v140 = v134 + v137 * v139
					local v141 = v140 + v138 * (v129.half + v129.wall + 1.4)
					local v142 = v141.X
					local v143 = v141.X
					local v144 = v141.Z
					local v145 = v_u_13(v142, v_u_3.at(v120, v143, v144) + 0.4, v141.Z)
					local v146 = CFrame.lookAt(v145, v145 + v137)
					if v128(v146, Vector3.new(1.72, 1.6, 6.12)) then
						v_u_2.dress(v118, "TrenchParapet", v146, 0, 0, 0, 0, v122)
					end
					local v147 = (v132 + v139) / 20
					if math.floor(v147) % 2 == 0 then
						local v148 = v140 + v138 * (v129.half - 0.9)
						local v149 = v148.X
						local v150 = v148.X
						local v151 = v148.Z
						local v152 = v_u_13(v149, v_u_3.at(v120, v150, v151) + 0.55, v148.Z)
						local v153 = CFrame.lookAt(v152, v152 + v137)
						if v128(v153, Vector3.new(1.6, 1.5, 4)) then
							v_u_2.dress(v118, "FiringStep", v153, 0, 0, 0, 0, v122)
						end
					end
					v139 = v139 + 10
				end
				v132 = v132 + v136
			end
		end
		for _, v154 in v_u_81 do
			local v155 = v154.chest
			for _, v157 in p117.chests or {} do
				if v157.id ~= v155 then
					continue
				end
			end
			local v157 = nil
			local v158
			if v157 then
				if v157.ground then
					local v159 = v_u_119 * v_u_13(v157.lx, 0, v157.lz)
					local v160 = v159.X
					local v161 = v159.Z
					v158 = v_u_3.at(v120, v160, v161) - p116.y + v157.ly
				else
					v158 = v157.ly
				end
			else
				v158 = 1
			end
			v_u_2.dress(v118, v154.model, v_u_119, v154.lx, v158 - 1, v154.lz, 0, v122)
		end
		for v162 = -120, 120, 40 do
			local v163 = v_u_119 * v_u_13(v162, 0, 12.5)
			local v164 = v_u_2.dress
			local v165 = v163.X
			local v166 = v163.Z
			v164(v118, "TrenchPost", v_u_119, v162, v_u_3.at(v120, v165, v166) - p116.y, 12.5, 0, v122)
		end
		for _, v167 in { v_u_121.x1 - 1, v_u_121.x0 + 1 } do
			local v168 = v_u_119 * v_u_13(v167, 0, -9)
			local v169 = v_u_2.at
			local v170 = v168.X
			local v171 = v168.Z
			local v172 = v169(v_u_119, v167, v_u_3.at(v120, v170, v171) - p116.y, -9)
			v_u_2.dress(v118, "TrenchBeacon", v172, 0, 0, 0, 0, (v_u_66(true)))
			local v173 = v_u_2.socket("TrenchBeacon", "Lamp")
			if v173 == nil then
				continue
			end
			local v174 = v_u_4.ball(v118, "Lamp", v172 * v173, 0.6, "signalRed", v_u_15)
			v_u_4.pointLight(v174, v_u_5.lights.beaconRed)
		end
		return v118
	end,
	["SledStation"] = function(_, p175, p176) -- name: station
		-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_66, (copy) v_u_63, (copy) v_u_15, (copy) v_u_5
		local v177 = v_u_4.model("SledStation", nil, "Atomic")
		local v178 = v_u_2.origin(p175)
		local v179 = v_u_66()
		if #v_u_63(p176, "cache") == 0 then
			v179.except = {
				["Locker"] = true
			}
		end
		v_u_2.dress(v177, "SledStation", v178, 0, 0, 0, 0, v179)
		local v180 = v_u_2.socket("SledStation", "Number")
		if v180 then
			local v181 = v_u_2.props(v177)
			local v182 = string.match
			local v183 = p176.id or p175.id
			local v184 = tonumber(v182(v183, "(%d+)$")) or 1
			for v185 = 1, v184 do
				local v186 = v180.Position
				local v187 = v186.X + (v185 - (v184 + 1) / 2) * 0.9
				local v188 = v186.Y
				local v189 = v186.Z - 0.05
				v_u_4.part(v181, "Strip", v178 * CFrame.new(v187, v188, v189), Vector3.new(0.3, 1.6, 0.1), "scanCyan", v_u_15)
			end
		end
		local v190 = v_u_2.socket("SledStation", "Lamp")
		if v190 == nil then
			return v177
		end
		local v191 = v_u_4.ball(v177, "Lamp", v178 * v190, 0.6, "signalRed", v_u_15)
		v_u_4.pointLight(v191, v_u_5.lights.beaconRed)
		return v177
	end,
	["IceRig"] = function(p192, p193, p194) -- name: icerig
		-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_66, (copy) v_u_15, (copy) v_u_5
		local v195 = v_u_4.model("IceRig", nil, "Atomic")
		local v196 = v_u_2.origin(p193)
		local v197 = v_u_66()
		v197.decor = {
			["Trim"] = true,
			["Light"] = true,
			["Rail"] = true
		}
		local v198 = v197.materials
		v198.Derrick = "Metal"
		v198.Tank = "Metal"
		v_u_2.dress(v195, "IceRig", v196, 0, 0, 0, 0, v197)
		local v199 = p194.switch
		if v199 then
			v_u_2.switch(p192, v195, v_u_2.at(v196, v199.lx, v199.ly, v199.lz, v199.yaw), v199.index)
		end
		local v200 = v_u_2.socket("IceRig", "Lamp")
		if v200 == nil then
			return v195
		end
		local v201 = v_u_4.ball(v195, "Lamp", v196 * v200, 0.8, "signalRed", v_u_15)
		v_u_4.pointLight(v201, v_u_5.lights.beaconRed)
		return v195
	end,
	["ListeningPost"] = function(p202, p203, p204) -- name: listening
		-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_66, (copy) v_u_63, (copy) v_u_58, (copy) v_u_15, (copy) v_u_5
		local v205 = v_u_4.model("ListeningPost", nil, "Atomic")
		local v206 = v_u_2.origin(p203)
		v_u_2.dress(v205, "ListeningPost", v206, 0, 0, 0, 0, (v_u_66()))
		local v207 = v_u_2.props(v205)
		for _, v208 in v_u_63(p204, "cache") do
			v_u_58(p202, v207, v206, v208, ("locker:%*"):format(p204.id), false, 6.4)
		end
		local v209 = v_u_2.socket("ListeningPost", "Lamp")
		if v209 == nil then
			return v205
		end
		local v210 = v_u_4.ball(v205, "Lamp", v206 * v209, 0.6, "signalRed", v_u_15)
		v_u_4.pointLight(v210, v_u_5.lights.beaconRed)
		return v205
	end,
	["Wreck"] = function(p211, p212, p213) -- name: wreck
		-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_66, (copy) v_u_15, (copy) v_u_5
		local v214 = v_u_4.model("Wreck", nil, "Atomic")
		local v215 = v_u_2.origin(p212)
		v_u_2.dress(v214, "TransportWreck", v215, 0, 0, 0, 0, (v_u_66()))
		local v216 = p213.switch
		if v216 then
			v_u_2.switch(p211, v214, v_u_2.at(v215, v216.lx, v216.ly, v216.lz, v216.yaw), v216.index)
		end
		local v217 = v_u_2.socket("TransportWreck", "Lamp")
		if v217 == nil then
			return v214
		end
		local v218 = v_u_4.ball(v214, "Lamp", v215 * v217, 0.5, "signalRed", v_u_15)
		v_u_4.pointLight(v218, v_u_5.lights.beaconRed)
		return v214
	end,
	["IceCave"] = function(_, p219, _) -- name: icecave
		-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_66
		local v220 = v_u_4.model("IceCave", nil, "Atomic")
		v_u_2.dress(v220, "IceCave", v_u_2.origin(p219), 0, 0, 0, 0, (v_u_66()))
		return v220
	end,
	["DropPod"] = function(_, p221, _) -- name: droppod
		-- upvalues: (copy) v_u_4, (copy) v_u_66, (copy) v_u_2
		local v222 = v_u_4.model("DropPod", nil, "Atomic")
		local v223 = v_u_66()
		v223.decor = {
			["Trim"] = true,
			["Chute"] = true
		}
		v_u_2.dress(v222, "DropPod", v_u_2.origin(p221), 0, 0, 0, 0, v223)
		return v222
	end,
	["StashLocker"] = function(p224, p225, p226) -- name: stash
		-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_66, (copy) v_u_63, (copy) v_u_58
		local v227 = v_u_4.model("StashLocker", nil, "Atomic")
		local v228 = v_u_2.origin(p225)
		v_u_2.dress(v227, "StashLocker", v228, 0, 0, 0, 0, (v_u_66()))
		for _, v229 in v_u_63(p226, "cache") do
			v_u_58(p224, v227, v228, v229, ("locker:%*"):format(p226.id), false, 6.4, true)
		end
		return v227
	end,
	["ColdStore"] = v9.hall,
	["ColdStoreLever"] = v9.lever,
	["Rink"] = v10.rink,
	["RinkVault"] = v10.vault,
	["Bunker"] = v11.bunker
}
v12.kinds = v_u_230
function v12.build(p231, p232, p233) -- name: build
	-- upvalues: (copy) v_u_230, (copy) v_u_2
	local v234 = v_u_230[p232.kind]
	if v234 == nil then
		return nil
	end
	local v235 = v234(p231, p232, p233)
	v235.Name = p232.id
	v235:SetAttribute("Landmark", p232.id)
	v235:SetAttribute("Zone", p232.zone)
	v235.WorldPivot = v_u_2.origin(p232)
	return v235
end
local function v_u_250(p236) -- name: runsOf
	local v237 = {}
	if type(p236) ~= "table" then
		return v237
	end
	local v238 = p236.runs
	if type(v238) == "table" then
		p236 = p236.runs
	end
	for _, v239 in p236 do
		if type(v239) ~= "table" then
			continue
		end
		local v240 = v239.id
		if type(v240) ~= "string" then
			continue
		end
		local v241 = v239.xs
		local v242
		if type(v241) == "table" then
			local v243 = v239.zs
			if type(v243) == "table" then
				local v244 = #v239.xs
				local v245 = #v239.zs
				local v246 = {}
				for v247 = 1, math.min(v244, v245) do
					local v248 = { v239.xs[v247], v239.zs[v247] }
					table.insert(v246, v248)
				end
				local v249 = {
					["id"] = v239.id,
					["points"] = v246
				}
				table.insert(v237, v249)
			else
				v242 = v239.points
				if type(v242) ~= "table" then
					continue
				end
				table.insert(v237, v239)
			end
		else
			v242 = v239.points
			if type(v242) ~= "table" then
				continue
			end
			table.insert(v237, v239)
		end
	end
	return v237
end
function v12.dressing(p251, p252) -- name: dressing
	-- upvalues: (copy) v_u_250, (copy) v_u_3, (copy) v_u_6, (copy) v_u_4, (copy) v_u_7, (copy) v_u_13, (copy) v_u_14, (copy) v_u_15, (copy) v_u_26
	local v253 = v_u_250(p252.cfg.sleds)
	if #v253 ~= 0 then
		local v_u_254 = p252.field
		local function v257(p255, p256) -- name: ground
			-- upvalues: (ref) v_u_3, (copy) v_u_254
			return v_u_3.at(v_u_254, p255, p256)
		end
		local v258 = v_u_6.runs
		local v259 = v_u_4.model("Runs", p251)
		local v260 = {}
		for _, v261 in v253 do
			local v262 = v_u_7.resolve(v261, v257)
			local v263 = #v262.xs
			local v264 = table.create(v263)
			for v265 = 1, #v262.xs do
				v264[v265] = { v262.xs[v265], v262.ys[v265], v262.zs[v265] }
			end
			local v266 = {
				["id"] = v261.id,
				["points"] = v264
			}
			table.insert(v260, v266)
			local v267 = v_u_4.model(v261.id, v259)
			v267:SetAttribute("Run", v261.id)
			local v268 = v258.every
			while v268 < v262.length - v258.every / 2 do
				local v269, _, v270, v271, _, v272 = v_u_7.at(v262, v268)
				local v273 = v_u_13(-v272, 0, v271).Unit
				for v274, v275 in { -1, 1 } do
					local v276 = v_u_13(v269, 0, v270) + v273 * (v275 * v258.out)
					local v277 = v276.X
					local v278 = v276.Z
					local v279 = v_u_3.at(v_u_254, v277, v278)
					v_u_4.part(v267, "Marker", CFrame.new(v276.X, v279 + v258.h / 2 - 0.3, v276.Z), v_u_13(0.5, v258.h, 0.5), "polymer", v_u_14)
					local v280 = v_u_4.part
					local v281 = CFrame.new(v276.X, v279 + v258.h - 0.3, v276.Z)
					local v282 = v268 / v258.every
					v280(v267, "MarkerCap", v281, Vector3.new(0.42, 0.55, 0.42), (v274 + math.floor(v282)) % 2 == 0 and "hazardRed" or "hazardAmber", v_u_15)
				end
				v268 = v268 + v258.every
			end
			local v283, _, v284, v285, _, v286 = v_u_7.at(v262, v262.length)
			local v287 = v_u_13(-v286, 0, v285).Unit
			local v288 = v_u_3.at(v_u_254, v283, v284)
			local v289 = CFrame.lookAt(v_u_13(v283, v288, v284), (v_u_13(v283 + v285, v288, v284 + v286)))
			for _, v290 in { -1, 1 } do
				local v291 = v_u_13(v283, 0, v284) + v287 * (v290 * v258.gateOut)
				local v292 = v291.X
				local v293 = v291.Z
				local v294 = v_u_3.at(v_u_254, v292, v293)
				v_u_4.part(v267, "GatePost", CFrame.new(v291.X, v294 + v258.gateH / 2 - 0.5, v291.Z), v_u_13(0.7, v258.gateH + 1, 0.7), "polymer")
				v_u_4.ball(v267, "Lamp", CFrame.new(v291.X, v294 + v258.gateH + 0.3, v291.Z), 0.6, "signalRed", v_u_15)
			end
			local v295 = v289 * CFrame.new(0, v258.gateH - 0.2, 0)
			v_u_4.part(v267, "GateBeam", v295, v_u_13(v258.gateOut * 2 + 0.7, 0.7, 0.7), "polymer", v_u_14)
			v_u_26(v267, v295 * CFrame.new(0, 0, -0.38), v258.gateOut * 2 + 0.7, 10, 0.5)
			v_u_26(v267, v295 * CFrame.new(0, 0, 0.38) * CFrame.Angles(0, 3.141592653589793, 0), v258.gateOut * 2 + 0.7, 10, 0.5)
		end
		p252.sleds = v260
	end
end
return v12