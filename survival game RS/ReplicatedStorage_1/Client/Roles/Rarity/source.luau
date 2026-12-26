local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1.Shared.Config.RolesUi)
local v_u_3 = require(v1.Shared.Logic.DeckText)
local v_u_4 = require(v1.Client.UI.Create)
local v_u_5 = require(v1.Client.UI.Theme)
local v_u_6 = require(script.Parent.Limited)
local v_u_7 = require(script.Parent.Premium)
local v_u_8 = require(script.Parent.Text)
local v_u_9 = {}
local v_u_10 = v2.burst.em
local v_u_11 = v2.deck
function v_u_9.color(p12) -- name: color
	-- upvalues: (copy) v_u_3
	return Color3.fromHex(v_u_3.rarityColor(p12))
end
function v_u_9.tag(p13, p14, p15, p16) -- name: tag
	-- upvalues: (copy) v_u_3, (copy) v_u_10, (copy) v_u_6, (copy) v_u_4, (copy) v_u_9, (copy) v_u_7, (copy) v_u_8, (copy) v_u_5
	local v17 = v_u_3.rarityName(p16)
	local v18 = p14.w
	local v19 = #v17 * v_u_10 * p15
	local v20 = math.ceil(v19) + 8
	local v21 = math.max(v18, v20)
	local v22 = p16 == "LEGENDARY"
	local v23 = v_u_6.is(p16)
	local v24 = v_u_4.frame
	local v25 = {
		["Name"] = "Rarity",
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = 3,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(p14.x, p14.y),
		["Size"] = UDim2.fromOffset(v21, p14.h)
	}
	local v26
	if v22 or v23 then
		v26 = Color3.new(1, 1, 1)
	else
		v26 = v_u_9.color(p16)
	end
	v25.BackgroundColor3 = v26
	v25.ZIndex = p13.ZIndex + 6
	v25.Parent = p13
	local v27 = v24(v25)
	if v22 then
		local v28 = Instance.new("UIGradient")
		v28.Name = "Gold"
		v28.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, v_u_7.goldLight), ColorSequenceKeypoint.new(0.45, v_u_7.gold), ColorSequenceKeypoint.new(1, v_u_7.goldDark) })
		v28.Rotation = 90
		v28.Parent = v27
	elseif v23 then
		local v29 = v_u_6.paint(v27)
		v27.Destroying:Connect(v29.destroy)
	end
	v_u_8.label({
		["Name"] = "Label",
		["Parent"] = nil,
		["Text"] = nil,
		["Size"] = nil,
		["Color"] = nil,
		["XAlign"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v27,
		["Text"] = v17,
		["Size"] = p15,
		["Color"] = v_u_5.Color.Soot,
		["XAlign"] = Enum.TextXAlignment.Center,
		["Box"] = UDim2.fromScale(1, 1),
		["ZIndex"] = v27.ZIndex + 1
	})
	return v27
end
function v_u_9.equipped(p30, p31, p32) -- name: equipped
	-- upvalues: (copy) v_u_4, (copy) v_u_5
	local v33 = v_u_4.frame({
		["Name"] = "EquippedMark",
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = nil,
		["Visible"] = false,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Position"] = p31,
		["Size"] = UDim2.fromOffset(p32, p32),
		["BackgroundColor3"] = v_u_5.Color.Ember,
		["Corner"] = UDim.new(0.5, 0),
		["ZIndex"] = p30.ZIndex + 6,
		["Parent"] = p30
	})
	local v34 = p32 * 0.14
	local v35 = math.max(2, v34)
	for v36, v37 in {
		{
			0.26,
			0.52,
			0.44,
			0.7
		},
		{
			0.44,
			0.7,
			0.76,
			0.32
		}
	} do
		local v38 = v37[1] * p32
		local v39 = v37[2] * p32
		local v40 = v37[3] * p32
		local v41 = v37[4] * p32
		local v42 = v40 - v38
		local v43 = v41 - v39
		local v44 = v_u_4.frame
		local v45 = {
			["Name"] = nil,
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["Rotation"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = 0,
			["ZIndex"] = nil,
			["Parent"] = nil,
			["Name"] = v36 == 1 and "Short" or "Long",
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromOffset((v38 + v40) / 2, (v39 + v41) / 2)
		}
		local v46 = UDim2.fromOffset
		local v47 = v42 * v42 + v43 * v43
		v45.Size = v46(math.sqrt(v47) + v35 / 2, v35)
		local v48 = math.atan2(v43, v42)
		v45.Rotation = math.deg(v48)
		v45.BackgroundColor3 = v_u_5.Color.Soot
		v45.ZIndex = v33.ZIndex + 1
		v45.Parent = v33
		v44(v45)
	end
	return v33
end
function v_u_9.bar(p49, p50) -- name: bar
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_11, (copy) v_u_6
	local v_u_51 = v_u_4.frame({
		["Name"] = "CardsBar",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Corner"] = 4,
		["ClipsDescendants"] = true,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = v_u_5.Color.ConstructInk,
		["BackgroundTransparency"] = v_u_11.bar.track,
		["ZIndex"] = p50,
		["Parent"] = p49
	})
	local v_u_52 = v_u_4.frame({
		["Name"] = "Fill",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Corner"] = 4,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(0, 1),
		["BackgroundColor3"] = v_u_5.Color.Bone,
		["BackgroundTransparency"] = v_u_11.bar.fill,
		["ZIndex"] = p50 + 1,
		["Parent"] = v_u_51
	})
	local v_u_53 = nil
	return {
		["root"] = v_u_51,
		["fill"] = v_u_52,
		["set"] = function(p54, p55, p56, p57, p58) -- name: set
			-- upvalues: (copy) v_u_52, (ref) v_u_53, (ref) v_u_6, (ref) v_u_5, (ref) v_u_11
			v_u_52.Size = UDim2.fromScale(math.clamp(p54, 0, 1), 1)
			if p58 == true and not p56 then
				if v_u_53 == nil then
					v_u_53 = v_u_6.paint(v_u_52, {
						["rotation"] = 0
					})
				end
				local v59 = v_u_52
				local v60
				if p57 == true then
					v60 = Color3.new(1, 1, 1)
				else
					v60 = Color3.new(1, 1, 1):Lerp(v_u_5.Color.ConstructInk, v_u_11.bar.dim)
				end
				v59.BackgroundColor3 = v60
				v_u_52.BackgroundTransparency = v_u_11.bar.fill
			else
				local v61 = v_u_53
				if v61 then
					v_u_53 = nil
					v61.destroy()
				end
				local v62 = v_u_52
				if p56 then
					p55 = v_u_5.Color.Ember
				elseif p57 ~= true then
					p55 = p55:Lerp(v_u_5.Color.ConstructInk, v_u_11.bar.dim)
				end
				v62.BackgroundColor3 = p55
				local v63 = v_u_52
				local v64
				if p56 then
					v64 = v_u_11.bar.ready
				else
					v64 = v_u_11.bar.fill
				end
				v63.BackgroundTransparency = v64
			end
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_53, (copy) v_u_51
			local v65 = v_u_53
			v_u_53 = nil
			if v65 then
				v65.destroy()
			end
			v_u_51:Destroy()
		end
	}
end
return v_u_9