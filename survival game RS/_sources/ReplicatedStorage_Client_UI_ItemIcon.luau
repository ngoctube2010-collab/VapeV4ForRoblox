local v_u_1 = game:GetService("ContentProvider")
local v2 = game:GetService("ReplicatedStorage")
local v3 = require(v2.Shared.Config.Hud)
local v_u_4 = require(script.Parent.Create)
local v_u_5 = require(script.Parent.IconFit)
local v_u_6 = require(v2.Shared.Config.ItemIcons)
local v_u_7 = require(v2.Shared.Models.Items)
local v_u_8 = require(v2.Shared.Config.Items)
local v_u_9 = require(script.Parent.Theme)
local v10 = {}
local v_u_11 = v3.icon
local v_u_12 = Color3.fromHex(v_u_11.ambient)
local v_u_13 = Color3.fromHex(v_u_11.light)
local v14 = v_u_11.lightDirection[1]
local v15 = v_u_11.lightDirection[2]
local v16 = v_u_11.lightDirection[3]
local v_u_17 = Vector3.new(v14, v15, v16).Unit
local v18 = v_u_11.fov
local v19 = math.rad(v18) / 2
local v_u_20 = math.tan(v19)
local v_u_21 = {}
local v_u_22 = {}
local v_u_23 = 0
local v_u_24 = 0
local v_u_25 = 0
local v_u_26 = 0
local v_u_27 = {}
local v_u_28 = false
local function v_u_34(p29) -- name: rendered
	-- upvalues: (copy) v_u_6, (copy) v_u_27
	local v30 = v_u_6.of(p29)
	if v30 == nil then
		return nil
	end
	local v31 = v_u_6.sheets[v30.sheet] or 0
	if v31 == 0 or v_u_27[v31] ~= "loaded" then
		return nil
	end
	local v32 = v_u_6.halos[v30.sheet] or 0
	local v33 = v_u_6.cell
	return {
		["sheet"] = v31,
		["halo"] = (v32 == 0 or v_u_27[v32] ~= "loaded") and 0 or v32,
		["offset"] = Vector2.new(v30.at[1] * v33, v30.at[2] * v33),
		["size"] = Vector2.new(v33, v33)
	}
end
local function v_u_43(p35, p36) -- name: corners
	local v37 = p36 / 2
	local v38 = {}
	for _, v39 in { -1, 1 } do
		for _, v40 in { -1, 1 } do
			for _, v41 in { -1, 1 } do
				local v42 = (p35 * CFrame.new(v37.X * v39, v37.Y * v40, v37.Z * v41)).Position
				table.insert(v38, v42)
			end
		end
	end
	return v38
end
local function v_u_63(p44, p45, p46, p47) -- name: viewOf
	-- upvalues: (copy) v_u_7, (copy) v_u_5, (copy) v_u_11
	local v48 = p46.Position
	local v49 = p45:GetPivot() * v_u_7.iconFit(p44)
	local v50, v51, _, v52 = v_u_5.shape({ p47.X, p47.Y, p47.Z }, v_u_11.longRatio, v_u_11.flatRatio)
	if v50 == "solid" then
		return CFrame.lookAt(v48, v48 + v49.LookVector, v49.UpVector), false
	end
	local v53
	if v51 == 1 then
		v53 = p46.RightVector
	elseif v51 == 2 then
		v53 = p46.UpVector
	else
		v53 = p46.LookVector
	end
	if v53:Dot(v49.LookVector) < 0 then
		v53 = -v53
	end
	local v54
	if v52 == 1 then
		v54 = p46.RightVector
	elseif v52 == 2 then
		v54 = p46.UpVector
	else
		v54 = p46.LookVector
	end
	if v50 == "flat" then
		local v55 = CFrame.fromAxisAngle
		local v56 = v_u_11.flatTilt
		local v57 = v55(v54, (math.rad(v56))) * v53
		return CFrame.lookAt(v48, v48 + v57, v54), false
	end
	local v58 = p45:GetPivot()
	local v59 = v54:Dot(v58.UpVector)
	if math.abs(v59) < 0.5 then
		v59 = v54:Dot(v58.LookVector)
	end
	if v59 < 0 then
		v54 = -v54
	end
	local v60 = CFrame.fromAxisAngle
	local v61 = v_u_11.faceTilt
	local v62 = v60(v54, (math.rad(v61))) * v53
	return CFrame.lookAt(v48, v48 + v62, v54) * CFrame.Angles(0, 0, 0.7853981633974483), true
