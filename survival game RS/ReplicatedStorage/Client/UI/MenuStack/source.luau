local v_u_1 = game:GetService("GuiService")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("UserInputService")
local v_u_4 = require(v2.Shared.Logic.MenuStack)
local v5 = require(v2.Shared.Util.Signal)
local v_u_6 = require(script.Parent.Create)
local v_u_7 = require(script.Parent.Motion)
local v_u_8 = require(script.Parent.Scale)
local v_u_9 = require(script.Parent.Screen)
local v_u_10 = {
	["Changed"] = v5.new()
}
local v_u_11 = {}
local v_u_12 = {}
local v_u_13 = v_u_4.new()
local v_u_14 = false
local v_u_15 = false
local v_u_16 = true
local v_u_17 = nil
local v_u_18 = 0
local v_u_19 = nil
local function v_u_22() -- name: settleHud
	-- upvalues: (ref) v_u_19, (copy) v_u_7, (copy) v_u_9
	local v20 = v_u_19
	if v20 == nil then
		if not v_u_7.enabled() then
			return
		end
		local v21 = v_u_9.layer("Hud").safe
		v21.AnchorPoint = Vector2.new(0.5, 0.5)
		v21.Position = UDim2.fromScale(0.5, 0.5)
		v20 = Instance.new("UIScale")
		v20.Name = "Settle"
		v20.Parent = v21
		v_u_19 = v20
	end
	v_u_7.set(v20, {
		["Scale"] = 0.97
	})
	v_u_7.to(v20, 0.16, {
		["Scale"] = 1
	})
end
local function v_u_28(p23) -- name: restore
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_9
	local v_u_24 = p23.selected
	local v25 = p23.layer
	if v_u_24 == nil or (v25 == nil or not v_u_3.GamepadEnabled) then
		return
	elseif v_u_24.Parent == nil or not v_u_24:IsDescendantOf(v25.root) then
		p23.selected = nil
	else
		local v26 = v_u_1.SelectedObject
		if v26 == nil or not v26:IsDescendantOf(v_u_9.layer("Menus").gui) then
			local function v27()
				-- upvalues: (ref) v_u_1, (copy) v_u_24
				v_u_1.SelectedObject = v_u_24
			end
			pcall(v27)
		end
	end
end
function v_u_10.settleNow() -- name: settleNow
	-- upvalues: (ref) v_u_15, (ref) v_u_14, (ref) v_u_18, (copy) v_u_12, (copy) v_u_11, (copy) v_u_4, (copy) v_u_13, (copy) v_u_28, (ref) v_u_17, (copy) v_u_22, (copy) v_u_9, (ref) v_u_16, (copy) v_u_10
	v_u_15 = false
	if v_u_14 then
		v_u_18 = v_u_18 + 1
		local v29 = {}
		for _, v30 in v_u_12 do
			local v31 = v_u_11[v30].isOpen
			local v32, v33 = pcall(v31)
			if v32 then
				v32 = v33 == true
			end
			v29[v30] = v32
		end
		local v34 = v_u_4.settle(v_u_13, v29, v_u_12)
		for _, v35 in v_u_12 do
			local v36 = v_u_11[v35]
			if not v29[v35] then
				v36.selected = nil
			end
			local v37 = v34.hidden[v35] == true
			local v38 = v36.layer
			if not v38 or v36.hidden == v37 then
				continue
			end
			v36.hidden = v37
			v38.root.Visible = not v37
			if v37 then
				continue
			end
			v_u_28(v36)
		end
		if v_u_17 ~= v34.hud then
			if v_u_17 == false then
				v_u_22()
			end
			v_u_17 = v34.hud
			v_u_9.layer("Hud").gui.Enabled = v34.hud
			v_u_9.layer("Touch").gui.Enabled = v34.hud
		end
		if v34.hud ~= v_u_16 then
			v_u_16 = v34.hud
			v_u_10.Changed:Fire(v34.hud)
		end
	end
end
function v_u_10.settle() -- name: settle
	-- upvalues: (ref) v_u_14, (ref) v_u_15, (copy) v_u_10
	if v_u_14 and not v_u_15 then
		v_u_15 = true
		task.defer(v_u_10.settleNow)
	end
