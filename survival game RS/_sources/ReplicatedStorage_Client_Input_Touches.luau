local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("UserInputService")
local v3 = require(v1.Shared.Config.Ui)
local v_u_4 = require(script.Parent.Preview)
local v_u_5 = require(v1.Shared.Logic.TouchPress)
local v_u_6 = {}
local v_u_7 = v3.touchFeel
local v_u_8 = {}
local v_u_9 = false
local function v_u_12() -- name: listen
	-- upvalues: (ref) v_u_9, (copy) v_u_2, (copy) v_u_8
	if not v_u_9 then
		v_u_9 = true
		v_u_2.InputBegan:Connect(function(p10)
			-- upvalues: (ref) v_u_8
			if p10.UserInputType == Enum.UserInputType.Touch and v_u_8[p10] == nil then
				v_u_8[p10] = {
					["at"] = Vector2.new(p10.Position.X, p10.Position.Y),
					["t"] = os.clock()
				}
			end
		end)
		v_u_2.InputEnded:Connect(function(p_u_11)
			-- upvalues: (ref) v_u_8
			if v_u_8[p_u_11] ~= nil then
				task.defer(function()
					-- upvalues: (ref) v_u_8, (copy) p_u_11
					v_u_8[p_u_11] = nil
				end)
			end
		end)
	end
end
function v_u_6.touchLike(p13) -- name: touchLike
	-- upvalues: (copy) v_u_4
	if p13.UserInputType == Enum.UserInputType.Touch then
		return true
	end
	local v14
	if p13.UserInputType == Enum.UserInputType.MouseButton1 then
		v14 = v_u_4.touch()
	else
		v14 = false
	end
	return v14
end
function v_u_6.onTouch() -- name: onTouch
	-- upvalues: (copy) v_u_2, (copy) v_u_4
	return v_u_2:GetLastInputType() == Enum.UserInputType.Touch and true or v_u_4.touch()
end
function v_u_6.startOf(p15) -- name: startOf
	-- upvalues: (copy) v_u_12, (copy) v_u_8
	v_u_12()
	local v16 = v_u_8[p15]
	if v16 then
		return v16.at, v16.t
	else
		return nil, nil
	end
end
function v_u_6.fresh(p17) -- name: fresh
	-- upvalues: (copy) v_u_12, (copy) v_u_8, (copy) v_u_5, (copy) v_u_7
	if p17.UserInputType ~= Enum.UserInputType.Touch then
		return true
	end
	v_u_12()
	local v18 = v_u_8[p17]
	local v19 = v_u_5.fresh
	local v20 = p17.UserInputState == Enum.UserInputState.Begin
	local v21
	if v18 then
		local v22 = v18.at
		v21 = {
			["X"] = v22.X,
			["Y"] = v22.Y
		}
	else
		v21 = nil
	end
	local v23 = p17.Position
	return v19(v20, v21, {
		["X"] = v23.X,
		["Y"] = v23.Y
	}, v_u_7.slopPx)
end
function v_u_6.isTap(p24, p25, p26) -- name: isTap
	-- upvalues: (copy) v_u_12, (copy) v_u_8, (copy) v_u_5, (copy) v_u_7
	v_u_12()
	if p25 == nil or p26 == nil then
		local v27 = v_u_8[p24]
		if v27 == nil then
			return false
		end
		p25 = v27.at
		p26 = v27.t
	end
	local v28 = v_u_5.isTap
	local v29 = {
		["X"] = p25.X,
		["Y"] = p25.Y
	}
	local v30 = p24.Position
	return v28(v29, {
		["X"] = v30.X,
		["Y"] = v30.Y
	}, os.clock() - p26, v_u_7.tapPx, v_u_7.tapS)
end
function v_u_6.activated(p_u_31, p_u_32) -- name: activated
	-- upvalues: (copy) v_u_12, (copy) v_u_6, (copy) v_u_8, (copy) v_u_5, (copy) v_u_7
	v_u_12()
	local v_u_33 = setmetatable({}, {
		["__mode"] = "k"
	})
	local v_u_35 = p_u_31.InputBegan:Connect(function(p34)
		-- upvalues: (copy) v_u_33, (ref) v_u_6
		if p34.UserInputType == Enum.UserInputType.Touch then
			v_u_33[p34] = v_u_6.fresh(p34)
		end
	end)
	local v_u_45 = p_u_31.Activated:Connect(function(p36)
		-- upvalues: (ref) v_u_8, (copy) p_u_31, (ref) v_u_5, (copy) v_u_33, (ref) v_u_7, (copy) p_u_32
		if p36 and p36.UserInputType == Enum.UserInputType.Touch then
			local v37 = v_u_8[p36]
			local v38 = p_u_31.AbsolutePosition
			local v39 = p_u_31.AbsoluteSize
			local v40 = v_u_5.activates
			local v41 = v_u_33[p36]
			local v42
			if v37 then
				local v43 = v37.at
				v42 = {
					["X"] = v43.X,
					["Y"] = v43.Y
				}
			else
				v42 = nil
			end
			local v44 = v40(v41, v42, {
				["x"] = v38.X,
				["y"] = v38.Y,
				["w"] = v39.X,
				["h"] = v39.Y
			}, v_u_7.slopPx)
			v_u_33[p36] = nil
			if not v44 then
				return
			end
		end
		p_u_32(p36)
	end)
	return function()
		-- upvalues: (copy) v_u_35, (copy) v_u_45
		v_u_35:Disconnect()
		v_u_45:Disconnect()
	end
end
return v_u_6