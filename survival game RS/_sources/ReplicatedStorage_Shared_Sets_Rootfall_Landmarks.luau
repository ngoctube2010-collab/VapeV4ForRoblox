local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Common)
local v_u_3 = require(v1.Shared.Sets.Dressed)
local v_u_4 = require(script.Parent.Eggs)
local v_u_5 = require(v1.Shared.Sets.Construct.Kit)
local v_u_6 = require(v1.Shared.Config.Map.Looks)
local v7 = require(v1.Shared.Config.Map.Mechanics)
require(v1.Shared.Logic.MapGen.Plan)
require(v1.Shared.Logic.MapGen.Types)
local v_u_8 = require(v1.Shared.Meshes.MeshFactory)
local v9 = require(v1.Shared.Config.Map.RootfallLooks)
local v_u_10 = require(v1.Shared.Sets.Nature.Waterfall)
local v_u_11 = v7.glass
local v_u_12 = {
	["size"] = 1.2,
	["light"] = nil,
	["light"] = {
		["color"] = "#FFB347",
		["range"] = 10,
		["brightness"] = 1.2
	}
}
local v_u_13 = v9.tells
local function v_u_16(p14, p15) -- name: sequence
	return NumberSequence.new({ NumberSequenceKeypoint.new(0, p14), NumberSequenceKeypoint.new(1, p15) })
end
local function v_u_36(p17, p18) -- name: groupsOf
	-- upvalues: (copy) v_u_8
	local v19 = v_u_8.data(p17)
	local v20 = v19.class == "structure_large" and 60 or 40
	local v21 = {}
	local v22 = 0
	for _, v23 in v19.parts do
		local v24 = #(v23.prims or {})
		if v24 <= 0 or p18 and p18[v23.name] then
			continue
		end
		local v25 = {
			["name"] = v23.name,
			["n"] = v24
		}
		table.insert(v21, v25)
		v22 = v22 + v24
	end
	if v22 <= v20 then
		return nil
	end
	table.sort(v21, function(p26, p27)
		if p26.n == p27.n then
			return p26.name < p27.name
		else
			return p26.n > p27.n
		end
	end)
	local v28 = {}
	for _, v29 in v21 do
		local v30 = false
		for _, v31 in v28 do
			if v31.n + v29.n > v20 then
				continue
			end
			v31.names[v29.name] = true
			v31.n = v31.n + v29.n
			v30 = true
		end
		if v30 then
			break
		end
		local v32 = {
			["names"] = {
				[v29.name] = true
			},
			["n"] = v29.n
		}
		table.insert(v28, v32)
	end
	local v33 = {}
	for _, v34 in v28 do
		local v35 = v34.names
		table.insert(v33, v35)
	end
	return v33
end
local function v_u_51(p37, p38, p39, p40) -- name: place
	-- upvalues: (copy) v_u_36, (copy) v_u_3
	local v41 = v_u_36
	local v42
	if p40 then
		v42 = p40.except
	else
		v42 = p40
	end
	local v43 = v41(p38, v42)
	if v43 == nil then
		local v44 = v_u_3.place(p37, p38, p39, p40)
		local v45 = ("Sets.Rootfall: no Meshes/Data for %*"):format(p38)
		return assert(v44, v45)
	else
		local v46 = nil
		for _, v47 in v43 do
			local v48 = table.clone(p40 or {})
			v48.only = v47
			v48.except = nil
			local v49 = v_u_3.place(p37, p38, p39, v48)
			local v50 = ("Sets.Rootfall: no Meshes/Data for %*"):format(p38)
			v46 = v46 or assert(v49, v50)
		end
		return v46
	end
