local v1 = script.Parent.Parent
local v_u_2 = require(v1.Config.Items)
local v3 = require(v1.Config.Viewmodel)
local v_u_4 = require(script.Parent.ItemRig)
local v_u_5 = require(v1.Meshes.MeshFactory)
local v_u_6 = require(script.Builders)
local v_u_7 = require(script.Looks)
local v_u_8 = {
	["Ready"] = v_u_5.Ready,
	["POINT"] = CFrame.Angles(1.5707963267948966, 0, 0)
}
local v_u_9 = v3.icon
local v_u_10 = {}
local v_u_11 = {}
local function v_u_22(p12, p13, p14, p_u_15) -- name: primPart
	local v16
	if p12 == "Wedge" then
		v16 = Instance.new("WedgePart")
	else
		v16 = Instance.new("Part")
		if p12 == "Ball" then
			v16.Shape = Enum.PartType.Ball
		elseif p12 == "Cylinder" then
			v16.Shape = Enum.PartType.Cylinder
		end
	end
	local v17 = p13[1]
	local v18 = p13[2]
	local v19 = p13[3]
	v16.Size = Vector3.new(v17, v18, v19)
	v16.Color = Color3.fromHex(p14)
	local v20
	if p_u_15 == nil then
		v20 = nil
	else
		local v21
		v21, v20 = pcall(function()
			-- upvalues: (copy) p_u_15
			return Enum.Material[p_u_15]
		end)
		if not v21 then
			v20 = nil
		end
	end
	v16.Material = v20 or Enum.Material.SmoothPlastic
	v16.TopSurface = Enum.SurfaceType.Smooth
	v16.BottomSurface = Enum.SurfaceType.Smooth
	return v16
end
function v_u_8.source(p23) -- name: source
	-- upvalues: (copy) v_u_2, (copy) v_u_5, (copy) v_u_6
	local v24 = v_u_2.def(p23)
	if v24 then
		p23 = v24.model
	end
	if v_u_5.has(p23) then
		return "mesh", p23
	elseif v_u_6[p23] then
		return "builder", p23
	else
		return nil, p23
	end
end
function v_u_8.has(p25) -- name: has
	-- upvalues: (copy) v_u_8
	return v_u_8.source(p25) ~= nil
end
function v_u_8.meta(p26) -- name: meta
	-- upvalues: (copy) v_u_8, (copy) v_u_5
	local v27, v28 = v_u_8.source(p26)
	if v27 == "mesh" and v28 then
		return v_u_5.data(v28).meta
	else
		return nil
	end
end
local function v_u_50(p29, p30) -- name: addAccents
	-- upvalues: (copy) v_u_22, (copy) v_u_4
	local v31 = p30.accents
	if v31 then
		for _, v32 in v31 do
			local v33 = v32.along
			if v33 then
				for v34 = 1, #p29.frameParts do
					local v35 = p29.frameParts[v34]
					if v35.Name ~= v33 then
						continue
					end
					local v36 = p29.frameRest[v34]
					local v37 = v32.depth or 0
					local v38 = v_u_22(v32.shape, { v32.size[1], v35.Size.Y * (v32.share or 1), v32.size[3] }, v32.color, v32.material)
					v38.Name = "Accent"
					local v39 = v36 * CFrame.new(0, 0, -v35.Size.Z / 2 - v32.size[3] / 2 + v37)
					v38.CFrame = v39
					v_u_4.addPart(p29, v38, v39)
				end
			else
				local v40 = v_u_22(v32.shape, v32.size, v32.color, v32.material)
				v40.Name = "Accent"
				local v41 = v32.at or { 0, 0, 0 }
				local v42 = v32.rot
				local v43 = CFrame.new(v41[1], v41[2], v41[3])
				if v42 then
					local v44 = CFrame.Angles
					local v45 = v42[1]
					local v46 = math.rad(v45)
					local v47 = v42[2]
					local v48 = math.rad(v47)
					local v49 = v42[3]
					v43 = v43 * v44(v46, v48, (math.rad(v49)))
				end
				v40.CFrame = v43
				v_u_4.addPart(p29, v40, v43)
			end
		end
	end
