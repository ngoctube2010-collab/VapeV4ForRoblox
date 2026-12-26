local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1.Shared.Config.Cards)
local v_u_3 = require(v1.Shared.Config.Roles)
local v_u_4 = require(v1.Client.UI.Create)
local v_u_5 = require(v1.Client.UI.Halftone)
local v_u_6 = require(v1.Client.UI.Theme)
local v_u_7 = {}
local v_u_8 = v2.ui.chest.reveal.mini
local v_u_9 = v2.ui.chest.reveal.pile
local v_u_10 = Color3.new(1, 1, 1)
function v_u_7.mini(p11, p12, p13, p14) -- name: mini
	-- upvalues: (copy) v_u_4, (copy) v_u_6, (copy) v_u_10, (copy) v_u_5, (copy) v_u_3
	local v15 = v_u_4.frame
	local v16 = {
		["Name"] = "Mini",
		["AnchorPoint"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = nil,
		["Stroke"] = nil,
		["ZIndex"] = nil,
		["Visible"] = false,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Size"] = UDim2.fromOffset(p13, p14),
		["BackgroundColor3"] = v_u_6.Color.Bone,
		["Corner"] = UDim.new(0.1, 0),
		["Stroke"] = {
			["Color"] = nil,
			["Thickness"] = 1.5,
			["Transparency"] = 0.2,
			["Color"] = v_u_10
		},
		["ZIndex"] = p12,
		["Parent"] = p11
	}
	local v_u_17 = v15(v16)
	local v_u_18 = v_u_4.frame({
		["Name"] = "Face",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.84, 0.88),
		["BackgroundColor3"] = v_u_6.Color.Bone,
		["Corner"] = UDim.new(0.1, 0),
		["ZIndex"] = p12,
		["Parent"] = v_u_17
	})
	local v_u_19 = v_u_4.image({
		["Name"] = "Art",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["ScaleType"] = nil,
		["Image"] = "",
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.96, 0.96),
		["ScaleType"] = Enum.ScaleType.Fit,
		["ZIndex"] = p12,
		["Parent"] = v_u_18
	})
	local v_u_20 = v_u_17:FindFirstChildOfClass("UIStroke")
	local v_u_21 = v_u_5.mount(v_u_18, {
		["preset"] = "Chip",
		["corner"] = 4,
		["budget"] = 18
	})
	return {
		["frame"] = v_u_17,
		["dress"] = function(p22, p23) -- name: dress
			-- upvalues: (copy) v_u_17, (copy) v_u_18, (ref) v_u_10, (copy) v_u_21, (copy) v_u_19, (ref) v_u_3
			v_u_17.BackgroundColor3 = p23
			v_u_18.BackgroundColor3 = p23:Lerp(v_u_10, 0.45)
			v_u_21.setColor(p23, 0.15)
			local v24 = v_u_19
			local v25
			if p22 then
				v25 = v_u_3.byId[p22]
			else
				v25 = nil
			end
			local v26 = not v25 and 0 or v25.art
			v24.Image = (type(v26) ~= "number" or v26 <= 0) and "" or ("rbxassetid://%*"):format(v26)
		end,
		["fade"] = function(p27) -- name: fade
			-- upvalues: (copy) v_u_17, (copy) v_u_18, (copy) v_u_21, (copy) v_u_19, (copy) v_u_20
			v_u_17.BackgroundTransparency = p27
			v_u_18.BackgroundTransparency = p27
			v_u_21.setVisible(p27 < 0.5)
			v_u_19.ImageTransparency = p27
			if v_u_20 then
				v_u_20.Transparency = p27 * 0.8 + 0.2
			end
		end
	}
