local v1 = require("../Config/Combat")
require("./HitCheck")
local v_u_2 = {
	["hip"] = v1.prone.hip
}
v_u_2.below = 3 + v_u_2.hip
local v_u_3 = {
	"Torso",
	"Head",
	"Left Arm",
	"Right Arm",
	"Left Leg",
	"Right Leg"
}
v_u_2.PARTS = table.freeze(v_u_3)
local v_u_4 = {
	["Torso"] = {
		["f"] = 0.5,
		["a"] = 0,
		["u"] = 0.5,
		["sizeF"] = 2,
		["sizeU"] = 1,
		["sizeA"] = 2
	},
	["Head"] = {
		["f"] = 2,
		["a"] = 0,
		["u"] = 0.6,
		["sizeF"] = 1,
		["sizeU"] = 1,
		["sizeA"] = 2
	},
	["Left Arm"] = {
		["f"] = 1.5,
		["a"] = -1.5,
		["u"] = 0.5,
		["sizeF"] = 2,
		["sizeU"] = 1,
		["sizeA"] = 1
	},
	["Right Arm"] = {
		["f"] = 1.5,
		["a"] = 1.5,
		["u"] = 0.5,
		["sizeF"] = 2,
		["sizeU"] = 1,
		["sizeA"] = 1
	},
	["Left Leg"] = {
		["f"] = -1.5,
		["a"] = -0.5,
		["u"] = 0.5,
		["sizeF"] = 2,
		["sizeU"] = 1,
		["sizeA"] = 1
	},
	["Right Leg"] = {
		["f"] = -1.5,
		["a"] = 0.5,
		["u"] = 0.5,
		["sizeF"] = 2,
		["sizeU"] = 1,
		["sizeA"] = 1
	}
}
local v_u_5 = {
	["RootJoint"] = table.freeze({
		0,
		-1.5,
		-0.5,
		-1,
		0,
		0,
		0,
		1,
		0,
		0,
		0,
		-1
	}),
	["Neck"] = table.freeze({
		0,
		1.5,
		-0.4,
		-1,
		0,
		0,
		0,
		-1,
		0,
		0,
		0,
		1
	}),
	["Right Shoulder"] = table.freeze({
		1,
		0.5,
		0,
		0,
		0,
		1,
		0,
		-1,
		0,
		1,
		0,
		0
	}),
	["Left Shoulder"] = table.freeze({
		-1,
		0.5,
		0,
		0,
		0,
		-1,
		0,
		-1,
		0,
		-1,
		0,
		0
	})
}
table.freeze(v_u_5)
local function v_u_15(p6, p7, p8, p9, p10, p11, p12) -- name: place
	-- upvalues: (copy) v_u_2
	local v13 = math.cos(p9)
	local v14 = math.sin(p9)
	return p6 - p10 * v14 + p11 * v13, p7 - v_u_2.below + p12, p8 - p10 * v13 - p11 * v14
end
function v_u_2.parts(p16, p17, p18, p19) -- name: parts
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_2
	local v20 = {}
	for _, v21 in v_u_3 do
		local v22 = v_u_4[v21]
		local v23 = v22.f
		local v24 = v22.a
		local v25 = v22.u
		local v26 = math.cos(p19)
		local v27 = math.sin(p19)
		v20[v21] = {
			["x"] = p16 - v23 * v27 + v24 * v26,
			["y"] = p17 - v_u_2.below + v25,
			["z"] = p18 - v23 * v26 - v24 * v27,
			["sx"] = v22.sizeA,
			["sy"] = v22.sizeU,
			["sz"] = v22.sizeF,
			["yaw"] = p19
		}
	end
	return v20
end
function v_u_2.layout() -- name: layout
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_2
	local v28 = {}
	for _, v29 in v_u_3 do
		local v30 = v_u_4[v29]
		local v31 = {
			["name"] = v29,
			["x"] = v30.a,
			["y"] = v30.u - v_u_2.below,
			["z"] = -v30.f,
			["hx"] = v30.sizeA / 2,
			["hy"] = v30.sizeU / 2,
			["hz"] = v30.sizeF / 2
		}
		table.insert(v28, v31)
	end
	return v28
end
function v_u_2.eye(p32, p33, p34, p35) -- name: eye
	-- upvalues: (copy) v_u_15
	return v_u_15(p32, p33, p34, p35, 2.4, 0, 0.8)
end
function v_u_2.feet(p36, p37, p38) -- name: feet
	-- upvalues: (copy) v_u_2
	return p36, p37 - v_u_2.below, p38
end
function v_u_2.joints() -- name: joints
	-- upvalues: (copy) v_u_5
	return v_u_5
end
local v_u_39 = {
	["Torso"] = { 0, 0, 0 },
	["Head"] = { 0, 1.5, 0 },
	["Left Arm"] = { -1.5, 0, 0 },
	["Right Arm"] = { 1.5, 0, 0 },
	["Left Leg"] = { -0.5, -2, 0 },
	["Right Leg"] = { 0.5, -2, 0 }
}
function v_u_2.offset(p40) -- name: offset
	-- upvalues: (copy) v_u_4, (copy) v_u_2
	local v41 = v_u_4[p40]
	if v41 == nil then
		return nil, nil, nil
	else
		return v41.a, v41.u - v_u_2.below, -v41.f
	end
end
function v_u_2.rest(p42) -- name: rest
	-- upvalues: (copy) v_u_39
	local v43 = v_u_39[p42]
	if v43 == nil then
		return nil, nil, nil
	else
		return v43[1], v43[2], v43[3]
	end
end
function v_u_2.eyeLine() -- name: eyeLine
	-- upvalues: (copy) v_u_2
	local v44 = 0.8 - v_u_2.below
	return 0, v44, 0, 0, v44, -2.4
end
function v_u_2.refuse(p45) -- name: refuse
	if p45.on == p45.prone then
		return nil
	end
	if p45.on then
		if not p45.allowed then
			return "NotAllowed"
		end
		if not p45.alive then
			return "Dead"
		end
		if p45.frozen then
			return "Frozen"
		end
		if not p45.phase then
			return "Phase"
		end
		if p45.busy then
			return "Busy"
		end
	elseif p45.busy then
		return "Busy"
	end
	return p45.since < p45.gap and "TooFast" or nil
end
return table.freeze(v_u_2)