local v_u_1 = game:GetService("CollectionService")
local v_u_2 = game:GetService("Players")
local v3 = game:GetService("ReplicatedStorage")
local v_u_4 = game:GetService("RunService")
local v_u_5 = game:GetService("Workspace")
local v_u_6 = require(v3.Shared.Config.Avatar)
local v7 = require(v3.Shared.Config.Combat)
local v_u_8 = require(v3.Shared.Config.NameTag)
local v9 = require(v3.Shared.Config.Execute)
local v_u_10 = require(v3.Shared.Logic.NameTag)
local v_u_11 = require(v3.Shared.Util.Trove)
local v_u_12 = require(script.Parent.ClanTag)
local v_u_13 = require(script.Parent.Theme)
local v14 = {}
local v_u_15 = Color3.fromHex(v_u_8.ink)
local v_u_16 = Color3.fromHex(v_u_8.plate)
local v_u_17 = Color3.fromHex(v_u_8.shadow)
local v18 = v_u_8.up
local v_u_19 = Vector3.new(0, v18, 0)
local v_u_20 = { "Alive", "Hidden", "UserId" }
local v_u_21 = {
	"Alive",
	"Hidden",
	"UserId",
	"Prone"
}
local v_u_22 = v_u_8.los
local v_u_23 = v7.prone.downS
local v_u_24 = v7.prone.upS
local v_u_25 = v9.mark
local v_u_26 = Color3.fromHex(v_u_25.color)
local v_u_27 = Color3.fromHex(v_u_25.outline)
local v_u_28 = { "ClanTag", "ClanColour" }
local function v_u_47(p29, p30, p31, p32, p33, p34) -- name: build
	-- upvalues: (copy) v_u_8, (copy) v_u_19, (copy) v_u_16, (copy) v_u_13, (copy) v_u_15, (copy) v_u_17, (copy) v_u_25, (copy) v_u_26, (copy) v_u_27
	local v35 = Instance.new("BillboardGui")
	v35.Name = "SgNameTag"
	v35.Size = UDim2.fromOffset(v_u_8.width, v_u_8.height)
	v35.StudsOffsetWorldSpace = v_u_19
	v35.MaxDistance = p30
	v35.AlwaysOnTop = false
	v35.LightInfluence = 0
	v35.ResetOnSpawn = false
	v35.ClipsDescendants = false
	v35.Active = false
	v35.Enabled = false
	v35.Adornee = p32
	local v36 = Instance.new("Frame")
	v36.Name = "Plate"
	v36.AnchorPoint = Vector2.new(0.5, 0.5)
	v36.Position = UDim2.fromScale(0.5, 0.5)
	v36.Size = UDim2.fromScale(0, 1)
	v36.AutomaticSize = Enum.AutomaticSize.X
	v36.BackgroundColor3 = v_u_16
	v36.BackgroundTransparency = v_u_8.plateAlpha
	v36.BorderSizePixel = 0
	local v37 = Instance.new("UICorner")
	v37.CornerRadius = UDim.new(0, v_u_8.corner)
	v37.Parent = v36
	local v38 = Instance.new("UIPadding")
	v38.PaddingLeft = UDim.new(0, v_u_8.padX)
	v38.PaddingRight = UDim.new(0, v_u_8.padX)
	v38.Parent = v36
	local v39 = Instance.new("UISizeConstraint")
	v39.MaxSize = Vector2.new(v_u_8.width, v_u_8.height)
	v39.Parent = v36
	v36.Parent = v35
	local v40 = Instance.new("TextLabel")
	v40.Name = "Label"
	v40.LayoutOrder = 2
	v40.BackgroundTransparency = 1
	v40.BorderSizePixel = 0
	v40.Size = UDim2.fromScale(0, 1)
	v40.AutomaticSize = Enum.AutomaticSize.X
	v40.FontFace = v_u_13.Font.Heading
	v40.TextSize = v_u_8.textSize
	v40.TextColor3 = v_u_15
	v40.TextStrokeColor3 = v_u_17
	v40.TextStrokeTransparency = v_u_8.shadowAlpha
	v40.TextTruncate = Enum.TextTruncate.AtEnd
	v40.TextXAlignment = Enum.TextXAlignment.Center
	v40.TextYAlignment = Enum.TextYAlignment.Center
	v40.Text = p31
	v40.Parent = v36
	local v41
	if p34 then
		local v42 = Instance.new("UIListLayout")
		v42.FillDirection = Enum.FillDirection.Horizontal
		v42.HorizontalAlignment = Enum.HorizontalAlignment.Center
		v42.VerticalAlignment = Enum.VerticalAlignment.Center
		v42.SortOrder = Enum.SortOrder.LayoutOrder
		v42.Padding = UDim.new(0, 4)
		v42.Parent = v36
		v41 = v40:Clone()
		v41.Name = "ClanTag"
		v41.LayoutOrder = 1
		v41.TextTruncate = Enum.TextTruncate.None
		v41.AutoLocalize = false
		v41.Text = ""
		v41.Visible = false
		v41.Parent = v36
	else
		v41 = nil
	end
	local v43 = Instance.new("Frame")
	v43.Name = "ExecuteMark"
	v43.AnchorPoint = Vector2.new(1, 0.5)
	v43.Position = UDim2.new(0, -v_u_25.gap - v_u_25.size * 0.21, 0.5, 0)
	v43.Size = UDim2.fromOffset(v_u_25.size, v_u_25.size)
	v43.Rotation = 45
	v43.BackgroundColor3 = v_u_26
	v43.BorderSizePixel = 0
	v43.Visible = false
	local v44 = Instance.new("UICorner")
	v44.CornerRadius = UDim.new(0, 2)
	v44.Parent = v43
	local v45 = Instance.new("UIStroke")
	v45.Color = v_u_27
	v45.Thickness = 1.5
	v45.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v45.Parent = v43
	v43.Parent = v36
	local v46 = Instance.new("UIStroke")
	v46.Name = "ExecuteEdge"
	v46.Color = v_u_26
	v46.Thickness = v_u_25.stroke
	v46.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v46.Enabled = false
	v46.Parent = v36
	v35.Parent = p33
	p29.gui = v35
	p29.plate = v36
	p29.label = v40
	p29.mark = v43
	p29.edge = v46
	p29.clanLabel = v41
	p29.clanSig = nil
	p29.written = -1
