local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.RolesUi)
local v_u_3 = require(v1.Shared.Logic.DeckText)
require(v1.Shared.Types.Roles)
local v_u_4 = require(v1.Client.UI.Button)
local v_u_5 = require(v1.Client.Cards.ChestView)
local v_u_6 = require(v1.Client.UI.Create)
local v_u_7 = require(v1.Client.UI.Motion)
local v_u_8 = require(v1.Client.UI.Press)
local v_u_9 = require(v1.Client.UI.Theme)
local v_u_10 = require(v1.Client.Input.Touches)
local v_u_11 = require(script.Parent.Text)
local v_u_12 = {}
local v_u_13 = v_u_2.deck.chip
local function v_u_18(p14, p15) -- name: glyphOf
	-- upvalues: (copy) v_u_6, (copy) v_u_5, (copy) v_u_7
	local v16 = v_u_6.frame({
		["Name"] = "CrateGlyph",
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(p15, p15),
		["ZIndex"] = p14.ZIndex + 1,
		["Parent"] = p14
	})
	local v17 = v_u_5.new(v16, {
		["size"] = nil,
		["tier"] = "construct",
		["source"] = "crate",
		["z"] = nil,
		["own"] = true,
		["still"] = true,
		["size"] = p15,
		["z"] = v16.ZIndex
	})
	v17.root.Size = UDim2.fromScale(1, 1)
	v17.setIdle(true, not v_u_7.enabled())
	v16.Destroying:Once(v17.destroy)
	return v16, v17
end
function v_u_12.glyph(p19, p20) -- name: glyph
	-- upvalues: (copy) v_u_18
	return v_u_18(p19, p20)
end
function v_u_12.keyRoom(p21, p22) -- name: keyRoom
	local v23 = p22 + 4
	local v24 = p21:FindFirstChildOfClass("UIPadding")
	if v24 == nil then
		return 0
	end
	v24.PaddingLeft = UDim.new(0, v24.PaddingLeft.Offset + v23)
	for _, v25 in p21:GetChildren() do
		if not v25:IsA("GuiObject") or v25.Position.X.Offset >= 0 then
			continue
		end
		v25.Position = v25.Position + UDim2.fromOffset(-v23, 0)
		v25.Size = v25.Size + UDim2.fromOffset(v23, 0)
	end
	return -v23
end
local function v_u_45(p26, p27, p28, p_u_29) -- name: keyChip
	-- upvalues: (copy) v_u_9, (copy) v_u_6, (copy) v_u_10, (copy) v_u_4, (copy) v_u_2, (copy) v_u_12, (copy) v_u_18, (copy) v_u_7, (copy) v_u_3
	local v30 = p27.height
	local v31 = p27.target
	local v32 = v_u_9.Size.Target
	local v33 = math.max(v30, v31, v32)
	local v_u_34 = v_u_6.button({
		["Name"] = "CrateChip",
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["Text"] = "",
		["AutoButtonColor"] = false,
		["Selectable"] = false,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(p27.width, v33),
		["ZIndex"] = p26.ZIndex + 1,
		["Parent"] = p26
	})
	local v_u_35 = v_u_10.activated(v_u_34, function()
		-- upvalues: (copy) p_u_29
		p_u_29()
	end)
	local v_u_36 = v_u_4.new(v_u_34, v_u_2.deck.text.chip.label, function()
		-- upvalues: (copy) p_u_29
		p_u_29()
	end, {
		["style"] = p28 and "Primary" or "Default"
	})
	v_u_36.frame.Name = "Key"
	v_u_36.frame.AnchorPoint = Vector2.new(0.5, 0.5)
	v_u_36.frame.Position = UDim2.fromScale(0.5, 0.5)
	v_u_36.frame.Size = UDim2.fromOffset(p27.width, p27.height)
	v_u_36.frame.ZIndex = v_u_34.ZIndex + 1
	v_u_36.button.TextSize = p27.textSize
	local v37 = v_u_12.keyRoom(v_u_36.button, p27.glyph)
	local v38, v_u_39 = v_u_18(v_u_36.button, p27.glyph)
	v38.AnchorPoint = Vector2.new(0, 0.5)
	v38.Position = UDim2.new(0, v37, 0.5, 0)
	local v_u_40 = v_u_7.enabled()
	local v_u_41 = v_u_34:GetPropertyChangedSignal("Visible"):Connect(function() -- name: idleNow
		-- upvalues: (copy) v_u_39, (copy) v_u_34, (copy) v_u_40
		v_u_39.setIdle(v_u_34.Visible, not v_u_40)
	end)
	v_u_39.setIdle(v_u_34.Visible, not v_u_40)
	local v_u_42 = nil
	return {
		["root"] = v_u_34,
		["set"] = function(p43) -- name: set
			-- upvalues: (ref) v_u_42, (ref) v_u_3, (copy) v_u_36
			if p43 == nil then
				v_u_42 = nil
			else
				local v44 = v_u_3.chip(p43)
				v_u_42 = v44
				v_u_36.setLabel(v44.label)
			end
		end,
		["shown"] = function() -- name: shown
			-- upvalues: (ref) v_u_42
			return v_u_42
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (copy) v_u_35, (copy) v_u_41, (copy) v_u_36, (copy) v_u_34
			v_u_35()
			v_u_41:Disconnect()
			v_u_36.destroy()
			v_u_34:Destroy()
		end
	}
