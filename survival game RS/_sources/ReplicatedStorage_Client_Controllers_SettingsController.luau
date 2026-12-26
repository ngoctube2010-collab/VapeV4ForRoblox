local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("UserInputService")
local v4 = require(v_u_2.Shared.Util.Log)
local v5 = require(v_u_2.Shared.Util.Signal)
local v_u_6 = require(v_u_2.Shared.Logic.TouchEdit)
local v7 = require(v_u_2.Shared.Config.Ui)
local v_u_8 = require(script.Parent.Parent.Input.Preview)
local v_u_9 = v4.scope("SettingsController")
local v_u_10 = {
	["Name"] = "SettingsController",
	["Priority"] = 1,
	["Changed"] = nil,
	["Loaded"] = nil,
	["Changed"] = v5.new(),
	["Loaded"] = v5.new()
}
local v_u_11 = {}
local v_u_12 = {}
local v_u_13 = {}
local v_u_14 = {
	["master"] = true,
	["effects"] = true,
	["ambient"] = true,
	["interface"] = true,
	["music"] = true
}
for _, v15 in v7.settings do
	v_u_11[v15.key] = v15
	if v15.hidden then
		continue
	end
	table.insert(v_u_12, v15)
	if v15.touch then
		continue
	end
	table.insert(v_u_13, v15)
end
table.freeze(v_u_13)
table.freeze(v_u_12)
local v_u_16 = {}
local v_u_17 = {}
local v_u_18 = false
local v_u_19 = 0
local v_u_20 = nil
local function v_u_29(p21, p22) -- name: clean
	-- upvalues: (copy) v_u_6
	if p21.kind == "Toggle" then
		if type(p22) == "boolean" then
			return p22
		else
			return nil
		end
	elseif p21.kind == "Choice" then
		local v23 = p21.choices or {}
		if type(p22) == "string" and table.find(v23, p22) ~= nil then
			return p22
		else
			return nil
		end
	else
		if p21.kind == "Layout" then
			return v_u_6.accept(p22)
		end
		if type(p22) ~= "number" or p22 ~= p22 then
			return nil
		end
		local v24 = p21.min or (-1 / 0)
		local v25 = p21.max or (1 / 0)
		if p22 < v24 or v25 < p22 then
			return nil
		end
		local v26 = p21.step
		if not v26 or v26 <= 0 then
			return p22
		end
		local v27 = (p22 - v24) / v26 + 0.5
		local v28 = v24 + math.floor(v27) * v26
		return math.clamp(v28, v24, v25)
	end
end
function v_u_10.default(p30) -- name: default
	-- upvalues: (copy) v_u_11, (copy) v_u_3, (copy) v_u_8
	local v31 = v_u_11[p30]
	if v31 == nil then
		return nil
	elseif v31.touchDefault == nil or (not v_u_3.TouchEnabled or v_u_3.KeyboardEnabled) and not v_u_8.touch() then
		return v31.default
	else
		return v31.touchDefault
	end
end
function v_u_10.get(p32) -- name: get
	-- upvalues: (copy) v_u_16, (copy) v_u_10
	local v33 = v_u_16[p32]
	if v33 == nil then
		return v_u_10.default(p32)
	else
		return v33
	end
end
function v_u_10.loaded() -- name: loaded
	-- upvalues: (ref) v_u_18
	return v_u_18
end
function v_u_10.touch() -- name: touch
	-- upvalues: (copy) v_u_3, (copy) v_u_8
	return v_u_3.TouchEnabled and not v_u_3.KeyboardEnabled or v_u_8.touch()
end
function v_u_10.list() -- name: list
	-- upvalues: (copy) v_u_3, (copy) v_u_8, (copy) v_u_12, (copy) v_u_13
	if v_u_3.TouchEnabled and not v_u_3.KeyboardEnabled or v_u_8.touch() then
		return v_u_12
	else
		return v_u_13
	end
end
local function v_u_38() -- name: payload
	-- upvalues: (copy) v_u_17, (copy) v_u_10, (copy) v_u_14
	local v34 = nil
	local v35 = {}
	for v36 in v_u_17 do
		local v37 = v_u_10.get(v36)
		if v37 == nil then
			continue
		end
		if v_u_14[v36] then
			v34 = v34 or {}
			v34[v36] = v37
		else
			v35[v36] = v37
		end
	end
	if v34 then
		v35.volumes = v34
	end
	if next(v35) == nil then
		return nil
	else
		return v35
	end
end
local function v_u_44() -- name: send
	-- upvalues: (ref) v_u_20, (ref) v_u_18, (copy) v_u_38, (copy) v_u_17, (copy) v_u_9
	if v_u_20 == nil or not v_u_18 then
		return
	else
		local v39 = v_u_38()
		if v39 == nil then
			return
		else
			local v40 = v_u_20.fire
			local v41, v42 = pcall(v40, "SettingsSet", v39)
			if v41 then
				local v43 = v_u_17
				table.clear(v43)
			else
				v_u_9.every("save", 30, (("could not send the settings: %*"):format(v42)))
			end
		end
	end
