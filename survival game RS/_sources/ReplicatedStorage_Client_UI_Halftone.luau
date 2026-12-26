local v_u_1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v_u_1.Shared.Config.Halftone)
local v_u_3 = require(v_u_1.Shared.Logic.Halftone)
local v_u_4 = require(script.Parent.Parent.Quality)
local v_u_5 = require(script.Parent.Theme)
local v6 = {}
local v_u_7 = UDim.new(0.5, 0)
local v_u_8 = {}
local v_u_9 = 0
local v_u_10 = {}
local v_u_11 = "High"
local v_u_12 = nil
local function v_u_16(p13) -- name: pixelsPerUnit
	local v14 = 1
	while p13 and not p13:IsA("LayerCollector") do
		local v15 = p13:FindFirstChildOfClass("UIScale")
		if v15 then
			v14 = v14 * v15.Scale
		end
		p13 = p13.Parent
	end
	return v14 <= 0 and 1 or v14
end
local function v_u_19(p17) -- name: hiddenBy
	local v18 = p17.Parent
	while v18 do
		if v18:IsA("GuiObject") then
			if not v18.Visible then
				return v18
			end
		elseif v18:IsA("LayerCollector") then
			if v18.Enabled then
				return nil
			else
				return v18
			end
		end
		v18 = v18.Parent
	end
	return nil
end
local function v_u_22() -- name: shownLive
	-- upvalues: (copy) v_u_10, (copy) v_u_19
	local v20 = 0
	for v21 in v_u_10 do
		if v21.drawn <= 0 or (not v21.root.Visible or v_u_19(v21.root) ~= nil) then
			continue
		end
		v20 = v20 + v21.drawn
	end
	return v20
end
local function v_u_25(p23) -- name: newDot
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v24 = Instance.new("Frame")
	v24.Name = "Dot"
	v24.AnchorPoint = Vector2.new(0.5, 0.5)
	v24.BorderSizePixel = 0
	v24.Active = false
	v24.BackgroundColor3 = p23.color
	v24.BackgroundTransparency = v_u_3.alpha(p23.transparency, v_u_2.opacity)
	v24.ZIndex = p23.root.ZIndex
	v24.Parent = p23.root
	return v24
