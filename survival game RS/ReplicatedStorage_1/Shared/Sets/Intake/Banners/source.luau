local v_u_1 = require("../../Config/Lobby")
require("../../Logic/LobbyLayout")
local v_u_2 = require("./Parts")
local v3 = {}
local v_u_4 = v_u_1.colors
local v_u_5 = v_u_1.banners
local function v_u_26(p6, p7) -- name: hangingBanner
	-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_5
	local v8 = v_u_2.model(p6, (("Banner%*"):format(p7.index)))
	local v9 = v_u_2.v3(p7.at)
	local v10 = v_u_2.block
	local v11 = CFrame.new(v9)
	local v12 = p7.height
	local v13 = p7.width
	v10(v8, "Cloth", v11, Vector3.new(0.2, v12, v13), v_u_4.posterRed, "SmoothPlastic", {
		["collide"] = false
	})
	local v14 = p7.at.y + p7.height / 2
	v_u_2.cylinder(v8, "Rod", CFrame.new(v9.X, v14 + 0.25, v9.Z) * CFrame.Angles(0, 1.5707963267948966, 0), p7.width + 1, 0.5, v_u_4.steel, "Metal", {
		["collide"] = false
	})
	local v15 = v_u_5.gantry.ward
	local v16 = v14 - v15 / 2 - 1.6
	v_u_2.ward(v8, CFrame.new(v9.X, v16, v9.Z) * CFrame.Angles(0, 1.5707963267948966, 0), v15, v_u_4.posterCream, 0.4)
	local v17 = p7.at.y - p7.height / 2
	local v18 = v_u_2.block
	local v19 = CFrame.new(v9.X, v17 + v_u_5.stripe, v9.Z)
	local v20 = v_u_5.stripe
	local v21 = p7.width + 0.2
	v18(v8, "Seal", v19, Vector3.new(0.4, v20, v21), v_u_4.posterInk, "SmoothPlastic", {
		["collide"] = false,
		["shadow"] = false
	})
	local v22 = v_u_2.block
	local v23 = CFrame.new(v9.X, v17 + v_u_5.stripe * 1.5 + v_u_5.line, v9.Z)
	local v24 = v_u_5.line
	local v25 = p7.width + 0.2
	v22(v8, "Line", v23, Vector3.new(0.4, v24, v25), v_u_4.posterMustard, "SmoothPlastic", {
		["collide"] = false,
		["shadow"] = false
	})
end
local function v_u_42(p27, p28, p29) -- name: gantryArm
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_4
	local v30 = v_u_1.gantry
	local v31 = p28.at.z < 0 and -1 or 1
	local v32 = p29.gantry.legs[v31 < 0 and 1 or 2]
	local v33 = v32.at.z
	local v34 = math.abs(v33) + v32.size.z / 2
	local v35 = p28.at.z
	local v36 = math.abs(v35) + p28.width / 2 + 0.5
	local v37 = v_u_2.block
	local v38 = CFrame.new(v32.at.x, v30.bannerArm.y, v31 * (v34 + v36) / 2)
	local v39 = v30.bannerArm.size
	local v40 = v30.bannerArm.size
	local v41 = v36 - v34
	v37(p27, "Arm", v38, Vector3.new(v39, v40, v41), v_u_4.steel, "Metal", {
		["collide"] = false
	})
end
function v3.build(p43, p44) -- name: build
	-- upvalues: (copy) v_u_2, (copy) v_u_26, (copy) v_u_1, (copy) v_u_42
	local v45 = v_u_2.folder(p43, "Banners")
	for _, v46 in p44.banners do
		v_u_26(v45, v46)
		local v47 = v46.at.x - v_u_1.gantry.x
		if math.abs(v47) >= 1e-6 then
			continue
		end
		v_u_42(v45:FindFirstChild((("Banner%*"):format(v46.index))), v46, p44)
	end
end
return v3