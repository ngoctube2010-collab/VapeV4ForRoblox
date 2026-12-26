local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Create)
local v_u_3 = require(script.Parent.Motion)
local v_u_4 = require(v1.Shared.Logic.WardGeometry)
local v5 = {
	["PARTS"] = v_u_4.PARTS,
	["MIN_SIZE"] = v_u_4.MIN_SIZE,
	["strokes"] = v_u_4.strokes
}
local function v_u_15(p6, p7, p8, p9) -- name: paint
	-- upvalues: (copy) v_u_4, (copy) v_u_2
	for v10, v11 in v_u_4.strokes do
		local v12 = p8[v10]
		local v13
		if p9 then
			v13 = UDim2.fromScale(v12.x, v12.y)
		else
			v13 = UDim2.fromOffset(v12.x, v12.y)
		end
		local v14
		if p9 then
			v14 = UDim2.fromScale(v12.w, v12.h)
		else
			v14 = UDim2.fromOffset(v12.w, v12.h)
		end
		v_u_2.frame({
			["Name"] = v11.name,
			["Position"] = v13,
			["Size"] = v14,
			["BackgroundColor3"] = p7,
			["Parent"] = p6
		})
	end
end
function v5.frame(p16, p17, p18) -- name: frame
	-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_15
	local v19 = v_u_4.MIN_SIZE
	local v20 = p17 + 0.5
	local v21 = math.floor(v20)
	local v22 = math.max(v19, v21)
	local v23 = v_u_2.frame({
		["Name"] = "Ward",
		["Size"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(v22, v22),
		["Parent"] = p16
	})
	v_u_15(v23, p18, v_u_4.pixelRects(v22), false)
	return v23
end
function v5.fluid(p24, p25, p26) -- name: fluid
	-- upvalues: (copy) v_u_2, (copy) v_u_15, (copy) v_u_4
	local v27 = v_u_2.frame({
		["Name"] = "Ward",
		["Size"] = nil,
		["Aspect"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Aspect"] = not p26 and 1 or nil,
		["Parent"] = p24
	})
	if p26 then
		v27.SizeConstraint = Enum.SizeConstraint.RelativeYY
	end
	v_u_15(v27, p25, v_u_4.rects(), true)
	return v27
end
function v5.setColor(p28, p29) -- name: setColor
	for _, v30 in p28:GetChildren() do
		if not v30:IsA("Frame") then
			continue
		end
		v30.BackgroundColor3 = p29
	end
end
function v5.draw(p31, p32, p_u_33) -- name: draw
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v_u_34 = p32 or 0.3
	if not v_u_3.enabled() or v_u_34 <= 0 then
		if p_u_33 then
			p_u_33()
		end
		return function() end
	end
	local v_u_35 = {}
	for _, v36 in v_u_4.strokes do
		local v37 = p31:FindFirstChild(v36.name)
		if not (v37 and v37:IsA("Frame")) then
			continue
		end
		v_u_35[v36.name] = {
			["position"] = v37.Position,
			["size"] = v37.Size,
			["child"] = v37
		}
	end
	local function v41(p38, p39, p40) -- name: startOf
		if p38.name == "Eye" then
			return UDim2.new(p40.X.Scale + p39.X.Scale / 2, p40.X.Offset + p39.X.Offset / 2, p40.Y.Scale + p39.Y.Scale / 2, p40.Y.Offset + p39.Y.Offset / 2), UDim2.new()
		elseif p38.axis == "x" then
			if p38.reverse then
				p40 = UDim2.new(p40.X.Scale + p39.X.Scale, p40.X.Offset + p39.X.Offset, p40.Y.Scale, p40.Y.Offset)
			end
			return p40, UDim2.new(0, 0, p39.Y.Scale, p39.Y.Offset)
		else
			if p38.reverse then
				p40 = UDim2.new(p40.X.Scale, p40.X.Offset, p40.Y.Scale + p39.Y.Scale, p40.Y.Offset + p39.Y.Offset)
			end
			return p40, UDim2.new(p39.X.Scale, p39.X.Offset, 0, 0)
		end
	end
	for _, v42 in v_u_4.strokes do
		local v43 = v_u_35[v42.name]
		if not v43 then
			continue
		end
		local v44, v45 = v41(v42, v43.size, v43.position)
		v_u_3.set(v43.child, {
			["Position"] = v44,
			["Size"] = v45
		})
	end
	local v_u_46 = {}
	local v_u_47 = false
	for v48, v49 in v_u_4.strokes do
		local v_u_50 = v_u_35[v49.name]
		if not v_u_50 then
			continue
		end
		local v51 = v_u_3.delay
		local v52 = (v48 - 1) * v_u_34
		local function v53()
			-- upvalues: (copy) v_u_50, (ref) v_u_3, (copy) v_u_34
			if v_u_50.child.Parent then
				v_u_3.to(v_u_50.child, v_u_34, {
					["Position"] = v_u_50.position,
					["Size"] = v_u_50.size
				}, Enum.EasingStyle.Linear)
			end
		end
		table.insert(v_u_46, v51(v52, v53))
	end
	local v54 = v_u_3.delay
	local v55 = #v_u_4.strokes * v_u_34
	table.insert(v_u_46, v54(v55, function()
		-- upvalues: (ref) v_u_47, (copy) p_u_33
		if not v_u_47 and p_u_33 then
			p_u_33()
		end
	end))
	return function()
		-- upvalues: (ref) v_u_47, (copy) v_u_46, (copy) v_u_35, (ref) v_u_3
		v_u_47 = true
		for _, v56 in v_u_46 do
			local v57 = task.cancel
			pcall(v57, v56)
		end
		for _, v58 in v_u_35 do
			if not v58.child.Parent then
				continue
			end
			v_u_3.set(v58.child, {
				["Position"] = v58.position,
				["Size"] = v58.size
			})
		end
	end
end
return v5