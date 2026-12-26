local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("RunService")
local v_u_3 = require(v1.Shared.Models.CardChests)
local v_u_4 = require(v1.Shared.Config.Cards)
local v_u_5 = require(v1.Shared.Logic.ChestMotion)
local v_u_6 = require(v1.Shared.Meshes.MeshFactory)
local v_u_7 = require(v1.Shared.Util.Sandbox)
local v_u_8 = require(v1.Shared.Util.Trove)
local v_u_9 = require(v1.Client.Quality)
local v10 = {}
local v_u_11 = v_u_4.ui.chest.model
local v_u_12 = v_u_11.view
local v_u_13 = {
	["worn"] = true,
	["iron"] = true,
	["gilded"] = true,
	["construct"] = true
}
local v_u_14 = {}
local v_u_15 = nil
local v_u_16 = 0
local function v_u_26(p17) -- name: tick
	-- upvalues: (ref) v_u_16, (copy) v_u_11, (copy) v_u_9, (copy) v_u_14
	v_u_16 = v_u_16 + p17
	local v18 = v_u_16 >= 0.03333333333333333
	if v18 then
		v_u_16 = 0
	end
	local v19 = v_u_11.animated[v_u_9.tier()] or 1
	local v20 = 0
	for v21 = #v_u_14, 1, -1 do
		local v_u_22 = v_u_14[v21]
		v_u_22.t = v_u_22.t + p17
		if not v18 then
			continue
		end
		local v_u_23 = v_u_22.poses
		if v_u_23 then
			v_u_23 = v20 < v19
		end
		if v_u_23 then
			v20 = v20 + 1
		end
		local v24, v25 = pcall(function()
			-- upvalues: (copy) v_u_22, (copy) v_u_23
			v_u_22.breathe(v_u_22.t, v_u_23)
		end)
		if v24 then
			continue
		end
		warn((("[ChestView] an idle frame failed: %*"):format(v25)))
	end
end
function v10.idling() -- name: idling
	-- upvalues: (copy) v_u_14
	return #v_u_14
