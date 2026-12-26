local v1 = require("../Meshes/Data/Companions/Snowman")
local v2 = v1.meta
local v_u_3 = v2.rootUp
local v4 = v2.stack
local v5 = {}
for _, v6 in v1.joints do
	local v7 = v6.pivot
	local v8 = not v6.parent and { 0, 0, 0 } or v5[v6.parent]
	v5[v6.name] = { v8[1] + v7[1], v8[2] + v7[2], v8[3] + v7[3] }
end
local function v14(p9, p10, p11) -- name: box
	-- upvalues: (copy) v_u_3
	local v12 = {
		["name"] = p9
	}
	local v13 = { p10[1], p10[2], p10[3] }
	v12.at = { v13[1], v13[2] - v_u_3, v13[3] }
	v12.size = { p10[4], p10[5], p10[6] }
	v12.hit = p11
	return v12
end
local v15 = { 0.3, 0.3, 0.3 }
local v16 = {}
local v17 = v14("Root", v2.boxRoot, true)
local v18 = v14("Body", v2.boxBody, true)
local v19 = v14("Head", v2.boxHead, true)
local v20 = {
	["name"] = "ArmL",
	["at"] = nil,
	["size"] = nil,
	["hit"] = false
}
local v21 = v5.ArmL
v20.at = { v21[1], v21[2] - v_u_3, v21[3] }
v20.size = v15
local v22 = {
	["name"] = "ArmR",
	["at"] = nil,
	["size"] = nil,
	["hit"] = false
}
local v23 = v5.ArmR
v22.at = { v23[1], v23[2] - v_u_3, v23[3] }
v22.size = v15
__set_list(v16, 1, {v17, v18, v19, v20, v22})
local v24 = {}
local v25 = {
	["name"] = "Waist",
	["part"] = "Body",
	["parent"] = "Root",
	["pivot"] = nil
}
local v26 = v5.Body
v25.pivot = { v26[1], v26[2] - v_u_3, v26[3] }
local v27 = {
	["name"] = "Neck",
	["part"] = "Head",
	["parent"] = "Body",
	["pivot"] = nil
}
local v28 = v5.Head
v27.pivot = { v28[1], v28[2] - v_u_3, v28[3] }
local v29 = {
	["name"] = "ShoulderL",
	["part"] = "ArmL",
	["parent"] = "Body",
	["pivot"] = nil
}
local v30 = v5.ArmL
v29.pivot = { v30[1], v30[2] - v_u_3, v30[3] }
local v31 = {
	["name"] = "ShoulderR",
	["part"] = "ArmR",
	["parent"] = "Body",
	["pivot"] = nil
}
local v32 = v5.ArmR
v31.pivot = { v32[1], v32[2] - v_u_3, v32[3] }
__set_list(v24, 1, {v25, v27, v29, v31})
local v33 = v2.hand
local v34 = { v33[1], v33[2] - v_u_3, v33[3] }
local v35 = v5.ArmR
local v36 = { v35[1], v35[2] - v_u_3, v35[3] }
return {
	["model"] = v1.name,
	["carriers"] = v16,
	["joints"] = v24,
	["rootUp"] = v_u_3,
	["stack"] = v4,
	["hand"] = v34,
	["handArm"] = { v34[1] - v36[1], v34[2] - v36[2], v34[3] - v36[3] },
	["height"] = v2.height,
	["blocks"] = {
		["SnowHead"] = 0,
		["SnowMiddle"] = 0.18,
		["SnowBase"] = 0.36
	},
	["leftovers"] = {
		["StickL"] = true,
		["StickR"] = true,
		["ScarfTail"] = true,
		["Beanie"] = true,
		["Crown"] = true
	}
}