end
local function v_u_93(p64, p65) -- name: fit
	-- upvalues: (copy) v_u_63, (copy) v_u_43, (copy) v_u_5, (copy) v_u_11, (copy) v_u_8, (copy) v_u_20
	local v66, v67 = p65:GetBoundingBox()
	local v68 = v66.Position
	local v69, v70 = v_u_63(p64, p65, v66, v67)
	local v71 = v_u_43(v66, v67)
	local v72
	if v70 then
		v72 = v70
	else
		v72 = v70
		local v73 = {}
		for _, v74 in v71 do
			local v75 = v74 - v68
			local v76 = { v75:Dot(v69.RightVector), v75:Dot(v69.UpVector) }
			table.insert(v73, v76)
		end
		local v77, v78 = v_u_5.roll(v73, v_u_11.longRatio)
		if v78 then
			v69 = v69 * CFrame.Angles(0, 0, v77)
			v70 = true
		end
	end
	local v79
	if v70 then
		v79 = v_u_11.longMargin
	else
		v79 = v_u_11.margin
	end
	local v80 = v_u_8.def(p64)
	local v81
	if v80 and v80.weapon then
		v81 = v80.weapon.class
	else
		v81 = nil
	end
	local v82 = v81 and (v_u_11.classScale[v81] or 1) or 1
	local v83 = 0
	for _, v84 in v71 do
		local v85 = v84 - v68
		local v86 = v85:Dot(v69.RightVector)
		local v87 = math.abs(v86)
		local v88 = v85:Dot(v69.UpVector)
		local v89 = math.abs(v88)
		local v90 = math.max(v87, v89)
		local v91 = v85:Dot(v69.LookVector)
		local v92 = v90 / (v_u_20 * (1 - v79)) - v91
		v83 = math.max(v83, v92)
	end
	return CFrame.new(v68 - v69.LookVector * (math.max(v83, 0.5) / v82)) * v69.Rotation, v72
end
local function v_u_107(p94, p95) -- name: embolden
	-- upvalues: (copy) v_u_11, (copy) v_u_20
	local v96, v97 = p94:GetBoundingBox()
	local v98 = (v96.Position - p95.Position):Dot(p95.LookVector)
	local v99 = v_u_11.bold * 2 * v_u_20 * v98
	local v100 = p95.LookVector * (v_u_11.boldBehind * v97.Magnitude)
	local v101 = {}
	for v102 = 1, v_u_11.boldCopies do
		local v103 = 6.283185307179586 * v102 / v_u_11.boldCopies
		local v104 = p95.RightVector * (math.cos(v103) * v99) + p95.UpVector * (math.sin(v103) * v99) + v100
		local v105 = p94:Clone()
		v105.Name = "Bold"
		v105:PivotTo(v105:GetPivot() + v104)
		table.insert(v101, v105)
	end
	for _, v106 in v101 do
		v106.Parent = p94
	end
end
local function v_u_117(p108) -- name: template
	-- upvalues: (copy) v_u_21, (copy) v_u_7, (copy) v_u_11, (copy) v_u_93, (copy) v_u_107
	local v109 = v_u_21[p108]
	if v109 then
		return v109
	end
	local v110 = v_u_7.ready(p108)
	local v111 = v_u_7.build(p108)
	v111:PivotTo(CFrame.identity)
	local v112 = v_u_11.trapShut[p108]
	if v112 then
		v_u_7.posePlaced(v111, v_u_7.trapJaws(v112))
	end
	for _, v113 in v111:GetDescendants() do
		if not v113:IsA("BasePart") then
			continue
		end
		v113.Anchored = true
		v113.CanCollide = false
		v113.CanQuery = false
		v113.CanTouch = false
		v113.CastShadow = false
	end
	local v114, v115 = v_u_93(p108, v111)
	if v115 then
		v_u_107(v111, v114)
	end
	local v116 = {
		["model"] = v111,
		["camera"] = v114,
		["final"] = v110
	}
	v_u_21[p108] = v116
	return v116
