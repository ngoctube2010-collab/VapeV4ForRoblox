local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.Halftone)
local v_u_3 = require(script.Parent.Create)
local v_u_4 = require(script.Parent.Halftone)
local v_u_5 = require(script.Parent.Motion)
local v_u_6 = require(script.Parent.Shape)
local v_u_7 = require(script.Parent.Theme)
return {
	["progress"] = function(p8) -- name: progress
		-- upvalues: (copy) v_u_7, (copy) v_u_3, (copy) v_u_4, (copy) v_u_2, (copy) v_u_5
		local v9 = table.clone(p8)
		local v10 = v9.Color or v_u_7.Color.Ember
		local v11 = v9.Track or v_u_7.Color.Line
		local v12 = v9.Track or v_u_7.Color.Ash
		local v13 = v9.TrackTransparency or v_u_7.Alpha.Soft
		local v14 = v9.Origin or "Left"
		local v15 = v9.Dots == true
		v9.Color = nil
		v9.Track = nil
		v9.TrackTransparency = nil
		v9.Origin = nil
		v9.Dots = nil
		v9.BackgroundColor3 = v11
		v9.BackgroundTransparency = v15 and 1 or v13
		local v_u_16 = v_u_3.frame(v9)
		if v15 then
			local v17 = not v9.Size and 8 or v9.Size.Y.Offset
			local v18 = v_u_4.mount
			local v19 = {
				["preset"] = "Chip",
				["name"] = "Track",
				["direction"] = nil,
				["from"] = 0,
				["to"] = 1,
				["min"] = 0.16,
				["max"] = 0.4,
				["curve"] = 1,
				["pitch"] = nil,
				["budget"] = 90,
				["minSide"] = 0,
				["color"] = nil,
				["transparency"] = nil,
				["direction"] = v14 == "Right" and 180 or 0
			}
			local v20 = v17 * 1.15
			v19.pitch = math.max(4, v20)
			v19.color = v12
			v19.transparency = v_u_2.surfaces.track.alpha
			v18(v_u_16, v19)
		end
		local v_u_21 = v_u_3.frame({
			["Name"] = "Fill",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = 0,
			["Parent"] = nil,
			["AnchorPoint"] = Vector2.new(v14 == "Right" and 1 or 0, 0),
			["Position"] = UDim2.fromScale(v14 == "Right" and 1 or 0, 0),
			["Size"] = UDim2.fromScale(0, 1),
			["BackgroundColor3"] = v10,
			["Parent"] = v_u_16
		})
		return {
			["root"] = v_u_16,
			["set"] = function(p22, p23, p24) -- name: set
				-- upvalues: (ref) v_u_5, (copy) v_u_21, (ref) v_u_7
				local v25 = p24 == true
				if type(p23) == "number" then
					if p23 > 0 then
						p22 = p22 / p23
					else
						p22 = 0
					end
				elseif p23 == true then
					v25 = true
				end
				local v26 = math.clamp(p22, 0, 1)
				if v25 then
					v_u_5.set(v_u_21, {
						["Size"] = UDim2.fromScale(v26, 1)
					})
				else
					v_u_5.to(v_u_21, v_u_7.Motion.Medium, {
						["Size"] = UDim2.fromScale(v26, 1)
					})
				end
			end,
			["setColor"] = function(p27) -- name: setColor
				-- upvalues: (ref) v_u_5, (copy) v_u_21, (ref) v_u_7
				v_u_5.to(v_u_21, v_u_7.Motion.Fast, {
					["BackgroundColor3"] = p27
				})
			end,
			["destroy"] = function() -- name: destroy
				-- upvalues: (copy) v_u_16
				v_u_16:Destroy()
			end
		}
	end,
	["segments"] = function(p28) -- name: segments
		-- upvalues: (copy) v_u_7, (copy) v_u_3, (copy) v_u_6, (copy) v_u_5
		local v29 = table.clone(p28)
		local v_u_30 = v29.Count or 10
		local v31 = v29.Gap or 3
		local v32 = v29.Color or v_u_7.Color.Bone
		local v33 = v29.Track or v_u_7.Color.Soot
		v29.Count = nil
		v29.Gap = nil
		v29.Color = nil
		v29.Track = nil
		v29.BackgroundTransparency = 1
		local v_u_34 = v_u_3.frame(v29)
		local v35 = 1 / v_u_30
		local v_u_36 = {}
		for v37 = 1, v_u_30 do
			local v38 = v_u_3.frame({
				["Name"] = ("Cell%*"):format(v37),
				["Position"] = UDim2.fromScale(v35 * (v37 - 1), 0),
				["Size"] = UDim2.new(v35, -v31, 1, 0),
				["BackgroundColor3"] = v33,
				["BackgroundTransparency"] = v_u_7.Alpha.Soft,
				["Parent"] = v_u_34
			})
			v_u_6.slant(v38, {
				["cut"] = "Both"
			})
			local v39 = v_u_3.frame({
				["Name"] = "Fill",
				["Size"] = nil,
				["BackgroundColor3"] = nil,
				["BackgroundTransparency"] = 1,
				["Parent"] = nil,
				["Size"] = UDim2.fromScale(1, 1),
				["BackgroundColor3"] = v32,
				["Parent"] = v38
			})
			v_u_6.slant(v39, {
				["cut"] = "Both"
			})
			v_u_36[v37] = v39
		end
		local v_u_40 = v32
		return {
			["root"] = v_u_34,
			["set"] = function(p41, p42, p43) -- name: set
				-- upvalues: (copy) v_u_30, (copy) v_u_36, (ref) v_u_5, (ref) v_u_7
				local v44 = type(p42) ~= "number" and 100 or p42
				local v45 = p43 == true and true or p42 == true
				local v46 = v44 / v_u_30
				for v47, v48 in v_u_36 do
					local v49 = (p41 - v46 * (v47 - 1)) / v46
					local v50 = math.clamp(v49, 0, 1)
					local v51 = v50 <= 0 and 1 or 0.55 - v50 * 0.55
					if v50 > 0 and v50 < 1 then
						v51 = 0.75 - v50 * 0.5
					end
					if v45 then
						v_u_5.set(v48, {
							["BackgroundTransparency"] = v51
						})
					else
						v_u_5.to(v48, v_u_7.Motion.Fast, {
							["BackgroundTransparency"] = v51
						})
					end
				end
			end,
			["setColor"] = function(p52) -- name: setColor
				-- upvalues: (ref) v_u_40, (copy) v_u_36, (ref) v_u_5, (ref) v_u_7
				if p52 ~= v_u_40 then
					v_u_40 = p52
					for _, v53 in v_u_36 do
						v_u_5.to(v53, v_u_7.Motion.Fast, {
							["BackgroundColor3"] = p52
						})
					end
				end
			end,
			["destroy"] = function() -- name: destroy
				-- upvalues: (copy) v_u_34
				v_u_34:Destroy()
			end
		}
	end
}