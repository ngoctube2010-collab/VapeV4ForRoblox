local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Common)
local v_u_3 = require(v1.Shared.Sets.Construct.Kit)
require(v1.Shared.Logic.MapGen.Plan)
require(v1.Shared.Logic.MapGen.Types)
local v4 = {}
local v_u_5 = Vector3.new
local v_u_6 = math.rad
local v_u_7 = Font.new("rbxasset://fonts/families/Oswald.json", Enum.FontWeight.Bold)
local v_u_8 = {
	["decor"] = true,
	["shadow"] = false
}
local function v_u_15(p9) -- name: sectionsOf
	local v10 = {}
	local v11 = p9.cfg.eggs
	if type(v11) == "table" then
		local v12 = v11.ids
		if type(v12) == "table" then
			for _, v13 in v11.ids do
				local v14 = v11[v13]
				if type(v14) ~= "table" then
					continue
				end
				v10[v13] = v14
			end
			return v10
		end
	end
	return v10
end
local function v_u_27(p16, p17, p18, p19, p20, p21, p22) -- name: lamp
	-- upvalues: (copy) v_u_3, (copy) v_u_8
	local v23 = v_u_3.part
	local v24 = v_u_8
	local v25 = not v24 and {} or table.clone(v24)
	v25.color = p22
	v25.material = "SmoothPlastic"
	local v26 = v23(p16, p17, p18, p19, "lampOff", v25)
	v26:SetAttribute("EggLamp", p20)
	v26:SetAttribute("Egg", p21)
	v_u_3.pointLight(v26, {
		["color"] = nil,
		["range"] = 8,
		["brightness"] = 1.4,
		["color"] = p22
	}).Enabled = false
	return v26
end
local function v_u_34(p28, p29, p30, p31, p32) -- name: words
	-- upvalues: (copy) v_u_7
	local v33 = Instance.new("TextLabel")
	v33.Name = "Text"
	v33.BackgroundTransparency = 1
	v33.Position = UDim2.fromScale(0.06, p31)
	v33.Size = UDim2.fromScale(0.88, p32)
	v33.FontFace = v_u_7
	v33.TextScaled = true
	v33.TextColor3 = Color3.fromHex(p30)
	v33.Text = p29
	v33.Parent = p28
end
local function v_u_57(p35, p36, p37, p38) -- name: gate
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_8
	local v39 = v_u_3.model(p36, p35)
	local v40 = p38.w
	local v41 = p38.h
	local v42 = p38.d
	local v43 = p38.leaf or -1
	local v44 = {
		["color"] = p38.color,
		["material"] = "SmoothPlastic"
	}
	for v45, v46 in { 0.175, v40 - 0.175 } do
		v_u_3.part(v39, ("Stile%*"):format(v45), p37 * CFrame.new(v43 * v46, v41 / 2, 0), v_u_5(0.35, v41, v42), "iron", v44)
	end
	for v47, v48 in { 0.3, v41 * 0.5, v41 - 0.25 } do
		v_u_3.part(v39, ("Rail%*"):format(v47), p37 * CFrame.new(v43 * v40 / 2, v48, 0), v_u_5(v40 - 0.7, 0.5, v42 - 0.04), "iron", v44)
	end
	local v49 = v40 - 0.7
	for v50 = 1, 5 do
		local v51 = 0.35 + v49 * v50 / 6
		v_u_3.part(v39, ("Bar%*"):format(v50), p37 * CFrame.new(v43 * v51, v41 / 2, 0), v_u_5(0.3, v41 - 0.2, v42), "iron", v44)
	end
	local v52 = p38.lockIn and 1 or -1
	local v53 = v_u_3.part
	local v54 = p37 * CFrame.new(v43 * (v40 - 0.75), v41 * 0.5, v52 * (v42 / 2 + 0.14))
	local v55 = v_u_8
	local v56 = not v55 and {} or table.clone(v55)
	v56.color = "#8C7440"
	v56.material = "SmoothPlastic"
	v53(v39, "Lock", v54, Vector3.new(0.7, 0.9, 0.28), "iron", v56)
	return v39