end
local function v_u_123(p118, p119) -- name: take
	-- upvalues: (copy) v_u_117, (copy) v_u_22, (ref) v_u_25
	local v120 = v_u_117(p118)
	local v121 = v_u_22[p118]
	if v121 and not p119 then
		while #v121 > 0 do
			local v_u_122 = table.remove(v121)
			if v_u_122:FindFirstChildWhichIsA("BasePart", true) ~= nil then
				return v_u_122, v120.camera
			end
			pcall(function()
				-- upvalues: (copy) v_u_122
				v_u_122:Destroy()
			end)
			v_u_25 = v_u_25 + 1
		end
	end
	return v120.model:Clone(), v120.camera
end
local function v_u_128(p124, p_u_125, p126) -- name: give
	-- upvalues: (ref) v_u_25, (copy) v_u_22, (copy) v_u_11
	if p_u_125.Parent == p126 and p_u_125:FindFirstChildWhichIsA("BasePart", true) ~= nil then
		local v127 = v_u_22[p124]
		if v127 == nil then
			v127 = {}
			v_u_22[p124] = v127
		end
		if #v127 < v_u_11.spares then
			p_u_125.Parent = nil
			table.insert(v127, p_u_125)
		else
			p_u_125:Destroy()
		end
	else
		pcall(function()
			-- upvalues: (copy) p_u_125
			p_u_125:Destroy()
		end)
		v_u_25 = v_u_25 + 1
		return
	end
end
local function v_u_134(p129) -- name: initials
	-- upvalues: (copy) v_u_8
	local v130 = v_u_8.def(p129)
	local v131
	if v130 then
		v131 = v130.name
	else
		v131 = string.upper(p129)
	end
	local v132 = ""
	for v133 in string.gmatch(v131, "%a+") do
		v132 = v132 .. string.sub(v133, 1, 1)
		if #v132 < 2 then
			continue
		end
	end
	return v132
end
local v_u_135 = {}
local v_u_136 = {}
local v_u_137 = {}
local function v_u_138() -- name: promote
	-- upvalues: (ref) v_u_23, (copy) v_u_11, (copy) v_u_137
	while v_u_23 < v_u_11.maxLive and #v_u_137 > 0 do
		table.remove(v_u_137, 1).upgrade()
	end
