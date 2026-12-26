local v_u_1 = require("../../Config/Lobby")
local v_u_2 = require("../../Logic/LobbyLayout")
local v_u_3 = require("../../Logic/WardGeometry")
local v_u_4 = {}
local v_u_5 = {}
local v_u_6 = 0
function v_u_4.color(p7) -- name: color
	-- upvalues: (copy) v_u_5
	local v8 = v_u_5[p7]
	if v8 then
		return v8
	end
	local v9 = Color3.fromHex(p7)
	v_u_5[p7] = v9
	return v9
end
function v_u_4.over(p10, p11, p12) -- name: over
	-- upvalues: (copy) v_u_4
	local v13 = v_u_4.color(p10):Lerp(v_u_4.color(p11), p12)
	local v14 = string.format
	local v15 = v13.R * 255
	local v16 = math.round(v15)
	local v17 = v13.G * 255
	local v18 = math.round(v17)
	local v19 = v13.B * 255
	return v14("#%02X%02X%02X", v16, v18, (math.round(v19)))
end
function v_u_4.v3(p20) -- name: v3
	local v21 = p20.x
	local v22 = p20.y
	local v23 = p20.z
	return Vector3.new(v21, v22, v23)
end
function v_u_4.count() -- name: count
	-- upvalues: (ref) v_u_6
	return v_u_6
end
function v_u_4.reset() -- name: reset
	-- upvalues: (ref) v_u_6
	v_u_6 = 0
end
function v_u_4.add(p24) -- name: add
	-- upvalues: (ref) v_u_6
	v_u_6 = v_u_6 + p24
end
function v_u_4.try(p_u_25, p_u_26, p_u_27) -- name: try
	pcall(function()
		-- upvalues: (copy) p_u_25, (copy) p_u_26, (copy) p_u_27
		p_u_25[p_u_26] = p_u_27
	end)
end
function v_u_4.tag(p28, p29) -- name: tag
	p28:AddTag(p29)
end
function v_u_4.folder(p30, p31) -- name: folder
	local v32 = Instance.new("Folder")
	v32.Name = p31
	v32.Parent = p30
	return v32
end
function v_u_4.model(p33, p34) -- name: model
	local v35 = Instance.new("Model")
	v35.Name = p34
	v35.Parent = p33
	return v35
end
local function v_u_42(p36, p37, p38, p39, p40) -- name: finish
	-- upvalues: (copy) v_u_4, (ref) v_u_6
	local v41 = (not p40 or p40.collide == nil) and true or p40.collide
	p36.Name = p37
	p36.Anchored = true
	p36.CanCollide = v41
	p36.CanTouch = false
	p36.CanQuery = v41
	if p40 and p40.shadow ~= nil then
		v41 = p40.shadow
	end
	p36.CastShadow = v41
	p36.Color = v_u_4.color(p38)
	p36.Material = Enum.Material[p39]
	p36.TopSurface = Enum.SurfaceType.Smooth
	p36.BottomSurface = Enum.SurfaceType.Smooth
	if p40 and p40.transparency then
		p36.Transparency = p40.transparency
	end
	if p40 and p40.reflectance then
		p36.Reflectance = p40.reflectance
	end
	v_u_6 = v_u_6 + 1
end
function v_u_4.block(p43, p44, p45, p46, p47, p48, p49) -- name: block
	-- upvalues: (copy) v_u_42
	local v50 = Instance.new("Part")
	v50.Size = p46
	v50.CFrame = p45
	v_u_42(v50, p44, p47, p48 or "SmoothPlastic", p49)
	v50.Parent = p43
	return v50
end
function v_u_4.box(p51, p52, p53, p54, p55, p56) -- name: box
	-- upvalues: (copy) v_u_4
	return v_u_4.block(p51, p52, CFrame.new(v_u_4.v3(p53.at)), v_u_4.v3(p53.size), p54, p55, p56)
end
function v_u_4.cylinder(p57, p58, p59, p60, p61, p62, p63, p64) -- name: cylinder
	-- upvalues: (copy) v_u_42
	local v65 = Instance.new("Part")
	v65.Shape = Enum.PartType.Cylinder
	v65.Size = Vector3.new(p60, p61, p61)
	v65.CFrame = p59
	v_u_42(v65, p58, p62, p63 or "SmoothPlastic", p64)
	v65.Parent = p57
	return v65