end
local function v_u_106(p_u_26) -- name: layout
	-- upvalues: (ref) v_u_9, (copy) v_u_19, (copy) v_u_106, (copy) v_u_16, (copy) v_u_2, (copy) v_u_5, (ref) v_u_11, (ref) v_u_12, (copy) v_u_1, (copy) v_u_3, (copy) v_u_22, (copy) v_u_25, (copy) v_u_7
	if p_u_26.dead then
		return
	else
		local v27 = p_u_26.root
		local v28 = v27.AbsoluteSize
		local v29 = v28.X
		local v30 = v28.Y
		p_u_26.laidW = 0
		p_u_26.laidH = 0
		p_u_26.rest = false
		if p_u_26.drawn > 0 then
			local v31 = v_u_9 - p_u_26.drawn
			v_u_9 = math.max(0, v31)
			p_u_26.drawn = 0
		end
		if p_u_26.inGame and (v29 >= 1 and v30 >= 1) then
			local v32 = p_u_26.wait
			if v32 then
				v32:Disconnect()
				p_u_26.wait = nil
			end
			local v33 = v_u_19(v27)
			if v33 then
				if p_u_26.drawn > 0 then
					local v34 = v_u_9 - p_u_26.drawn
					v_u_9 = math.max(0, v34)
					p_u_26.drawn = 0
				end
				for v35 = 1, #p_u_26.pool do
					p_u_26.pool[v35].Visible = false
				end
				p_u_26.root:SetAttribute("Dots", 0)
				p_u_26.wait = v33:GetPropertyChangedSignal(v33:IsA("LayerCollector") and "Enabled" or "Visible"):Connect(function()
					-- upvalues: (copy) p_u_26, (ref) v_u_106
					local v36 = p_u_26
					local v37 = v36.wait
					if v37 then
						v37:Disconnect()
						v36.wait = nil
					end
					local v38 = p_u_26
					v38.token = v38.token + 1
					local v_u_39 = p_u_26.token
					task.defer(function()
						-- upvalues: (ref) p_u_26, (copy) v_u_39, (ref) v_u_106
						if p_u_26.token == v_u_39 and not p_u_26.dead then
							v_u_106(p_u_26)
						end
					end)
				end)
				return
			else
				local v40 = v_u_16(v27)
				if math.min(v29, v30) / v40 < (p_u_26.options.minSide or v_u_2.minSide) then
					if p_u_26.drawn > 0 then
						local v41 = v_u_9 - p_u_26.drawn
						v_u_9 = math.max(0, v41)
						p_u_26.drawn = 0
					end
					for v42 = 1, #p_u_26.pool do
						p_u_26.pool[v42].Visible = false
					end
					p_u_26.root:SetAttribute("Dots", 0)
					p_u_26.rest = true
					if p_u_26.options.onLayout then
						p_u_26.options.onLayout(0)
					end
					return
				else
					local v43 = p_u_26.options
					local v44 = v_u_5.Dots[v43.preset or "Panel"] or v_u_5.Dots.Panel
					local v45 = v_u_2.tiers[v_u_11] or v_u_2.tiers.High
					local v46 = v_u_2.tiers[v_u_11] or v_u_2.tiers.High
					if v_u_12 == nil then
						local v47 = v_u_1:FindFirstChild("Place")
						local v48
						if v47 then
							v48 = v47:GetAttribute("Place")
						else
							v48 = nil
						end
						if type(v48) == "string" then
							v_u_12 = v48
						end
					end
					local v49
					if v_u_12 == "lobby" then
						v49 = v46.cap
					else
						v49 = v46.arenaCap
					end
					local v50 = v43.budget
					local v51 = v44.budget
					if v50 == nil then
						v50 = v51 == nil and 100 or v51
					end
					local v52 = v50 * v45.budget
					local v53 = math.floor(v52)
					local v54 = v43.share
					local v55 = v44.share
					if v54 == nil then
						v54 = v55 == nil and 1 or v55
					end
					if v54 < 1 then
						local v56 = v49 * v54
						local v57 = math.floor(v56)
						v53 = math.min(v53, v57)
					end
					local v58 = v_u_3.allow(v53, v_u_22(), v49, 8)
					local v59 = v58 < v53 * v_u_2.fewest and 0 or v58
					if v59 <= 0 then
						if p_u_26.drawn > 0 then
							local v60 = v_u_9 - p_u_26.drawn
							v_u_9 = math.max(0, v60)
							p_u_26.drawn = 0
						end
						for v61 = 1, #p_u_26.pool do
							p_u_26.pool[v61].Visible = false
						end
						p_u_26.root:SetAttribute("Dots", 0)
						p_u_26.rest = true
						if v43.onLayout then
							v43.onLayout(0)
						end
					else
						local v62 = v43.corner
						local v63
						if v62 == "Round" then
							v63 = math.min(v29, v30) / 2
						elseif type(v62) == "number" then
							v63 = v62 * v40
						else
							v63 = nil
						end
						local v64 = v43.slant
						local v65 = v43.direction
						local v66 = v44.direction
						if v65 == nil then
							v65 = v66 == nil and 90 or v66
						end
						local v67 = v43.grid
						local v68 = v44.grid
						if v67 == nil then
							v67 = v68 == nil and "Square" or v68
						end
						local v69 = v43.from
						local v70 = v44.from
						if v69 == nil then
							v69 = v70 == nil and 0 or v70
						end
						local v71 = v43.to
						local v72 = v44.to
						if v71 == nil then
							v71 = v72 == nil and 1 or v72
						end
						local v73 = v43.band
						local v74 = v44.band
						if v73 == nil then
							v73 = v74 == nil and 0 or v74
						end
						if v73 > 0 and type(v65) == "number" then
							local v75 = math.rad(v65)
							local v76 = math.cos(v75)
							local v77 = math.abs(v76) * v29
							local v78 = math.sin(v75)
							local v79 = v77 + math.abs(v78) * v30
							local v80
							if v79 > 0 then
								local v81 = v73 * v40 / v79
								v80 = math.clamp(v81, 0, 1)
							else
								v80 = 1
							end
							v69 = 1 - v80 + v69 * v80
							v71 = 1 - v80 + v71 * v80
						end
						local v82 = {
							["width"] = v29,
							["height"] = v30
						}
						local v83 = v43.pitch
						local v84 = v44.pitch
						if v83 == nil then
							v83 = v84 == nil and 8 or v84
						end
						v82.pitch = v83 * v45.pitch * v40
						v82.direction = v65
						v82.from = v69
						v82.to = v71
						local v85 = v43.min
						local v86 = v44.min
						if v85 == nil then
							v85 = v86 == nil and 0.06 or v86
						end
						v82.min = v85
						local v87 = v43.max
						local v88 = v44.max
						if v87 == nil then
							v87 = v88 == nil and 0.5 or v88
						end
						v82.max = v87
						local v89 = v43.curve
						local v90 = v44.curve
						if v89 == nil then
							v89 = v90 == nil and 1 or v90
						end
						v82.curve = v89
						v82.grid = v67
						v82.least = v_u_2.least
						v82.corner = v63
						local v91
						if v64 then
							v91 = v30 * v_u_5.Slant
						else
							v91 = nil
						end
						v82.slant = v91
						local v92
						if v64 then
							v92 = v64.lean
						else
							v92 = nil
						end
						v82.lean = v92
						v82.cut = v64 and (v64.cut or "Both") or nil
						v82.inset = (v43.inset or 0) * v40
						v82.budget = v59
						p_u_26.laidW = v29
						p_u_26.laidH = v30
						local v93 = v_u_3.layout(v82)
						local v94 = p_u_26.pool
						for v95, v96 in v93.dots do
							local v97 = v94[v95]
							if not v97 then
								v97 = v_u_25(p_u_26)
								v94[v95] = v97
							end
							local v98 = v96.r * 2
							v97.Position = UDim2.fromScale(v96.x / v29, v96.y / v30)
							v97.Size = UDim2.fromScale(v98 / v29, v98 / v30)
							v97.Visible = true
							if v96.r < v_u_2.roundAt or v97:FindFirstChildOfClass("UICorner") then
								continue
							end
							local v99 = Instance.new("UICorner")
							v99.CornerRadius = v_u_7
							v99.Parent = v97
						end
						for v100 = v93.count + 1, #p_u_26.pool do
							p_u_26.pool[v100].Visible = false
						end
						local v101 = #v94
						local v102 = v93.count * 2
						for v103 = v101, math.max(v102, 16) + 1, -1 do
							v94[v103]:Destroy()
							v94[v103] = nil
						end
						p_u_26.drawn = v93.count
						v_u_9 = v_u_9 + v93.count
						v27:SetAttribute("Dots", v93.count)
						if v43.onLayout then
							v43.onLayout(v93.count)
						end
					end
				end
			end
		else
			if p_u_26.drawn > 0 then
				local v104 = v_u_9 - p_u_26.drawn
				v_u_9 = math.max(0, v104)
				p_u_26.drawn = 0
			end
			for v105 = 1, #p_u_26.pool do
				p_u_26.pool[v105].Visible = false
			end
			p_u_26.root:SetAttribute("Dots", 0)
			return
		end
	end
