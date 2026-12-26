local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.RolesUi)
local v_u_3 = require(v1.Shared.Logic.RolesText)
local v_u_4 = require(v1.Client.UI.Create)
local v_u_5 = require(v1.Client.UI.Motion)
local v_u_6 = require(v1.Client.UI.Press)
local v_u_7 = require(v1.Client.Audio.Sfx)
local v_u_8 = require(v1.Client.UI.Theme)
local v_u_9 = require(v1.Client.UI.Ward)
local v_u_10 = require(v1.Client.Input.Touches)
local v_u_11 = require(script.Parent.Text)
local v_u_12 = {}
local v_u_13 = v_u_2.coin
function v_u_12.coin(p14, p15) -- name: coin
	-- upvalues: (copy) v_u_4, (copy) v_u_8, (copy) v_u_11, (copy) v_u_13, (copy) v_u_9
	local v16 = v_u_4.frame
	local v17 = {
		["Name"] = "Coin",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0.1,
		["Corner"] = nil,
		["Stroke"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(p15, p15),
		["BackgroundColor3"] = v_u_8.Color.Soot,
		["Corner"] = UDim.new(0.5, 0),
		["Stroke"] = {
			["Color"] = v_u_11.coinColor,
			["Thickness"] = v_u_13.ring
		},
		["ZIndex"] = p14.ZIndex + 1,
		["Parent"] = p14
	}
	local v18 = v16(v17)
	local v19 = v_u_9.frame
	local v20 = p15 * v_u_13.ward
	local v21 = math.floor(v20)
	local v22 = v19(v18, math.max(5, v21), v_u_11.coinColor)
	v22.AnchorPoint = Vector2.new(0.5, 0.5)
	v22.Position = UDim2.fromScale(0.5, 0.5)
	v22.ZIndex = v18.ZIndex + 1
	for _, v23 in v22:GetDescendants() do
		if not v23:IsA("GuiObject") then
			continue
		end
		v23.ZIndex = v18.ZIndex + 1
	end
	return v18
end
function v_u_12.new(p24, p25) -- name: new
	-- upvalues: (copy) v_u_13, (copy) v_u_8, (copy) v_u_4, (copy) v_u_6, (copy) v_u_10, (copy) v_u_12, (copy) v_u_11, (copy) v_u_3, (copy) v_u_5, (copy) v_u_7, (copy) v_u_2
	local v26 = p25 or {}
	local v27 = v26.textSize or v_u_13.size
	local v28 = v26.height
	if not v28 then
		local v29 = v27 * 1.25
		v28 = math.ceil(v29)
	end
	local v30 = v27 * 0.95
	local v31 = math.floor(v30)
	local v32 = {
		["Name"] = "CoinChip",
		["Size"] = nil,
		["AutomaticSize"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Corner"] = nil,
		["Padding"] = nil,
		["List"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(0, v28),
		["AutomaticSize"] = Enum.AutomaticSize.X,
		["BackgroundColor3"] = v_u_8.Color.Soot,
		["BackgroundTransparency"] = not v26.face and 1 or v_u_13.alpha
	}
	local v33
	if v26.face then
		v33 = UDim.new(0.5, 0)
	else
		v33 = nil
	end
	v32.Corner = v33
	v32.Padding = v26.face and {
		["Left"] = 8,
		["Right"] = 12
	} or nil
	v32.List = {
		["Dir"] = "Horizontal",
		["Gap"] = nil,
		["VAlign"] = "Center",
		["Gap"] = v_u_13.gap
	}
	v32.ZIndex = p24.ZIndex + 1
	v32.Parent = p24
	local v_u_34 = v26.tap
	local v_u_35 = nil
	local v_u_36
	if v_u_34 then
		v_u_36 = v_u_4.button(v32)
		v_u_36.Text = ""
		v_u_36.Selectable = true
		if v26.face then
			v_u_6.bind(v_u_36, nil, 1, function(p37)
				-- upvalues: (copy) v_u_36, (ref) v_u_13
				v_u_36.BackgroundTransparency = p37 and 0 or v_u_13.alpha
			end)
		end
		v_u_35 = v_u_10.activated(v_u_36, function()
			-- upvalues: (copy) v_u_34
			v_u_34()
		end)
	else
		v_u_36 = v_u_4.frame(v32)
	end
	v_u_12.coin(v_u_36, v31).LayoutOrder = 1
	local v_u_38 = v_u_11.label({
		["Name"] = "Balance",
		["Parent"] = nil,
		["Text"] = "",
		["Size"] = nil,
		["Color"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v_u_36,
		["Size"] = v27,
		["Color"] = v26.color or v_u_8.Color.Bone,
		["ZIndex"] = v_u_36.ZIndex + 1
	})
	v_u_38.LayoutOrder = 2
	local v_u_39 = nil
	local v_u_40 = nil
	local v_u_41 = nil
	return {
		["root"] = v_u_36,
		["number"] = v_u_38,
		["set"] = function(p42, p43) -- name: set
			-- upvalues: (ref) v_u_40, (ref) v_u_41, (ref) v_u_39, (ref) v_u_5, (copy) v_u_38, (ref) v_u_3, (ref) v_u_13, (ref) v_u_7, (ref) v_u_2
			local v44 = math.floor(p42)
			local v_u_45 = math.max(0, v44)
			if v_u_40 == v_u_45 then
				return
			else
				v_u_40 = v_u_45
				local v46 = v_u_41
				v_u_41 = nil
				if v46 and coroutine.running() ~= v46 then
					local v47 = task.cancel
					pcall(v47, v46)
				end
				local v_u_48 = v_u_39
				if v_u_48 == nil or (p43 == true or not v_u_5.enabled()) then
					v_u_39 = v_u_45
					v_u_38.Text = v_u_3.coins(v_u_45)
				else
					local v_u_49 = os.clock()
					v_u_41 = task.spawn(function()
						-- upvalues: (copy) v_u_49, (ref) v_u_13, (copy) v_u_48, (copy) v_u_45, (ref) v_u_39, (ref) v_u_38, (ref) v_u_3, (ref) v_u_7, (ref) v_u_2, (ref) v_u_41
						while true do
							local v50 = (os.clock() - v_u_49) / v_u_13.tickS
							local v51 = math.clamp(v50, 0, 1)
							local v52 = v_u_48 + (v_u_45 - v_u_48) * v51 + 0.5
							local v53 = math.floor(v52)
							v_u_39 = v53
							v_u_38.Text = v_u_3.coins(v53)
							v_u_7.ui(v_u_2.sounds.tick)
							if v51 >= 1 then
								break
							end
							task.wait(0.06)
						end
						v_u_41 = nil
					end)
				end
			end
		end,
		["value"] = function() -- name: value
			-- upvalues: (ref) v_u_40
			return v_u_40
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_41, (ref) v_u_35, (ref) v_u_36
			local v54 = v_u_41
			v_u_41 = nil
			if v54 and coroutine.running() ~= v54 then
				local v55 = task.cancel
				pcall(v55, v54)
			end
			local v56 = v_u_35
			v_u_35 = nil
			if v56 then
				v56()
			end
			v_u_36:Destroy()
		end
	}
end
return v_u_12