end
local function v_u_69(p58, p59, p60, p61) -- name: sealGate
	-- upvalues: (copy) v_u_2, (copy) v_u_57, (copy) v_u_6
	local v62 = p61.gate
	local v63 = v62.at
	local v64 = v_u_2.at(p60, v63[1], v63[2], v63[3], v63[4])
	local v65 = v_u_57(p59, "EggGate", v64, v62)
	local v66 = p58.movers
	local v67 = {
		["id"] = nil,
		["kind"] = "seal",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = nil,
		["sound"] = nil,
		["id"] = p61.door.movers[1],
		["model"] = v65,
		["pivot"] = v64
	}
	local v68
	if v62.slide then
		v68 = CFrame.new(v62.slide, 0, 0)
	else
		v68 = CFrame.Angles(0, v_u_6(v62.open), 0)
	end
	v67.to = v68
	v67.seconds = v62.seconds
	v67.sound = v62.sound
	table.insert(v66, v67)
end
local function v_u_81(p70, p71) -- name: ticks
	local v72 = Enum.NormalId.Left
	local v73 = Instance.new("SurfaceGui")
	v73.Name = "Ink"
	v73.Face = v72
	v73.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	v73.PixelsPerStud = 50
	v73.LightInfluence = 1
	v73.MaxDistance = 140
	v73.ResetOnSpawn = false
	v73.Parent = p70
	v73.Name = "Dial"
	local v74 = Color3.fromHex(p71)
	for v75 = 0, 11 do
		local v76 = v75 * 3.141592653589793 / 6
		local v77 = v75 % 3 == 0
		local v78 = Instance.new("Frame")
		v78.Name = ("Tick%*"):format(v75)
		v78.AnchorPoint = Vector2.new(0.5, 0.5)
		v78.BorderSizePixel = 0
		v78.BackgroundColor3 = v74
		local v79
		if v77 then
			v79 = UDim2.fromScale(0.07, 0.15)
		else
			v79 = UDim2.fromScale(0.035, 0.1)
		end
		v78.Size = v79
		local v80 = v77 and 0.375 or 0.4
		v78.Position = UDim2.fromScale(v80 * math.sin(v76) + 0.5, 0.5 - v80 * math.cos(v76))
		v78.Rotation = math.deg(v76)
		v78.Parent = v73
	end
end
local function v_u_98(p82, p83, p84, p85, p86, p87, p88) -- name: hand
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_8
	local v89 = p85.length + p85.tail
	local v90 = p84 * CFrame.new(0, 0, -p85.out)
	local v91 = v_u_3.part
	local v92 = p83 == 1 and "HourHand" or "MinuteHand"
	local v93 = v90 * CFrame.new(0, (p85.length - p85.tail) / 2, 0)
	local v94 = v_u_5(p85.width, v89, p88)
	local v95 = v_u_8
	local v96 = not v95 and {} or table.clone(v95)
	v96.color = p86
	v96.material = "SmoothPlastic"
	local v97 = v91(p82, v92, v93, v94, "ink", v96)
	v97.PivotOffset = CFrame.new(0, -(p85.length - p85.tail) / 2, 0)
	v97:SetAttribute("EggDial", p83)
	v97:SetAttribute("Egg", p87)
	return v97
end
local function v_u_129(p99, p100, p101, p102, p103, p104) -- name: crank
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_5, (copy) v_u_34, (copy) v_u_8, (copy) v_u_27
	local v105 = p102.at
	local v106 = v_u_2.at(p101, v105[1], v105[2], v105[3], v105[4])
	local v107 = p103.plate
	local v108 = p103.colors
	local v109 = v_u_3.part(p99, ("CrankPlate%*"):format(p100), v106 * CFrame.new(0, 0, v107[3] / 2), v_u_5(v107[1], v107[2], v107[3]), "iron", {
		["color"] = v108.plate,
		["material"] = "SmoothPlastic"
	})
	local v110 = v_u_34
	local v111 = Enum.NormalId.Front
	local v112 = Instance.new("SurfaceGui")
	v112.Name = "Ink"
	v112.Face = v111
	v112.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	v112.PixelsPerStud = 50
	v112.LightInfluence = 1
	v112.MaxDistance = 140
	v112.ResetOnSpawn = false
	v112.Parent = v109
	v110(v112, p102.label, v108.label, 0.5 - p103.labelY / v107[2] - 0.08, 0.16)
	local v113 = v106 * CFrame.new(0, p103.wheelY, -p103.wheelDepth / 2 - 0.01) * CFrame.Angles(1.5707963267948966, 0, 0)
	local v114 = v_u_3.cylinder
	local v115 = ("CrankWheel%*"):format(p100)
	local v116 = p103.wheelDepth
	local v117 = p103.wheel
	local v118 = v108.wheel
	local v119 = {
		["collide"] = false,
		["query"] = false,
		["shadow"] = false
	}
	local v120 = not v119 and {} or table.clone(v119)
	v120.color = v118
	v120.material = "SmoothPlastic"
	local v121 = v114(p99, v115, v113, v116, v117, "iron", v120)
	v121:SetAttribute("EggCrank", p100)
	v121:SetAttribute("Egg", p104.id)
	local v122 = v_u_3.cylinder
	local v123 = ("CrankKnob%*"):format(p100)
	local v124 = v106 * CFrame.new(0, p103.wheelY + p103.wheel / 2 - p103.knob, -p103.wheelDepth - 0.22) * CFrame.Angles(1.5707963267948966, 0, 0)
	local v125 = p103.knob
	local v126 = v108.knob
	local v127 = v_u_8
	local v128 = not v127 and {} or table.clone(v127)
	v128.color = v126
	v128.material = "SmoothPlastic"
	v122(p99, v123, v124, 0.42, v125, "ink", v128):SetAttribute("CrankOf", p100)
	v_u_27(p99, ("CrankLamp%*"):format(p100), v106 * CFrame.new(0, p103.lampY, -0.09), v_u_5(p103.lamp, p103.lamp, 0.16), p100, p104.id, p104.lamps.off)
