local v_u_1 = game:GetService("ContentProvider")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = require(v2.Shared.Config.RolesUi)
local v_u_4 = require(v2.Shared.Logic.RolesLayout)
local v_u_5 = require(v2.Shared.Util.Trove)
local v_u_6 = require(v2.Client.UI.Create)
local v_u_7 = require(script.Parent.CoinChip)
local v8 = {}
local v_u_9 = v_u_3.premium.glow
local v_u_10 = v_u_3.artLate
local v_u_11 = Color3.fromHex(v_u_3.premium.goldLight)
local v_u_12 = {}
local function v_u_25(p13, p14, p15, p16, p17, p18) -- name: drawGlow
	-- upvalues: (copy) v_u_6, (copy) v_u_4
	local v19 = {}
	local v20 = 1
	if p18 then
		p13 = v_u_6.frame({
			["Name"] = "GlowBox",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["SizeConstraint"] = nil,
			["ZIndex"] = nil,
			["Parent"] = nil,
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(1, 1),
			["SizeConstraint"] = Enum.SizeConstraint.RelativeXX,
			["ZIndex"] = p17,
			["Parent"] = p13
		})
	end
	for v21, v22 in v_u_4.glow(p16.rings, p16.peak, p16.falloff) do
		local v23 = v22.scale / v20
		v20 = v22.scale
		p13 = v_u_6.frame({
			["Name"] = nil,
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = 1,
			["Corner"] = nil,
			["ZIndex"] = nil,
			["Parent"] = nil,
			["Name"] = v21 == 1 and "Glow" or ("Ring%*"):format(v21),
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(v23, v23),
			["BackgroundColor3"] = p14:Lerp(p15, v22.mix),
			["Corner"] = UDim.new(0.5, 0),
			["ZIndex"] = p17,
			["Parent"] = p13
		})
		local v24 = {
			["frame"] = p13,
			["alpha"] = v22.alpha
		}
		table.insert(v19, v24)
	end
	return v19
