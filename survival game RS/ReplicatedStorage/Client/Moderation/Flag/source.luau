local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1.Shared.Config.Moderation)
local v_u_3 = require(v1.Client.UI.Create)
local v4 = {}
local v_u_5 = v2.ui.flag
function v4.new(p6, p7) -- name: new
	-- upvalues: (copy) v_u_5, (copy) v_u_3
	local v8 = v_u_5.pole[1]
	local v9 = v_u_5.pole[2]
	local v10 = v_u_5.pennant[1]
	local v11 = v_u_5.pennant[2]
	local v12 = p7.zIndex or 1
	local v13 = v_u_3.frame({
		["Name"] = "Flag",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["ClipsDescendants"] = true,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v8 + v10, v9),
		["ZIndex"] = v12,
		["Parent"] = p6
	})
	v_u_3.frame({
		["Name"] = "Pole",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(v8, v9),
		["BackgroundColor3"] = p7.color,
		["ZIndex"] = v12,
		["Parent"] = v13
	})
	v_u_3.frame({
		["Name"] = "Pennant",
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(v8, 0),
		["Size"] = UDim2.fromOffset(v10, v11),
		["BackgroundColor3"] = p7.color,
		["ZIndex"] = v12,
		["Parent"] = v13
	})
	local v14 = v_u_5.notch * 1.4142135623730951
	v_u_3.frame({
		["Name"] = "Notch",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["Rotation"] = 45,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromOffset(v8 + v10, v11 / 2),
		["Size"] = UDim2.fromOffset(v14, v14),
		["BackgroundColor3"] = p7.cut,
		["ZIndex"] = v12 + 1,
		["Parent"] = v13
	})
	return v13
end
return v4