end
local v_u_190 = {
	["skylights"] = function(p130, p131, p132, p133) -- name: skylights
		-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_5, (copy) v_u_8, (copy) v_u_27, (copy) v_u_69
		local v134 = v_u_2.props(p131)
		local v135 = p133.bar
		local v136 = p133.lamps
		local v137 = p133.glass
		local v138 = v_u_2.at(p132, v135.at[1], v135.at[2], v135.at[3], v135.at[4])
		local v139 = v135.size
		v_u_3.part(v134, "LampBar", v138, v_u_5(v139[1], v139[2], v139[3]), "steel", {
			["color"] = v135.color,
			["material"] = "SmoothPlastic"
		})
		local v140 = -(v139[3] / 2)
		for v141, v142 in v135.lenses do
			local v143 = v_u_3.part
			local v144 = ("LampHood%*"):format(v141)
			local v145 = v138 * CFrame.new(v142, 0, v140 - 0.04)
			local v146 = v_u_5(v135.rim, v135.rim, 0.08)
			local v147 = v137.colors[v141]
			local v148 = v_u_8
			local v149 = not v148 and {} or table.clone(v148)
			v149.color = v147
			v149.material = "SmoothPlastic"
			v143(v134, v144, v145, v146, "steel", v149)
			v_u_27(v134, ("Lamp%*"):format(v141), v138 * CFrame.new(v142, 0, v140 - 0.15), v_u_5(v135.lens, v135.lens, 0.16), v141, p133.id, v136.off)
		end
		v_u_69(p130, p131, p132, p133)
	end,
	["clock"] = function(p150, p151, p152, p153) -- name: clock
		-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_8, (copy) v_u_81, (copy) v_u_98, (copy) v_u_5, (copy) v_u_34, (copy) v_u_129, (copy) v_u_69
		local v154 = v_u_2.props(p151)
		local v155 = p153.clock
		local v156 = v155.colors
		local v157 = v155.at
		local v158 = v_u_2.at(p152, v157[1], v157[2], v157[3], v157[4])
		local v159 = CFrame.Angles(1.5707963267948966, 0, 0)
		v_u_3.cylinder(v154, "ClockCase", v158 * CFrame.new(0, 0, v155.back) * v159, v155.depth, v155.case, "iron", {
			["color"] = v156.case,
			["material"] = "SmoothPlastic"
		})
		local v160 = v155.back - v155.depth / 2
		local v161 = v_u_3.cylinder
		local v162 = v158 * CFrame.new(0, 0, v160 - 0.005 - 0.03) * v159
		local v163 = v155.face
		local v164 = v156.face
		local v165 = v_u_8
		local v166 = not v165 and {} or table.clone(v165)
		v166.color = v164
		v166.material = "SmoothPlastic"
		v_u_81(v161(v154, "ClockFace", v162, 0.06, v163, "polymer", v166), v156.ink)
		local v167 = v160 - 0.005 - 0.06
		local v168 = 0
		for v169, v170 in v155.hands do
			v_u_98(v154, v169, v158 * CFrame.new(0, 0, v167), v170, v156.hand, p153.id, 0.06)
			local v171 = v170.out
			v168 = math.max(v168, v171)
		end
		local v172 = v_u_3.cylinder
		local v173 = v158 * CFrame.new(0, 0, v167 - v168 - 0.03 - 0.005 - 0.05) * v159
		local v174 = v155.cap
		local v175 = v156.hand
		local v176 = v_u_8
		local v177 = not v176 and {} or table.clone(v176)
		v177.color = v175
		v177.material = "SmoothPlastic"
		v172(v154, "ClockCap", v173, 0.1, v174, "ink", v177)
		local v178 = v155.plinth
		v_u_3.part(v154, "ClockPlinth", v_u_2.at(p152, v155.plinthAt[1], v155.plinthAt[2], v157[3], v157[4]), v_u_5(v178[1], v178[2], v178[3]), "iron", {
			["color"] = v156.case,
			["material"] = "SmoothPlastic"
		})
		local v179 = v155.card
		local v180 = v_u_3.part(v154, "ClockSign", v_u_2.at(p152, v155.cardAt[1], v155.cardAt[2], v157[3], v157[4]), v_u_5(v179[1], v179[2], v179[3]), "iron", {
			["color"] = v156.case,
			["material"] = "SmoothPlastic"
		})
		local v181 = v_u_34
		local v182 = Enum.NormalId.Front
		local v183 = Instance.new("SurfaceGui")
		v183.Name = "Ink"
		v183.Face = v182
		v183.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
		v183.PixelsPerStud = 50
		v183.LightInfluence = 1
		v183.MaxDistance = 140
		v183.ResetOnSpawn = false
		v183.Parent = v180
		v181(v183, v155.sign, v156.sign, 0.1, 0.8)
		for v184, v185 in p153.cranks do
			v_u_129(v154, v184, p152, v185, p153.crank, p153)
		end
		v_u_69(p150, p151, p152, p153)
		local v186 = p153.bars
		local v187 = v186.y1 - v186.y0
		for v188, v189 in v186.lzs do
			v_u_3.part(v154, ("WindowBar%*"):format(v188), v_u_2.at(p152, v186.lx, v186.y0 + v187 / 2, v189), v_u_5(v186.d, v187, v186.w), "iron", {
				["color"] = v186.color,
				["material"] = "SmoothPlastic"
			})
		end
	end
}
function v4.build(p191, p192, p193, p194) -- name: build
	-- upvalues: (copy) v_u_2, (copy) v_u_15, (copy) v_u_190
	local v195 = v_u_2.origin(p193)
	for v196, v197 in v_u_15(p191.plan) do
		local v198 = v_u_190[v197.kind or v196]
		if not v198 or v197.landmark ~= p194.id then
			continue
		end
		v198(p191, p192, v195, v197)
	end