end
local v_u_66 = CFrame.Angles(0, 0, 1.5707963267948966)
function v_u_4.disc(p67, p68, p69, p70, p71, p72, p73, p74) -- name: disc
	-- upvalues: (copy) v_u_4, (copy) v_u_66
	return v_u_4.cylinder(p67, p68, p69 * v_u_66, p70, p71, p72, p73, p74)
end
function v_u_4.neon(p75, p76, p77, p78, p79, p80) -- name: neon
	-- upvalues: (copy) v_u_4
	return v_u_4.block(p75, p76, p77, p78, p79, "Neon", {
		["collide"] = false,
		["shadow"] = false,
		["transparency"] = nil,
		["transparency"] = p80
	})
end
function v_u_4.light(p81, p82, p83, p84, p85) -- name: light
	-- upvalues: (copy) v_u_4
	local v86 = Instance.new(p82)
	v86.Color = v_u_4.color(p83)
	v86.Brightness = p84
	v86.Shadows = false
	v86.Range = p85
	v86.Parent = p81
	return v86
end
function v_u_4.ward(p87, p88, p89, p90, p91) -- name: ward
	-- upvalues: (copy) v_u_4, (copy) v_u_3
	local v92 = v_u_4.model(p87, "Ward")
	for v93, v94 in v_u_3.rects() do
		local v95 = (v94.x + v94.w / 2 - 0.5) * p89
		local v96 = (0.5 - (v94.y + v94.h / 2)) * p89
		local v97 = v_u_4.block
		local v98 = v_u_3.strokes[v93].name
		local v99 = p88 * CFrame.new(v95, v96, 0)
		local v100 = v94.w * p89
		local v101 = v94.h * p89
		v97(v92, v98, v99, Vector3.new(v100, v101, p91), p90, "SmoothPlastic", {
			["collide"] = false,
			["shadow"] = false
		})
	end
	return v92
end
function v_u_4.band(p102, p103, p104, p105, p106, p107) -- name: band
	-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_1
	local v108 = v_u_4.model(p102, p103)
	local v109 = p107.thickness or 0.1
	local v110 = p107.collide == nil and true or p107.collide
	local v111 = p107.coverHeight or 0
	local v112 = 2 * v109 + 0.05
	local v113 = math.max(v111, v112)
	local v114 = p107.cover
	local v115 = v_u_2.overflow(p107.stripe) + 0.05
	local v116 = math.max(v114, v115)
	v_u_4.block(v108, "Backing", p104 * CFrame.new(0, v109 / 2, 0), Vector3.new(p105, v109, p106), v_u_1.colors.hazardInk, "SmoothPlastic", {
		["collide"] = nil,
		["shadow"] = false,
		["collide"] = v110
	})
	local v117 = v_u_2.stripeLength(p106, p107.stripe)
	for v118, v119 in v_u_2.stripes(p105, p106, p107.stripe) do
		local v120 = v_u_4.block
		local v121 = ("Stripe%*"):format(v118)
		local v122 = p104 * CFrame.new(v119 - p105 / 2, v109 * 1.5, 0) * CFrame.Angles(0, 0.7853981633974483, 0)
		local v123 = p107.stripe
		v120(v108, v121, v122, Vector3.new(v123, v109, v117), v_u_1.colors.hazard, "SmoothPlastic", {
			["collide"] = false,
			["shadow"] = false
		})
	end
	for _, v124 in { -1, 1 } do
		v_u_4.block(v108, v124 < 0 and "CoverA" or "CoverB", p104 * CFrame.new(0, v113 / 2, v124 * (p106 / 2 + v116 / 2)), Vector3.new(p105, v113, v116), p107.coverColor, p107.coverMaterial or "Metal", {
			["collide"] = v110
		})
	end
	return v108
end
function v_u_4.surface(p125, p126, p127) -- name: surface
	return CFrame.fromMatrix(p125, p126, p127)
end
function v_u_4.facing(p128, p129) -- name: facing
	local v130 = -p129.Unit
	local v131 = (Vector3.new(0, 1, 0)):Cross(v130)
	local v132 = (v131.Magnitude < 1e-6 and Vector3.new(1, 0, 0) or v131).Unit
	return CFrame.fromMatrix(p128, v132, v130:Cross(v132), v130)
end
return v_u_4