end
local function v_u_71(p52, p53, p54, p55, p56) -- name: mover
	-- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_2, (copy) v_u_8
	local v57 = v_u_5.model(p56.id, p53)
	local v58 = v_u_3.place(v57, p54, p55, {
		["only"] = nil,
		["moves"] = true,
		["name"] = nil,
		["only"] = {
			[p56.part] = true
		},
		["name"] = p56.part
	})
	local v59 = ("Sets.Rootfall: no Meshes/Data for %*"):format(p54)
	local v60 = assert(v58, v59):FindFirstChildWhichIsA("BasePart")
	local v61 = p56.part
	local v62 = v_u_2.socket(p54, v61)
	local v63
	if v62 then
		v63 = p55 * v62
	else
		v63 = nil
	end
	local v64 = v63 or v60.CFrame
	local v65 = (v_u_8.data(p54).meta or {})[("%*Open"):format(p56.part)]
	local v66 = v_u_5.prompt(v_u_5.attach(v60, "Prompt", v60.CFrame), p56.verb, p56.object, 1, 8)
	local v67 = p52.movers
	local v68 = {
		["id"] = nil,
		["kind"] = "door",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = 0.8,
		["sound"] = nil,
		["id"] = p56.id,
		["model"] = v57,
		["prompt"] = v66,
		["pivot"] = v64
	}
	local v69 = CFrame.Angles
	local v70 = type(v65) ~= "number" and -100 or v65
	v68.to = v69(0, math.rad(v70), 0)
	v68.sound = p56.sound
	table.insert(v67, v68)
end
local function v_u_88(p72, p73, p74, p75) -- name: vault
	-- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_8, (copy) v_u_2, (copy) v_u_6
	local v76 = v_u_5.model("VaultDoor", p73)
	v_u_3.place(v76, p74, p75, {
		["only"] = nil,
		["moves"] = true,
		["name"] = "VaultDoor",
		["only"] = {
			["VaultDoor"] = true
		}
	})
	v76:SetAttribute("Open", false)
	v76:AddTag("VaultDoor")
	local v77 = (v_u_8.data(p74).meta or {}).VaultDoorSlide or { 5.6, 0, 0 }
	local v78 = {}
	for v79 = 1, 3 do
		local v80 = ("Lamp%*"):format(v79)
		local v81 = v_u_2.socket(p74, v80)
		local v82
		if v81 then
			v82 = p75 * v81
		else
			v82 = nil
		end
		if not v82 then
			continue
		end
		local v83 = v_u_5.part(p73, "Lamp", v82 * CFrame.new(0, 0, -0.15), Vector3.new(0.9, 0.9, 0.3), "lampOff", {
			["decor"] = true,
			["shadow"] = false
		})
		v83:SetAttribute("Index", v79)
		v_u_5.pointLight(v83, v_u_6.lights.vaultLamp).Enabled = false
		v78[v79] = v83
	end
	local v84 = {
		["door"] = v76,
		["lamps"] = v78
	}
	local v85 = v77[1]
	local v86 = v77[2]
	local v87 = v77[3]
	v84.slide = p75:VectorToWorldSpace((Vector3.new(v85, v86, v87)))
	p72.vault = v84
end
local function v_u_104(p89, p90, p91, p92) -- name: climbable
	-- upvalues: (copy) v_u_6, (copy) v_u_2, (copy) v_u_5
	local v93 = p89:FindFirstChild("Trunk")
	local v94 = p89:FindFirstChild("Deck")
	local v95 = v93 and v93:IsA("BasePart")
	if v95 then
		if v94 then
			v95 = v94:IsA("BasePart")
		else
			v95 = v94
		end
	end
	local v96 = ("%* has no Trunk or Deck"):format(p90)
	assert(v95, v96)
	local v97 = v_u_6.climbTree.prompt
	local v98 = v_u_2.socket(p90, "Climb")
	local v99
	if v98 then
		v99 = p91 * v98
	else
		v99 = nil
	end
	v_u_5.prompt(v_u_5.attach(v93, "Prompt", v99 or p91), "CLIMB", "TREE", v97.hold, v97.reach, true)
	for v100 = 1, 3 do
		local v101 = ("Perch%*"):format(v100)
		local v102 = v_u_2.socket(p90, v101)
		local v103
		if v102 then
			v103 = p91 * v102
		else
			v103 = nil
		end
		if not v103 then
			continue
		end
		v_u_5.attach(v94, v100 == 1 and "Perch" or ("Perch%*"):format(v100), v103)
	end
	p89:SetAttribute("ClimbId", p92)
	p89:SetAttribute("PerchedBy", 0)
	p89:SetAttribute("Perchers", 0)
	p89:AddTag("ClimbTree")
