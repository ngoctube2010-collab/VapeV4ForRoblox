local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Common)
local v_u_3 = require(v1.Shared.Config.Look.Dig)
local v_u_4 = require(v1.Shared.Sets.Dressed)
local v_u_5 = require(v1.Shared.Config.Map.DustwaterLooks)
local v_u_6 = require(v1.Shared.Sets.Construct.Kit)
local v_u_7 = require(v1.Shared.Config.Map.Looks)
local v_u_8 = require(v1.Shared.Config.Map.Mechanics)
require(v1.Shared.Logic.MapGen.Plan)
require(v1.Shared.Logic.MapGen.Types)
local v_u_9 = require(v1.Shared.Meshes.MeshFactory)
local v_u_10 = {}
local v_u_11 = math.rad
local function v_u_18(p12, p13) -- name: sockets
	-- upvalues: (copy) v_u_9, (copy) v_u_4
	local v14 = {}
	for _, v15 in v_u_9.data(p12).sockets do
		local v16 = v_u_4.socket(p12, v15.name)
		if not v16 then
			continue
		end
		local v17 = v15.name
		if p13 ~= 1 then
			v16 = v16.Rotation + v16.Position * p13
		end
		v14[v17] = v16
	end
	return v14
end
local function v_u_21(p19, p20) -- name: sequence
	return NumberSequence.new({ NumberSequenceKeypoint.new(0, p19), NumberSequenceKeypoint.new(1, p20) })
end
local function v_u_25(p22, p23, p24) -- name: anchor
	-- upvalues: (copy) v_u_6
	return v_u_6.part(p22, p23, p24, Vector3.new(0.1, 0.1, 0.1), "ink", {
		["decor"] = true,
		["transparency"] = 1,
		["shadow"] = false
	})
end
local function v_u_29(p26) -- name: gleam
	-- upvalues: (copy) v_u_5, (copy) v_u_6
	local v27 = v_u_5.gleam
	local v28 = Instance.new("ParticleEmitter")
	v28.Name = "Gleam"
	v28.Texture = v27.texture
	v28.Color = ColorSequence.new(v_u_6.color(v27.color))
	v28.Rate = v27.rate
	v28.Lifetime = NumberRange.new(v27.lifetime)
	v28.Speed = NumberRange.new(0)
	v28.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.35, v27.size), NumberSequenceKeypoint.new(1, 0) })
	v28.LightEmission = v27.lightEmission
	v28.Rotation = NumberRange.new(0, 45)
	v28.Parent = p26
end
local function v_u_36(p30) -- name: sand
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_21
	local v31 = v_u_5.sand
	local v32 = Instance.new("ParticleEmitter")
	v32.Name = "Sand"
	v32.Texture = v31.texture
	v32.Color = ColorSequence.new(v_u_6.color(v31.color))
	v32.Rate = v31.rate
	v32.Lifetime = NumberRange.new(v31.lifetime)
	v32.Speed = NumberRange.new(v31.speed[1], v31.speed[2])
	v32.SpreadAngle = Vector2.new(v31.spread, v31.spread)
	v32.Size = v_u_21(v31.size[1], v31.size[2])
	local v33 = v31.acceleration[1]
	local v34 = v31.acceleration[2]
	local v35 = v31.acceleration[3]
	v32.Acceleration = Vector3.new(v33, v34, v35)
	v32.EmissionDirection = Enum.NormalId.Front
	v32.Parent = p30