end
function v4.stains(p199) -- name: stains
	-- upvalues: (copy) v_u_15
	local v200 = {}
	for v201, v202 in v_u_15(p199) do
		local v203 = v202.glass
		if type(v203) ~= "table" then
			continue
		end
		local v204 = v202.landmark
		if type(v204) ~= "string" then
			continue
		end
		local v205 = v200[v202.landmark] or {}
		for v206, v207 in v203.sockets do
			v205[("%*:%*"):format(v203.model, v207)] = {
				["id"] = v201,
				["n"] = v206,
				["color"] = v203.colors[v206],
				["transparency"] = v203.transparency,
				["light"] = v203.light
			}
		end
		v200[v202.landmark] = v205
	end
	return v200
end
function v4.stain(p208, p209) -- name: stain
	-- upvalues: (copy) v_u_3
	p209.Color = v_u_3.color(p208.color)
	if p208.transparency then
		p209.Transparency = p208.transparency
	end
	p209:SetAttribute("EggPane", p208.n)
	p209:SetAttribute("Egg", p208.id)
	local v210 = p208.light
	local v211 = Instance.new("SurfaceLight")
	v211.Name = "Stain"
	v211.Face = Enum.NormalId.Back
	v211.Color = v_u_3.color(v210.colors[p208.n])
	v211.Range = v210.range
	v211.Brightness = v210.brightness
	v211.Angle = v210.angle
	v211.Shadows = false
	v211.Parent = p209
end
return v4