end
local function v_u_57(p51, p52, p53, p54) -- name: addLight
	-- upvalues: (copy) v_u_4
	local v55 = Instance.new("Part")
	v55.Name = p52.socket
	v55.Size = Vector3.new(0.05, 0.05, 0.05)
	v55.Transparency = 1
	v55.CFrame = p53
	v_u_4.addPart(p51, v55, p53, p54)
	local v56 = Instance.new(p52.class)
	v56.Color = Color3.fromHex(p52.color)
	v56.Brightness = p52.brightness
	v56.Shadows = false
	v56.Range = p52.range
	if v56:IsA("SpotLight") or v56:IsA("SurfaceLight") then
		v56.Angle = p52.angle or v56.Angle
		v56.Face = Enum.NormalId.Front
	end
	v56.Parent = v55
end
local function v_u_110(p58, p59) -- name: buildBuilder
	-- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_22, (copy) v_u_57
	local v60 = v_u_6[p59]
	local v61 = v_u_4.new(p58)
	for _, v62 in v60.joints or {} do
		local v63 = v62.pivot
		local v64 = v62.rot
		local v65 = CFrame.new(v63[1], v63[2], v63[3])
		if v64 then
			local v66 = CFrame.Angles
			local v67 = v64[1]
			local v68 = math.rad(v67)
			local v69 = v64[2]
			local v70 = math.rad(v69)
			local v71 = v64[3]
			v65 = v65 * v66(v68, v70, (math.rad(v71)))
		end
		local v72 = v62.parent
		if v72 then
			v65 = v_u_4.restFrame(v61, v72):Inverse() * v65
		end
		v_u_4.addJoint(v61, v62.name, v72, v65)
	end
	for v73, v74 in v60.prims do
		local v75 = v74.at
		local v76 = v74.rot
		local v77 = CFrame.new(v75[1], v75[2], v75[3])
		if v76 then
			local v78 = CFrame.Angles
			local v79 = v76[1]
			local v80 = math.rad(v79)
			local v81 = v76[2]
			local v82 = math.rad(v81)
			local v83 = v76[3]
			v77 = v77 * v78(v80, v82, (math.rad(v83)))
		end
		local v84 = v_u_22(v74.shape, v74.size, v74.color, v74.material)
		v84.Name = v74.name or (v74.joint or p59)
		v84.CFrame = v77
		if v74.joint then
			v84:SetAttribute("Prim", v73)
		end
		v_u_4.addPart(v61, v84, v77, v74.joint)
	end
	for v85, v86 in v60.sockets do
		local v87 = v_u_4.setSocket
		local v88 = v86.at
		local v89 = v86.rot
		local v90 = CFrame.new(v88[1], v88[2], v88[3])
		if v89 then
			local v91 = CFrame.Angles
			local v92 = v89[1]
			local v93 = math.rad(v92)
			local v94 = v89[2]
			local v95 = math.rad(v94)
			local v96 = v89[3]
			v90 = v90 * v91(v93, v95, (math.rad(v96)))
		end
		v87(v61, v85, v90, v86.joint)
	end
	for _, v97 in v60.lights or {} do
		local v98 = v60.sockets[v97.socket]
		local v99 = ("%*: light on a missing socket %*"):format(p59, v97.socket)
		assert(v98, v99)
		local v100 = v_u_57
		local v101 = v98.at
		local v102 = v98.rot
		local v103 = CFrame.new(v101[1], v101[2], v101[3])
		if v102 then
			local v104 = CFrame.Angles
			local v105 = v102[1]
			local v106 = math.rad(v105)
			local v107 = v102[2]
			local v108 = math.rad(v107)
			local v109 = v102[3]
			v103 = v103 * v104(v106, v108, (math.rad(v109)))
		end
		v100(v61, v97, v103, v98.joint)
	end
	v61.model.WorldPivot = CFrame.identity
	return v61
end
local function v_u_121(p111) -- name: fallback
	-- upvalues: (copy) v_u_10, (copy) v_u_4
	local v112 = ("none:%*"):format(p111)
	local v113 = ("no model for item %*: drawn as a grey box"):format(p111)
	if not v_u_10[v112] then
		v_u_10[v112] = true
		warn((("[ItemModels] %*"):format(v113)))
	end
	local v114 = v_u_4.new(p111)
	local v115 = { 0.4, 0.4, 1.6 }
	local v116 = Instance.new("Part")
	local v117 = v115[1]
	local v118 = v115[2]
	local v119 = v115[3]
	v116.Size = Vector3.new(v117, v118, v119)
	v116.Color = Color3.fromHex("8C8A84")
	v116.Material = nil or Enum.Material.SmoothPlastic
	v116.TopSurface = Enum.SurfaceType.Smooth
	v116.BottomSurface = Enum.SurfaceType.Smooth
	v116.Name = "Missing"
	local v120 = CFrame.new(0, 0.3, -0.6)
	v116.CFrame = v120
	v_u_4.addPart(v114, v116, v120)
	v_u_4.setSocket(v114, "Grip", CFrame.identity)
	v114.model.WorldPivot = CFrame.identity
	return v114