end
local v_u_139 = nil
function v10.new(p140, p141, p142) -- name: new
	-- upvalues: (copy) v_u_12, (copy) v_u_13, (copy) v_u_17, (copy) v_u_11, (ref) v_u_24, (ref) v_u_26, (copy) v_u_34, (copy) v_u_4, (copy) v_u_9, (copy) v_u_137, (ref) v_u_23, (copy) v_u_128, (copy) v_u_123, (ref) v_u_25, (copy) v_u_135, (copy) v_u_8, (copy) v_u_134, (copy) v_u_138, (copy) v_u_136, (ref) v_u_139
	local v_u_143 = Instance.new("ViewportFrame")
	v_u_143.Name = "ItemIcon"
	v_u_143.BackgroundTransparency = 1
	v_u_143.BorderSizePixel = 0
	v_u_143.Size = p142 or UDim2.fromScale(1, 1)
	v_u_143.Ambient = v_u_12
	v_u_143.LightColor = v_u_13
	v_u_143.LightDirection = v_u_17
	local v_u_144 = Instance.new("Camera")
	v_u_144.FieldOfView = v_u_11.fov
	v_u_144.Parent = v_u_143
	v_u_143.CurrentCamera = v_u_144
	v_u_143.Parent = p140
	local v_u_145 = nil
	local v_u_146 = nil
	local v_u_147 = nil
	local v_u_148 = nil
	local v_u_149 = nil
	local v_u_150 = false
	local v_u_151 = nil
	local function v_u_157() -- name: syncLook
		-- upvalues: (ref) v_u_148, (ref) v_u_149, (copy) v_u_143, (ref) v_u_11
		local v152 = v_u_148
		local v153 = v_u_149
		if v152 ~= nil and v153 ~= nil then
			local v154 = v_u_143.ImageColor3
			local v155 = v_u_143.ImageTransparency
			v152.ImageColor3 = v154
			v152.ImageTransparency = v155
			v152.ZIndex = v_u_143.ZIndex + 1
			local v156
			if v154.R > 0.99 and v154.G > 0.99 then
				v156 = v154.B > 0.99
			else
				v156 = false
			end
			v153.ImageTransparency = not v156 and 1 or 1 - (1 - v_u_11.renderHalo) * (1 - v155)
			v153.ZIndex = v_u_143.ZIndex
		end
	end
	local function v_u_163(p158) -- name: showRender
		-- upvalues: (ref) v_u_34, (ref) v_u_148, (ref) v_u_149, (ref) v_u_4, (ref) v_u_9, (copy) v_u_143, (copy) v_u_157, (ref) v_u_26
		local v159 = v_u_34(p158)
		if v159 == nil then
			return false
		end
		if v_u_148 == nil then
			v_u_149 = v_u_4.image({
				["Name"] = "RenderHalo",
				["Size"] = nil,
				["BackgroundTransparency"] = 1,
				["ScaleType"] = nil,
				["ImageColor3"] = nil,
				["Visible"] = false,
				["Parent"] = nil,
				["Size"] = UDim2.fromScale(1, 1),
				["ScaleType"] = Enum.ScaleType.Fit,
				["ImageColor3"] = v_u_9.Color.Soot,
				["Parent"] = v_u_143
			})
			v_u_148 = v_u_4.image({
				["Name"] = "Render",
				["Size"] = nil,
				["BackgroundTransparency"] = 1,
				["ScaleType"] = nil,
				["Visible"] = false,
				["Parent"] = nil,
				["Size"] = UDim2.fromScale(1, 1),
				["ScaleType"] = Enum.ScaleType.Fit,
				["Parent"] = v_u_143
			})
			for _, v160 in { "ImageColor3", "ImageTransparency", "ZIndex" } do
				v_u_143:GetPropertyChangedSignal(v160):Connect(v_u_157)
			end
			v_u_157()
		end
		local v161 = v_u_148
		v161.Image = ("rbxassetid://%*"):format(v159.sheet)
		v161.ImageRectOffset = v159.offset
		v161.ImageRectSize = v159.size
		if not v161.Visible then
			v161.Visible = true
			v_u_26 = v_u_26 + 1
		end
		local v162 = v_u_149
		v162.Visible = v159.halo ~= 0
		if v159.halo ~= 0 then
			v162.Image = ("rbxassetid://%*"):format(v159.halo)
			v162.ImageRectOffset = v159.offset
			v162.ImageRectSize = v159.size
		end
		return true
	end
	local function v_u_173(p164) -- name: attach
		-- upvalues: (ref) v_u_123, (copy) v_u_143, (copy) v_u_144, (ref) v_u_146, (ref) v_u_23, (ref) v_u_25, (ref) v_u_135
		local v165 = nil
		for v166 = 1, 2 do
			local v167 = v_u_123
			local v168 = v166 == 2
			local v169, v_u_170, v171 = pcall(v167, p164, v168)
			if v169 then
				local function v172()
					-- upvalues: (copy) v_u_170, (ref) v_u_143
					v_u_170.Parent = v_u_143
				end
				if pcall(v172) and v_u_170:FindFirstChildWhichIsA("BasePart", true) ~= nil then
					v_u_144.CFrame = v171
					v_u_146 = v_u_170
					v_u_23 = v_u_23 + 1
					return true
				end
				pcall(function()
					-- upvalues: (copy) v_u_170
					v_u_170:Destroy()
				end)
				v_u_25 = v_u_25 + 1
			else
				v165 = tostring(v_u_170)
			end
		end
		if v165 and not v_u_135[p164] then
			v_u_135[p164] = true
			warn((("ItemIcon: no model for %*, its initials instead (%*)"):format(p164, v165)))
		end
		return false
	end
	local function v_u_181(p174, p175) -- name: showInitials
		-- upvalues: (ref) v_u_147, (ref) v_u_4, (copy) v_u_143, (ref) v_u_8, (ref) v_u_134, (ref) v_u_9, (ref) v_u_24, (ref) v_u_137, (ref) v_u_151
		local v176 = v_u_147
		if v176 == nil then
			v176 = v_u_4.label({
				["Name"] = "Initials",
				["Role"] = "Title",
				["Size"] = nil,
				["TextXAlignment"] = nil,
				["TextYAlignment"] = nil,
				["TextScaled"] = true,
				["Visible"] = false,
				["Parent"] = nil,
				["Size"] = UDim2.fromScale(1, 1),
				["TextXAlignment"] = Enum.TextXAlignment.Center,
				["TextYAlignment"] = Enum.TextYAlignment.Center,
				["Parent"] = v_u_143
			}, { v_u_4.new("UITextSizeConstraint", {
					["MaxTextSize"] = 28
				}) })
			v_u_147 = v176
		end
		local v177 = v_u_8.def(p174)
		v176.Text = v_u_134(p174)
		local v178
		if v177 then
			v178 = v_u_9.Rarity[v177.tier]
		else
			v178 = v_u_9.Color.Bone
		end
		v176.TextColor3 = v178
		if not v176.Visible then
			v176.Visible = true
			v_u_24 = v_u_24 + 1
		end
		if p175 and not table.find(v_u_137, v_u_151) then
			local v179 = v_u_137
			local v180 = v_u_151
			table.insert(v179, v180)
		end
	end
	local function v188(p182) -- name: set
		-- upvalues: (ref) v_u_150, (ref) v_u_145, (ref) v_u_151, (ref) v_u_137, (ref) v_u_146, (ref) v_u_23, (ref) v_u_128, (copy) v_u_143, (ref) v_u_147, (ref) v_u_24, (ref) v_u_148, (ref) v_u_26, (ref) v_u_149, (ref) v_u_138, (copy) v_u_163, (ref) v_u_11, (copy) v_u_173, (copy) v_u_181
		if v_u_150 or p182 == v_u_145 then
			return
		else
			local v183 = v_u_151
			local v184 = table.find(v_u_137, v183)
			if v184 then
				table.remove(v_u_137, v184)
			end
			local v185 = v_u_146
			if v185 and v_u_145 then
				v_u_146 = nil
				v_u_23 = v_u_23 - 1
				v_u_128(v_u_145, v185, v_u_143)
			end
			local v186 = v_u_147
			if v186 and v186.Visible then
				v186.Visible = false
				v_u_24 = v_u_24 - 1
			end
			local v187 = v_u_148
			if v187 and v187.Visible then
				v187.Visible = false
				v_u_26 = v_u_26 - 1
			end
			if v_u_149 then
				v_u_149.Visible = false
			end
			v_u_145 = p182
			if p182 == nil then
				v_u_138()
				return
			elseif v_u_163(p182) then
				v_u_138()
			else
				if v_u_23 < v_u_11.maxLive then
					if v_u_173(p182) then
						v_u_138()
						return
					end
					v_u_181(p182, false)
				else
					v_u_181(p182, true)
				end
				v_u_138()
			end
		end
	end
	v_u_151 = {
		["shown"] = function() -- name: shown
			-- upvalues: (ref) v_u_145
			return v_u_145
		end,
		["upgrade"] = function() -- name: upgrade
			-- upvalues: (ref) v_u_145, (ref) v_u_150, (ref) v_u_146, (copy) v_u_173, (ref) v_u_147, (ref) v_u_24
			local v189 = v_u_145
			if not v_u_150 and (v189 ~= nil and v_u_146 == nil) then
				if v_u_173(v189) then
					local v190 = v_u_147
					if v190 and v190.Visible then
						v190.Visible = false
						v_u_24 = v_u_24 - 1
					end
				end
			end
		end,
		["rebuild"] = function() -- name: rebuild
			-- upvalues: (ref) v_u_145, (ref) v_u_146, (ref) v_u_150, (ref) v_u_23, (copy) v_u_173, (copy) v_u_181
			local v191 = v_u_145
			local v_u_192 = v_u_146
			if not v_u_150 and (v191 ~= nil and v_u_192 ~= nil) then
				v_u_146 = nil
				v_u_23 = v_u_23 - 1
				pcall(function()
					-- upvalues: (copy) v_u_192
					v_u_192:Destroy()
				end)
				if not v_u_173(v191) then
					v_u_181(v191, true)
				end
			end
		end,
		["rerender"] = function() -- name: rerender
			-- upvalues: (ref) v_u_145, (ref) v_u_150, (ref) v_u_34, (ref) v_u_146, (ref) v_u_23, (ref) v_u_128, (copy) v_u_143, (ref) v_u_151, (ref) v_u_137, (ref) v_u_147, (ref) v_u_24, (copy) v_u_163
			local v193 = v_u_145
			if not v_u_150 and (v193 ~= nil and v_u_34(v193) ~= nil) then
				local v194 = v_u_146
				if v194 then
					v_u_146 = nil
					v_u_23 = v_u_23 - 1
					v_u_128(v193, v194, v_u_143)
				end
				local v195 = v_u_151
				local v196 = table.find(v_u_137, v195)
				if v196 then
					table.remove(v_u_137, v196)
				end
				local v197 = v_u_147
				if v197 and v197.Visible then
					v197.Visible = false
					v_u_24 = v_u_24 - 1
				end
				v_u_163(v193)
			end
		end
	}
	v_u_136[v_u_151] = true
	v_u_143.Destroying:Connect(function()
		-- upvalues: (ref) v_u_150, (ref) v_u_136, (ref) v_u_151, (ref) v_u_137, (ref) v_u_146, (ref) v_u_23, (ref) v_u_147, (ref) v_u_24, (ref) v_u_148, (ref) v_u_26, (ref) v_u_145, (ref) v_u_138
		if not v_u_150 then
			v_u_150 = true
			v_u_136[v_u_151] = nil
			local v198 = v_u_151
			local v199 = table.find(v_u_137, v198)
			if v199 then
				table.remove(v_u_137, v199)
			end
			if v_u_146 then
				v_u_146 = nil
				v_u_23 = v_u_23 - 1
			end
			local v200 = v_u_147
			if v200 and v200.Visible then
				v_u_24 = v_u_24 - 1
			end
			v_u_147 = nil
			local v201 = v_u_148
			if v201 and v201.Visible then
				v_u_26 = v_u_26 - 1
			end
			v_u_148 = nil
			v_u_145 = nil
			v_u_138()
		end
	end)
	v_u_139()
	v188(p141)
	return {
		["frame"] = v_u_143,
		["set"] = v188,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_150, (ref) v_u_151, (ref) v_u_137, (ref) v_u_146, (ref) v_u_145, (ref) v_u_23, (ref) v_u_128, (copy) v_u_143, (ref) v_u_147, (ref) v_u_24, (ref) v_u_148, (ref) v_u_26, (ref) v_u_149, (ref) v_u_136, (ref) v_u_138
			if not v_u_150 then
				local v202 = v_u_151
				local v203 = table.find(v_u_137, v202)
				if v203 then
					table.remove(v_u_137, v203)
				end
				local v204 = v_u_146
				if v204 and v_u_145 then
					v_u_146 = nil
					v_u_23 = v_u_23 - 1
					v_u_128(v_u_145, v204, v_u_143)
				end
				local v205 = v_u_147
				if v205 and v205.Visible then
					v205.Visible = false
					v_u_24 = v_u_24 - 1
				end
				local v206 = v_u_148
				if v206 and v206.Visible then
					v206.Visible = false
					v_u_26 = v_u_26 - 1
				end
				if v_u_149 then
					v_u_149.Visible = false
				end
				v_u_145 = nil
				v_u_150 = true
				v_u_136[v_u_151] = nil
				v_u_143:Destroy()
				v_u_138()
			end
		end
	}
