local v_u_1 = require("../../Config/Lobby")
require("../../Logic/LobbyLayout")
local v_u_2 = require("./Parts")
local v3 = {}
local v_u_4 = v_u_1.colors
local function v_u_10(p5, p6) -- name: frameOf
	local v7 = p5[1] * p6
	local v8 = p5[2] * p6
	local v9 = p5[3] * p6
	if #p5 < 12 then
		return CFrame.new(v7, v8, v9)
	else
		return CFrame.new(v7, v8, v9, p5[4], p5[5], p5[6], p5[7], p5[8], p5[9], p5[10], p5[11], p5[12])
	end
end
local function v_u_25(p11, p12, p13, p14, p15) -- name: build
	-- upvalues: (copy) v_u_10, (copy) v_u_2
	local v16 = {}
	for v17, v18 in p14 do
		local v19 = v18.size[1]
		local v20 = v18.size[2]
		local v21 = v18.size[3]
		local v22 = Vector3.new(v19, v20, v21) * p15
		local v23 = p13 * v_u_10(v18.cframe, p15)
		local v24
		if v18.neon then
			v24 = v_u_2.neon(p11, p12, v23, v22, v18.color)
		elseif v18.shape == "Cylinder" then
			v24 = v_u_2.cylinder(p11, ("%*%*"):format(p12, v17), v23, v22.X, v22.Y, v18.color, "Metal", {
				["collide"] = false,
				["shadow"] = false
			})
		else
			v24 = v_u_2.block(p11, ("%*%*"):format(p12, v17), v23, v22, v18.color, "Metal", {
				["collide"] = false
			})
		end
		table.insert(v16, v24)
	end
	return v16