end
function v_u_7.new(p28, p29, p30, p31) -- name: new
	-- upvalues: (copy) v_u_4, (copy) v_u_9, (copy) v_u_7, (copy) v_u_8
	local v_u_32 = v_u_4.frame({
		["Name"] = "Pour",
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["ZIndex"] = p29,
		["Parent"] = p28
	})
	local v33 = p31 or p29
	local v_u_34 = v_u_4.frame({
		["Name"] = "Pile",
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["ZIndex"] = v33,
		["Parent"] = p28
	})
	local v_u_35 = {}
	for v36 = 1, v_u_9.most do
		local v37 = v_u_7.mini(v_u_34, v33, v_u_8.w, v_u_8.h)
		v37.frame.Name = ("Piled%*"):format(v36)
		table.insert(v_u_35, v37)
	end
	local v_u_38 = {}
	local v_u_39 = 0
	for v40 = 1, math.max(0, p30) do
		local v41 = v_u_7.mini(v_u_32, p29, v_u_8.w, v_u_8.h)
		v41.frame.Name = ("Mini%*"):format(v40)
		table.insert(v_u_38, v41)
	end
	local v_u_42 = 0
	local v_u_43 = nil
	return {
		["dress"] = function(p44, p45) -- name: dress
			-- upvalues: (ref) v_u_43, (copy) v_u_38, (copy) v_u_35
			v_u_43 = p45
			for _, v46 in v_u_38 do
				v46.dress(p44, p45)
			end
			for _, v47 in v_u_35 do
				v47.dress(p44, p45)
			end
		end,
		["place"] = function(p48, p49, p50, p51, p52) -- name: place
			-- upvalues: (copy) v_u_38, (ref) v_u_42, (ref) v_u_43, (ref) v_u_8
			local v53 = v_u_38[p48]
			if v53 ~= nil then
				local v54 = v53.frame
				if not v54.Visible then
					v54.Visible = true
					v_u_42 = v_u_42 + 1
				end
				if v_u_43 ~= p51 then
					v54.BackgroundColor3 = p51
				end
				local v55 = math.clamp(p52, 0, 1) * 0.3 + 0.7
				v54.Position = UDim2.fromOffset(p49, p50)
				v54.Size = UDim2.fromOffset(v_u_8.w * v55, v_u_8.h * v55)
				v54.Rotation = (1 - p52) * -24
			end
		end,
		["hide"] = function(p56) -- name: hide
			-- upvalues: (copy) v_u_38, (ref) v_u_42, (ref) v_u_39, (copy) v_u_35
			for v57 = math.max(1, p56), #v_u_38 do
				local v58 = v_u_38[v57].frame
				if not v58.Visible then
					continue
				end
				v58.Visible = false
				v_u_42 = v_u_42 - 1
			end
			if p56 <= 1 and v_u_39 > 0 then
				for _, v59 in v_u_35 do
					v59.frame.Visible = false
				end
				v_u_39 = 0
			end
		end,
		["pile"] = function(p60, p61, p62, p63, p64, p65) -- name: pile
			-- upvalues: (copy) v_u_35, (ref) v_u_9, (ref) v_u_43, (ref) v_u_39
			local v66 = math.floor(p60)
			local v67 = #v_u_35
			local v68 = math.clamp(v66, 0, v67)
			for v69, v70 in v_u_35 do
				local v71 = v70.frame
				local v72 = v69 <= v68
				v71.Visible = v72
				if not v72 then
					continue
				end
				local v73 = v69 % 2 == 0 and -1 or 1
				v71.Position = UDim2.fromOffset(p61 + v73 * v_u_9.step * v69, p62 + v_u_9.drop * v69)
				v71.Size = UDim2.fromOffset(p63, p64)
				v71.Rotation = v73 * (v_u_9.turn0 + v_u_9.turn * v69)
				if v_u_43 == p65 then
					continue
				end
				v71.BackgroundColor3 = p65
			end
			v_u_39 = v68
		end,
		["shown"] = function() -- name: shown
			-- upvalues: (ref) v_u_42
			return v_u_42
		end,
		["piled"] = function() -- name: piled
			-- upvalues: (ref) v_u_39
			return v_u_39
		end,
		["made"] = function() -- name: made
			-- upvalues: (copy) v_u_38
			return #v_u_38
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (copy) v_u_32, (copy) v_u_34
			v_u_32:Destroy()
			v_u_34:Destroy()
		end
	}
end
return v_u_7