end
function v_u_10.enable() -- name: enable
	-- upvalues: (ref) v_u_14, (copy) v_u_1, (copy) v_u_12, (copy) v_u_11
	if not v_u_14 then
		v_u_14 = true
		local function v43()
			-- upvalues: (ref) v_u_1, (ref) v_u_12, (ref) v_u_11
			v_u_1:GetPropertyChangedSignal("SelectedObject"):Connect(function()
				-- upvalues: (ref) v_u_1, (ref) v_u_12, (ref) v_u_11
				local v39 = v_u_1.SelectedObject
				if v39 ~= nil then
					for _, v40 in v_u_12 do
						local v41 = v_u_11[v40]
						local v42 = v41.layer
						if not v42 or (v41.hidden or not v39:IsDescendantOf(v42.root)) then
							continue
						end
						v41.selected = v39
					end
				end
			end)
		end
		pcall(v43)
	end
end
function v_u_10.enabled() -- name: enabled
	-- upvalues: (ref) v_u_14
	return v_u_14
end
function v_u_10.layer(p44, p45) -- name: layer
	-- upvalues: (copy) v_u_9, (ref) v_u_14, (copy) v_u_11, (copy) v_u_12, (copy) v_u_6, (copy) v_u_8, (copy) v_u_10
	local v46 = v_u_9.layer("Menus")
	if not v_u_14 then
		return v46
	end
	local v47 = v_u_11[p44]
	if v47 then
		v47.isOpen = p45
	else
		v47 = {
			["name"] = nil,
			["isOpen"] = nil,
			["layer"] = nil,
			["hidden"] = false,
			["selected"] = nil,
			["name"] = p44,
			["isOpen"] = p45
		}
		v_u_11[p44] = v47
		local v48 = v_u_12
		table.insert(v48, p44)
	end
	local v49 = v47.layer
	if v49 then
		return v49
	end
	local v50 = v_u_6.frame({
		["Name"] = ("Menu%*"):format(p44),
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = v46.root
	})
	local v51 = v_u_6.frame({
		["Name"] = "Safe",
		["Size"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = v50
	})
	v_u_8.padding().Parent = v51
	local v52 = {
		["name"] = "Menus",
		["gui"] = nil,
		["root"] = nil,
		["safe"] = nil,
		["gui"] = v46.gui,
		["root"] = v50,
		["safe"] = v51
	}
	v47.layer = v52
	for _, v53 in { v50, v51 } do
		v53.ChildAdded:Connect(v_u_10.settle)
		v53.ChildRemoved:Connect(v_u_10.settle)
	end
	return v52
end
function v_u_10.add(p54, p55) -- name: add
	-- upvalues: (ref) v_u_14, (copy) v_u_11, (copy) v_u_12
	if v_u_14 then
		local v56 = v_u_11[p54]
		if v56 then
			v56.isOpen = p55
			return
		end
		v_u_11[p54] = {
			["name"] = nil,
			["isOpen"] = nil,
			["layer"] = nil,
			["hidden"] = false,
			["selected"] = nil,
			["name"] = p54,
			["isOpen"] = p55
		}
		local v57 = v_u_12
		table.insert(v57, p54)
	end
end
function v_u_10.hudShown() -- name: hudShown
	-- upvalues: (ref) v_u_16
	return v_u_16
end
function v_u_10.top() -- name: top
	-- upvalues: (copy) v_u_4, (copy) v_u_13
	return v_u_4.top(v_u_13)
end
function v_u_10.isOpen(p58) -- name: isOpen
	-- upvalues: (copy) v_u_11
	local v59 = v_u_11[p58]
	local v60
	if v59 == nil then
		v60 = false
	else
		local v61 = v59.isOpen
		local v62
		v60, v62 = pcall(v61)
		if v60 then
			v60 = v62 == true
		end
	end
	return v60
end
function v_u_10.devState() -- name: devState
	-- upvalues: (copy) v_u_12, (copy) v_u_11, (ref) v_u_14, (copy) v_u_13, (copy) v_u_4, (ref) v_u_16, (copy) v_u_9, (ref) v_u_18
	local v63 = {}
	for _, v64 in v_u_12 do
		if not v_u_11[v64].hidden then
			continue
		end
		table.insert(v63, v64)
	end
	return {
		["enabled"] = v_u_14,
		["order"] = table.clone(v_u_13.order),
		["top"] = v_u_4.top(v_u_13),
		["hidden"] = v63,
		["hudShown"] = v_u_16,
		["hudLayer"] = v_u_9.layer("Hud").gui.Enabled,
		["touchLayer"] = v_u_9.layer("Touch").gui.Enabled,
		["names"] = table.clone(v_u_12),
		["settles"] = v_u_18
	}
end
return v_u_10