local v_u_1 = {
	["PROPORTIONS"] = table.freeze({
		["stroke"] = 0.14,
		["gap"] = 0.22,
		["eye"] = 0.26
	}),
	["MIN_SIZE"] = 5
}
local v2 = {
	{
		["name"] = "TL_H",
		["axis"] = "x",
		["reverse"] = false
	},
	{
		["name"] = "TL_V",
		["axis"] = "y",
		["reverse"] = false
	},
	{
		["name"] = "TR_H",
		["axis"] = "x",
		["reverse"] = true
	},
	{
		["name"] = "TR_V",
		["axis"] = "y",
		["reverse"] = false
	},
	{
		["name"] = "BR_H",
		["axis"] = "x",
		["reverse"] = true
	},
	{
		["name"] = "BR_V",
		["axis"] = "y",
		["reverse"] = true
	},
	{
		["name"] = "BL_H",
		["axis"] = "x",
		["reverse"] = false
	},
	{
		["name"] = "BL_V",
		["axis"] = "y",
		["reverse"] = true
	},
	{
		["name"] = "Eye",
		["axis"] = "x",
		["reverse"] = false
	}
}
for _, v3 in v2 do
	table.freeze(v3)
end
v_u_1.strokes = table.freeze(v2)
v_u_1.PARTS = #v_u_1.strokes
local function v_u_11(p4, p5, p6, p7) -- name: layout
	local v8 = p4 - p6
	local v9 = p6 - p5
	local v10 = (p4 - p7) / 2
	return {
		{
			["x"] = 0,
			["y"] = 0,
			["w"] = nil,
			["h"] = nil,
			["w"] = p6,
			["h"] = p5
		},
		{
			["x"] = 0,
			["y"] = nil,
			["w"] = nil,
			["h"] = nil,
			["y"] = p5,
			["w"] = p5,
			["h"] = v9
		},
		{
			["x"] = nil,
			["y"] = 0,
			["w"] = nil,
			["h"] = nil,
			["x"] = v8,
			["w"] = p6,
			["h"] = p5
		},
		{
			["x"] = p4 - p5,
			["y"] = p5,
			["w"] = p5,
			["h"] = v9
		},
		{
			["x"] = v8,
			["y"] = p4 - p5,
			["w"] = p6,
			["h"] = p5
		},
		{
			["x"] = p4 - p5,
			["y"] = v8,
			["w"] = p5,
			["h"] = v9
		},
		{
			["x"] = 0,
			["y"] = nil,
			["w"] = nil,
			["h"] = nil,
			["y"] = p4 - p5,
			["w"] = p6,
			["h"] = p5
		},
		{
			["x"] = 0,
			["y"] = nil,
			["w"] = nil,
			["h"] = nil,
			["y"] = v8,
			["w"] = p5,
			["h"] = v9
		},
		{
			["x"] = v10,
			["y"] = v10,
			["w"] = p7,
			["h"] = p7
		}
	}
end
local v_u_12 = v_u_11(1, v_u_1.PROPORTIONS.stroke, (1 - v_u_1.PROPORTIONS.gap) / 2, v_u_1.PROPORTIONS.eye)
function v_u_1.rects() -- name: rects
	-- upvalues: (copy) v_u_12
	return v_u_12
end
function v_u_1.pixelRects(p13) -- name: pixelRects
	-- upvalues: (copy) v_u_1, (copy) v_u_11
	local v14 = v_u_1.MIN_SIZE
	local v15 = p13 + 0.5
	local v16 = math.floor(v15)
	local v17 = math.max(v14, v16)
	local v18 = v17 * v_u_1.PROPORTIONS.stroke + 0.5
	local v19 = math.floor(v18)
	local v20 = math.max(1, v19)
	local v21 = v17 * v_u_1.PROPORTIONS.gap + 0.5
	local v22 = math.floor(v21)
	local v23 = math.max(1, v22)
	if (v17 - v23) % 2 ~= 0 then
		v23 = v23 + 1
	end
	local v24 = (v17 - v23) // 2
	local v25 = v17 * v_u_1.PROPORTIONS.eye + 0.5
	local v26 = math.floor(v25)
	local v27 = math.max(1, v26)
	if (v17 - v27) % 2 ~= 0 then
		v27 = v27 + 1
	end
	local v28 = v24 - 1
	local v29 = math.max(1, v28)
	return v_u_11(v17, math.min(v20, v29), v24, v27)
end
return v_u_1