end
local v_u_37 = {
	["Floorboard"] = {
		["kit"] = "StashFloorboard",
		["action"] = "PRY",
		["object"] = "BOARDS",
		["sound"] = "MapPry"
	},
	["Barrel"] = {
		["kit"] = "StashBarrel",
		["action"] = "OPEN",
		["object"] = "BARREL",
		["sound"] = "MapCabinet"
	},
	["StashTop"] = {
		["kit"] = "StashCrate",
		["action"] = "OPEN",
		["object"] = "CRATE",
		["sound"] = "MapCabinet"
	}
}
function v_u_10.stash(p38, p39, p40, p41, p42) -- name: stash
	-- upvalues: (copy) v_u_37, (copy) v_u_4, (copy) v_u_6, (copy) v_u_9, (copy) v_u_11
	local v43 = v_u_37[p41]
	v_u_4.place(p39, v43.kit, p40, {
		["except"] = {
			["Lid"] = true
		}
	})
	local v44 = v_u_6.model("Stash", p39)
	local v45 = v_u_4.place(v44, v43.kit, p40, {
		["only"] = nil,
		["moves"] = true,
		["name"] = "Lid",
		["only"] = {
			["Lid"] = true
		}
	})
	local v46 = ("no Meshes/Data for %*"):format(v43.kit)
	assert(v45, v46)
	local v47 = v45:FindFirstChildWhichIsA("BasePart")
	local v48 = v43.kit
	local v49 = v_u_9.data(v48).meta or {}
	local v50 = p40 * (v_u_4.socket(v43.kit, "Lid") or CFrame.identity)
	local v51 = v49.LidLift
	local v52 = type(v51) ~= "number" and 0 or v49.LidLift
	local v53 = v47.CFrame + Vector3.new(0, 1, 0)
	local v54 = v43.action
	local v55 = v43.object
	local v56 = v_u_6.attach(v47, "Prompt", v53)
	local v57 = v_u_6.prompt(v56, v54, v55, 1, 8)
	local v58 = p38.movers
	local v59 = {
		["id"] = nil,
		["kind"] = "lid",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = 0.8,
		["sound"] = nil,
		["id"] = p42,
		["model"] = v44,
		["prompt"] = v57,
		["pivot"] = v50,
		["to"] = CFrame.new(0, v52, 0) * CFrame.Angles(v_u_11(v49.LidOpen or 100), 0, 0),
		["sound"] = v43.sound
	}
	table.insert(v58, v59)
end
local function v_u_83(p60, p61, p62, p63, p64) -- name: vault
	-- upvalues: (copy) v_u_9, (copy) v_u_6, (copy) v_u_2, (copy) v_u_7
	local v65 = v_u_9.data(p63).meta or {}
	local v66 = v65.VaultDoorSize or { 4.4, 7.6 }
	local v67 = p62 * p64.VaultDoor
	local v68 = v_u_6.model("VaultDoor", p61)
	local v69 = v66[1] - 0.1
	local v70 = v66[2] - 0.1
	v_u_6.part(v68, "Leaf", v67, Vector3.new(v69, v70, 1.2), "steel")
	local v71 = v_u_6.part
	local v72 = v67 * CFrame.new(0, -v70 / 2 + 0.6, -0.65)
	local v73 = v69 - 0.2
	v71(v68, "Stripe", v72, Vector3.new(v73, 0.5, 0.1), "hazardAmber", {
		["decor"] = true
	})
	local v74 = v_u_6.part
	local v75 = v67 * CFrame.new(0, v70 / 2 - 0.6, -0.65)
	local v76 = v69 - 0.2
	v74(v68, "Stripe", v75, Vector3.new(v76, 0.5, 0.1), "hazardAmber", {
		["decor"] = true
	})
	v_u_6.part(v68, "Wheel", v67 * CFrame.new(0, 0, -0.62), Vector3.new(1.6, 1.6, 0.2), "ink", {
		["decor"] = true
	})
	v68:SetAttribute("Open", false)
	v68:AddTag("VaultDoor")
	local v77 = v_u_2.props(p61)
	local v78 = {}
	for v79 = 1, 3 do
		local v80 = p64[("Lamp%*"):format(v79)]
		if v80 == nil then
			continue
		end
		local v81 = p62 * v80
		v_u_6.part(v77, "LampHousing", v81, Vector3.new(1.3, 1.2, 0.1), "steel", {
			["decor"] = true,
			["shadow"] = false
		})
		local v82 = v_u_6.part(p61, "Lamp", v81 * CFrame.new(0, 0, -0.2), Vector3.new(0.9, 0.9, 0.3), "lampOff", {
			["decor"] = true
		})
		v82:SetAttribute("Index", v79)
		v_u_6.pointLight(v82, v_u_7.lights.vaultLamp).Enabled = false
		v78[v79] = v82
	end
	p60.vault = {
		["door"] = v68,
		["lamps"] = v78,
		["slide"] = v67.RightVector * (v65.VaultDoorSlide or v69 + 0.4)
	}