end
function v_u_8.rig(p122) -- name: rig
	-- upvalues: (copy) v_u_8, (copy) v_u_110, (copy) v_u_7, (copy) v_u_5, (copy) v_u_50, (copy) v_u_4, (copy) v_u_57, (copy) v_u_10, (copy) v_u_121
	local v123, v124 = v_u_8.source(p122)
	if v123 == "builder" and v124 then
		return v_u_110(p122, v124)
	end
	if v123 ~= "mesh" or not v124 then
		return v_u_121(p122)
	end
	local v125 = v_u_7.of(p122, v124)
	local v126
	if v125 then
		local v127 = {}
		for v128, v_u_129 in v125.materials or {} do
			local v130
			if v_u_129 == nil then
				v130 = nil
			else
				local v131
				v131, v130 = pcall(function()
					-- upvalues: (copy) v_u_129
					return Enum.Material[v_u_129]
				end)
				if not v131 then
					v130 = nil
				end
			end
			if not v130 then
				continue
			end
			v127[v128] = v130
		end
		v126 = {
			["palette"] = v125.palette,
			["materials"] = v127,
			["primitives"] = v_u_7.primitives(v125)
		}
	else
		v126 = nil
	end
	local v132 = v_u_5.rig(v124, v126)
	v132.id = p122
	v132.model.Name = p122
	if v125 then
		local v133 = v125.shades or {}
		for _, v134 in v132._parts do
			local v135 = v133[v134.Name]
			if not v135 then
				continue
			end
			local v136 = Color3.fromHex(v135)
			local v137 = v134.Color
			v134.Color = Color3.new(v137.R * v136.R, v137.G * v136.G, v137.B * v136.B)
		end
		v_u_50(v132, v125)
		for _, v138 in v125.lights or {} do
			local v139 = v132.sockets[v138.socket]
			local v140 = v_u_4.restSocket(v132, v138.socket)
			if v139 and v140 then
				v_u_57(v132, v138, v140, v139.joint)
			else
				local v141 = ("light:%*:%*"):format(v124, v138.socket)
				local v142 = ("%*: light on a missing socket %*"):format(v124, v138.socket)
				if v_u_10[v141] then
					continue
				end
				v_u_10[v141] = true
				warn((("[ItemModels] %*"):format(v142)))
			end
		end
	end
	return v132
end
function v_u_8.isMeshes(p143) -- name: isMeshes
	local v144 = p143._parts[1]
	local v145
	if v144 == nil then
		v145 = false
	else
		v145 = v144:IsA("MeshPart")
	end
	return v145
end
function v_u_8.uploaded(p146) -- name: uploaded
	-- upvalues: (copy) v_u_8, (copy) v_u_5, (copy) v_u_7
	local v147, v148 = v_u_8.source(p146)
	if v147 ~= "mesh" or v148 == nil then
		return false
	end
	local v149 = v_u_5.hasUploaded(v148)
	if v149 then
		v149 = not v_u_7.primitives(v_u_7.of(p146, v148))
	end
	return v149
end
function v_u_8.ready(p150) -- name: ready
	-- upvalues: (copy) v_u_8, (copy) v_u_5
	local v151, v152 = v_u_8.source(p150)
	return (v151 ~= "mesh" or v152 == nil) and true or (not v_u_8.uploaded(p150) or v_u_5.ready(v152))
end
function v_u_8.preload(p153) -- name: preload
	-- upvalues: (copy) v_u_8, (copy) v_u_5
	for _, v154 in p153 do
		local v155, v156 = v_u_8.source(v154)
		if v155 ~= "mesh" or not (v156 and v_u_8.uploaded(v154)) then
			continue
		end
		v_u_5.preload(v156)
	end
