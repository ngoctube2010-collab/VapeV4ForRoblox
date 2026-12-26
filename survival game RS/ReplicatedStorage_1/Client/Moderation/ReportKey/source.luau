local v_u_1 = game:GetService("Players")
local v2 = game:GetService("ReplicatedStorage")
local v3 = require(v2.Shared.Config.Moderation)
local v_u_4 = require(v2.Shared.Util.Trove)
require(v2.Client.UI.Button)
local v_u_5 = require(v2.Client.UI.Create)
local v_u_6 = require(v2.Client.UI.Theme)
local v_u_7 = require(script.Parent.Flag)
local v_u_8 = require(script.Parent.Parts)
local v_u_9 = {}
local v_u_10 = v3.ui
local v_u_11 = v3.words
local v_u_12 = v3.admins.attribute
local v_u_13 = nil
function v_u_9.bind(p14) -- name: bind
	-- upvalues: (ref) v_u_13
	v_u_13 = p14
end
function v_u_9.isAdmin() -- name: isAdmin
	-- upvalues: (copy) v_u_1, (copy) v_u_12
	local v15 = v_u_1.LocalPlayer
	local v16
	if v15 == nil then
		v16 = false
	else
		v16 = v15:GetAttribute(v_u_12) == true
	end
	return v16
end
function v_u_9.rows() -- name: rows
	-- upvalues: (copy) v_u_9
	return v_u_9.isAdmin() and 2 or 1
end
function v_u_9.new(p_u_17, p18) -- name: new
	-- upvalues: (copy) v_u_4, (copy) v_u_9, (ref) v_u_13, (copy) v_u_8, (copy) v_u_11, (copy) v_u_10, (copy) v_u_6, (copy) v_u_5, (copy) v_u_7, (copy) v_u_1, (copy) v_u_12
	local v_u_19 = v_u_4.new()
	local v_u_20 = p18
	local v_u_21 = "report"
	local v_u_22 = nil
	local v_u_23 = v_u_19:Extend()
	local function v_u_26() -- name: tap
		-- upvalues: (ref) v_u_13, (ref) v_u_20, (ref) v_u_21
		local v24 = v_u_13
		if v24 == nil then
			return
		else
			local v25 = v_u_20.subject
			if v_u_21 == "ban" and type(v25) == "number" then
				v24.ban(v25, v_u_20.name)
			else
				v24.report(v_u_20)
			end
		end
	end
	local function v_u_40() -- name: build
		-- upvalues: (copy) v_u_23, (ref) v_u_21, (ref) v_u_9, (ref) v_u_20, (ref) v_u_8, (copy) p_u_17, (ref) v_u_11, (copy) v_u_26, (ref) v_u_10, (ref) v_u_6, (ref) v_u_5, (ref) v_u_7, (ref) v_u_22
		v_u_23:Clean()
		local v27
		if v_u_9.isAdmin() and v_u_20.from == "spectate" then
			local v28 = v_u_20.subject
			v27 = type(v28) == "number" and "ban" or "report"
		else
			v27 = "report"
		end
		v_u_21 = v27
		local v29
		if v_u_21 == "ban" then
			local v30 = v_u_8.key
			local v31 = p_u_17
			local v32 = v_u_11.confirm.key
			local v33 = v_u_26
			local v34 = v_u_10.banKey
			v29 = v30(v31, v32, v33, v_u_6.Color[v34] or v_u_6.Color.ConstructInk)
			v29.button.TextSize = v_u_10.banText
		else
			local v35 = v_u_10.keyFace
			local v36 = v_u_6.Color[v35] or v_u_6.Color.ConstructInk
			v29 = v_u_8.key(p_u_17, "", v_u_26, v36)
			local v37 = v_u_10.keyGlyph
			local v38 = v_u_6.Color[v37] or v_u_6.Color.ConstructInk
			if v_u_20.from == "card" then
				local v39 = v_u_5.frame({
					["Name"] = "FlagBox",
					["Size"] = nil,
					["ZIndex"] = 4,
					["Parent"] = nil,
					["Size"] = UDim2.fromScale(v_u_10.cardFlag, 1),
					["Parent"] = v29.button
				})
				v_u_7.new(v39, {
					["color"] = nil,
					["cut"] = nil,
					["zIndex"] = 4,
					["color"] = v38,
					["cut"] = v36
				})
				v_u_5.label({
					["Name"] = "Word",
					["Role"] = "Label",
					["Text"] = nil,
					["TextColor3"] = nil,
					["TextSize"] = nil,
					["TextXAlignment"] = nil,
					["Position"] = nil,
					["Size"] = nil,
					["ZIndex"] = 4,
					["Parent"] = nil,
					["Text"] = v_u_11.settings.reportKey,
					["TextColor3"] = v38,
					["TextSize"] = v_u_10.banText,
					["TextXAlignment"] = Enum.TextXAlignment.Left,
					["Position"] = UDim2.fromScale(v_u_10.cardFlag, 0),
					["Size"] = UDim2.fromScale(1 - v_u_10.cardFlag, 1),
					["Parent"] = v29.button
				})
			else
				v_u_7.new(v29.button, {
					["color"] = nil,
					["cut"] = nil,
					["zIndex"] = 4,
					["color"] = v38,
					["cut"] = v36
				})
			end
		end
		v29.button.Name = "ReportKey"
		v29.button.Size = UDim2.fromScale(1, 1)
		v_u_22 = v29
		v_u_23:Add(v29.destroy)
	end
	v_u_40()
	local v41 = v_u_1.LocalPlayer
	if v41 then
		v_u_19:Connect(v41:GetAttributeChangedSignal(v_u_12), function()
			-- upvalues: (ref) v_u_9, (ref) v_u_20, (ref) v_u_21, (copy) v_u_40
			local v42
			if v_u_9.isAdmin() and v_u_20.from == "spectate" then
				local v43 = v_u_20.subject
				v42 = type(v43) == "number" and "ban" or "report"
			else
				v42 = "report"
			end
			if v42 ~= v_u_21 then
				v_u_40()
			end
		end)
	end
	return {
		["set"] = function(p44) -- name: set
			-- upvalues: (ref) v_u_20, (ref) v_u_9, (ref) v_u_21, (copy) v_u_40
			v_u_20 = p44
			local v45
			if v_u_9.isAdmin() and v_u_20.from == "spectate" then
				local v46 = v_u_20.subject
				v45 = type(v46) == "number" and "ban" or "report"
			else
				v45 = "report"
			end
			if v45 ~= v_u_21 then
				v_u_40()
			end
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_22, (copy) v_u_19
			v_u_22 = nil
			v_u_19:Clean()
		end,
		["mode"] = function() -- name: mode
			-- upvalues: (ref) v_u_21
			return v_u_21
		end,
		["button"] = function() -- name: button
			-- upvalues: (ref) v_u_22
			local v47 = v_u_22
			if v47 then
				return v47.button
			else
				return nil
			end
		end
	}