end
local function v_u_114(p105, p106) -- name: spotlight
	-- upvalues: (copy) v_u_13, (copy) v_u_5
	local v107 = v_u_13.spotlight
	local v108 = v_u_5.part
	local v109 = p106 * CFrame.new(0, v107.over, 0)
	local v110 = v107.size[1]
	local v111 = v107.size[2]
	local v112 = v107.size[3]
	local v113 = v108(p105, "Spotlight", v109, Vector3.new(v110, v111, v112), "lens", {
		["decor"] = true,
		["shadow"] = false
	})
	v_u_5.spotLight(v113, v107.light, Enum.NormalId.Bottom)
end
local function v_u_124(p115, p116) -- name: sparks
	-- upvalues: (copy) v_u_13, (copy) v_u_5, (copy) v_u_16
	local v117 = v_u_13.spark
	local v118 = v_u_5.part
	local v119 = v117.size
	local v120 = v117.size
	local v121 = v117.size
	local v122 = v118(p115, "Spark", p116, Vector3.new(v119, v120, v121), "scanCyan", {
		["shape"] = "Ball",
		["decor"] = true,
		["shadow"] = false,
		["color"] = nil,
		["color"] = v117.color
	})
	v_u_5.pointLight(v122, v117.light)
	local v123 = Instance.new("ParticleEmitter")
	v123.Name = "Sparks"
	v123.Texture = v117.texture
	v123.Color = ColorSequence.new(v_u_5.color(v117.color))
	v123.Rate = v117.rate
	v123.Lifetime = NumberRange.new(v117.lifetime[1], v117.lifetime[2])
	v123.Speed = NumberRange.new(6, 12)
	v123.SpreadAngle = Vector2.new(70, 70)
	v123.Size = v_u_16(v117.particle, 0)
	v123.LightEmission = 1
	v123.Acceleration = Vector3.new(0, -30, 0)
	v123.Parent = v122
end
local function v_u_132(p125, p126) -- name: mist
	-- upvalues: (copy) v_u_13, (copy) v_u_5, (copy) v_u_16
	local v127 = v_u_13.mist
	for v128, v129 in v127.at do
		local v130 = p125[v128]
		if not v130 then
			continue
		end
		local v131 = Instance.new("ParticleEmitter")
		v131.Name = "Mist"
		v131.Texture = v127.texture
		v131.Color = ColorSequence.new(v_u_5.color(v127.color))
		v131.Rate = v127.rate
		v131.Lifetime = NumberRange.new(v127.lifetime[1], v127.lifetime[2])
		v131.Speed = NumberRange.new(0.6, 1.4)
		v131.SpreadAngle = Vector2.new(25, 25)
		v131.Size = v_u_16(v127.particle[1], v127.particle[2])
		v131.Transparency = v_u_16(v127.transparency[1], v127.transparency[2])
		v131.Drag = 0.6
		v131.Acceleration = Vector3.new(0, 0.6, 0)
		v131.LightEmission = 0.05
		v131.EmissionDirection = Enum.NormalId.Top
		v131.Parent = v_u_5.attach(v130, "Mist", p126 * CFrame.new(v129[1], v129[2], v129[3]))
	end
end
local function v_u_139(p133, p134) -- name: foliageOf
	-- upvalues: (copy) v_u_6
	local v135 = p133.plan.cfg
	local v136 = "meadow"
	for _, v137 in v135.zones.zones do
		if v137.id ~= p134 then
			continue
		end
		v136 = v137.tint or v136
	end
	local v138 = v135.looks
	if v138 then
		v138 = v135.looks.tints
	end
	return v138 and v138[v136] or (v_u_6.tints[v136] or v_u_6.tints.meadow)