end
function v_u_8.preloadAll(p157) -- name: preloadAll
	-- upvalues: (copy) v_u_2, (copy) v_u_8, (copy) v_u_5
	local v158 = p157 or {}
	if p157 == nil then
		for _, v159 in v_u_2.list do
			local v160 = v159.id
			table.insert(v158, v160)
		end
	end
	local v161 = {}
	local v_u_162 = {}
	for _, v163 in v158 do
		local v164, v165 = v_u_8.source(v163)
		if v164 ~= "mesh" or (not v165 or (v161[v165] or not v_u_8.uploaded(v163))) then
			continue
		end
		v161[v165] = true
		table.insert(v_u_162, v165)
	end
	if #v_u_162 > 0 then
		task.defer(function()
			-- upvalues: (ref) v_u_5, (copy) v_u_162
			local v166 = v_u_5.preloadPerFrame
			local v167 = math.max(1, v166)
			for v168, v169 in v_u_162 do
				v_u_5.preload(v169)
				if v168 % v167 ~= 0 or v168 >= #v_u_162 then
					continue
				end
				task.wait()
			end
		end)
	end
	return v_u_162
end
local function v_u_171(p170) -- name: numbersFrame
	if #p170 == 3 then
		return CFrame.new(p170[1], p170[2], p170[3])
	else
		return CFrame.new(p170[1], p170[2], p170[3], p170[4], p170[5], p170[6], p170[7], p170[8], p170[9], p170[10], p170[11], p170[12]):Orthonormalize()
	end
