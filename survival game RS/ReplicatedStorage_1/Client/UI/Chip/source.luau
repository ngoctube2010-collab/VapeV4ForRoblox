local v_u_1 = require(script.Parent.Create)
local v_u_2 = require(script.Parent.Halftone)
local v_u_3 = require(script.Parent.Motion)
local v_u_4 = require(script.Parent.Panel)
local v_u_5 = require(script.Parent.Shape)
local v_u_6 = require(script.Parent.Theme)
local v7 = {}
local v_u_8 = {
	["Dark"] = {
		["fill"] = nil,
		["text"] = nil,
		["transparency"] = nil,
		["dots"] = nil,
		["dotAlpha"] = 0.1,
		["fill"] = v_u_6.Color.Soot,
		["text"] = v_u_6.Color.Bone,
		["transparency"] = v_u_6.Alpha.Panel,
		["dots"] = v_u_6.Color.Line
	},
	["Ghost"] = {
		["fill"] = nil,
		["text"] = nil,
		["transparency"] = nil,
		["dots"] = nil,
		["dotAlpha"] = 0.4,
		["fill"] = v_u_6.Color.Soot,
		["text"] = v_u_6.Color.BoneDim,
		["transparency"] = v_u_6.Alpha.Soft,
		["dots"] = v_u_6.Color.Line
	},
	["Paper"] = {
		["fill"] = nil,
		["text"] = nil,
		["transparency"] = 0,
		["dots"] = nil,
		["dotAlpha"] = 0,
		["fill"] = v_u_6.Color.Bone,
		["text"] = v_u_6.Color.Soot,
		["dots"] = v_u_6.Color.BoneDim
	},
	["Accent"] = {
		["fill"] = nil,
		["text"] = nil,
		["transparency"] = 0,
		["dots"] = nil,
		["dotAlpha"] = 0,
		["fill"] = v_u_6.Color.Ember,
		["text"] = v_u_6.Color.Soot,
		["dots"] = v_u_6.Color.EmberDark
	},
	["Enemy"] = {
		["fill"] = nil,
		["text"] = nil,
		["transparency"] = 0,
		["dots"] = nil,
		["dotAlpha"] = 0,
		["fill"] = v_u_6.Color.Hostile,
		["text"] = v_u_6.Color.Soot,
		["dots"] = v_u_6.Color.Hostile:Lerp(v_u_6.Color.Soot, 0.3)
	},
	["Friendly"] = {
		["fill"] = nil,
		["text"] = nil,
		["transparency"] = 0,
		["dots"] = nil,
		["dotAlpha"] = 0,
		["fill"] = v_u_6.Color.Ally,
		["text"] = v_u_6.Color.Soot,
		["dots"] = v_u_6.Color.Ally:Lerp(v_u_6.Color.Soot, 0.3)
	}
}
function v7.new(p9) -- name: new
	-- upvalues: (copy) v_u_8, (copy) v_u_2, (copy) v_u_5, (copy) v_u_4, (copy) v_u_1
	local v10 = table.clone(p9)
	local v11 = v10.Text or ""
	local v12 = v10.Role or "Label"
	local v13 = v10.Style or "Dark"
	v10.Text = nil
	v10.Role = nil
	v10.Style = nil
	local v14 = v_u_8[v13]
	v10.Color = v14.fill
	v10.Transparency = v14.transparency
	local v15 = v10.Dots
	if type(v15) == "table" or v10.Dots == nil and v_u_2.kit("Chip") then
		local v16 = {
			["preset"] = "Chip",
			["color"] = nil,
			["transparency"] = nil,
			["color"] = v14.dots,
			["transparency"] = v14.dotAlpha
		}
		local v17 = v10.Dots
		if type(v17) == "table" then
			for v18, v19 in v10.Dots do
				v16[v18] = v19
			end
		end
		v10.Dots = v16
	else
		v10.Dots = false
	end
	local v20 = not v10.Size and 0 or v10.Size.Y.Offset
	local v21 = v_u_5.inset(v20)
	return v_u_4.new(v10, { v_u_1.label({
			["Name"] = "Label",
			["Position"] = nil,
			["Size"] = nil,
			["Text"] = nil,
			["Role"] = nil,
			["TextColor3"] = nil,
			["TextXAlignment"] = nil,
			["TextYAlignment"] = nil,
			["ZIndex"] = 2,
			["Position"] = UDim2.fromOffset(v21, 0),
			["Size"] = UDim2.new(1, -v21 * 2, 1, 0),
			["Text"] = string.upper(v11),
			["Role"] = v12,
			["TextColor3"] = v14.text,
			["TextXAlignment"] = Enum.TextXAlignment.Center,
			["TextYAlignment"] = Enum.TextYAlignment.Center
		}) })
end
function v7.setStyle(p22, p23) -- name: setStyle
	-- upvalues: (copy) v_u_8, (copy) v_u_4, (copy) v_u_3, (copy) v_u_6
	local v24 = v_u_8[p23]
	v_u_4.setFill(p22, v24.fill, v24.transparency)
	local v25 = v_u_4.dots(p22)
	if v25 then
		v25.setColor(v24.dots, v24.dotAlpha)
	end
	local v26 = p22:FindFirstChild("Label")
	if v26 and v26:IsA("TextLabel") then
		v_u_3.to(v26, v_u_6.Motion.Fast, {
			["TextColor3"] = v24.text
		})
	end
end
function v7.setText(p27, p28) -- name: setText
	local v29 = p27:FindFirstChild("Label")
	if v29 and v29:IsA("TextLabel") then
		v29.Text = string.upper(p28)
	end
end
return v7