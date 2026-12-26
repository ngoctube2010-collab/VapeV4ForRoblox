local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("UserInputService")
local v_u_3 = require(v1.Shared.Logic.Quality)
local v4 = require(v1.Shared.Util.Signal)
local v_u_5 = require(script.Parent.UI.Motion)
local v_u_6 = require(script.Parent.Input.Preview)
local v_u_7 = require(script.Parent.Controllers.SettingsController)
local v_u_33 = {
	["Changed"] = v4.new(),
	["setting"] = function() -- name: setting
		-- upvalues: (copy) v_u_3, (copy) v_u_7
		local v8 = v_u_3.choice
		local v9 = v_u_7.get
		local v10, v11 = pcall(v9, "quality")
		if not v10 then
			v11 = nil
		end
		return v8(v11)
	end,
	["potato"] = function() -- name: potato
		-- upvalues: (copy) v_u_3, (copy) v_u_7
		local v12 = v_u_3.potato
		local v13 = v_u_7.get
		local v14, v15 = pcall(v13, "quality")
		if not v14 then
			v15 = nil
		end
		return v12(v15)
	end,
	["phone"] = function() -- name: phone
		-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_6
		return v_u_3.phone(v_u_2.TouchEnabled, v_u_2.KeyboardEnabled, v_u_6.touch())
	end,
	["tier"] = function() -- name: tier
		-- upvalues: (copy) v_u_3, (copy) v_u_7, (copy) v_u_33
		local v16 = v_u_3.tier
		local v17 = v_u_7.get
		local v18, v19 = pcall(v17, "quality")
		if not v18 then
			v19 = nil
		end
		return v16(v19, v_u_33.phone())
	end,
	["nature"] = function(p20) -- name: nature
		-- upvalues: (copy) v_u_3, (copy) v_u_7, (copy) v_u_33
		local v21 = v_u_3.nature
		local v22 = v_u_7.get
		local v23, v24 = pcall(v22, "quality")
		if not v23 then
			v24 = nil
		end
		return v21(v24, p20, v_u_33.phone())
	end,
	["key"] = function() -- name: key
		-- upvalues: (copy) v_u_3, (copy) v_u_7
		local v25 = v_u_3.key
		local v26 = v_u_7.get
		local v27, v28 = pcall(v26, "quality")
		if not v27 then
			v28 = nil
		end
		return v25(v28)
	end,
	["low"] = function() -- name: low
		-- upvalues: (copy) v_u_3, (copy) v_u_7, (copy) v_u_33
		local v29 = v_u_3.low
		local v30 = v_u_7.get
		local v31, v32 = pcall(v30, "quality")
		if not v31 then
			v32 = nil
		end
		return v29(v32, v_u_33.phone())
	end,
	["base"] = function() -- name: base
		-- upvalues: (copy) v_u_3, (copy) v_u_33
		return v_u_3.base(v_u_33.tier())
	end
}
local function v39() -- name: changed
	-- upvalues: (copy) v_u_5, (copy) v_u_33, (copy) v_u_7
	local v34 = v_u_5.setPlain
	local v35 = v_u_33.potato()
	if not v35 then
		local v36 = v_u_7.get
		local v37, v38 = pcall(v36, "reducedMotion")
		if not v37 then
			v38 = nil
		end
		v35 = v38 == true
	end
	v34(v35)
	v_u_33.Changed:Fire()
end
v_u_6.Changed:Connect(v39)
v_u_2:GetPropertyChangedSignal("KeyboardEnabled"):Connect(v39)
v_u_7.Changed:Connect(function(p40)
	-- upvalues: (copy) v_u_5, (copy) v_u_33, (copy) v_u_7
	if p40 == "quality" or p40 == "reducedMotion" then
		local v41 = v_u_5.setPlain
		local v42 = v_u_33.potato()
		if not v42 then
			local v43 = v_u_7.get
			local v44, v45 = pcall(v43, "reducedMotion")
			if not v44 then
				v45 = nil
			end
			v42 = v45 == true
		end
		v41(v42)
		v_u_33.Changed:Fire()
	end
end)
local v46 = v_u_5.setPlain
local v47 = v_u_33.potato()
if not v47 then
	local v48 = v_u_7.get
	local v49, v50 = pcall(v48, "reducedMotion")
	if not v49 then
		v50 = nil
	end
	v47 = v50 == true
end
v46(v47)
return v_u_33