local v_u_1 = game:GetService("GuiService")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("UserInputService")
local v_u_4 = require(script.Parent.Parent.Input.Preview)
local v5 = require(v2.Shared.Util.Signal)
local v_u_6 = require(script.Parent.Theme)
local v_u_7 = {}
local v_u_8 = Vector2.new(1280, 720)
v_u_7.Changed = v5.new()
v_u_7.InsetsChanged = v5.new()
v_u_7.TopbarChanged = v5.new()
local v_u_9 = v_u_8
local v_u_10 = 1
local v_u_11 = {
	["left"] = 0,
	["top"] = 0,
	["right"] = 0,
	["bottom"] = 0
}
local v_u_12 = {
	["height"] = 0,
	["left"] = 0,
	["right"] = nil,
	["right"] = v_u_8.X
}
local v_u_13 = 0
local v_u_14 = nil
local v_u_15 = nil
local v_u_16 = {}
local v_u_17 = nil
function v_u_7.isTouch() -- name: isTouch
	-- upvalues: (ref) v_u_14, (copy) v_u_4, (copy) v_u_3
	if v_u_14 ~= nil then
		return v_u_14
	end
	if v_u_4.touch() then
		return true
	end
	local v18 = v_u_3.TouchEnabled
	if v18 then
		v18 = not v_u_3.KeyboardEnabled
	end
	return v18
end
function v_u_7.compute(p19, p20) -- name: compute
	-- upvalues: (copy) v_u_8
	local v21 = p19.X / v_u_8.X
	local v22 = p19.Y / v_u_8.Y
	local v23 = math.min(v21, v22)
	if p20 then
		v23 = math.max(v23, 0.8)
	end
	return math.clamp(v23, 0.5, 3)
end
local function v_u_35(p24) -- name: measureInsets
	-- upvalues: (copy) v_u_1
	local function v25()
		-- upvalues: (ref) v_u_1
		return v_u_1:GetInsetArea(Enum.ScreenInsets.None), v_u_1:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
	end
	local v26, v27, v28 = pcall(v25)
	if v26 then
		local v29 = v28.Min.X - v27.Min.X
		local v30 = v28.Min.Y - v27.Min.Y
		local v31 = v27.Max.X - v28.Max.X
		local v32 = v27.Max.Y - v28.Max.Y
		local v33 = p24.X * 0.25
		local v34 = p24.Y * 0.25
		if v29 < 0 or (v31 < 0 or (v30 < 0 or (v32 < 0 or (v33 < v29 or (v33 < v31 or (v34 < v30 or v34 < v32)))))) then
			return 0, 0, 0, 0
		else
			return v29, v30, v31, v32
		end
	else
		return 0, 0, 0, 0
	end
end
local function v_u_45(p36) -- name: measureTopbar
	-- upvalues: (copy) v_u_1
	local function v37()
		-- upvalues: (ref) v_u_1
		return v_u_1.TopbarInset
	end
	local v38, v39 = pcall(v37)
	if not v38 or typeof(v39) ~= "Rect" then
		return 0, 0, p36.X
	end
	local v40 = v39.Max.Y
	if v40 <= 0 or p36.Y * 0.25 < v40 then
		return 0, 0, p36.X
	end
	local v41 = v39.Min.X
	local v42 = math.max(v41, 0)
	local v43 = v39.Max.X
	local v44 = p36.X
	return v40, v42, math.min(v43, v44)
end
local function v_u_52(p46) -- name: screenOf
	-- upvalues: (copy) v_u_1
	local function v47()
		-- upvalues: (ref) v_u_1
		return v_u_1:GetInsetArea(Enum.ScreenInsets.None)
	end
	local v48, v49 = pcall(v47)
	if v48 and typeof(v49) == "Rect" then
		local v50 = v49.Max.X - v49.Min.X
		local v51 = v49.Max.Y - v49.Min.Y
		if p46.X <= v50 and (p46.Y <= v51 and (v50 <= p46.X * 1.5 and v51 <= p46.Y * 1.5)) then
			return Vector2.new(v50, v51)
		else
			return p46
		end
	else
		return p46
	end
