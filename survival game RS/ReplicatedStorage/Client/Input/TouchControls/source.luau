local v_u_1 = game:GetService("GuiService")
local v2 = {}
local v_u_3 = {}
local v_u_4 = nil
function v2.hold(p5, p6) -- name: hold
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (ref) v_u_4
	if p6 then
		if not v_u_3[p5] then
			if next(v_u_3) == nil then
				local function v7()
					-- upvalues: (ref) v_u_1
					return v_u_1.TouchControlsEnabled
				end
				local v8, v9 = pcall(v7)
				v_u_4 = not v8 and true or v9
				local v_u_10 = false
				local function v11()
					-- upvalues: (ref) v_u_1, (copy) v_u_10
					v_u_1.TouchControlsEnabled = v_u_10
				end
				pcall(v11)
			end
			v_u_3[p5] = true
		end
	else
		if v_u_3[p5] then
			v_u_3[p5] = nil
			if next(v_u_3) == nil then
				local v12 = v_u_4
				v_u_4 = nil
				local v_u_13 = v12 == nil and true or v12
				local function v14()
					-- upvalues: (ref) v_u_1, (copy) v_u_13
					v_u_1.TouchControlsEnabled = v_u_13
				end
				pcall(v14)
			end
		end
		return
	end
end
function v2.held() -- name: held
	-- upvalues: (copy) v_u_3
	return next(v_u_3) ~= nil
end
return v2