end
local v_u_143 = {
	["Cascade"] = function(_, p140, p141) -- name: cascade
		-- upvalues: (copy) v_u_5, (copy) v_u_10, (copy) v_u_2
		local v142 = v_u_5.model("Cascade", nil, "Atomic")
		v_u_10.build(v142, v_u_2.origin(p140), p141.dims)
		return v142
	end
}
local function v_u_187(p144, p145, p146) -- name: pieces
	-- upvalues: (copy) v_u_2, (copy) v_u_5, (copy) v_u_139, (copy) v_u_6, (copy) v_u_51, (copy) v_u_71, (copy) v_u_114, (copy) v_u_124, (copy) v_u_88, (copy) v_u_104, (copy) v_u_12, (copy) v_u_132, (copy) v_u_4
	local v147 = v_u_2.origin(p145)
	local v148 = v_u_5.model(p146.kind, nil, "Atomic")
	for v149, v150 in p146.build.pieces do
		local v151 = p146.built.pieces[v149]
		local v152 = v147 * CFrame.new(v151[1], v151[2], v151[3])
		local v153 = CFrame.Angles
		local v154 = v151[4] or 0
		local v155 = v152 * v153(0, math.rad(v154), 0)
		local v156 = v150.model
		local v157 = nil
		local v158
		if v150.mover then
			v158 = {
				[v150.mover.part] = true
			}
		else
			v158 = v156 == "Ziggurat" and {
				["VaultDoor"] = true
			} or v157
		end
		local v159 = {
			["except"] = v158
		}
		if v156 == "StranglerFig" then
			local v160 = v_u_139(p144, p145.zone)
			local v161 = v_u_6.nature.dressed.canopyShade
			local v162 = v_u_5.color(v160.foliage)
			local v163 = v_u_6.nature.dressed.canopyMaterial
			v159.cover = {
				["Leaves"] = true
			}
			v159.leaves = {
				["Leaves"] = true
			}
			v159.decor = {
				["Canopy"] = true
			}
			v159.tints = {
				["Trunk"] = v_u_5.color(v160.trunk),
				["Foliage"] = Color3.new(v162.R * v161, v162.G * v161, v162.B * v161)
			}
			v159.materials = {
				["Canopy"] = v163,
				["Leaves"] = v163
			}
		end
		local v164 = v_u_51(v148, v156, v155, v159)
		if v150.mover then
			v_u_71(p144, v148, v156, v155, v150.mover)
		end
		if v156 == "StashCase" then
			v_u_114(v148, v155)
		elseif v156 == "SunkenTram" then
			local v165 = v_u_2.socket(v156, "Spark")
			local v166
			if v165 then
				v166 = v155 * v165
			else
				v166 = nil
			end
			if v166 then
				v_u_124(v148, v166)
			end
		end
		if v156 == "Ziggurat" then
			v_u_88(p144, v148, v156, v155)
		elseif v156 == "StranglerFig" then
			v_u_104(v164, v156, v155, p146.dims and p146.dims.climbId or ("climb:%*"):format(p146.id))
		else
			if v156 ~= "Underpass" then
				continue
			end
			local v167 = {}
			for v168 = 1, 2 do
				local v169 = ("Lamp%*"):format(v168)
				local v170 = v_u_2.socket(v156, v169)
				local v171
				if v170 then
					v171 = v155 * v170
				else
					v171 = nil
				end
				if not v171 then
					continue
				end
				local v172 = v_u_5.part
				local v173 = v_u_12.size
				local v174 = v_u_12.size
				local v175 = v_u_12.size
				local v176 = v172(v148, "Lamp", v171, Vector3.new(v173, v174, v175), "lantern", {
					["shape"] = "Ball",
					["decor"] = true,
					["shadow"] = false
				})
				v_u_5.pointLight(v176, v_u_12.light)
				v167[v168] = v176
			end
			v_u_132(v167, v155)
		end
	end
	local v177 = p146.built.rails
	if #v177 > 0 then
		local v178 = v_u_2.props(v148)
		for _, v179 in v177 do
			local v180 = v_u_5.part
			local v181 = v147 * CFrame.new(v179[1], v179[2], v179[3])
			local v182 = CFrame.Angles
			local v183 = v179[4] or 0
			local v184 = v181 * v182(0, math.rad(v183), 0)
			local v185 = v179[5]
			v180(v178, "GapRail", v184, Vector3.new(v185, 3.5, 0.4), "iron")
		end
	end
	local v186 = p146.switch
	if v186 and v186.lx then
		v_u_2.switch(p144, v148, v_u_2.at(v147, v186.lx, v186.ly, v186.lz, v186.yaw), v186.index)
	end
	v_u_4.build(p144, v148, p145, p146)
	return v148
end
local v_u_188 = {}
for _, v189 in {
	"Spire",
	"Tenement",
	"ShopRow",
	"Underpass",
	"Array",
	"ZipTower",
	"PumpHouse",
	"MarketHall",
	"Warehouse",
	"CanalLock",
	"IronBridge",
	"SunkenTram",
	"FerryHouse",
	"Ziggurat",
	"StranglerFig",
	"StationHall",
	"Carriage",
	"SignalBox",
	"ClockTower",
	"Glasshouse",
	"PlazaFountain",
	"ZipPylon"
} do
	v_u_143[v189] = v_u_187