end
local function v_u_114(p107, p108) -- name: keeps
	-- upvalues: (copy) v_u_2
	if p107.laidW < 1 or (p107.laidH < 1 or (p108.X < 1 or p108.Y < 1)) then
		return false
	end
	local v109 = p108.X / p108.Y / (p107.laidW / p107.laidH)
	local v110 = p108.X / p107.laidW
	local v111 = v109 - 1
	local v112
	if math.abs(v111) <= v_u_2.keepAspect then
		local v113 = v110 - 1
		v112 = math.abs(v113) <= v_u_2.keepRatio
	else
		v112 = false
	end
	return v112
end
local function v_u_121(p_u_115) -- name: track
	-- upvalues: (copy) v_u_10, (copy) v_u_106, (ref) v_u_9
	local v116 = p_u_115.root:IsDescendantOf(game)
	if v116 == p_u_115.inGame then
		return
	else
		p_u_115.inGame = v116
		if v116 then
			v_u_10[p_u_115] = true
			p_u_115.token = p_u_115.token + 1
			local v_u_117 = p_u_115.token
			task.defer(function()
				-- upvalues: (copy) p_u_115, (copy) v_u_117, (ref) v_u_106
				if p_u_115.token == v_u_117 and not p_u_115.dead then
					v_u_106(p_u_115)
				end
			end)
		else
			v_u_10[p_u_115] = nil
			p_u_115.token = p_u_115.token + 1
			local v118 = p_u_115.wait
			if v118 then
				v118:Disconnect()
				p_u_115.wait = nil
			end
			if p_u_115.drawn > 0 then
				local v119 = v_u_9 - p_u_115.drawn
				v_u_9 = math.max(0, v119)
				p_u_115.drawn = 0
			end
			for v120 = 1, #p_u_115.pool do
				p_u_115.pool[v120].Visible = false
			end
			p_u_115.root:SetAttribute("Dots", 0)
		end
	end
