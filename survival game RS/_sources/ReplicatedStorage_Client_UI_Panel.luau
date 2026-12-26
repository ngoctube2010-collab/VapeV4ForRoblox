local v_u_1 = require(script.Parent.Create)
local v_u_2 = require(script.Parent.Halftone)
local v_u_3 = require(script.Parent.Motion)
local v_u_4 = require(script.Parent.Shape)
local v_u_5 = require(script.Parent.Theme)
local v_u_6 = {}
local v_u_7 = v_u_5.Size.Bar
local function v_u_12(p8, p9, p10, p11) -- name: dotsFor
	-- upvalues: (copy) v_u_5
	return p10 and {
		["preset"] = "Accent",
		["color"] = nil,
		["direction"] = nil,
		["color"] = p10,
		["direction"] = p11 == "Top" and 270 or 90
	} or ((0.2126 * p8.R + 0.7152 * p8.G + 0.0722 * p8.B <= 0.2 or p9 > 0.5) and {
		["preset"] = "Panel"
	} or {
		["preset"] = "Chip",
		["color"] = nil,
		["transparency"] = 0,
		["color"] = p8:Lerp(v_u_5.Color.Soot, 0.3)
	})
end
local function v_u_21(p_u_13, p14, p15, p16) -- name: mountDots
	-- upvalues: (copy) v_u_2
	local v17 = table.clone(p14)
	if v17.slant == nil and p15 ~= "None" then
		v17.slant = {
			["cut"] = p15,
			["lean"] = p16
		}
	end
	local v_u_18 = v_u_2.mount(p_u_13, v17).root
	v_u_18.AnchorPoint = Vector2.new(0.5, 0.5)
	v_u_18.Position = UDim2.fromScale(0.5, 0.5)
	p_u_13:GetPropertyChangedSignal("Size"):Connect(function() -- name: fit
		-- upvalues: (copy) p_u_13, (copy) v_u_18
		local v19 = p_u_13.Size.Y.Scale
		v_u_18.Size = UDim2.fromScale(1, v19 <= 0 and 1 or 1 / v19)
	end)
	local v20 = p_u_13.Size.Y.Scale
	v_u_18.Size = UDim2.fromScale(1, v20 <= 0 and 1 or 1 / v20)
end
function v_u_6.new(p22, p23) -- name: new
	-- upvalues: (copy) v_u_5, (copy) v_u_1, (copy) v_u_4, (copy) v_u_2, (copy) v_u_12, (copy) v_u_21, (copy) v_u_7
	local v24 = table.clone(p22)
	local v25 = v24.Color or v_u_5.Color.Soot
	local v26 = v24.Transparency or v_u_5.Alpha.Panel
	local v27 = v24.Cut or "Both"
	local v28 = v24.Lean or 1
	local v29 = v24.Accent
	local v30 = v24.AccentSide or "Bottom"
	local v31 = v24.Dots
	v24.Color = nil
	v24.Transparency = nil
	v24.Cut = nil
	v24.Lean = nil
	v24.Accent = nil
	v24.AccentSide = nil
	v24.Dots = nil
	v24.BackgroundTransparency = 1
	local v32 = v_u_1.frame(v24, p23)
	local v33 = v_u_4.panel(v32, {
		["cut"] = v27,
		["lean"] = v28
	})
	v33.BackgroundColor3 = v25
	v33.BackgroundTransparency = v26
	if type(v31) == "table" or v31 == nil and v_u_2.kit("Panel") then
		local v34 = v_u_12(v25, v26, v29, v30)
		if type(v31) == "table" then
			for v35, v36 in v31 do
				v34[v35] = v36
			end
		end
		v_u_21(v33, v34, v27, v28)
	end
	if v29 then
		local v37 = v_u_1.frame({
			["Name"] = "Accent",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = 0,
			["ZIndex"] = nil,
			["Parent"] = nil,
			["AnchorPoint"] = Vector2.new(0, v30 == "Top" and 0 or 1),
			["Position"] = UDim2.fromScale(0, v30 == "Top" and 0 or 1),
			["Size"] = UDim2.new(1, 0, 0, v_u_7),
			["BackgroundColor3"] = v29,
			["ZIndex"] = v32.ZIndex + 1,
			["Parent"] = v32
		})
		v_u_4.slant(v37, {
			["cut"] = v27,
			["lean"] = v28
		}, v32, v30 == "Top" and "Top" or "Bottom")
	end
	return v32
end
function v_u_6.body(p38) -- name: body
	return p38:FindFirstChild("Body")
end
function v_u_6.dots(p39) -- name: dots
	-- upvalues: (copy) v_u_2
	local v40 = p39:FindFirstChild("Body")
	if v40 then
		return v_u_2.find(v40)
	else
		return nil
	end
end
function v_u_6.setFill(p41, p42, p43, p44) -- name: setFill
	-- upvalues: (copy) v_u_3, (copy) v_u_6, (copy) v_u_5
	local v45 = {
		["BackgroundColor3"] = p42
	}
	if p43 then
		v45.BackgroundTransparency = p43
	end
	if p44 then
		v_u_3.set(v_u_6.body(p41), v45)
	else
		v_u_3.to(v_u_6.body(p41), v_u_5.Motion.Fast, v45)
	end
end
return v_u_6