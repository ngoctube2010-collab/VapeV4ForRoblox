local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Logic.HudLayout)
local v3 = require(v1.Shared.Util.Signal)
local v_u_4 = require(script.Parent.UI.Scale)
local v_u_5 = require(script.Parent.Controllers.SettingsController)
local v_u_6 = {
	["Changed"] = v3.new()
}
local v_u_7 = {
	["touchScale"] = true,
	["touchPhone"] = true,
	["touchTablet"] = true
}
local v_u_8 = nil
local v_u_9 = nil
local v_u_10 = nil
local v_u_11 = ""
function v_u_6.keyFor(p12) -- name: keyFor
	-- upvalues: (copy) v_u_2
	return v_u_2.large(p12) and "touchTablet" or "touchPhone"
end
function v_u_6.apply(p13) -- name: apply
	-- upvalues: (copy) v_u_5, (ref) v_u_8, (copy) v_u_6, (ref) v_u_9, (ref) v_u_10
	local v14 = v_u_5.get("touchScale")
	local v15 = v_u_8 or v_u_5.get(v_u_6.keyFor(p13))
	p13.keyScale = type(v14) ~= "number" and 1 or v14
	p13.keys = type(v15) ~= "string" and "" or v15
	if p13.locks == nil and v_u_9 then
		p13.locks = v_u_9
	end
	if p13.free == nil and v_u_10 then
		p13.free = v_u_10
	end
	return p13
end
function v_u_6.screen(p16) -- name: screen
	-- upvalues: (copy) v_u_4, (copy) v_u_6
	local v17 = v_u_4.canvas()
	local v18 = {
		["w"] = v17.X,
		["h"] = v17.Y,
		["scale"] = v_u_4.get(),
		["insets"] = v_u_4.insets(),
		["touch"] = v_u_4.isTouch(),
		["topbar"] = v_u_4.topbar()
	}
	if p16 then
		for v19, v20 in p16 do
			v18[v19] = v20
		end
	end
	return v_u_6.apply(v18)
end
function v_u_6.setLocks(p21, p22) -- name: setLocks
	-- upvalues: (ref) v_u_11, (ref) v_u_9, (ref) v_u_10, (copy) v_u_6
	local v23 = {}
	if p21 then
		for v24, v25 in p21 do
			local v26 = string.format
			local v27 = v25.x
			local v28 = v25.y
			local v29 = v25.w
			local v30 = v25.h
			table.insert(v23, v26("%s:%.1f,%.1f,%.1f,%.1f", v24, v27, v28, v29, v30))
		end
		table.sort(v23)
	end
	if p22 then
		for _, v31 in p22 do
			local v32 = ("-%*"):format(v31)
			table.insert(v23, v32)
		end
	end
	local v33 = table.concat(v23, ";")
	if v33 ~= v_u_11 then
		v_u_11 = v33
		v_u_9 = p21
		v_u_10 = p22
		v_u_6.Changed:Fire()
	end
end
function v_u_6.preview(p34) -- name: preview
	-- upvalues: (ref) v_u_8, (copy) v_u_6
	if p34 ~= v_u_8 then
		v_u_8 = p34
		v_u_6.Changed:Fire()
	end
end
v_u_5.Changed:Connect(function(p35)
	-- upvalues: (copy) v_u_7, (copy) v_u_6
	if v_u_7[p35] then
		v_u_6.Changed:Fire()
	end
end)
return v_u_6