end
function v_u_10.set(p45, p46) -- name: set
	-- upvalues: (copy) v_u_11, (copy) v_u_29, (copy) v_u_16, (copy) v_u_10, (copy) v_u_17, (ref) v_u_19, (copy) v_u_44
	local v47 = v_u_11[p45]
	if v47 == nil then
		return false
	end
	local v48 = v_u_29(v47, p46)
	if v48 == nil then
		return false
	end
	if v_u_16[p45] == v48 then
		return true
	end
	local v49 = v_u_10.get(p45)
	if v48 == nil then
		v_u_16[p45] = nil
	else
		v_u_16[p45] = v48
	end
	local v50 = v_u_10.get(p45)
	if v50 ~= nil and v50 ~= v49 then
		v_u_10.Changed:Fire(p45, v50)
	end
	v_u_17[p45] = true
	v_u_19 = v_u_19 + 1
	local v_u_51 = v_u_19
	task.delay(1.5, function()
		-- upvalues: (copy) v_u_51, (ref) v_u_19, (ref) v_u_44
		if v_u_51 == v_u_19 then
			v_u_44()
		end
	end)
	return true
end
local function v_u_62(p52) -- name: adopt
	-- upvalues: (copy) v_u_11, (copy) v_u_17, (copy) v_u_14, (copy) v_u_29, (copy) v_u_10, (copy) v_u_16, (ref) v_u_18, (copy) v_u_44
	if type(p52) == "table" then
		local v53 = p52.volumes
		local v54 = type(v53) ~= "table" and {} or p52.volumes
		for v55, v56 in v_u_11 do
			if v_u_17[v55] then
				continue
			end
			local v57
			if v_u_14[v55] then
				v57 = v54[v55]
			else
				v57 = p52[v55]
			end
			local v58
			if v57 == nil then
				v58 = nil
			else
				v58 = v_u_29(v56, v57)
			end
			local v59 = v_u_10.get(v55)
			if v58 == nil then
				v_u_16[v55] = nil
			else
				v_u_16[v55] = v58
			end
			local v60 = v_u_10.get(v55)
			if v60 == nil or v60 == v59 then
				continue
			end
			v_u_10.Changed:Fire(v55, v60)
		end
		local v61 = not v_u_18
		v_u_18 = true
		if v61 then
			v_u_10.Loaded:Fire()
		end
		if next(v_u_17) ~= nil then
			v_u_44()
		end
	end
end
local function v_u_66() -- name: findRemotes
	-- upvalues: (copy) v_u_2
	local function v63()
		-- upvalues: (ref) v_u_2
		return require(v_u_2.Shared.Net.Remotes)
	end
	local v64, v_u_65 = pcall(v63)
	if v64 and type(v_u_65) == "table" then
		if pcall(function()
			-- upvalues: (copy) v_u_65
			v_u_65.definition("SettingsSet")
			v_u_65.definition("SettingsSnapshot")
		end) then
			return v_u_65
		else
			return nil
		end
	else
		return nil
	end
end
function v_u_10.init() -- name: init
	-- upvalues: (copy) v_u_11, (copy) v_u_16, (copy) v_u_10, (copy) v_u_3, (copy) v_u_8
	local function v70() -- name: devicesChanged
		-- upvalues: (ref) v_u_11, (ref) v_u_16, (ref) v_u_10
		for v67, v68 in v_u_11 do
			if v68.touchDefault == nil or v_u_16[v67] ~= nil then
				continue
			end
			local v69 = v_u_10.get(v67)
			if v69 == nil then
				continue
			end
			v_u_10.Changed:Fire(v67, v69)
		end
	end
	v_u_3:GetPropertyChangedSignal("KeyboardEnabled"):Connect(v70)
	v_u_8.Changed:Connect(v70)
end
function v_u_10.start() -- name: start
	-- upvalues: (copy) v_u_1, (copy) v_u_66, (copy) v_u_9, (copy) v_u_62, (ref) v_u_20
	if v_u_1.LocalPlayer == nil then
		return
	else
		local v_u_71 = v_u_66()
		if v_u_71 == nil then
			v_u_9.info("no settings remotes in this place: settings last for the session")
			return
		else
			local function v72()
				-- upvalues: (copy) v_u_71, (ref) v_u_62
				v_u_71.onClient("SettingsSnapshot", v_u_62)
			end
			local v73, v74 = pcall(v72)
			if v73 then
				v_u_20 = v_u_71
			else
				v_u_9.warn((("settings will not load: %*"):format(v74)))
			end
		end
	end
end
local v_u_75 = nil
function v_u_10.registerEditorDev(p76) -- name: registerEditorDev
	-- upvalues: (ref) v_u_75
	v_u_75 = p76
end
function v_u_10.devTouchEdit(p77, p78, p79, p80) -- name: devTouchEdit
	-- upvalues: (ref) v_u_75
	local v81 = v_u_75
	return v81 == nil and "no editor in this place yet" or v81(p77, p78, p79, p80)
end
function v_u_10.devState() -- name: devState
	-- upvalues: (copy) v_u_11, (copy) v_u_10, (copy) v_u_17, (ref) v_u_18
	local v82 = {}
	for v83 in v_u_11 do
		local v84 = v_u_10.get(v83)
		if v84 == nil then
			continue
		end
		v82[v83] = v84
	end
	local v85 = {}
	for v86 in v_u_17 do
		table.insert(v85, v86)
	end
	table.sort(v85)
	return {
		["values"] = v82,
		["loaded"] = v_u_18,
		["dirty"] = v85
	}
end
return v_u_10