end
function v8.new(p26, p_u_27) -- name: new
	-- upvalues: (copy) v_u_6, (copy) v_u_9, (copy) v_u_25, (copy) v_u_11, (copy) v_u_5, (copy) v_u_12, (copy) v_u_1, (copy) v_u_10
	local v28 = p_u_27.z or p26.ZIndex + 1
	local v_u_29 = v_u_6.frame({
		["Name"] = "Art",
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(p_u_27.size, p_u_27.height or p_u_27.size),
		["ZIndex"] = v28,
		["Parent"] = p26
	})
	local v30
	if p_u_27.height == nil then
		v30 = false
	else
		v30 = p_u_27.height ~= p_u_27.size
	end
	local v31 = p_u_27.glowShape or v_u_9
	local v_u_32 = not p_u_27.glow and {} or v_u_25(v_u_29, p_u_27.glow, p_u_27.glowMiddle or v_u_11, v31, v28, v30)
	local v33 = v31.fallback
	for _, v34 in v_u_32 do
		v34.frame.BackgroundTransparency = 1 - v34.alpha * v33
	end
	local v_u_35 = v_u_6.frame({
		["Name"] = "Fallback",
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["ZIndex"] = v28 + 1,
		["Parent"] = v_u_29
	})
	p_u_27.fallback(v_u_35)
	local v_u_36 = v_u_5.new()
	local v_u_37 = true
	local v_u_38 = false
	local v_u_39 = Color3.new(1, 1, 1)
	local v_u_40 = p_u_27.image
	local v_u_41, v_u_42, v_u_43
	if type(v_u_40) == "number" and v_u_40 > 0 then
		local v_u_44 = Instance.new("ImageLabel")
		v_u_41 = v_u_44
		v_u_44.Name = "Render"
		v_u_44.BackgroundTransparency = 1
		v_u_44.Size = UDim2.fromScale(1, 1)
		v_u_44.ScaleType = Enum.ScaleType.Fit
		v_u_44.ImageTransparency = 0
		v_u_44.ZIndex = v28 + 2
		v_u_44.Image = ("rbxassetid://%*"):format(v_u_40)
		v_u_44.Parent = v_u_29
		if v_u_12[v_u_40] then
			if v_u_38 or not v_u_37 then
				v_u_42 = v_u_37
				v_u_43 = v_u_38
			else
				v_u_38 = true
				v_u_35.Visible = false
				v_u_42 = v_u_37
				v_u_43 = v_u_38
				for _, v45 in v_u_32 do
					v45.frame.BackgroundTransparency = 1 - v45.alpha * 1
				end
				local v46 = p_u_27.shown
				if v46 then
					v46()
				end
			end
		else
			task.spawn(function()
				-- upvalues: (ref) v_u_1, (copy) v_u_44, (ref) v_u_12, (copy) v_u_40, (ref) v_u_38, (ref) v_u_37, (copy) v_u_35, (copy) v_u_32, (copy) p_u_27, (copy) v_u_36, (ref) v_u_10
				local function v48()
					-- upvalues: (ref) v_u_1, (ref) v_u_44, (ref) v_u_12, (ref) v_u_40
					v_u_1:PreloadAsync({ v_u_44 }, function(_, p47)
						-- upvalues: (ref) v_u_12, (ref) v_u_40
						if p47 == Enum.AssetFetchStatus.Success then
							v_u_12[v_u_40] = true
						end
					end)
				end
				pcall(v48)
				if not v_u_12[v_u_40] then
					local function v49()
						-- upvalues: (ref) v_u_44
						return v_u_44.IsLoaded
					end
					local v50, v51 = pcall(v49)
					if v50 and v51 == true then
						v_u_12[v_u_40] = true
					end
				end
				if v_u_12[v_u_40] then
					if not v_u_38 then
						if not v_u_37 then
							return
						end
						v_u_38 = true
						v_u_35.Visible = false
						for _, v52 in v_u_32 do
							v52.frame.BackgroundTransparency = 1 - v52.alpha * 1
						end
						local v53 = p_u_27.shown
						if v53 then
							v53()
							return
						end
					end
				elseif v_u_37 then
					v_u_36:Add(task.spawn(function()
						-- upvalues: (ref) v_u_10, (ref) v_u_37, (ref) v_u_44, (ref) v_u_12, (ref) v_u_40, (ref) v_u_38, (ref) v_u_35, (ref) v_u_32, (ref) p_u_27
						local v54 = v_u_10.forS / v_u_10.pollS
						for _ = 1, math.ceil(v54) do
							task.wait(v_u_10.pollS)
							if v_u_37 then
								local function v55()
									-- upvalues: (ref) v_u_44
									return v_u_44.IsLoaded
								end
								local v56, v57 = pcall(v55)
								if not v_u_12[v_u_40] and (not v56 or v57 ~= true) then
									continue
								end
								v_u_12[v_u_40] = true
								if not v_u_38 then
									if not v_u_37 then
										return
									end
									v_u_38 = true
									v_u_35.Visible = false
									for _, v58 in v_u_32 do
										v58.frame.BackgroundTransparency = 1 - v58.alpha * 1
									end
									local v59 = p_u_27.shown
									if v59 then
										v59()
									end
								end
							end
						end
					end))
				end
			end)
			v_u_42 = v_u_37
			v_u_43 = v_u_38
		end
	else
		v_u_42 = v_u_37
		v_u_43 = v_u_38
		v_u_41 = nil
	end
	local v60 = {
		["root"] = v_u_29
	}
	local v61
	if v_u_32[1] then
		v61 = v_u_32[1].frame
	else
		v61 = nil
	end
	v60.glow = v61
	function v60.loaded() -- name: loaded
		-- upvalues: (ref) v_u_43
		return v_u_43
	end
	function v60.tint(p62) -- name: tint
		-- upvalues: (ref) v_u_39, (ref) v_u_41
		v_u_39 = p62
		local v63 = v_u_41
		if v63 then
			v63.ImageColor3 = v_u_39
		end
	end
	function v60.destroy() -- name: destroy
		-- upvalues: (ref) v_u_42, (copy) v_u_36, (copy) v_u_29
		v_u_42 = false
		v_u_36:Clean()
		v_u_29:Destroy()
	end
	return v60
end
function v8.pile(p64, p65) -- name: pile
	-- upvalues: (copy) v_u_3, (copy) v_u_7
	local v66 = v_u_3.shop.pileCoins
	local v67 = p65 * 0.46
	local v68 = math.floor(v67)
	local v69 = { Vector2.new(0.33, 0.62), Vector2.new(0.67, 0.62), Vector2.new(0.5, 0.36) }
	local v70 = #v69
	for v71 = 1, math.min(v66, v70) do
		local v72 = v_u_7.coin(p64, v68)
		v72.Name = ("PileCoin%*"):format(v71)
		v72.AnchorPoint = Vector2.new(0.5, 0.5)
		v72.Position = UDim2.fromScale(v69[v71].X, v69[v71].Y)
		v72.ZIndex = p64.ZIndex + v71
		for _, v73 in v72:GetDescendants() do
			if not v73:IsA("GuiObject") then
				continue
			end
			v73.ZIndex = v72.ZIndex + 1
		end
	end
end
return v8