end
local function v_u_195(p172, p173, p174, p175) -- name: mark
	-- upvalues: (copy) v_u_8, (copy) v_u_6, (copy) v_u_5, (copy) v_u_4
	local v176, v177 = v_u_8.source(p173)
	local v178
	if v176 == "builder" and v177 then
		v178 = v_u_6[v177]
	else
		v178 = nil
	end
	if v178 and v177 then
		p172:SetAttribute("ItemModel", v177)
		p172:SetAttribute("ItemFrame", not (p174 and v178.sockets[p174]) and "" or p174)
		return
	end
	if v176 ~= "mesh" or (not v177 or (not p175 or #v_u_5.data(v177).joints <= 0)) then
		if v176 == "mesh" and (v177 and p174 == "Base") then
			p172:SetAttribute("ItemModel", v177)
			p172:SetAttribute("ItemFrame", p174)
		end
		return
	end
	p172:SetAttribute("ItemModel", v177)
	local v179 = "ItemFrame"
	local v180
	if p174 then
		for _, v181 in v_u_5.data(v177).sockets do
			if v181.name ~= p174 then
				continue
			end
			v182 = v181.frame
		end
		local v182 = nil
		if v182 then
			p172:SetAttribute(v179, p174)
			for v191, v192 in p175.joints do
				v180 = v_u_4.restFrame(p175, v191)
				for v193, v194 in v192.parts do
					v194:SetAttribute("Joint", v191)
					v194:SetAttribute("Rest", v180 * v192.rest[v193])
				end
			end
		else
			p174 = ""
			p172:SetAttribute(v179, p174)
			for v191, v192 in p175.joints do
				v180 = v_u_4.restFrame(p175, v191)
				for v193, v194 in v192.parts do
					v194:SetAttribute("Joint", v191)
					v194:SetAttribute("Rest", v180 * v192.rest[v193])
				end
			end
		end
	else
		p174 = ""
		p172:SetAttribute(v179, p174)
		for v191, v192 in p175.joints do
			v180 = v_u_4.restFrame(p175, v191)
			for v193, v194 in v192.parts do
				v194:SetAttribute("Joint", v191)
				v194:SetAttribute("Rest", v180 * v192.rest[v193])
			end
		end
		return
	end
end
function v_u_8.build(p196) -- name: build
	-- upvalues: (copy) v_u_8, (copy) v_u_4, (copy) v_u_195
	local v197 = v_u_8.rig(p196)
	local v198 = v_u_4.restSocket(v197, "Grip") or CFrame.identity
	local v199 = v197.model
	local v200 = Instance.new("Part")
	v200.Name = "Grip"
	v200.Size = Vector3.new(0.05, 0.05, 0.05)
	v200.Transparency = 1
	v200.Anchored = true
	v200.CanCollide = false
	v200.CanQuery = false
	v200.CanTouch = false
	v200.CastShadow = false
	v200.Massless = true
	v200.CFrame = v198
	v200.Parent = v199
	v199.PrimaryPart = v200
	v199.WorldPivot = v198
	v_u_195(v199, p196, "Grip", v197)
	return v199
end
function v_u_8.worn(p201) -- name: worn
	-- upvalues: (copy) v_u_8
	local v202 = v_u_8.rig(p201)
	local v203 = CFrame.identity
	local v204 = v202.model
	local v205 = Instance.new("Part")
	v205.Name = "Attach"
	v205.Size = Vector3.new(0.05, 0.05, 0.05)
	v205.Transparency = 1
	v205.Anchored = true
	v205.CanCollide = false
	v205.CanQuery = false
	v205.CanTouch = false
	v205.CastShadow = false
	v205.Massless = true
	v205.CFrame = v203
	v205.Parent = v204
	v204.PrimaryPart = v205
	v204.WorldPivot = v203
	return v204
end
local function v_u_217(p206, p207) -- name: cornersIn
	local v208 = {}
	for v209, v210 in p206._parts do
		local v211 = p206._cframes[v209]
		local v212 = v210.Size / 2
		for _, v213 in { -1, 1 } do
			for _, v214 in { -1, 1 } do
				for _, v215 in { -1, 1 } do
					local v216 = v212 * Vector3.new(v213, v214, v215)
					table.insert(v208, p207:PointToObjectSpace(v211:PointToWorldSpace(v216)))
				end
			end
		end
	end
	return v208
end
local function v_u_245(p218) -- name: longAxis
	local v219 = #p218
	local v220 = 0
	local v221 = 0
	for _, v222 in p218 do
		v220 = v220 + v222.X
		v221 = v221 + v222.Y
	end
	local v223 = v220 / v219
	local v224 = v221 / v219
	local v225 = 0
	local v226 = 0
	local v227 = 0
	for _, v228 in p218 do
		local v229 = v228.X - v223
		local v230 = v228.Y - v224
		v225 = v225 + v229 * v229
		v226 = v226 + v230 * v230
		v227 = v227 + v229 * v230
	end
	local v231 = v227 * 2
	local v232 = v225 - v226
	local v233 = math.atan2(v231, v232) * 0.5
	local v234 = math.cos(v233)
	local v235 = math.sin(v233)
	local v236 = (1 / 0)
	local v237 = (-1 / 0)
	local v238 = (1 / 0)
	local v239 = (-1 / 0)
	for _, v240 in p218 do
		local v241 = v234 * v240.X + v235 * v240.Y
		local v242 = -v235 * v240.X + v234 * v240.Y
		v236 = math.min(v236, v241)
		v237 = math.max(v237, v241)
		v238 = math.min(v238, v242)
		v239 = math.max(v239, v242)
	end
	local v243 = v237 - v236
	local v244 = v239 - v238
	return v233, v243 / math.max(v244, 0.001)
end
function v_u_8.iconFit(p246) -- name: iconFit
	-- upvalues: (copy) v_u_11, (copy) v_u_8, (copy) v_u_2, (copy) v_u_9, (copy) v_u_217, (copy) v_u_245, (copy) v_u_4
	local v247 = v_u_11[p246]
	if v247 then
		return v247
	end
	local v248 = v_u_8.rig(p246)
	local v249 = v_u_2.def(p246)
	local v250 = v_u_9.yaws[p246]
	if not v250 then
		if v249 and v249.armour then
			v250 = v_u_9.wornYaw
		else
			v250 = v_u_9.yaw
		end
	end
	local v251 = CFrame.Angles(0, math.rad(v250), 0)
	local v252 = CFrame.Angles
	local v253 = v_u_9.pitch
	local v254 = v251 * v252(math.rad(v253), 0, 0)
	local v255 = v_u_217(v248, v254)
	local v256 = v_u_9.fit
	local v257, v258 = v_u_245(v255)
	if v_u_9.thinRatio <= v258 then
		v254 = v254 * CFrame.Angles(0, 0, v257 - 0.7853981633974483)
		v255 = v_u_217(v248, v254)
		v256 = v_u_9.thinFit
	end
	local v259 = (1 / 0)
	local v260 = (-1 / 0)
	local v261 = (1 / 0)
	local v262 = (-1 / 0)
	for _, v263 in v255 do
		local v264 = v263.X
		v259 = math.min(v259, v264)
		local v265 = v263.X
		v260 = math.max(v260, v265)
		local v266 = v263.Y
		v261 = math.min(v261, v266)
		local v267 = v263.Y
		v262 = math.max(v262, v267)
	end
	local v268 = (v259 + v260) / 2
	local v269 = (v261 + v262) / 2
	local v270 = v_u_9.fov / 2
	local v271 = math.rad(v270)
	local v272 = math.tan(v271) / v256
	local v273 = (-1 / 0)
	for _, v274 in v255 do
		local v275 = v274.X - v268
		local v276 = math.abs(v275)
		local v277 = v274.Y - v269
		local v278 = math.abs(v277)
		local v279 = math.max(v276, v278)
		local v280 = v274.Z + v279 / v272
		v273 = math.max(v273, v280)
	end
	local v281 = v_u_4.restSocket(v248, "Grip") or CFrame.identity
	v_u_4.destroy(v248)
	local v282 = v281:Inverse() * v254 * CFrame.new(v268, v269, v273)
	v_u_11[p246] = v282
	return v282
end
function v_u_8.iconFov() -- name: iconFov
	-- upvalues: (copy) v_u_9
	return v_u_9.fov
end
function v_u_8.model(p283) -- name: model
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_110, (copy) v_u_4, (copy) v_u_195, (copy) v_u_2
	if v_u_5.has(p283) or not v_u_6[p283] then
		local v284 = v_u_5.rig(p283)
		local v285 = v_u_4.restSocket(v284, "Grip") or CFrame.identity
		local v286 = v284.model
		local v287 = Instance.new("Part")
		v287.Name = "Grip"
		v287.Size = Vector3.new(0.05, 0.05, 0.05)
		v287.Transparency = 1
		v287.Anchored = true
		v287.CanCollide = false
		v287.CanQuery = false
		v287.CanTouch = false
		v287.CastShadow = false
		v287.Massless = true
		v287.CFrame = v285
		v287.Parent = v286
		v286.PrimaryPart = v287
		v286.WorldPivot = v285
		if v_u_2.def(p283) == nil then
			v_u_195(v286, p283, "Grip", v284)
		end
		return v286
	else
		local v288 = v_u_110(p283, p283)
		local v289 = v_u_4.restSocket(v288, "Grip") or CFrame.identity
		local v290 = v288.model
		local v291 = Instance.new("Part")
		v291.Name = "Grip"
		v291.Size = Vector3.new(0.05, 0.05, 0.05)
		v291.Transparency = 1
		v291.Anchored = true
		v291.CanCollide = false
		v291.CanQuery = false
		v291.CanTouch = false
		v291.CastShadow = false
		v291.Massless = true
		v291.CFrame = v289
		v291.Parent = v290
		v290.PrimaryPart = v291
		v290.WorldPivot = v289
		v_u_195(v290, p283, "Grip", v288)
		return v290
	end
end
function v_u_8.placed(p292) -- name: placed
	-- upvalues: (copy) v_u_8, (copy) v_u_6, (copy) v_u_5, (copy) v_u_4, (copy) v_u_10, (copy) v_u_195
	local v293, v294 = v_u_8.source(p292)
	local v295
	if v293 == "builder" and v294 then
		v295 = v_u_6[v294]
	else
		v295 = nil
	end
	local v296 = v_u_8.rig(p292)
	local v297, v298, v299, v300, v301, v302, v303
	if v295 then
		v297 = v295.place
		if v297 then
			v298 = v_u_4.restSocket(v296, v297)
		else
			v298 = nil
		end
		if v297 and v298 == nil then
			v299 = ("place:%*"):format(p292)
			v300 = ("%* has no %* socket: placed on its frame"):format(p292, v297)
			if not v_u_10[v299] then
				v_u_10[v299] = true
				warn((("[ItemModels] %*"):format(v300)))
			end
		end
		v301 = v298 or CFrame.identity
		v302 = v296.model
		v303 = Instance.new("Part")
		v303.Name = "Base"
		v303.Size = Vector3.new(0.05, 0.05, 0.05)
		v303.Transparency = 1
		v303.Anchored = true
		v303.CanCollide = false
		v303.CanQuery = false
		v303.CanTouch = false
		v303.CastShadow = false
		v303.Massless = true
		v303.CFrame = v301
		v303.Parent = v302
		v302.PrimaryPart = v303
		v302.WorldPivot = v301
		v_u_195(v302, p292, v297, v296)
		return v302
	else
		if v293 == "mesh" and v294 then
			for _, v304 in v_u_5.data(v294).sockets do
				if v304.name ~= "Base" then
					continue
				end
				v305 = v304.frame
			end
			local v305 = nil
			if v305 then
				v297 = "Base"
				if v297 then
					v298 = v_u_4.restSocket(v296, v297)
				else
					v298 = nil
				end
				if v297 and v298 == nil then
					v299 = ("place:%*"):format(p292)
					v300 = ("%* has no %* socket: placed on its frame"):format(p292, v297)
					if not v_u_10[v299] then
						v_u_10[v299] = true
						warn((("[ItemModels] %*"):format(v300)))
					end
				end
				v301 = v298 or CFrame.identity
				v302 = v296.model
				v303 = Instance.new("Part")
				v303.Name = "Base"
				v303.Size = Vector3.new(0.05, 0.05, 0.05)
				v303.Transparency = 1
				v303.Anchored = true
				v303.CanCollide = false
				v303.CanQuery = false
				v303.CanTouch = false
				v303.CastShadow = false
				v303.Massless = true
				v303.CFrame = v301
				v303.Parent = v302
				v302.PrimaryPart = v303
				v302.WorldPivot = v301
				v_u_195(v302, p292, v297, v296)
				return v302
			end
			v297 = nil
		else
			v297 = nil
		end
		if v297 then
			v298 = v_u_4.restSocket(v296, v297)
		else
			v298 = nil
		end
		if v297 and v298 == nil then
			v299 = ("place:%*"):format(p292)
			v300 = ("%* has no %* socket: placed on its frame"):format(p292, v297)
			if not v_u_10[v299] then
				v_u_10[v299] = true
				warn((("[ItemModels] %*"):format(v300)))
			end
		end
		v301 = v298 or CFrame.identity
		v302 = v296.model
		v303 = Instance.new("Part")
		v303.Name = "Base"
		v303.Size = Vector3.new(0.05, 0.05, 0.05)
		v303.Transparency = 1
		v303.Anchored = true
		v303.CanCollide = false
		v303.CanQuery = false
		v303.CanTouch = false
		v303.CastShadow = false
		v303.Massless = true
		v303.CFrame = v301
		v303.Parent = v302
		v302.PrimaryPart = v303
		v302.WorldPivot = v301
		v_u_195(v302, p292, v297, v296)
		return v302
	end
end
local v_u_306 = setmetatable({}, {
	["__mode"] = "k"
})
local v_u_307 = false
local function v_u_319(p308, p309) -- name: remesh
	-- upvalues: (copy) v_u_8
	if p308.Parent == nil then
		return false
	end
	local v310 = p308.PrimaryPart
	if v310 == nil then
		return false
	end
	local v311 = v_u_8.placed(p309.name)
	local v312 = v311.PrimaryPart
	if v312 ~= nil then
		for _, v313 in v311:GetDescendants() do
			if not v313:IsA("MeshPart") then
				continue
			end
			v314 = true
		end
		local v314 = false
		if v314 then
			local v315 = v310.CFrame
			local v316 = v312.CFrame:Inverse()
			for _, v317 in v311:GetChildren() do
				if v317 == v312 then
					continue
				end
				if v317:IsA("BasePart") then
					v317.CFrame = v315 * (v316 * v317.CFrame)
				end
				v317.Parent = p308
			end
			v311:Destroy()
			for _, v318 in p309.own do
				v318:Destroy()
			end
			if p309.after then
				p309.after(p308)
			end
			return true
		end
	end
	v311:Destroy()
	return false
end
function v_u_8.remeshPlaced(p320, p321, p322) -- name: remeshPlaced
	-- upvalues: (copy) v_u_8, (copy) v_u_306, (ref) v_u_307, (copy) v_u_319, (copy) v_u_10
	local v323, v324 = v_u_8.source(p321)
	if v323 == "mesh" and v324 ~= nil then
		for _, v325 in p320:GetDescendants() do
			if not v325:IsA("MeshPart") then
				continue
			end
			v326 = true
		end
		local v326 = false
		if not v326 and (v_u_8.uploaded(p321) and not v_u_8.ready(p321)) then
			local v327 = {}
			for _, v328 in p320:GetChildren() do
				if v328 == p320.PrimaryPart then
					continue
				end
				table.insert(v327, v328)
			end
			v_u_306[p320] = {
				["name"] = p321,
				["model"] = v324,
				["own"] = v327,
				["after"] = p322
			}
			if not v_u_307 then
				v_u_307 = true
				v_u_8.Ready:Connect(function(p329)
					-- upvalues: (ref) v_u_306, (ref) v_u_319, (ref) v_u_10
					for v330, v331 in v_u_306 do
						if v331.model ~= p329 then
							continue
						end
						v_u_306[v330] = nil
						local v332 = v_u_319
						local v333, v334 = pcall(v332, v330, v331)
						if v333 then
							continue
						end
						local v335 = ("remesh:%*"):format(p329)
						local v336 = ("%*: a placed model could not take its meshes: %*"):format(p329, v334)
						if v_u_10[v335] then
							continue
						end
						v_u_10[v335] = true
						warn((("[ItemModels] %*"):format(v336)))
					end
				end)
			end
			return true
		end
	end
	return false
end
function v_u_8.placedWaiting() -- name: placedWaiting
	-- upvalues: (copy) v_u_306
	local v337 = 0
	for v338 in v_u_306 do
		if v338.Parent == nil then
			continue
		end
		v337 = v337 + 1
	end
	return v337
end
local function v_u_344(p339, p340, p341) -- name: moveParts
	if #p340 > 0 and p339:IsDescendantOf(workspace) then
		workspace:BulkMoveTo(p340, p341, Enum.BulkMoveMode.FireCFrameChanged)
	else
		for v342, v343 in p340 do
			v343.CFrame = p341[v342]
		end
	end
end
local function v_u_372(p_u_345, p346, p347, p348) -- name: poseMesh
	-- upvalues: (copy) v_u_5, (copy) v_u_171, (copy) v_u_344
	local v349 = {}
	local v350 = {}
	local v351 = v_u_5.data(p346)
	local v352 = p_u_345:GetAttribute("ItemFrame")
	local v353
	if type(v352) == "string" and v352 ~= "" then
		for _, v354 in v_u_5.data(p346).sockets do
			if v354.name ~= v352 then
				continue
			end
			v353 = v354.frame
		end
		v353 = nil
	else
		v353 = nil
	end
	local v355
	if v353 then
		v355 = v_u_171(v353):Inverse()
	else
		v355 = CFrame.identity
	end
	local v356, v357 = pcall(function()
		-- upvalues: (copy) p_u_345
		return p_u_345:GetScale()
	end)
	local v358 = (not v356 or (type(v357) ~= "number" or v357 <= 0)) and 1 or v357
	local v359 = {}
	local v360 = {}
	for _, v361 in v351.joints do
		local v362
		if v361.parent then
			v362 = v359[v361.parent]
		else
			v362 = CFrame.identity
		end
		local v363
		if v361.parent then
			v363 = v360[v361.parent]
		else
			v363 = CFrame.identity
		end
		local v364 = v_u_171(v361.pivot)
		v359[v361.name] = v362 * v364
		v360[v361.name] = v363 * v364 * (p348[v361.name] or CFrame.identity)
	end
	local v365 = p347.CFrame
	for _, v366 in p_u_345:GetChildren() do
		if not v366:IsA("BasePart") then
			continue
		end
		local v367 = v366:GetAttribute("Joint")
		local v368 = v366:GetAttribute("Rest")
		if type(v367) ~= "string" or (typeof(v368) ~= "CFrame" or not v360[v367]) then
			continue
		end
		local v369 = v359[v367]:Inverse() * v368
		table.insert(v349, v366)
		local v370 = v355 * v360[v367] * v369
		if v358 ~= 1 then
			v370 = v370 - v370.Position + v370.Position * v358
		end
		local v371 = v365 * v370
		table.insert(v350, v371)
	end
	v_u_344(p_u_345, v349, v350)
	return v349, v350
end
function v_u_8.posePlaced(p373, p374) -- name: posePlaced
	-- upvalues: (copy) v_u_5, (copy) v_u_372
	local v375 = p373:GetAttribute("ItemModel")
	local v376 = p373.PrimaryPart
	if type(v375) == "string" and (v376 ~= nil and v_u_5.has(v375)) then
		return v_u_372(p373, v375, v376, p374)
	else
		return {}, {}
	end
end
local v_u_377 = v3.models
function v_u_8.trapJaws(p378) -- name: trapJaws
	-- upvalues: (copy) v_u_377
	local v379 = v_u_377.trap.shutDeg
	local v380 = math.rad(v379) * math.clamp(p378, 0, 1)
	return {
		["JawA"] = CFrame.Angles(v380, 0, 0),
		["JawB"] = CFrame.Angles(-v380, 0, 0)
	}
end
function v_u_8.droneJoints(p381, p382, p383) -- name: droneJoints
	-- upvalues: (copy) v_u_377
	local v384 = v_u_377.drone
	local v385 = 6.283185307179586 * v384.rotorRevPerS * p381
	local v386 = p383 or {}
	for v387, v388 in v384.rotorPhases do
		v386[v387] = CFrame.Angles(0, v385 + v388, 0)
	end
	local v389 = v384.clawOpenDeg
	local v390 = math.rad(v389) * math.clamp(p382, 0, 1)
	v386.ClawL = CFrame.Angles(0, 0, -v390)
	v386.ClawR = CFrame.Angles(0, 0, v390)
	return v386
end
return v_u_8