end
v_u_7.Ready:Connect(function(p207)
	-- upvalues: (copy) v_u_21, (copy) v_u_7, (copy) v_u_22, (copy) v_u_136
	local v208 = {}
	for v209, v210 in v_u_21 do
		if v210.final then
			continue
		end
		local _, v211 = v_u_7.source(v209)
		if v211 ~= p207 then
			continue
		end
		table.insert(v208, v209)
	end
	for _, v212 in v208 do
		local v213 = v_u_21[v212]
		v_u_21[v212] = nil
		local v214 = v_u_22[v212]
		v_u_22[v212] = nil
		if v214 then
			for _, v_u_215 in v214 do
				pcall(function()
					-- upvalues: (copy) v_u_215
					v_u_215:Destroy()
				end)
			end
		end
		local v_u_216 = v213.model
		pcall(function()
			-- upvalues: (copy) v_u_216
			v_u_216:Destroy()
		end)
		for v217 in v_u_136 do
			if v217.shown() ~= v212 then
				continue
			end
			v217.rebuild()
		end
	end
end)
function v10.live() -- name: live
	-- upvalues: (ref) v_u_23
	return v_u_23
end
v_u_139 = function()
	-- upvalues: (ref) v_u_28, (copy) v_u_6, (copy) v_u_27, (copy) v_u_1, (copy) v_u_136, (copy) v_u_34, (copy) v_u_138
	if v_u_28 then
		return
	else
		local v_u_218 = {}
		local v_u_219 = {}
		for _, v220 in { v_u_6.sheets, v_u_6.halos } do
			for _, v221 in v220 do
				if v221 == 0 or (v_u_27[v221] ~= nil or table.find(v_u_218, v221)) then
					continue
				end
				table.insert(v_u_218, v221)
				local v222 = ("rbxassetid://%*"):format(v221)
				table.insert(v_u_219, v222)
			end
		end
		if #v_u_218 ~= 0 then
			v_u_28 = true
			for _, v223 in v_u_218 do
				v_u_27[v223] = "pending"
			end
			task.spawn(function()
				-- upvalues: (ref) v_u_1, (copy) v_u_219, (ref) v_u_27, (copy) v_u_218, (ref) v_u_136, (ref) v_u_34, (ref) v_u_138
				local function v228()
					-- upvalues: (ref) v_u_1, (ref) v_u_219, (ref) v_u_27
					v_u_1:PreloadAsync(v_u_219, function(p224, p225)
						-- upvalues: (ref) v_u_27
						local v226 = string.match
						local v227 = tonumber(v226(p224, "(%d+)$"))
						if v227 ~= nil and v_u_27[v227] ~= nil then
							v_u_27[v227] = p225 == Enum.AssetFetchStatus.Success and "loaded" or "missing"
						end
					end)
				end
				pcall(v228)
				for _, v229 in v_u_218 do
					if v_u_27[v229] == "loaded" then
						continue
					end
					v_u_27[v229] = "missing"
				end
				for v230 in v_u_136 do
					local v231 = v230.shown()
					if not (v231 and v_u_34(v231)) then
						continue
					end
					v230.rerender()
				end
				v_u_138()
			end)
		end
	end
end
function v10.devState() -- name: devState
	-- upvalues: (copy) v_u_21, (copy) v_u_22, (ref) v_u_23, (ref) v_u_24, (copy) v_u_137, (ref) v_u_25, (ref) v_u_26, (copy) v_u_27
	local v232 = 0
	local v233 = 0
	for _ in v_u_21 do
		v232 = v232 + 1
	end
	for _, v234 in v_u_22 do
		v233 = v233 + #v234
	end
	local v235 = {
		["live"] = v_u_23,
		["templates"] = v232,
		["spares"] = v233,
		["initials"] = v_u_24,
		["waiting"] = #v_u_137,
		["broken"] = v_u_25,
		["renders"] = v_u_26
	}
	local v236 = {}
	for v237, v238 in v_u_27 do
		v236[tostring(v237)] = v238
	end
	v235.sheets = v236
	return v235
end
return v10