end
local function v_u_92(p84) -- name: moundTint
	-- upvalues: (copy) v_u_9
	local v85 = v_u_9.data(p84)
	for _, v86 in v85.parts do
		if v86.name ~= "Mound" or not v86.areas then
			continue
		end
		local v87 = -1
		local v88 = nil
		for v89, v90 in v86.areas do
			if v87 >= v90 then
				continue
			end
			v88 = v89
			v87 = v90
		end
		local v91
		if v88 then
			v91 = v85.colors[v88]
		else
			v91 = nil
		end
		if v91 then
			return Color3.fromHex(v91)
		else
			return nil
		end
	end
	return nil
end
local function v_u_131(p93, p94, p95, p96, p97, p98) -- name: mover
	-- upvalues: (copy) v_u_9, (copy) v_u_6, (copy) v_u_4, (copy) v_u_92, (copy) v_u_7, (copy) v_u_3, (copy) v_u_11
	local v99 = p96.model
	local v100 = v_u_9.data(v99).meta or {}
	local v101 = p96.mover == "mound" and "Mound" or "Door"
	local v102 = v_u_6.model(v101, p94)
	local v103 = v_u_4.place(v102, v99, p95, {
		["only"] = nil,
		["moves"] = true,
		["name"] = nil,
		["only"] = {
			[v101] = true
		},
		["name"] = v101
	})
	local v104 = ("no Meshes/Data for %*"):format(v99)
	assert(v103, v104)
	local v105 = v103:FindFirstChildWhichIsA("BasePart")
	local v106 = p95 * (p98[v101] or CFrame.identity)
	if p96.mover == "mound" then
		local v107 = p95 * (p98.Cache or CFrame.identity)
		local v108 = v107 * CFrame.new(0, 5.4, 0)
		local v109 = v_u_6.attach(v105, "Prompt", v108)
		local v110 = v_u_6.prompt(v109, "DIG", "MOUND", 1.2, 8)
		local v111 = v_u_92(v99) or v_u_6.color(v_u_7.looks.earth.color)
		local v112 = p93.movers
		local v113 = {
			["id"] = nil,
			["kind"] = "mound",
			["model"] = nil,
			["prompt"] = nil,
			["pivot"] = nil,
			["to"] = nil,
			["seconds"] = nil,
			["sound"] = "MapDig",
			["cache"] = nil,
			["tint"] = nil,
			["id"] = p97,
			["model"] = v102,
			["prompt"] = v110,
			["pivot"] = v106,
			["to"] = CFrame.new(0, -(v100.MoundSink or 7.5), 0),
			["seconds"] = v_u_3.breakS,
			["cache"] = v107,
			["tint"] = v111
		}
		table.insert(v112, v113)
		return
	elseif p96.mover == "seal" then
		local v114 = v100.DoorTo
		local v115 = type(v114) == "table"
		local v116 = ("Sets/Dustwater: %*\'s seal has no meta.DoorTo"):format(v99)
		assert(v115, v116)
		local v117 = p93.movers
		local v118 = {
			["id"] = nil,
			["kind"] = "seal",
			["model"] = nil,
			["prompt"] = nil,
			["pivot"] = nil,
			["to"] = nil,
			["seconds"] = 2.4,
			["sound"] = "MapSealOpen",
			["id"] = p97,
			["model"] = v102,
			["pivot"] = p95,
			["to"] = CFrame.new(v114[1], v114[2], v114[3])
		}
		table.insert(v117, v118)
		return
	else
		local v119 = v100.DoorTo
		if type(v119) == "table" then
			local v120 = v100.DoorTo
			local v121 = v106 * CFrame.new(0, -0.5, -0.6)
			local v122 = v_u_6.attach(v105, "Prompt", v121)
			local v123 = v_u_6.prompt(v122, "PRY", "DOOR", 1, 8)
			local v124 = p93.movers
			local v125 = {
				["id"] = nil,
				["kind"] = "door",
				["model"] = nil,
				["prompt"] = nil,
				["pivot"] = nil,
				["to"] = nil,
				["seconds"] = 0.9,
				["sound"] = "MapPry",
				["id"] = p97,
				["model"] = v102,
				["prompt"] = v123,
				["pivot"] = p95,
				["to"] = CFrame.new(v120[1], v120[2], v120[3])
			}
			table.insert(v124, v125)
		else
			local v126 = v106 * CFrame.new(1.6, 2.4, -0.6)
			local v127 = v_u_6.attach(v105, "Prompt", v126)
			local v128 = v_u_6.prompt(v127, "PRY", "DOOR", 1, 8)
			local v129 = p93.movers
			local v130 = {
				["id"] = nil,
				["kind"] = "door",
				["model"] = nil,
				["prompt"] = nil,
				["pivot"] = nil,
				["to"] = nil,
				["seconds"] = 0.8,
				["sound"] = "MapPry",
				["id"] = p97,
				["model"] = v102,
				["prompt"] = v128,
				["pivot"] = v106,
				["to"] = CFrame.Angles(0, v_u_11(v100.DoorOpen or 105), 0)
			}
			table.insert(v129, v130)
		end
	end