end
local function v_u_74() -- name: update
	-- upvalues: (ref) v_u_17, (copy) v_u_4, (copy) v_u_52, (ref) v_u_9, (ref) v_u_15, (copy) v_u_7, (copy) v_u_35, (copy) v_u_45, (ref) v_u_13, (ref) v_u_12, (ref) v_u_10, (ref) v_u_11
	v_u_17 = v_u_4.viewport()
	local v_u_53 = workspace.CurrentCamera
	local v54
	if v_u_53 == nil then
		v54 = nil
	else
		local v55
		v55, v54 = pcall(function()
			-- upvalues: (copy) v_u_53
			return v_u_53.ViewportSize
		end)
		if not v55 or (v54.X <= 0 or v54.Y <= 0) then
			v54 = nil
		end
	end
	local v56 = v_u_17
	if not v56 then
		local v57
		if v54 then
			v57 = v_u_52(v54)
		else
			v57 = nil
		end
		v56 = v57 or v_u_9
	end
	local v58 = v56 ~= v_u_9
	v_u_9 = v56
	local v59 = v_u_15 or v_u_7.compute(v56, v_u_7.isTouch())
	local v60, v61, v62, v63 = v_u_35(v56)
	local v64, v65, v66 = v_u_45(v56)
	local v67 = math.max(v61, v64)
	local v68 = {
		["height"] = v64 / v59,
		["left"] = v65 / v59,
		["right"] = v66 / v59
	}
	local v69 = v68.height ~= v_u_13
	v_u_13 = v68.height
	local v70
	if v_u_12.height > 0 and (v_u_12.left == 0 and v68.height > 0) then
		v70 = v68.left > 0
	else
		v70 = false
	end
	local v71 = v58 or (v59 ~= v_u_10 and true or (v_u_12.height == 0 ~= (v68.height == 0) and true or v70))
	if v71 then
		v71 = (v68.height ~= v_u_12.height or v68.left ~= v_u_12.left) and true or v68.right ~= v_u_12.right
	end
	if v71 then
		v_u_12 = v68
	end
	local v72 = {
		["left"] = v60 / v59,
		["top"] = v67 / v59,
		["right"] = v62 / v59,
		["bottom"] = v63 / v59
	}
	local v73 = v69 or ((v72.left ~= v_u_11.left or (v72.top ~= v_u_11.top or v72.right ~= v_u_11.right)) and true or v72.bottom ~= v_u_11.bottom)
	v_u_11 = v72
	if v59 ~= v_u_10 or v58 then
		v_u_10 = v59
		v_u_7.Changed:Fire(v_u_10)
	end
	if v73 then
		v_u_7.InsetsChanged:Fire(v_u_11)
	end
	if v71 then
		v_u_7.TopbarChanged:Fire(v_u_12)
	end
end
local v_u_75 = nil
local function v77() -- name: bindCamera
	-- upvalues: (ref) v_u_75, (copy) v_u_74
	if v_u_75 then
		v_u_75:Disconnect()
		v_u_75 = nil
	end
	local v76 = workspace.CurrentCamera
	if v76 then
		v_u_75 = v76:GetPropertyChangedSignal("ViewportSize"):Connect(v_u_74)
	end
	v_u_74()
end
workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(v77)
pcall(function()
	-- upvalues: (copy) v_u_1, (copy) v_u_74
	v_u_1.SafeZoneOffsetsChanged:Connect(v_u_74)
end)
pcall(function()
	-- upvalues: (copy) v_u_1, (copy) v_u_74
	v_u_1:GetPropertyChangedSignal("TopbarInset"):Connect(v_u_74)
end)
v_u_3:GetPropertyChangedSignal("KeyboardEnabled"):Connect(v_u_74)
v_u_4.Changed:Connect(v_u_74)
if v_u_75 then
	v_u_75:Disconnect()
	v_u_75 = nil
