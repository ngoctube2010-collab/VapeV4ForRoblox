local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1.Shared.Config.RolesUi)
local v_u_3 = require(v1.Client.UI.Create)
local v_u_4 = require(v1.Client.UI.Icon)
local v_u_5 = require(v1.Client.UI.Press)
local v_u_6 = require(v1.Client.UI.Theme)
local v_u_7 = require(v1.Client.Input.Touches)
local v_u_8 = {}
local v_u_9 = nil
function v_u_8.useGlyphs(p10) -- name: useGlyphs
	-- upvalues: (ref) v_u_9
	v_u_9 = p10
end
v_u_8.coinColor = Color3.fromHex(v2.colors.coin)
v_u_8.specialColor = Color3.fromHex(v2.colors.special)
function v_u_8.label(p11) -- name: label
	-- upvalues: (copy) v_u_3, (copy) v_u_6
	local v12 = p11.Font or "Heading"
	local v13 = v_u_3.label
	local v14 = {
		["Name"] = p11.Name or "Label",
		["FontFace"] = v_u_6.Font[v12],
		["TextSize"] = p11.Size,
		["TextColor3"] = p11.Color or v_u_6.Color.Bone,
		["Text"] = p11.Text or "",
		["TextXAlignment"] = p11.XAlign or Enum.TextXAlignment.Left,
		["TextYAlignment"] = p11.YAlign or Enum.TextYAlignment.Center,
		["TextWrapped"] = p11.Wrapped == true,
		["AnchorPoint"] = p11.AnchorPoint or Vector2.zero,
		["Position"] = p11.Position or UDim2.new()
	}
	local v15 = p11.Box
	if not v15 then
		local v16 = UDim2.fromOffset
		local v17 = p11.Size * 1.2
		v15 = v16(0, (math.ceil(v17)))
	end
	v14.Size = v15
	local v18
	if p11.Box then
		v18 = Enum.AutomaticSize.None
	else
		v18 = Enum.AutomaticSize.X
	end
	v14.AutomaticSize = v18
	v14.ZIndex = p11.ZIndex or 1
	v14.Visible = p11.Visible == nil and true or p11.Visible
	v14.Parent = p11.Parent
	return v13(v14)
end
function v_u_8.fit(p19, p20, p21, p22) -- name: fit
	local v23 = p22 or 1
	p19.TextScaled = true
	local v24 = p19:FindFirstChildOfClass("UITextSizeConstraint") or Instance.new("UITextSizeConstraint")
	local v25 = p20 * v23 + 0.5
	local v26 = math.floor(v25)
	v24.MaxTextSize = math.max(1, v26)
	local v27 = p21 * v23
	local v28 = math.ceil(v27)
	local v29 = v24.MaxTextSize
	local v30 = math.min(v28, v29)
	v24.MinTextSize = math.max(1, v30)
	v24.Parent = p19
end
function v_u_8.emblem(p31, p32, p33, p34, p35) -- name: emblem
	-- upvalues: (copy) v_u_3, (ref) v_u_9, (copy) v_u_4, (copy) v_u_8
	local v_u_36 = v_u_3.frame({
		["Name"] = "Emblem",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(p33, p33),
		["ZIndex"] = p31.ZIndex,
		["Parent"] = p31
	})
	local v_u_37 = p34
	local v38 = v_u_9
	local v_u_39
	if p32 and v38 then
		v_u_39 = v38.draw(v_u_36, p32, p33, p34)
	else
		v_u_39 = nil
	end
	local v_u_40
	if p32 and v_u_39 == nil then
		v_u_40 = v_u_4.new(v_u_36, p32, p33, p34)
	else
		v_u_40 = nil
	end
	local v_u_41 = nil
	if v_u_40 then
		v_u_40.AnchorPoint = Vector2.new(0.5, 0.5)
		v_u_40.Position = UDim2.fromScale(0.5, 0.5)
	elseif v_u_39 == nil then
		local v42 = v_u_8.label
		local v43 = {
			["Name"] = "Initial",
			["Parent"] = nil,
			["Text"] = nil,
			["Size"] = nil,
			["Color"] = nil,
			["XAlign"] = nil,
			["Box"] = nil,
			["ZIndex"] = nil,
			["Parent"] = v_u_36,
			["Text"] = p35 or ""
		}
		local v44 = p33 * 0.7
		local v45 = math.floor(v44)
		v43.Size = math.max(v45, 15)
		v43.Color = p34
		v43.XAlign = Enum.TextXAlignment.Center
		v43.Box = UDim2.fromScale(1, 1)
		v43.ZIndex = v_u_36.ZIndex
		v_u_41 = v42(v43)
	end
	return {
		["root"] = v_u_36,
		["setColor"] = function(p46) -- name: setColor
			-- upvalues: (ref) v_u_39, (ref) v_u_9, (ref) v_u_37, (copy) v_u_40, (ref) v_u_4, (ref) v_u_41
			local v47 = v_u_39
			local v48 = v_u_9
			if v47 and v48 then
				v48.recolor(v47, v_u_37, p46)
			end
			v_u_37 = p46
			if v_u_40 then
				v_u_4.setColor(v_u_40, p46)
			end
			local v49 = v_u_41
			if v49 then
				v49.TextColor3 = p46
			end
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (copy) v_u_36
			v_u_36:Destroy()
		end
	}
end
local v_u_50 = v2.picker.closeTarget
function v_u_8.close(p51, p_u_52) -- name: close
	-- upvalues: (copy) v_u_3, (copy) v_u_50, (copy) v_u_6, (copy) v_u_5, (copy) v_u_7
	local v_u_53 = v_u_3.button({
		["Name"] = "Close",
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["Selectable"] = true,
		["ZIndex"] = 4,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(v_u_50, v_u_50),
		["Parent"] = p51
	})
	local v_u_54 = v_u_3.frame({
		["Name"] = "Face",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0.2,
		["Corner"] = nil,
		["Stroke"] = nil,
		["ZIndex"] = 4,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(44, 44),
		["BackgroundColor3"] = v_u_6.Color.Soot,
		["Corner"] = UDim.new(0.5, 0),
		["Stroke"] = {
			["Color"] = nil,
			["Thickness"] = 1,
			["Color"] = v_u_6.Color.Line
		},
		["Parent"] = v_u_53
	})
	for v55, v56 in { 45, -45 } do
		v_u_3.frame({
			["Name"] = nil,
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["Rotation"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = 0,
			["ZIndex"] = 5,
			["Parent"] = nil,
			["Name"] = v55 == 1 and "A" or "B",
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromOffset(3, 22),
			["Rotation"] = v56,
			["BackgroundColor3"] = v_u_6.Color.Bone,
			["Parent"] = v_u_54
		})
	end
	local v57 = Instance.new("UIScale")
	v57.Parent = v_u_54
	v_u_5.bind(v_u_53, v57, v_u_5.Held.Key, function(p58)
		-- upvalues: (copy) v_u_54
		v_u_54.BackgroundTransparency = p58 and 0 or 0.2
	end)
	local v_u_59 = v_u_7.activated(v_u_53, function()
		-- upvalues: (copy) p_u_52
		p_u_52()
	end)
	return {
		["button"] = v_u_53,
		["destroy"] = function() -- name: destroy
			-- upvalues: (copy) v_u_59, (copy) v_u_53
			v_u_59()
			v_u_53:Destroy()
		end
	}
end
return v_u_8