end
local v_u_26 = { 0, 0.66, -2.45 }
local v_u_27 = { 0, -1.22, 0 }
local v_u_28 = {
	{
		["shape"] = "Block",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = { 0, 0.35, -0.12 },
		["size"] = { 1.3, 2.3, 0.24 },
		["color"] = v_u_4.steel
	},
	{
		["shape"] = "Block",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = { 0, 0.9, -1.45 },
		["size"] = { 0.46, 0.46, 2.5 },
		["color"] = v_u_4.steel
	},
	{
		["shape"] = "Block",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = {
			0,
			0.085,
			-0.985,
			1,
			0,
			0,
			0,
			0.7695,
			-0.6387,
			0,
			0.6387,
			0.7695
		},
		["size"] = { 0.3, 0.22, 1.988 },
		["color"] = v_u_4.steel
	}
}
local v_u_29 = {
	{
		["shape"] = "Cylinder",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = {
			0,
			-0.12,
			0,
			0,
			0,
			1,
			1,
			0,
			0,
			0,
			1,
			0
		},
		["size"] = { 0.28, 0.67, 0.67 },
		["color"] = v_u_4.steelLight
	},
	{
		["shape"] = "Block",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = { 0, -0.36, 0 },
		["size"] = { 2.26, 0.18, 0.56 },
		["color"] = v_u_4.steel
	},
	{
		["shape"] = "Block",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = { -1.07, -0.82, 0 },
		["size"] = { 0.14, 0.92, 0.56 },
		["color"] = v_u_4.steel
	},
	{
		["shape"] = "Block",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = { 1.07, -0.82, 0 },
		["size"] = { 0.14, 0.92, 0.56 },
		["color"] = v_u_4.steel
	}
}
local v_u_30 = {
	{
		["shape"] = "Block",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = { 0, 0, -0.45 },
		["size"] = { 1.72, 1.32, 2.9 },
		["color"] = v_u_4.steel
	},
	{
		["shape"] = "Block",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = { 0, 0.74, -0.68 },
		["size"] = { 1.94, 0.12, 3.5 },
		["color"] = v_u_4.white
	},
	{
		["shape"] = "Cylinder",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = {
			0,
			-0.06,
			-2.15,
			0,
			0,
			1,
			0,
			1,
			0,
			-1,
			0,
			0
		},
		["size"] = { 0.34, 0.819, 0.819 },
		["color"] = v_u_4.lens
	}
}
local v_u_31 = {
	{
		["shape"] = "Block",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["neon"] = true,
		["cframe"] = { 0.5, 0.36, -1.99 },
		["size"] = { 0.3, 0.2, 0.06 },
		["color"] = v_u_4.red
	}
}
local v_u_32 = {
	{
		["shape"] = "Block",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = { 0, 0.2, -0.1 },
		["size"] = { 1.2, 2.4, 0.2 },
		["color"] = v_u_4.steel
	},
	{
		["shape"] = "Block",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = { 0, 0.12, -0.6 },
		["size"] = { 0.44, 0.44, 0.8 },
		["color"] = v_u_4.steel
	},
	{
		["shape"] = "Block",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = { 0, 0.12, -1.15 },
		["size"] = { 2.2, 0.44, 0.3 },
		["color"] = v_u_4.steelLight
	},
	{
		["shape"] = "Cylinder",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = {
			0,
			0.334,
			-2.067,
			0,
			0,
			1,
			-0.2419,
			0.9703,
			0,
			-0.9703,
			-0.2419,
			0
		},
		["size"] = { 1.8, 1.152, 1.152 },
		["color"] = v_u_4.steel
	},
	{
		["shape"] = "Cylinder",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = {
			-1.042,
			-0.626,
			-2.044,
			-0.2017,
			-0.0503,
			0.9781,
			-0.2419,
			0.9703,
			0,
			-0.9491,
			-0.2366,
			-0.2079
		},
		["size"] = { 1.8, 1.152, 1.152 },
		["color"] = v_u_4.steel
	},
	{
		["shape"] = "Cylinder",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["cframe"] = {
			1.042,
			-0.626,
			-2.044,
			0.2017,
			0.0503,
			0.9781,
			-0.2419,
			0.9703,
			0,
			-0.9491,
			-0.2366,
			0.2079
		},
		["size"] = { 1.8, 1.152, 1.152 },
		["color"] = v_u_4.steel
	}
}
local v_u_33 = {
	{
		["shape"] = "Block",
		["cframe"] = nil,
		["size"] = nil,
		["color"] = nil,
		["neon"] = true,
		["cframe"] = { 0, 1.05, -0.24 },
		["size"] = { 0.24, 0.24, 0.08 },
		["color"] = v_u_4.red
	}
}
local function v_u_45(p34, p35) -- name: camera
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_25, (copy) v_u_28, (copy) v_u_26, (copy) v_u_27, (copy) v_u_29, (copy) v_u_30, (copy) v_u_31, (copy) v_u_4
	local v36 = v_u_2.model(p34, (("Camera%*"):format(p35.index)))
	v36:SetAttribute("Index", p35.index)
	v_u_2.tag(v36, v_u_1.tags.camera)
	local v37 = v_u_2.v3(p35.at)
	local v38 = CFrame.lookAt(v37, v37 + v_u_2.v3(p35.facing))
	v_u_25(v36, "Mount", v38, v_u_28, 1.25)
	local v39 = v_u_26
	local v40 = v38 * CFrame.new(v39[1] * 1.25, v39[2] * 1.25, v39[3] * 1.25)
	local v41 = v_u_27
	local v42 = v40 * CFrame.new(v41[1] * 1.25, v41[2] * 1.25, v41[3] * 1.25)
	local v43 = v_u_2.model(v36, "Yaw")
	v_u_25(v43, "Yoke", v40, v_u_29, 1.25)
	v_u_2.try(v43, "WorldPivot", v40)
	local v44 = v_u_2.model(v36, "Pitch")
	v_u_25(v44, "Head", v42, v_u_30, 1.25)
	v_u_25(v44, "Tally", v42, v_u_31, 1.25)[1].Color = v_u_2.color(v_u_4.red):Lerp(Color3.new(0, 0, 0), 1 - v_u_1.devices.camera.tallyOffMix)
	v_u_2.try(v44, "WorldPivot", v42)
end
local function v_u_53(p46, p47) -- name: speaker
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_25, (copy) v_u_32, (copy) v_u_33, (copy) v_u_4
	local v48 = v_u_2.model(p46, (("Speaker%*"):format(p47.index)))
	v48:SetAttribute("Index", p47.index)
	v_u_2.tag(v48, v_u_1.tags.speaker)
	local v49 = v_u_2.v3(p47.at)
	local v50 = CFrame.lookAt(v49, v49 + v_u_2.v3(p47.facing))
	v_u_25(v48, "Horn", v50, v_u_32, 1.4)
	local v51 = v_u_25(v48, "Led", v50, v_u_33, 1.4)[1]
	v51.Color = v_u_2.color(v_u_4.red):Lerp(Color3.new(0, 0, 0), 1 - v_u_1.devices.speaker.ledOffMix)
	local v52 = Instance.new("Attachment")
	v52.Name = "Mouth"
	v52.Position = Vector3.new(0, -1.302, -3.78)
	v52.Parent = v51
end
function v3.build(p54, p55) -- name: build
	-- upvalues: (copy) v_u_2, (copy) v_u_45, (copy) v_u_53
	local v56 = v_u_2.folder(p54, "Devices")
	for _, v57 in p55.cameras do
		v_u_45(v56, v57)
	end
	for _, v58 in p55.speakers do
		v_u_53(v56, v58)
	end
end
return v3