end
function v14.new(p_u_48) -- name: new
	-- upvalues: (copy) v_u_11, (copy) v_u_21, (copy) v_u_20, (copy) v_u_2, (copy) v_u_5, (copy) v_u_22, (copy) v_u_10, (copy) v_u_8, (copy) v_u_12, (copy) v_u_4, (copy) v_u_47, (copy) v_u_23, (copy) v_u_24, (copy) v_u_28, (copy) v_u_6, (copy) v_u_1
	local v_u_49 = v_u_11.new()
	local v_u_50 = {}
	local v_u_51 = {}
	local v_u_52 = nil
	local v_u_53 = nil
	local v_u_54 = 0
	local v_u_55 = 0
	local v_u_56 = p_u_48.range
	local v_u_57 = p_u_48.fade
	local v_u_58 = p_u_48.prone
	local v_u_59
	if v_u_58 then
		v_u_59 = v_u_21
	else
		v_u_59 = v_u_20
	end
	local v_u_60 = false
	local v_u_61 = v_u_2.LocalPlayer
	local v_u_62 = RaycastParams.new()
	v_u_62.FilterType = Enum.RaycastFilterType.Exclude
	v_u_62.IgnoreWater = true
	local v_u_63 = true
	local function v_u_77(p64, p65) -- name: sight
		-- upvalues: (ref) v_u_63, (ref) v_u_5, (copy) v_u_50, (copy) p_u_48, (copy) v_u_62, (ref) v_u_22, (ref) v_u_10
		if v_u_63 then
			v_u_63 = false
			local v66 = {}
			local v67 = v_u_5.CurrentCamera
			if v67 then
				table.insert(v66, v67)
			end
			for v68 in v_u_50 do
				table.insert(v66, v68)
			end
			local v69 = p_u_48.skip
			if v69 then
				for _, v70 in v69() do
					table.insert(v66, v70)
				end
			end
			v_u_62.FilterDescendantsInstances = v66
		end
		local v71 = p65.Position
		for _ = 1, v_u_22.skips do
			local v72 = v71 - p64
			local v73 = v72.Magnitude
			if v73 <= 0.6 then
				return true
			end
			local v74 = v72 / v73
			local v75 = v_u_5:Raycast(p64, v74 * (v73 - 0.5), v_u_62)
			if v75 == nil then
				return true
			end
			local v76 = v75.Instance
			if not v_u_10.seeThrough(v76.Transparency, v76.LocalTransparencyModifier, v_u_22.seeThrough) then
				return false
			end
			p64 = v75.Position + v74 * 0.05
		end
		return true
	end
	local function v_u_85(p78) -- name: textOf
		-- upvalues: (ref) v_u_2, (ref) v_u_10
		local v79 = p78.model
		local v80 = v_u_2:GetPlayerFromCharacter(v79)
		local v81 = p78.humanoid
		local v82 = v_u_10.text
		local v83 = v80 and {
			["display"] = v80.DisplayName,
			["name"] = v80.Name
		} or nil
		local v84
		if v81 then
			v84 = v81.DisplayName
		else
			v84 = nil
		end
		return v82(v83, v84, v79.Name)
	end
	local function v_u_97(p86, p87) -- name: write
		-- upvalues: (ref) v_u_10, (ref) v_u_8
		local v88 = p86.gui
		local v89 = p86.plate
		local v90 = p86.label
		if v88 ~= nil and (v89 ~= nil and v90 ~= nil) then
			local v91 = v_u_10.step(p87)
			if v91 ~= p86.written then
				p86.written = v91
				v90.TextTransparency = v91
				v90.TextStrokeTransparency = v_u_8.shadowAlpha + (1 - v_u_8.shadowAlpha) * v91
				v89.BackgroundTransparency = v_u_8.plateAlpha + (1 - v_u_8.plateAlpha) * v91
				local v92 = p86.mark
				local v93 = p86.edge
				if v92 then
					v92.BackgroundTransparency = v91
					local v94 = v92:FindFirstChildOfClass("UIStroke")
					if v94 then
						v94.Transparency = v91
					end
				end
				if v93 then
					v93.Transparency = v91
				end
				local v95 = p86.clanLabel
				if v95 then
					v95.TextTransparency = v91
					v95.TextStrokeTransparency = v_u_8.shadowAlpha + (1 - v_u_8.shadowAlpha) * v91
				end
			end
			local v96 = v91 < 1
			if v88.Enabled ~= v96 then
				v88.Enabled = v96
			end
		end
	end
	local v_u_98 = p_u_48.mark
	local v_u_99 = p_u_48.clan
	local function v_u_105(p100) -- name: reclan
		-- upvalues: (copy) v_u_99, (ref) v_u_12
		local v101 = p100.clanLabel
		if v101 == nil then
			return
		else
			local v102, v103
			if v_u_99 then
				v102, v103 = v_u_99(p100.model)
			else
				v102 = nil
				v103 = nil
			end
			local v104 = not v102 and "" or ("%*|%*"):format(v102, v103 or "")
			if v104 ~= p100.clanSig then
				p100.clanSig = v104
				v101.Text = v102 or ""
				v101.Visible = v102 ~= nil
				if v102 then
					v_u_12.paint(v101, v103)
				end
			end
		end
	end
	local v_u_106 = nil
	local function v_u_108() -- name: wire
		-- upvalues: (copy) v_u_51, (ref) v_u_52, (ref) v_u_4, (ref) v_u_106
		if next(v_u_51) == nil then
			if v_u_52 then
				v_u_52:Disconnect()
				v_u_52 = nil
			end
		elseif v_u_52 == nil then
			v_u_52 = v_u_4.RenderStepped:Connect(function(p107)
				-- upvalues: (ref) v_u_106
				v_u_106(p107)
			end)
			return
		end
	end
	local function v_u_140(p109, p110) -- name: judge
		-- upvalues: (copy) v_u_58, (copy) v_u_61, (copy) p_u_48, (ref) v_u_10, (ref) v_u_60, (copy) v_u_51, (ref) v_u_5, (copy) v_u_56, (ref) v_u_8, (ref) v_u_47, (copy) v_u_85, (copy) v_u_105, (copy) v_u_77, (ref) v_u_55, (ref) v_u_22, (copy) v_u_98, (copy) v_u_97, (copy) v_u_57
		local v111 = p109.model
		local v112 = p109.humanoid
		local v113 = p109.head
		if v113 and v113.Parent ~= v111 then
			p109.head = nil
			v113 = nil
		end
		local v114
		if v_u_58 == nil then
			v114 = false
		else
			v114 = v_u_58(v111)
		end
		local v115 = {}
		local v116 = v_u_61
		local v117
		if v116 == nil then
			v117 = false
		elseif v111 == v116.Character then
			v117 = true
		else
			local v118 = v111:GetAttribute("UserId")
			if v116.UserId > 0 then
				v117 = v118 == v116.UserId
			else
				v117 = false
			end
		end
		v115.own = v117
		v115.watched = v111 == p_u_48.watched()
		v115.mate = p_u_48.mate(v111)
		local v119 = v_u_10.alive
		local v120 = v111:GetAttribute("Alive")
		local v121
		if v112 then
			v121 = v112.Health
		else
			v121 = nil
		end
		v115.alive = v119(v120, v121)
		v115.hidden = v_u_10.hidden(v111:GetAttribute("Hidden"), p_u_48.concealed(v111))
		v115.prone = v114
		v115.head = v113 ~= nil
		p109.prone = v114
		p109.reason = v_u_10.reason(v115)
		if v_u_60 then
			p109.lie = v114 and 1 or 0
		end
		local v122
		if p109.reason == "prone" and (v_u_51[p109] ~= nil and p109.lie < 1) then
			local v123 = p109.gui
			if v123 == nil then
				v122 = false
			else
				v122 = v123.Enabled
			end
		else
			v122 = false
		end
		if (p109.reason == nil or v122) and v113 ~= nil then
			if not p110 then
				local v124 = v_u_5.CurrentCamera
				if v124 then
					p110 = v124.CFrame.Position
				else
					p110 = nil
				end
			end
			if p110 == nil then
				v_u_51[p109] = nil
				p109.lie = p109.prone and 1 or 0
				local v125 = p109.gui
				if v125 and v125.Enabled then
					v125.Enabled = false
				end
				return
			else
				local v126 = (v113.Position - p110).Magnitude
				p109.distance = v126
				if v_u_10.near(v126, v_u_56, v_u_8.watch) then
					if p109.gui == nil then
						local v127
						if v_u_61 then
							v127 = v_u_61:FindFirstChildOfClass("PlayerGui")
						else
							v127 = nil
						end
						if v127 == nil then
							return
						end
						v_u_47(p109, v_u_56, v_u_85(p109), v113, v127, p_u_48.clan ~= nil)
						v_u_105(p109)
					end
					local v128 = p109.gui
					if v128.Adornee ~= v113 then
						v128.Adornee = v113
					end
					if v_u_51[p109] == nil then
						p109.clear = v_u_77(p110, v113)
						p109.veil = p109.clear and 0 or 1
						v_u_55 = v_u_10.phase(v_u_55)
						p109.losAt = os.clock() + v_u_22.everyS * v_u_55
						v_u_51[p109] = true
					end
					local v129
					if v_u_98 == nil then
						v129 = false
					else
						v129 = v_u_98(p109.model)
					end
					if v129 ~= p109.marked then
						p109.marked = v129
						local v130 = p109.mark
						local v131 = p109.edge
						if v130 then
							v130.Visible = v129
						end
						if v131 then
							v131.Enabled = v129
						end
					end
					local v132 = v_u_97
					local v133 = v_u_10.fade(v126, v_u_56, v_u_57)
					local v134 = p109.veil
					local v135 = p109.lie
					local v136 = math.max(v133, v134, v135)
					if p109.prone then
						local v137 = p109.written
						v136 = math.max(v136, v137)
					end
					v132(p109, v136)
				else
					v_u_51[p109] = nil
					p109.lie = p109.prone and 1 or 0
					local v138 = p109.gui
					if v138 and v138.Enabled then
						v138.Enabled = false
					end
				end
			end
		else
			p109.distance = nil
			v_u_51[p109] = nil
			p109.lie = p109.prone and 1 or 0
			local v139 = p109.gui
			if v139 and v139.Enabled then
				v139.Enabled = false
			end
			return
		end
	end
	local function v_u_145() -- name: sweep
		-- upvalues: (ref) v_u_54, (copy) p_u_48, (ref) v_u_60, (ref) v_u_53, (ref) v_u_5, (copy) v_u_50, (copy) v_u_140, (copy) v_u_108
		v_u_54 = v_u_54 + 1
		local v141 = p_u_48.watched()
		v_u_60 = v141 ~= v_u_53
		v_u_53 = v141
		local v142 = v_u_5.CurrentCamera
		local v143
		if v142 then
			v143 = v142.CFrame.Position
		else
			v143 = nil
		end
		for _, v144 in v_u_50 do
			v_u_140(v144, v143)
		end
		v_u_60 = false
		v_u_108()
	end
	v_u_106 = function(p146)
		-- upvalues: (copy) p_u_48, (ref) v_u_53, (copy) v_u_145, (ref) v_u_5, (copy) v_u_51, (copy) v_u_140, (ref) v_u_10, (copy) v_u_56, (ref) v_u_8, (ref) v_u_22, (copy) v_u_77, (ref) v_u_23, (ref) v_u_24, (copy) v_u_98, (copy) v_u_57, (copy) v_u_97, (copy) v_u_108
		if p_u_48.watched() == v_u_53 then
			local v147 = v_u_5.CurrentCamera
			local v148
			if v147 then
				v148 = v147.CFrame.Position
			else
				v148 = nil
			end
			if v148 ~= nil then
				local v149 = os.clock()
				local v150 = false
				for v151 in v_u_51 do
					local v152 = v151.head
					if v152 == nil or v152.Parent ~= v151.model then
						v_u_140(v151, v148)
						v150 = true
					else
						local v153 = (v152.Position - v148).Magnitude
						v151.distance = v153
						if v_u_10.near(v153, v_u_56, v_u_8.watch) then
							if v151.losAt <= v149 then
								local v154 = v151.losAt
								local v155 = v_u_22.everyS
								local v156 = (v149 - v151.losAt) / v_u_22.everyS
								v151.losAt = v154 + v155 * (math.floor(v156) + 1)
								v151.clear = v_u_77(v148, v152)
							end
							v151.veil = v_u_10.veil(v151.veil, v151.clear, p146, v_u_22.fadeS)
							v151.lie = v_u_10.lie(v151.lie, v151.prone, p146, v_u_23, v_u_24)
							local v157
							if v_u_98 == nil then
								v157 = false
							else
								v157 = v_u_98(v151.model)
							end
							if v157 ~= v151.marked then
								v151.marked = v157
								local v158 = v151.mark
								local v159 = v151.edge
								if v158 then
									v158.Visible = v157
								end
								if v159 then
									v159.Enabled = v157
								end
							end
							local v160 = v_u_10.fade(v153, v_u_56, v_u_57)
							local v161 = v151.veil
							local v162 = v151.lie
							local v163 = math.max(v160, v161, v162)
							if v151.prone then
								local v164 = v151.written
								v163 = math.max(v163, v164)
							end
							if v151.prone and v_u_10.step(v163) >= 1 then
								v_u_51[v151] = nil
								v151.lie = v151.prone and 1 or 0
								local v165 = v151.gui
								if v165 and v165.Enabled then
									v165.Enabled = false
								end
								v150 = true
							else
								v_u_97(v151, v163)
							end
						else
							v_u_51[v151] = nil
							v151.lie = v151.prone and 1 or 0
							local v166 = v151.gui
							if v166 and v166.Enabled then
								v166.Enabled = false
							end
							v150 = true
						end
					end
				end
				if v150 then
					v_u_108()
				end
			end
		else
			v_u_145()
			return
		end
	end
	local function v170(p167) -- name: untrack
		-- upvalues: (copy) v_u_50, (copy) v_u_51, (ref) v_u_63, (copy) v_u_108
		local v168 = v_u_50[p167]
		if v168 ~= nil then
			v_u_50[p167] = nil
			v_u_51[v168] = nil
			v_u_63 = true
			v168.trove:Destroy()
			local v169 = v168.gui
			v168.gui = nil
			v168.plate = nil
			v168.label = nil
			v168.mark = nil
			v168.edge = nil
			v168.clanLabel = nil
			v168.clanSig = nil
			if v169 then
				v169:Destroy()
			end
			v_u_108()
		end
	end
	local function v_u_188(p_u_171) -- name: track
		-- upvalues: (copy) v_u_50, (ref) v_u_2, (ref) v_u_11, (ref) v_u_63, (copy) v_u_140, (copy) v_u_108, (copy) v_u_85, (copy) v_u_59, (copy) v_u_99, (ref) v_u_28, (copy) v_u_105, (ref) v_u_5, (copy) v_u_51
		if not v_u_50[p_u_171] and p_u_171:IsA("Model") then
			local v172 = v_u_2.LocalPlayer
			local v173
			if v172 then
				v173 = v172:GetAttribute("Pod")
			else
				v173 = nil
			end
			local v174 = p_u_171:GetAttribute("Pod")
			local v175
			if type(v173) == "number" and type(v174) == "number" then
				v175 = v173 ~= v174
			else
				v175 = false
			end
			if not v175 then
				local v_u_176 = {
					["model"] = nil,
					["trove"] = nil,
					["head"] = nil,
					["humanoid"] = nil,
					["gui"] = nil,
					["plate"] = nil,
					["label"] = nil,
					["reason"] = nil,
					["distance"] = nil,
					["written"] = -1,
					["clear"] = true,
					["veil"] = 0,
					["losAt"] = 0,
					["prone"] = false,
					["lie"] = 0,
					["marked"] = false,
					["mark"] = nil,
					["edge"] = nil,
					["clanLabel"] = nil,
					["clanSig"] = nil,
					["model"] = p_u_171,
					["trove"] = v_u_11.new()
				}
				v_u_50[p_u_171] = v_u_176
				v_u_63 = true
				local function v_u_179(p177) -- name: take
					-- upvalues: (copy) v_u_176, (ref) v_u_140, (ref) v_u_108, (ref) v_u_85
					if p177.Name == "Head" and p177:IsA("BasePart") then
						v_u_176.head = p177
					elseif p177:IsA("Humanoid") and v_u_176.humanoid == nil then
						v_u_176.humanoid = p177
						v_u_176.trove:Connect(p177.Died, function()
							-- upvalues: (ref) v_u_176, (ref) v_u_140, (ref) v_u_108
							v_u_140(v_u_176, nil)
							v_u_108()
						end)
						local v178 = v_u_176.label
						if v178 then
							v178.Text = v_u_85(v_u_176)
						end
					end
				end
				for _, v180 in p_u_171:GetChildren() do
					v_u_179(v180)
				end
				v_u_176.trove:Connect(p_u_171.ChildAdded, function(p181)
					-- upvalues: (copy) v_u_179, (copy) v_u_176, (ref) v_u_140, (ref) v_u_108
					v_u_179(p181)
					if p181 == v_u_176.head or p181 == v_u_176.humanoid then
						v_u_140(v_u_176, nil)
						v_u_108()
					end
				end)
				v_u_176.trove:Connect(p_u_171.ChildRemoved, function(p182)
					-- upvalues: (copy) v_u_176, (ref) v_u_140, (ref) v_u_108
					if p182 == v_u_176.head then
						v_u_176.head = nil
						v_u_140(v_u_176, nil)
						v_u_108()
					elseif p182 == v_u_176.humanoid then
						v_u_176.humanoid = nil
						v_u_140(v_u_176, nil)
						v_u_108()
					end
				end)
				for _, v183 in v_u_59 do
					v_u_176.trove:Connect(p_u_171:GetAttributeChangedSignal(v183), function()
						-- upvalues: (copy) v_u_176, (ref) v_u_140, (ref) v_u_108
						v_u_140(v_u_176, nil)
						v_u_108()
					end)
				end
				if v_u_99 then
					for _, v184 in v_u_28 do
						v_u_176.trove:Connect(p_u_171:GetAttributeChangedSignal(v184), function()
							-- upvalues: (ref) v_u_105, (copy) v_u_176
							v_u_105(v_u_176)
						end)
					end
				end
				v_u_176.trove:Connect(p_u_171.AncestryChanged, function()
					-- upvalues: (copy) p_u_171, (ref) v_u_5, (ref) v_u_50, (ref) v_u_51, (ref) v_u_63, (ref) v_u_108
					if not p_u_171:IsDescendantOf(v_u_5) then
						local v185 = p_u_171
						local v186 = v_u_50[v185]
						if v186 == nil then
							return
						end
						v_u_50[v185] = nil
						v_u_51[v186] = nil
						v_u_63 = true
						v186.trove:Destroy()
						local v187 = v186.gui
						v186.gui = nil
						v186.plate = nil
						v186.label = nil
						v186.mark = nil
						v186.edge = nil
						v186.clanLabel = nil
						v186.clanSig = nil
						if v187 then
							v187:Destroy()
						end
						v_u_108()
					end
				end)
				v_u_140(v_u_176, nil)
				v_u_108()
				return
			end
		end
	end
	local v189 = v_u_6.tag
	v_u_49:Connect(v_u_1:GetInstanceAddedSignal(v189), function(p190)
		-- upvalues: (ref) v_u_5, (copy) v_u_188
		if p190:IsA("Model") and p190:IsDescendantOf(v_u_5) then
			v_u_188(p190)
		end
	end)
	v_u_49:Connect(v_u_1:GetInstanceRemovedSignal(v189), function(p191)
		-- upvalues: (copy) v_u_50, (copy) v_u_51, (ref) v_u_63, (copy) v_u_108
		if p191:IsA("Model") then
			local v192 = v_u_50[p191]
			if v192 == nil then
				return
			end
			v_u_50[p191] = nil
			v_u_51[v192] = nil
			v_u_63 = true
			v192.trove:Destroy()
			local v193 = v192.gui
			v192.gui = nil
			v192.plate = nil
			v192.label = nil
			v192.mark = nil
			v192.edge = nil
			v192.clanLabel = nil
			v192.clanSig = nil
			if v193 then
				v193:Destroy()
			end
			v_u_108()
		end
	end)
	local v_u_194 = v_u_106
	local v_u_195 = v_u_63
	for _, v196 in v_u_1:GetTagged(v189) do
		if not (v196:IsA("Model") and v196:IsDescendantOf(v_u_5)) then
			continue
		end
		v_u_188(v196)
	end
	v_u_49:Add(task.spawn(function()
		-- upvalues: (ref) v_u_8, (copy) v_u_145
		while true do
			repeat
				task.wait(v_u_8.sweepS)
				local function v197()
					-- upvalues: (ref) v_u_145
					v_u_145()
					return nil
				end
				local v198, v199 = pcall(v197)
			until not v198
			warn((("NameTags sweep failed: %*"):format(v199)))
			task.wait(5)
		end
	end))
	v_u_49:Add(function()
		-- upvalues: (ref) v_u_52, (copy) v_u_50, (copy) v_u_51, (ref) v_u_195, (copy) v_u_108
		if v_u_52 then
			v_u_52:Disconnect()
			v_u_52 = nil
		end
		for v200 in v_u_50 do
			local v201 = v_u_50[v200]
			if v201 == nil then
				continue
			end
			v_u_50[v200] = nil
			v_u_51[v201] = nil
			v_u_195 = true
			v201.trove:Destroy()
			local v202 = v201.gui
			v201.gui = nil
			v201.plate = nil
			v201.label = nil
			v201.mark = nil
			v201.edge = nil
			v201.clanLabel = nil
			v201.clanSig = nil
			if v202 then
				v202:Destroy()
			end
			v_u_108()
		end
	end)
	return {
		["refresh"] = v_u_145,
		["sweep"] = v_u_145,
		["frame"] = function(p203) -- name: frame
			-- upvalues: (ref) v_u_194
			v_u_194(p203 or 0.016666666666666666)
		end,
		["track"] = v_u_188,
		["untrack"] = v170,
		["devState"] = function() -- name: devState
			-- upvalues: (copy) v_u_50, (copy) v_u_51, (copy) v_u_85, (ref) v_u_10, (copy) v_u_56, (copy) v_u_57, (ref) v_u_52, (ref) v_u_54
			local v204 = 0
			local v205 = {}
			local v206 = 0
			local v207 = 0
			for v208, v209 in v_u_50 do
				v204 = v204 + 1
				local v210 = v209.gui
				local v211
				if v210 == nil then
					v211 = false
				else
					v211 = v210.Enabled
				end
				if v211 then
					v206 = v206 + 1
				end
				if v_u_51[v209] then
					v207 = v207 + 1
				end
				local v212 = v209.label
				local v213 = v208.Name
				local v214 = {}
				local v215
				if v212 then
					v215 = v212.Text
				else
					v215 = v_u_85(v209)
				end
				v214.text = v215
				v214.reason = v209.reason
				v214.drawn = v211
				v214.near = v_u_51[v209] == true
				local v216
				if v209.distance then
					local v217 = v209.distance * 10 + 0.5
					v216 = math.floor(v217) / 10
				else
					v216 = nil
				end
				v214.distance = v216
				local v218
				if v209.written >= 0 then
					v218 = v209.written
				else
					v218 = nil
				end
				v214.fade = v218
				local v219
				if v_u_51[v209] then
					v219 = v209.clear
				else
					v219 = nil
				end
				v214.clear = v219
				local v220
				if v_u_51[v209] then
					v220 = v_u_10.step(v209.veil)
				else
					v220 = nil
				end
				v214.veil = v220
				local v221
				if v_u_51[v209] then
					local v222 = v209.losAt - os.clock()
					v221 = math.max(0, v222)
				else
					v221 = nil
				end
				v214.losIn = v221
				v214.prone = v209.prone
				local v223
				if v_u_51[v209] then
					v223 = v_u_10.step(v209.lie)
				else
					v223 = nil
				end
				v214.lie = v223
				v214.marked = v209.marked
				local v224
				if v209.clanLabel and v209.clanLabel.Visible then
					v224 = v209.clanSig
				else
					v224 = nil
				end
				v214.clan = v224
				local v225
				if v210 and v210.Adornee then
					v225 = v210.Adornee:GetFullName()
				else
					v225 = nil
				end
				v214.adornee = v225
				v205[v213] = v214
			end
			return {
				["range"] = v_u_56,
				["fade"] = v_u_57,
				["tracked"] = v204,
				["shown"] = v206,
				["near"] = v207,
				["running"] = v_u_52 ~= nil,
				["sweeps"] = v_u_54,
				["bodies"] = v205
			}
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (copy) v_u_49
			v_u_49:Clean()
		end
	}
end
return v14