end
local function v_u_166(p132, p133, p134, p135, p136) -- name: fill
	-- upvalues: (copy) v_u_18, (copy) v_u_5, (copy) v_u_2, (copy) v_u_11, (copy) v_u_83, (copy) v_u_37, (copy) v_u_10, (copy) v_u_4, (copy) v_u_36, (copy) v_u_25, (copy) v_u_6, (copy) v_u_29, (copy) v_u_131
	local v137 = v_u_18(p135.model, p135.scale or 1)
	local v138 = v_u_5.lights
	local v139 = 0
	for v140, v141 in v137 do
		local v142 = p134 * v141
		if v140 == "Switch" and p136.switch then
			local v143 = p132.plan.switches[p136.switch.index]
			v_u_2.switch(p132, p133, CFrame.new(v143.x, v143.y, v143.z) * CFrame.Angles(0, v_u_11(v143.yaw), 0), v143.index)
		elseif v140 == "VaultDoor" then
			v_u_83(p132, p133, p134, p135.model, v137)
		elseif v_u_37[v140] then
			if p136.dims.noStash then
				if v140 ~= "Floorboard" then
					continue
				end
				v_u_4.place(p133, v_u_37.Floorboard.kit, v142, {
					["only"] = nil,
					["name"] = "Boards",
					["only"] = {
						["Lid"] = true
					}
				})
			else
				v139 = v139 + 1
				v_u_10.stash(p132, p133, v142, v140, (("%*:stash"):format(p136.id)))
			end
		elseif v140 == "Sand" then
			v_u_36(v_u_25(p133, "Sand", v142))
		elseif v140 == "Glow" then
			local v144 = v138.coals
			local v145 = v_u_6.part(p133, "Coals", v142, Vector3.new(1.2, 0.3, 1.2), "ember", {
				["decor"] = true,
				["shadow"] = false
			})
			v_u_6.pointLight(v145, v144)
		elseif v140 == "Lamp" then
			local v146 = v138.tailLamp
			local v147 = v_u_6.part(p133, "TailLamp", v142, Vector3.new(0.5, 0.5, 0.3), "signalRed", {
				["decor"] = true,
				["shadow"] = false
			})
			v_u_6.pointLight(v147, v146)
		elseif v140 == "Beacon" then
			local v148 = v138.beacon
			local v149 = v_u_6.part(p133, "Beacon", v142, Vector3.new(0.6, 0.6, 0.6), "signalRed", {
				["decor"] = true,
				["shadow"] = false
			})
			v_u_6.pointLight(v149, v148)
		elseif string.match(v140, "^Lantern%d$") then
			local v150 = v138.lantern
			local v151 = v_u_6.part(p133, "Lantern", v142, Vector3.new(0.5, 0.8, 0.5), "lantern", {
				["decor"] = true,
				["shadow"] = false
			})
			v_u_6.pointLight(v151, v150)
		elseif string.match(v140, "^Trough%d$") then
			v_u_4.place(p133, "WaterTrough", v142)
		else
			if v140 ~= "Flag" then
				continue
			end
			local v152 = v_u_5.flag
			local v153 = v152.size
			local v154 = v_u_6.part
			local v155 = v_u_2.props(p133)
			local v156 = v142 * CFrame.Angles(0, 0, (v_u_11(-v152.lean))) * CFrame.new(v153[1] / 2, -v153[2] / 2, 0)
			local v157 = v153[1]
			local v158 = v153[2]
			local v159 = v153[3]
			v154(v155, "Flag", v156, Vector3.new(v157, v158, v159), "cloth", {
				["decor"] = true,
				["color"] = nil,
				["color"] = v152.color
			})
		end
	end
	local v160 = v139 <= 1
	local v161 = ("Sets/Dustwater: %* has more than one stash"):format(p136.id)
	assert(v160, v161)
	local v162 = v137.Gleam
	local v163 = v137.Shaft
	if v162 then
		local v164 = p134 * v162
		local v165 = v_u_6.part(p133, "Gleam", v164, Vector3.new(0.1, 0.1, 0.1), "ink", {
			["decor"] = true,
			["transparency"] = 1,
			["shadow"] = false
		})
		v_u_29(v165)
		if v163 then
			v_u_6.attach(v165, "Shaft", p134 * v163)
		end
	end
	if p135.mover then
		v_u_131(p132, p133, p134, p135, ("%*:%*"):format(p136.id, p135.mover), v137)
	end