end
v_u_188.kinds = v_u_143
function v_u_188.build(p190, p191, p192) -- name: build
	-- upvalues: (copy) v_u_143, (copy) v_u_187, (copy) v_u_2
	local v193 = v_u_143[p191.kind]
	if v193 == nil or v193 == v_u_187 and p192.built == nil then
		return nil
	end
	local v194 = v193(p190, p191, p192)
	v194.Name = p191.id
	v194:SetAttribute("Landmark", p191.id)
	v194:SetAttribute("Zone", p191.zone)
	v194.WorldPivot = v_u_2.origin(p191)
	return v194
end
function v_u_188.panes(p195) -- name: panes
	-- upvalues: (copy) v_u_11, (copy) v_u_8
	local v196 = {}
	local v197 = p195.built
	if v197 == nil then
		return v196
	end
	local v198 = v_u_11.skylight.maxPitchDeg
	local v199 = math.rad(v198)
	local v200 = math.cos(v199)
	for v201, v202 in p195.build.pieces do
		local v203 = v_u_8.data(v202.model)
		local v204 = v203.meta or {}
		local v205 = CFrame.new()
		local v206 = v197.pieces[v201]
		local v207 = v205 * CFrame.new(v206[1], v206[2], v206[3])
		local v208 = CFrame.Angles
		local v209 = v206[4] or 0
		local v210 = v207 * v208(0, math.rad(v209), 0)
		for _, v211 in v203.sockets do
			local v212 = v204[("%*Size"):format(v211.name)]
			if not string.match(v211.name, "^Glass%d+$") or type(v212) ~= "table" then
				continue
			end
			local v213 = CFrame.new
			local v214 = v211.frame
			local v215 = v210 * v213(table.unpack(v214))
			local v216 = v215.LookVector.Y
			local v217 = v200 <= math.abs(v216) and "skylight" or "wall"
			local v218 = {
				["frame"] = v215,
				["w"] = v212[1],
				["h"] = v212[2],
				["kind"] = v217,
				["model"] = v202.model,
				["socket"] = v211.name
			}
			table.insert(v196, v218)
		end
	end
	return v196
end
function v_u_188.dressing(p219, p220) -- name: dressing
	-- upvalues: (copy) v_u_11, (copy) v_u_4, (copy) v_u_188, (copy) v_u_2, (copy) v_u_5
	local v221 = p220.cfg.zips
	if v221 and v221.rows then
		p220.zips = v221.rows(p220)
	end
	local v222 = v_u_11.look
	local v223 = v_u_4.stains(p220)
	local v224 = 0
	for _, v225 in p220.cfg.landmarks do
		local v226 = p220.landmarks[v225.id]
		local v227 = v_u_188.panes(v225)
		if v226 == nil or #v227 == 0 then
			continue
		end
		local v228 = v_u_2.origin(v226)
		local v229 = v_u_5.model(("Glass_%*"):format(v225.id), p219)
		v229:SetAttribute("Landmark", v225.id)
		for _, v230 in v227 do
			v224 = v224 + 1
			local v231 = v_u_5.part
			local v232 = v228 * v230.frame
			local v233 = v230.w
			local v234 = v230.h
			local v235 = v222.thickness
			local v236 = v231(v229, "Glass", v232, Vector3.new(v233, v234, v235), "glass", {
				["collide"] = true,
				["query"] = true,
				["shadow"] = false,
				["color"] = nil,
				["material"] = nil,
				["transparency"] = nil,
				["color"] = v222.color,
				["material"] = v222.material,
				["transparency"] = v222.transparency
			})
			v236.Reflectance = v222.reflectance
			v236.CanTouch = false
			v236:SetAttribute("GlassKind", v230.kind)
			v236:SetAttribute("GlassId", (("glass:%*"):format(v224)))
			local v237 = v223[v225.id]
			if v237 then
				v237 = v223[v225.id][("%*:%*"):format(v230.model, v230.socket)]
			end
			if v237 then
				v_u_4.stain(v237, v236)
			end
			v236:AddTag(v_u_11.tag)
		end
	end
end
return v_u_188