end
local function v_u_51(p48) -- name: sample
	for _, v49 in p48:GetChildren() do
		if not v49:IsA("Frame") then
			continue
		end
		local v50 = v49:FindFirstChild("Label")
		if not (v50 and v50:IsA("TextLabel")) then
			continue
		end
		return v49, v50
	end
	return nil, nil
end
local function v_u_75(p52, p53, p54, p55, p56, p57, p58) -- name: row
	-- upvalues: (copy) v_u_51, (copy) v_u_6, (copy) v_u_5, (copy) v_u_8, (copy) v_u_10
	local v59, v60 = v_u_51(p52)
	local v61
	if v59 then
		v61 = v59.Size.Y.Offset
	else
		v61 = v_u_6.Size.Target + 8
	end
	local v62 = v_u_5.frame
	local v63 = {
		["Name"] = p53
	}
	local v64
	if v59 then
		v64 = UDim2.new(v59.Size.X.Scale, v59.Size.X.Offset, 0, v61)
	else
		v64 = UDim2.new(1, 0, 0, v61)
	end
	v63.Size = v64
	v63.LayoutOrder = p54
	local v65 = v62(v63)
	local v66 = v_u_5.label({
		["Name"] = "Label",
		["Role"] = "Label",
		["Text"] = nil,
		["TextXAlignment"] = nil,
		["TextTruncate"] = nil,
		["Parent"] = nil,
		["Text"] = p55,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["TextTruncate"] = Enum.TextTruncate.AtEnd,
		["Parent"] = v65
	})
	if v60 then
		v66.AnchorPoint = v60.AnchorPoint
		v66.Position = v60.Position
		v66.Size = v60.Size
		v66.TextSize = v60.TextSize
	else
		v66.Size = UDim2.fromScale(0.5, 1)
	end
	local v67 = v_u_8.key(v65, p56, p58)
	v67.button.Name = "Key"
	v67.button.AnchorPoint = Vector2.new(1, 0.5)
	v67.button.Position = UDim2.fromScale(1, 0.5)
	local v68 = v67.button
	local v69 = UDim2.fromOffset
	local v70 = v_u_10.settingsKey[1]
	local v71 = math.min(v70, p57)
	local v72 = v_u_10.settingsKey[2]
	local v73 = v_u_6.Size.Target
	local v74 = math.max(v72, v73)
	v68.Size = v69(v71, (math.min(v61, v74)))
	v65.Parent = p52
	return v65
end
function v_u_9.settingsRow(p76, p77, p78) -- name: settingsRow
	-- upvalues: (copy) v_u_4, (copy) v_u_75, (copy) v_u_11, (ref) v_u_13, (copy) v_u_9
	local v_u_79 = v_u_4.new()
	v_u_79:Add((v_u_75(p76, "ModReport", p78, v_u_11.settings.report, v_u_11.settings.reportKey, p77, function()
		-- upvalues: (ref) v_u_13
		local v80 = v_u_13
		if v80 then
			v80.who()
		end
	end)))
	if v_u_9.isAdmin() then
		v_u_79:Add((v_u_75(p76, "ModAdmin", p78 + 1, v_u_11.settings.admin, v_u_11.settings.adminKey, p77, function()
			-- upvalues: (ref) v_u_13
			local v81 = v_u_13
			if v81 then
				v81.admin()
			end
		end)))
	end
	return function()
		-- upvalues: (copy) v_u_79
		v_u_79:Clean()
	end
end
return v_u_9