end
function v6.mount(p122, p123) -- name: mount
	-- upvalues: (copy) v_u_5, (copy) v_u_114, (copy) v_u_106, (copy) v_u_2, (copy) v_u_121, (copy) v_u_10, (copy) v_u_8, (ref) v_u_9, (copy) v_u_3
	local v124 = p123 or {}
	local v125 = v_u_5.Dots[v124.preset or "Panel"] or v_u_5.Dots.Panel
	local v_u_126 = Instance.new("Frame")
	v_u_126.Name = v124.name or "Halftone"
	v_u_126.BackgroundTransparency = 1
	v_u_126.BorderSizePixel = 0
	v_u_126.Size = UDim2.fromScale(1, 1)
	v_u_126.Active = false
	v_u_126.ZIndex = v124.zIndex or 0
	v_u_126:SetAttribute("Dots", 0)
	local v_u_127 = {
		["root"] = nil,
		["options"] = nil,
		["pool"] = nil,
		["drawn"] = 0,
		["laidW"] = 0,
		["laidH"] = 0,
		["token"] = 0,
		["inGame"] = false,
		["dead"] = false,
		["rest"] = false,
		["settling"] = false,
		["changedAt"] = 0,
		["color"] = nil,
		["transparency"] = nil,
		["root"] = v_u_126,
		["options"] = table.clone(v124),
		["pool"] = {},
		["color"] = v124.color or v125.color
	}
	local v128 = v124.transparency
	local v129 = v125.transparency
	if v128 == nil then
		v128 = v129 == nil and 0 or v129
	end
	v_u_127.transparency = v128
	v_u_126:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		-- upvalues: (copy) v_u_127, (ref) v_u_114, (copy) v_u_126, (ref) v_u_106, (ref) v_u_2
		if v_u_127.inGame and not v_u_114(v_u_127, v_u_126.AbsoluteSize) then
			local v_u_130 = v_u_127
			local v131
			if v_u_127.laidW < 1 then
				v131 = not v_u_127.rest
			else
				v131 = false
			end
			v_u_130.token = v_u_130.token + 1
			local v_u_132 = v_u_130.token
			if v131 then
				task.defer(function()
					-- upvalues: (copy) v_u_130, (copy) v_u_132, (ref) v_u_106
					if v_u_130.token == v_u_132 and not v_u_130.dead then
						v_u_106(v_u_130)
					end
				end)
				return
			end
			v_u_130.changedAt = os.clock()
			if v_u_130.settling then
				return
			end
			v_u_130.settling = true
			local function v_u_135() -- name: check
				-- upvalues: (copy) v_u_130, (ref) v_u_2, (copy) v_u_135, (ref) v_u_114, (ref) v_u_106
				if v_u_130.dead then
					v_u_130.settling = false
					return
				else
					local v133 = v_u_2.settleS - (os.clock() - v_u_130.changedAt)
					if v133 > 0.001 then
						task.delay(v133, v_u_135)
					else
						v_u_130.settling = false
						if v_u_130.inGame and not v_u_114(v_u_130, v_u_130.root.AbsoluteSize) then
							local v134 = v_u_130
							v134.token = v134.token + 1
							v_u_106(v_u_130)
						end
					end
				end
			end
			task.delay(v_u_2.settleS, v_u_135)
		end
	end)
	v_u_126.AncestryChanged:Connect(function()
		-- upvalues: (ref) v_u_121, (copy) v_u_127
		v_u_121(v_u_127)
	end)
	v_u_126.Destroying:Connect(function()
		-- upvalues: (copy) v_u_127, (ref) v_u_10, (ref) v_u_8, (copy) v_u_126, (ref) v_u_9
		v_u_127.dead = true
		v_u_10[v_u_127] = nil
		v_u_8[v_u_126] = nil
		local v136 = v_u_127
		local v137 = v136.wait
		if v137 then
			v137:Disconnect()
			v136.wait = nil
		end
		local v138 = v_u_127
		if v138.drawn > 0 then
			local v139 = v_u_9 - v138.drawn
			v_u_9 = math.max(0, v139)
			v138.drawn = 0
		end
	end)
	v_u_126.Parent = p122
	v_u_121(v_u_127)
	local v154 = {
		["root"] = v_u_126,
		["set"] = function(p140) -- name: set
			-- upvalues: (copy) v_u_127, (ref) v_u_3, (ref) v_u_2, (ref) v_u_106
			for v141, v142 in p140 do
				v_u_127.options[v141] = v142
			end
			if p140.color or p140.transparency then
				local v143 = p140.color or v_u_127.color
				local v144 = p140.transparency
				v_u_127.color = v143
				if v144 ~= nil then
					v_u_127.transparency = v144
				end
				local v145 = v_u_3.alpha(v_u_127.transparency, v_u_2.opacity)
				for _, v146 in v_u_127.pool do
					v146.BackgroundColor3 = v_u_127.color
					v146.BackgroundTransparency = v145
				end
			end
			if v_u_127.inGame then
				local v147 = v_u_127
				v147.token = v147.token + 1
				v_u_106(v_u_127)
			end
		end,
		["setColor"] = function(p148, p149) -- name: setColor
			-- upvalues: (copy) v_u_127, (ref) v_u_3, (ref) v_u_2
			v_u_127.color = p148
			if p149 ~= nil then
				v_u_127.transparency = p149
			end
			local v150 = v_u_3.alpha(v_u_127.transparency, v_u_2.opacity)
			for _, v151 in v_u_127.pool do
				v151.BackgroundColor3 = v_u_127.color
				v151.BackgroundTransparency = v150
			end
		end,
		["setVisible"] = function(p152) -- name: setVisible
			-- upvalues: (copy) v_u_126
			v_u_126.Visible = p152
		end,
		["refresh"] = function() -- name: refresh
			-- upvalues: (copy) v_u_127, (ref) v_u_106
			local v153 = v_u_127
			v153.token = v153.token + 1
			v_u_106(v_u_127)
		end,
		["count"] = function() -- name: count
			-- upvalues: (copy) v_u_127
			return v_u_127.drawn
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (copy) v_u_126
			v_u_126:Destroy()
		end
	}
	v_u_8[v_u_126] = v154
	return v154