end
local function v_u_186(p167, p168) -- name: groupsOf
	-- upvalues: (copy) v_u_9
	if not v_u_9.has(p167) then
		return nil
	end
	local v169 = v_u_9.data(p167)
	local v170 = v169.class == "structure_large" and 60 or 40
	local v171 = {}
	local v172 = 0
	for _, v173 in v169.parts do
		local v174 = #(v173.prims or {})
		if v174 <= 0 or p168 and p168[v173.name] then
			continue
		end
		local v175 = {
			["name"] = v173.name,
			["n"] = v174
		}
		table.insert(v171, v175)
		v172 = v172 + v174
	end
	if v172 <= v170 then
		return nil
	end
	table.sort(v171, function(p176, p177)
		if p176.n == p177.n then
			return p176.name < p177.name
		else
			return p176.n > p177.n
		end
	end)
	local v178 = {}
	for _, v179 in v171 do
		local v180 = false
		for _, v181 in v178 do
			if v181.n + v179.n > v170 then
				continue
			end
			v181.names[v179.name] = true
			v181.n = v181.n + v179.n
			v180 = true
		end
		if v180 then
			break
		end
		local v182 = {
			["names"] = {
				[v179.name] = true
			},
			["n"] = v179.n
		}
		table.insert(v178, v182)
	end
	local v183 = {}
	for _, v184 in v178 do
		local v185 = v184.names
		table.insert(v183, v185)
	end
	return v183