end
local v78 = workspace.CurrentCamera
if v78 then
	v_u_75 = v78:GetPropertyChangedSignal("ViewportSize"):Connect(v_u_74)
end
v_u_74()
function v_u_7.setTouch(p79) -- name: setTouch
	-- upvalues: (ref) v_u_14, (copy) v_u_74
	v_u_14 = p79
	v_u_74()
end
function v_u_7.force(p80) -- name: force
	-- upvalues: (ref) v_u_15, (copy) v_u_74
	v_u_15 = p80
	v_u_74()
end
function v_u_7.get() -- name: get
	-- upvalues: (ref) v_u_10
	return v_u_10
end
function v_u_7.viewport() -- name: viewport
	-- upvalues: (ref) v_u_9
	return v_u_9
end
function v_u_7.canvas() -- name: canvas
	-- upvalues: (ref) v_u_9, (ref) v_u_10
	return v_u_9 / v_u_10
end
function v_u_7.toLayer(p81) -- name: toLayer
	-- upvalues: (ref) v_u_10
	return p81 / v_u_10
end
function v_u_7.toPixels(p82) -- name: toPixels
	-- upvalues: (ref) v_u_10
	return p82 * v_u_10
end
function v_u_7.insets() -- name: insets
	-- upvalues: (ref) v_u_11
	return v_u_11
end
function v_u_7.topbar() -- name: topbar
	-- upvalues: (ref) v_u_12
	return v_u_12
end
function v_u_7.padding(p83) -- name: padding
	-- upvalues: (copy) v_u_6, (ref) v_u_11, (copy) v_u_7
	local v_u_84 = p83 or v_u_6.Space.Edge
	local v_u_85 = Instance.new("UIPadding")
	local function v86() -- name: apply
		-- upvalues: (copy) v_u_85, (ref) v_u_11, (copy) v_u_84
		v_u_85.PaddingLeft = UDim.new(0, v_u_11.left + v_u_84)
		v_u_85.PaddingRight = UDim.new(0, v_u_11.right + v_u_84)
		v_u_85.PaddingTop = UDim.new(0, v_u_11.top + v_u_84)
		v_u_85.PaddingBottom = UDim.new(0, v_u_11.bottom + v_u_84)
	end
	v86()
	local v_u_87 = v_u_7.InsetsChanged:Connect(v86)
	v_u_85.Destroying:Once(function()
		-- upvalues: (copy) v_u_87
		v_u_87:Disconnect()
	end)
	return v_u_85
end
function v_u_7.attach(p_u_88) -- name: attach
	-- upvalues: (ref) v_u_10, (ref) v_u_17, (copy) v_u_16, (copy) v_u_7
	local v_u_89 = Instance.new("UIScale")
	local function v93() -- name: apply
		-- upvalues: (copy) v_u_89, (ref) v_u_10, (ref) v_u_17, (copy) p_u_88
		v_u_89.Scale = v_u_10
		local v90 = v_u_17
		local v91 = p_u_88
		local v92
		if v90 then
			v92 = UDim2.fromOffset(v90.X / v_u_10, v90.Y / v_u_10)
		else
			v92 = UDim2.fromScale(1 / v_u_10, 1 / v_u_10)
		end
		v91.Size = v92
	end
	v_u_89.Scale = v_u_10
	local v94 = v_u_17
	local v95
	if v94 then
		v95 = UDim2.fromOffset(v94.X / v_u_10, v94.Y / v_u_10)
	else
		v95 = UDim2.fromScale(1 / v_u_10, 1 / v_u_10)
	end
	p_u_88.Size = v95
	v_u_89.Parent = p_u_88
	local v96 = v_u_16
	table.insert(v96, p_u_88)
	local v_u_97 = v_u_7.Changed:Connect(v93)
	p_u_88.Destroying:Once(function()
		-- upvalues: (copy) v_u_97, (ref) v_u_16, (copy) p_u_88
		v_u_97:Disconnect()
		local v98 = table.find(v_u_16, p_u_88)
		if v98 then
			table.remove(v_u_16, v98)
		end
	end)
	return v_u_89
end
return v_u_7