end
function v6.find(p155) -- name: find
	-- upvalues: (copy) v_u_8
	for _, v156 in p155:GetChildren() do
		local v157 = v_u_8[v156]
		if not v157 then
			continue
		end
		return v157
	end
	return nil
end
function v6.live() -- name: live
	-- upvalues: (ref) v_u_9
	return v_u_9
end
function v6.kit(p158) -- name: kit
	-- upvalues: (ref) v_u_12, (copy) v_u_1, (copy) v_u_2
	local v159 = true
	if v_u_12 == nil then
		local v160 = v_u_1:FindFirstChild("Place")
		local v161
		if v160 then
			v161 = v160:GetAttribute("Place")
		else
			v161 = nil
		end
		if type(v161) == "string" then
			v_u_12 = v161
		end
	end
	if v_u_12 ~= "lobby" then
		v159 = v_u_2.arenaKit[p158] == true
	end
	return v159
end
function v6.devState() -- name: devState
	-- upvalues: (copy) v_u_10, (ref) v_u_11, (ref) v_u_12, (copy) v_u_1, (copy) v_u_2, (ref) v_u_9, (copy) v_u_22
	local v162 = 0
	local v163 = 0
	for v164 in v_u_10 do
		v162 = v162 + 1
		if not v164.wait then
			continue
		end
		v163 = v163 + 1
	end
	local v165 = {
		["tier"] = v_u_11
	}
	if v_u_12 == nil then
		local v166 = v_u_1:FindFirstChild("Place")
		local v167
		if v166 then
			v167 = v166:GetAttribute("Place")
		else
			v167 = nil
		end
		if type(v167) == "string" then
			v_u_12 = v167
		end
	end
	v165.place = v_u_12 or "unknown"
	local v168 = v_u_2.tiers[v_u_11] or v_u_2.tiers.High
	if v_u_12 == nil then
		local v169 = v_u_1:FindFirstChild("Place")
		local v170
		if v169 then
			v170 = v169:GetAttribute("Place")
		else
			v170 = nil
		end
		if type(v170) == "string" then
			v_u_12 = v170
		end
	end
	local v171
	if v_u_12 == "lobby" then
		v171 = v168.cap
	else
		v171 = v168.arenaCap
	end
	v165.cap = v171
	v165.opacity = v_u_2.opacity
	v165.live = v_u_9
	v165.shown = v_u_22()
	v165.surfaces = v162
	v165.waiting = v163
	return v165
end
local function v177() -- name: retier
	-- upvalues: (copy) v_u_4, (ref) v_u_11, (copy) v_u_10, (ref) v_u_9, (copy) v_u_106
	local v172 = v_u_4.tier()
	if v172 ~= v_u_11 then
		v_u_11 = v172
		local v173 = {}
		for v174 in v_u_10 do
			if v174.drawn > 0 then
				local v175 = v_u_9 - v174.drawn
				v_u_9 = math.max(0, v175)
				v174.drawn = 0
			end
			table.insert(v173, v174)
		end
		for _, v176 in v173 do
			v176.token = v176.token + 1
			v_u_106(v176)
		end
	end
end
v_u_11 = v_u_4.tier()
v_u_4.Changed:Connect(v177)
return v6