end
function v_u_10.place(p187, p188, p189, p190) -- name: place
	-- upvalues: (copy) v_u_2, (copy) v_u_186, (copy) v_u_4, (copy) v_u_166
	local v191 = {}
	for _, v192 in p190.dims.place do
		local v193 = v_u_2.at(p189, v192.lx or 0, v192.ly or 0, v192.lz or 0, v192.yaw)
		local v194 = v192.mover == "mound" and {
			["Mound"] = true
		} or ((v192.mover == "door" or v192.mover == "seal") and {
			["Door"] = true
		} or nil)
		local v195 = {
			["scale"] = v192.scale
		}
		local v196 = v192.decor
		local v197
		if v196 == nil then
			v197 = nil
		else
			v197 = {}
			for _, v198 in v196 do
				v197[v198] = true
			end
		end
		v195.decor = v197
		local v199 = v192.solid
		local v200
		if v199 == nil then
			v200 = nil
		else
			v200 = {}
			for _, v201 in v199 do
				v200[v201] = true
			end
		end
		v195.solid = v200
		v195.except = v194
		local v202 = nil
		local v203 = v_u_186(v192.model, v194)
		if v203 == nil then
			v202 = v_u_4.place(p188, v192.model, v193, v195)
		else
			for _, v204 in v203 do
				local v205 = table.clone(v195)
				v205.only = v204
				v205.except = nil
				v202 = v202 or v_u_4.place(p188, v192.model, v193, v205)
			end
		end
		local v206 = ("no Meshes/Data for %*"):format(v192.model)
		assert(v202, v206)
		v_u_166(p187, p188, v193, v192, p190)
		table.insert(v191, {
			["place"] = v192,
			["model"] = v202,
			["frame"] = v193
		})
	end
	return v191
end
function v_u_10.paneFrames(p207, p208) -- name: paneFrames
	-- upvalues: (copy) v_u_2, (copy) v_u_9, (copy) v_u_18
	local v209 = {}
	for _, v210 in p207 do
		local v211 = p208[v210.id]
		local v212 = v210.dims
		if v212 then
			v212 = v210.dims.place
		end
		if v211 == nil or v212 == nil then
			continue
		end
		local v213 = v_u_2.origin(v211)
		for _, v214 in v212 do
			if not v_u_9.has(v214.model) then
				continue
			end
			local v215 = v214.model
			local v216 = v_u_9.data(v215).meta or {}
			local v217 = v_u_18(v214.model, v214.scale or 1)
			for v218 = 1, 99 do
				local v219 = v217[("Glass%*"):format(v218)]
				if v219 == nil then
					break
				end
				local v220 = v216[("Glass%*Size"):format(v218)] or { 4, 7 }
				local v221 = {
					["id"] = ("glass:%*"):format(#v209 + 1),
					["landmark"] = v210.id,
					["frame"] = v_u_2.at(v213, v214.lx or 0, v214.ly or 0, v214.lz or 0, v214.yaw) * v219,
					["width"] = v220[1],
					["height"] = v220[2]
				}
				table.insert(v209, v221)
			end
		end
	end
	return v209
end
function v_u_10.panes(p222, p223) -- name: panes
	-- upvalues: (copy) v_u_10, (copy) v_u_8, (copy) v_u_6
	local v224 = v_u_10.paneFrames(p223.cfg.landmarks, p223.landmarks)
	if #v224 == 0 then
		return 0
	end
	local v225 = v_u_8.glass.look
	local v226 = v_u_6.model("Glass", p222)
	for _, v227 in v224 do
		local v228 = v_u_6.part
		local v229 = v227.id
		local v230 = v227.frame
		local v231 = v227.width
		local v232 = v227.height
		local v233 = v225.thickness
		local v234 = v228(v226, v229, v230, Vector3.new(v231, v232, v233), "glass", {
			["collide"] = true,
			["query"] = true,
			["shadow"] = false,
			["color"] = nil,
			["material"] = nil,
			["transparency"] = nil,
			["color"] = v225.color,
			["material"] = v225.material,
			["transparency"] = v225.transparency
		})
		v234.Reflectance = v225.reflectance
		v234.CanTouch = false
		v234:SetAttribute("GlassKind", "wall")
		v234:SetAttribute("GlassId", v227.id)
		v234:SetAttribute("Landmark", v227.landmark)
		v234:AddTag(v_u_8.glass.tag)
	end
	return #v224
end
return v_u_10