end
function v_u_12.new(p46, p47) -- name: new
	-- upvalues: (copy) v_u_45, (copy) v_u_13, (copy) v_u_9, (copy) v_u_2, (copy) v_u_6, (copy) v_u_8, (copy) v_u_10, (copy) v_u_18, (copy) v_u_7, (copy) v_u_11, (copy) v_u_3
	local v48 = p47 or {}
	local v49 = v48.key
	local v50 = v48.tap
	if v49 and v50 then
		return v_u_45(p46, v49, v48.primary == true, v50)
	end
	local v51 = v48.textSize or v_u_13.size
	local v52 = v48.height
	if not v52 then
		local v53 = v51 * 1.25
		v52 = math.ceil(v53)
	end
	local v54 = {
		["Name"] = "CrateChip",
		["Size"] = nil,
		["AutomaticSize"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Corner"] = nil,
		["Padding"] = nil,
		["List"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(0, v52),
		["AutomaticSize"] = Enum.AutomaticSize.X,
		["BackgroundColor3"] = v_u_9.Color.Soot,
		["BackgroundTransparency"] = not v48.face and 1 or v_u_2.coin.alpha
	}
	local v55
	if v48.face then
		v55 = UDim.new(0.5, 0)
	else
		v55 = nil
	end
	v54.Corner = v55
	v54.Padding = v48.face and {
		["Left"] = 8,
		["Right"] = 12
	} or nil
	v54.List = {
		["Dir"] = "Horizontal",
		["Gap"] = nil,
		["VAlign"] = "Center",
		["Gap"] = v_u_2.coin.gap
	}
	v54.ZIndex = p46.ZIndex + 1
	v54.Parent = p46
	local v_u_56 = v48.tap
	local v_u_57 = nil
	local v_u_58
	if v_u_56 then
		v_u_58 = v_u_6.button(v54)
		v_u_58.Text = ""
		v_u_58.Selectable = true
		if v48.face then
			v_u_8.bind(v_u_58, nil, 1, function(p59)
				-- upvalues: (copy) v_u_58, (ref) v_u_2
				v_u_58.BackgroundTransparency = p59 and 0 or v_u_2.coin.alpha
			end)
		end
		v_u_57 = v_u_10.activated(v_u_58, function()
			-- upvalues: (copy) v_u_56
			v_u_56()
		end)
	else
		v_u_58 = v_u_6.frame(v54)
	end
	local v60 = v_u_18
	local v61 = v_u_58
	local v62 = v_u_13.glyph
	local v63 = v51 * 1.1
	local v64 = math.max(v62, v63)
	local v65, v_u_66 = v60(v61, (math.floor(v64)))
	v65.LayoutOrder = 1
	local v_u_67 = v_u_7.enabled()
	local function v68() -- name: idleNow
		-- upvalues: (copy) v_u_66, (ref) v_u_58, (copy) v_u_67
		v_u_66.setIdle(v_u_58.Visible, not v_u_67)
	end
	local v_u_69 = v_u_58:GetPropertyChangedSignal("Visible"):Connect(v68)
	v_u_66.setIdle(v_u_58.Visible, not v_u_67)
	local v_u_70 = v_u_11.label({
		["Name"] = "Label",
		["Parent"] = nil,
		["Text"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v_u_58,
		["Text"] = v_u_2.deck.text.chip.label,
		["Size"] = v51,
		["ZIndex"] = v_u_58.ZIndex + 1
	})
	v_u_70.LayoutOrder = 2
	local v_u_71 = nil
	return {
		["root"] = v_u_58,
		["set"] = function(p72) -- name: set
			-- upvalues: (ref) v_u_71, (ref) v_u_3, (copy) v_u_70
			if p72 == nil then
				v_u_71 = nil
			else
				local v73 = v_u_3.chip(p72)
				v_u_71 = v73
				v_u_70.Text = v73.label
			end
		end,
		["shown"] = function() -- name: shown
			-- upvalues: (ref) v_u_71
			return v_u_71
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_57, (copy) v_u_69, (ref) v_u_58
			local v74 = v_u_57
			v_u_57 = nil
			if v74 then
				v74()
			end
			v_u_69:Disconnect()
			v_u_58:Destroy()
		end
	}
end
return v_u_12