end
function v10.new(p27, p_u_28) -- name: new
	-- upvalues: (copy) v_u_8, (copy) v_u_13, (copy) v_u_12, (copy) v_u_9, (copy) v_u_11, (copy) v_u_5, (copy) v_u_3, (copy) v_u_7, (copy) v_u_6, (copy) v_u_14, (ref) v_u_15, (copy) v_u_4, (copy) v_u_2, (copy) v_u_26
	local v_u_29 = v_u_8.new()
	local v30 = p_u_28.z or p27.ZIndex + 1
	local v31 = p_u_28.overscan or 1
	local v_u_32 = math.max(1, v31)
	local v_u_33 = p_u_28.tier
	local v_u_34 = p_u_28.source
	local v35 = v_u_33
	local v_u_36 = v_u_34 == "crate" and "crate" or (not v_u_13[v35] and "worn" or v35)
	local v_u_37 = v_u_12.fov
	local v_u_38 = v_u_9.tier() == "High" and true or v_u_9.tier() == "Mid"
	local v_u_39
	if p_u_28.still == true then
		v_u_39 = false
	else
		v_u_39 = v_u_38
	end
	local v40 = Instance.new("Frame")
	v40.Name = "ChestView"
	v40.BackgroundTransparency = 1
	v40.BorderSizePixel = 0
	v40.Size = UDim2.fromOffset(p_u_28.size, p_u_28.size)
	v40.ZIndex = v30
	v_u_29:Add(v40)
	local v_u_41 = {}
	local v_u_42 = {}
	local v_u_43 = 0
	local v_u_44 = 0
	local v_u_45
	if p_u_28.glow == false then
		v_u_45 = nil
	else
		v_u_45 = Instance.new("Frame")
		v_u_45.Name = "Glow"
		v_u_45.BackgroundTransparency = 1
		v_u_45.AnchorPoint = Vector2.new(0.5, 0.5)
		v_u_45.Position = UDim2.fromScale(0.5, 0.52)
		v_u_45.Size = UDim2.fromScale(1.3, 1.3)
		v_u_45.ZIndex = v30
		v_u_45.Parent = v40
	end
	local function v_u_51(p46, p47, p48) -- name: disc
		local v49 = Instance.new("Frame")
		v49.BorderSizePixel = 0
		v49.AnchorPoint = Vector2.new(0.5, 0.5)
		v49.Position = UDim2.fromScale(0.5, 0.5)
		v49.Size = UDim2.fromScale(p47, p47)
		v49.ZIndex = p46.ZIndex
		v49.BackgroundTransparency = 1
		if p48 then
			v49.BackgroundColor3 = p48
		end
		local v50 = Instance.new("UICorner")
		v50.CornerRadius = UDim.new(0.5, 0)
		v50.Parent = v49
		v49.Parent = p46
		return v49
	end
	local function v_u_66(p52) -- name: glowAt
		-- upvalues: (ref) v_u_44, (ref) v_u_11, (ref) v_u_36, (ref) v_u_45, (copy) v_u_41, (ref) v_u_43, (copy) v_u_42
		v_u_44 = p52
		local v53 = v_u_11.glows[v_u_36]
		if v_u_45 == nil then
			return
		elseif v53 ~= nil then
			local v54 = math.clamp(p52, 0, 1)
			local v55 = v53.alpha * (1 - v54 * 0.5)
			local v56 = math.clamp(v55, 0.05, 1)
			local v57 = #v_u_41
			local v58 = v57 * (v57 + 1) / 2
			local v59 = Color3.fromHex(v53.color)
			for v60, v61 in v_u_41 do
				v61.BackgroundColor3 = v59
				local v62 = v56 ^ (v60 / v58)
				v61.BackgroundTransparency = v62 + (1 - v62) * v_u_43
			end
			for v63, v64 in v_u_42 do
				local v65 = 1 - (v54 * 0.25 + 0.1) * (v63 / #v_u_42)
				v64.BackgroundTransparency = v65 + (1 - v65) * v_u_43
			end
		end
	end
	local function v_u_84() -- name: drawGlow
		-- upvalues: (copy) v_u_41, (copy) v_u_42, (ref) v_u_45, (ref) v_u_11, (ref) v_u_36, (copy) v_u_38, (copy) v_u_51, (copy) v_u_66, (ref) v_u_44
		for _, v67 in v_u_41 do
			v67:Destroy()
		end
		for _, v68 in v_u_42 do
			v68:Destroy()
		end
		local v69 = v_u_41
		table.clear(v69)
		local v70 = v_u_42
		table.clear(v70)
		local v71 = v_u_45
		local v72 = v_u_11.glows[v_u_36]
		if v71 ~= nil and v72 ~= nil then
			local v73
			if v_u_38 then
				v73 = v_u_11.rings
			else
				local v74 = v_u_11.rings // 3
				v73 = math.max(4, v74)
			end
			for v75 = 1, v73 do
				local v76 = v_u_41
				local v77 = v_u_51
				local v78 = (v75 - 1) * 0.7
				local v79 = v73 - 1
				local v80 = v77(v71, 1 - v78 / math.max(1, v79), nil)
				table.insert(v76, v80)
			end
			if v72.core then
				for v81 = 1, 4 do
					local v82 = v_u_42
					local v83 = v_u_51(v71, 0.42 - v81 * 0.07, Color3.fromHex(v72.core))
					table.insert(v82, v83)
				end
			end
			v_u_66(v_u_44)
		end
	end
	local v_u_85 = Instance.new("ViewportFrame")
	v_u_85.Name = "Viewport"
	v_u_85.BackgroundTransparency = 1
	v_u_85.AnchorPoint = Vector2.new(0.5, 0.5)
	local v_u_86
	if v_u_32 > 1 then
		local v87 = p_u_28.lift or 0
		local v88 = (v_u_32 - 1) / 2
		v_u_86 = math.clamp(v87, 0, v88)
	else
		v_u_86 = 0
	end
	v_u_85.Position = UDim2.fromScale(0.5, 0.5 - v_u_86)
	v_u_85.Size = UDim2.fromScale(v_u_32, v_u_32)
	v_u_85.ZIndex = v30 + 1
	v_u_85.Ambient = Color3.fromHex(v_u_12.ambient)
	v_u_85.LightColor = Color3.fromHex(v_u_12.light)
	local v89 = v_u_12.direction
	local v90 = v89[1]
	local v91 = v89[2]
	local v92 = v89[3]
	v_u_85.LightDirection = Vector3.new(v90, v91, v92).Unit
	v_u_85.Parent = v40
	local v_u_93 = Instance.new("Camera")
	local v94 = math.rad(v_u_37) / 2
	local v95 = v_u_32 * math.tan(v94)
	local v96 = math.atan(v95) * 2
	v_u_93.FieldOfView = math.deg(v96)
	v_u_93.Parent = v_u_85
	v_u_85.CurrentCamera = v_u_93
	local v_u_97 = nil
	local v_u_98 = v_u_5.rest()
	local v_u_99 = true
	local v_u_100 = 0
	local v_u_101 = nil
	local function v_u_109() -- name: place
		-- upvalues: (ref) v_u_97, (ref) v_u_3, (copy) v_u_37, (copy) p_u_28, (copy) v_u_86, (copy) v_u_32, (copy) v_u_93
		local v102 = v_u_97
		if v102 ~= nil then
			local v103, v104 = v_u_3.view(v102, v_u_37, {
				["own"] = p_u_28.own,
				["elev"] = p_u_28.elev,
				["fill"] = p_u_28.fill
			})
			local v105 = v_u_86 / v_u_32 * 2
			local v106 = v_u_93.FieldOfView
			local v107 = math.rad(v106) / 2
			local v108 = v105 * math.tan(v107) * v104
			v_u_93.CFrame = v103 * CFrame.new(0, v108, 0)
		end
	end
	local function v112(p110) -- name: apply
		-- upvalues: (ref) v_u_98, (ref) v_u_97, (ref) v_u_3, (copy) v_u_66, (ref) v_u_5
		v_u_98 = p110
		local v111 = v_u_97
		if v111 then
			v_u_3.pose(v111, p110)
		end
		v_u_66(v_u_5.glow(p110))
	end
	local function v_u_129() -- name: build
		-- upvalues: (ref) v_u_100, (ref) v_u_3, (ref) v_u_36, (copy) v_u_39, (ref) v_u_97, (copy) v_u_85, (copy) v_u_109, (ref) v_u_98, (copy) v_u_66, (ref) v_u_5, (ref) v_u_7, (ref) v_u_6, (ref) v_u_99
		v_u_100 = v_u_100 + 1
		local v_u_113 = v_u_100
		local v114 = {
			["light"] = v_u_39
		}
		local v115 = v_u_3.build(v_u_36, nil, v114)
		local v116 = v_u_97
		v_u_97 = v115
		v115.Parent = v_u_85
		if v116 then
			v116:Destroy()
		end
		v_u_109()
		local v117 = v_u_98
		v_u_98 = v117
		local v118 = v_u_97
		if v118 then
			v_u_3.pose(v118, v117)
		end
		v_u_66(v_u_5.glow(v117))
		if v115:GetAttribute("Mesh") ~= true then
			local v119 = v_u_3.name(v_u_36)
			if v_u_7.studio() and v_u_6.has(v119) then
				task.spawn(function()
					-- upvalues: (ref) v_u_3, (ref) v_u_36, (ref) v_u_39, (ref) v_u_99, (ref) v_u_100, (copy) v_u_113, (ref) v_u_97, (ref) v_u_85, (ref) v_u_109, (ref) v_u_98, (ref) v_u_66, (ref) v_u_5
					local v120 = v_u_3.detailed
					local v121 = v_u_36
					local v122 = {
						["light"] = v_u_39
					}
					local v123, v124, v125 = pcall(v120, v121, nil, v122)
					if v123 then
						if v_u_99 and (v_u_100 == v_u_113 and v125) then
							local v126 = v_u_97
							v_u_97 = v124
							v124.Parent = v_u_85
							if v126 then
								v126:Destroy()
							end
							v_u_109()
							local v127 = v_u_98
							v_u_98 = v127
							local v128 = v_u_97
							if v128 then
								v_u_3.pose(v128, v127)
							end
							v_u_66(v_u_5.glow(v127))
						else
							v124:Destroy()
						end
					else
						return
					end
				end)
			end
		end
	end
	v_u_29:Connect(v_u_6.Ready, function(p130)
		-- upvalues: (ref) v_u_97, (ref) v_u_99, (ref) v_u_3, (ref) v_u_36, (copy) v_u_129
		local v131 = v_u_97
		if v_u_99 and (v131 and (v131:GetAttribute("Mesh") ~= true and p130 == v_u_3.name(v_u_36))) then
			v_u_129()
		end
	end)
	v_u_29:Add(function()
		-- upvalues: (ref) v_u_99, (ref) v_u_101, (ref) v_u_14, (ref) v_u_15, (ref) v_u_97
		v_u_99 = false
		local v132 = v_u_101
		if v132 then
			v_u_101 = nil
			local v133 = table.find(v_u_14, v132)
			if v133 then
				table.remove(v_u_14, v133)
			end
			local v134 = v_u_15
			if #v_u_14 == 0 and v134 then
				v134:Disconnect()
				v_u_15 = nil
			end
		end
		local v135 = v_u_97
		v_u_97 = nil
		if v135 then
			v135:Destroy()
		end
	end)
	v_u_84()
	v_u_129()
	v40.Parent = p27
	return {
		["root"] = v40,
		["glow"] = v_u_45,
		["viewport"] = v_u_85,
		["set"] = function(p136, p137) -- name: set
			-- upvalues: (ref) v_u_33, (ref) v_u_34, (ref) v_u_36, (ref) v_u_13, (copy) v_u_84, (copy) v_u_129
			v_u_33 = p136
			v_u_34 = p137
			local v138 = v_u_36
			v_u_36 = p137 == "crate" and "crate" or (not v_u_13[p136] and "worn" or p136)
			if v_u_36 ~= v138 then
				v_u_84()
				v_u_129()
			end
		end,
		["setOpen"] = function(p139) -- name: setOpen
			-- upvalues: (ref) v_u_5, (ref) v_u_36, (ref) v_u_98, (ref) v_u_97, (ref) v_u_3, (copy) v_u_66
			local v140
			if p139 then
				v140 = v_u_5.opened(v_u_36)
			else
				v140 = v_u_5.rest()
			end
			v_u_98 = v140
			local v141 = v_u_97
			if v141 then
				v_u_3.pose(v141, v140)
			end
			v_u_66(v_u_5.glow(v140))
		end,
		["setLid"] = function(p142) -- name: setLid
			-- upvalues: (ref) v_u_5, (ref) v_u_36, (ref) v_u_98, (ref) v_u_97, (ref) v_u_3, (copy) v_u_66
			local v143 = v_u_5.cracked(v_u_36, p142)
			v_u_98 = v143
			local v144 = v_u_97
			if v144 then
				v_u_3.pose(v144, v143)
			end
			v_u_66(v_u_5.glow(v143))
		end,
		["mouth"] = function() -- name: mouth
			-- upvalues: (ref) v_u_97, (ref) v_u_3, (copy) v_u_93, (copy) v_u_32, (copy) v_u_86
			local v145 = v_u_97
			if v145 == nil then
				return Vector2.new(0.5, 0.5)
			end
			local v146 = v_u_3.mouth(v145, v_u_93.CFrame, v_u_93.FieldOfView)
			return Vector2.new(0.5 - v_u_32 / 2 + v146.X * v_u_32, 0.5 - v_u_86 - v_u_32 / 2 + v146.Y * v_u_32)
		end,
		["setIdle"] = function(p147, p148) -- name: setIdle
			-- upvalues: (ref) v_u_101, (ref) v_u_14, (ref) v_u_15, (ref) v_u_45, (ref) v_u_99, (ref) v_u_4, (ref) v_u_5, (ref) v_u_36, (ref) v_u_98, (ref) v_u_97, (ref) v_u_3, (copy) v_u_66, (ref) v_u_2, (ref) v_u_26
			local v149 = v_u_101
			if v149 then
				v_u_101 = nil
				local v150 = table.find(v_u_14, v149)
				if v150 then
					table.remove(v_u_14, v150)
				end
				local v151 = v_u_15
				if #v_u_14 == 0 and v151 then
					v151:Disconnect()
					v_u_15 = nil
				end
				local v152 = v_u_45
				if v152 then
					v152.Size = UDim2.fromScale(1.3, 1.3)
				end
			end
			if p147 and v_u_99 then
				local v_u_153 = v_u_4.ui.chest.reveal.bob.periodS
				local v_u_154 = v_u_5.rest()
				local v162 = {
					["t"] = 0,
					["poses"] = nil,
					["breathe"] = nil,
					["poses"] = p148 ~= true,
					["breathe"] = function(p155, p156) -- name: breathe
						-- upvalues: (ref) v_u_45, (copy) v_u_153, (ref) v_u_5, (copy) v_u_154, (ref) v_u_36, (ref) v_u_98, (ref) v_u_97, (ref) v_u_3, (ref) v_u_66
						local v157 = v_u_45
						if v157 then
							local v158 = p155 * 2 * 3.141592653589793 / v_u_153
							local v159 = math.sin(v158) * 0.08 + 1.3
							v157.Size = UDim2.fromScale(v159, v159)
						end
						if p156 then
							local v160 = v_u_5.idleInto(v_u_154, v_u_36, p155)
							v_u_98 = v160
							local v161 = v_u_97
							if v161 then
								v_u_3.pose(v161, v160)
							end
							v_u_66(v_u_5.glow(v160))
						end
					end
				}
				v_u_101 = v162
				local v163 = v_u_14
				table.insert(v163, v162)
				if v_u_15 == nil then
					v_u_15 = v_u_2.Heartbeat:Connect(v_u_26)
				end
			end
		end,
		["at"] = function(p164, p165, p166) -- name: at
			-- upvalues: (ref) v_u_5, (ref) v_u_36, (ref) v_u_98, (ref) v_u_97, (ref) v_u_3, (copy) v_u_66
			local v167 = v_u_5.at(v_u_36, p164, p165, p166)
			v_u_98 = v167
			local v168 = v_u_97
			if v168 then
				v_u_3.pose(v168, v167)
			end
			v_u_66(v_u_5.glow(v167))
			return v167
		end,
		["pose"] = v112,
		["glowAt"] = v_u_66,
		["setFade"] = function(p169) -- name: setFade
			-- upvalues: (ref) v_u_43, (copy) v_u_85, (copy) v_u_66, (ref) v_u_44
			v_u_43 = math.clamp(p169, 0, 1)
			v_u_85.ImageTransparency = v_u_43
			v_u_66(v_u_44)
		end,
		["tier"] = function() -- name: tier
			-- upvalues: (ref) v_u_33
			return v_u_33
		end,
		["look"] = function() -- name: look
			-- upvalues: (ref) v_u_36
			return v_u_36
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (copy) v_u_29
			v_u_29:Clean()
		end
	}
end
return v10