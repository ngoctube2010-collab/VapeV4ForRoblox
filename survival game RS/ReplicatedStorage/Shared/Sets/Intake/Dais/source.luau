local v_u_1 = require("../../Config/Lobby")
require("../../Logic/LobbyLayout")
local v_u_2 = require("./Countdown")
local v_u_3 = require("./Parts")
local v_u_4 = require("./Structures")
local v5 = {}
local v_u_6 = v_u_1.colors
local function v_u_23(p7, p8) -- name: platform
	-- upvalues: (copy) v_u_3, (copy) v_u_6
	local v9 = p8.dais.top
	v_u_3.box(p7, "Platform", v9, v_u_6.concreteDark, "Concrete")
	local v10 = v9.at.x + v9.size.x / 2
	local v11 = v_u_3.block
	local v12 = CFrame.new(v10 - 0.3, v9.size.y + 0.05, v9.at.z)
	local v13 = v9.size.z
	v11(p7, "Edge", v12, Vector3.new(0.6, 0.1, v13), v_u_6.steel, "Metal", {
		["collide"] = false,
		["shadow"] = false
	})
	for v14, v15 in p8.dais.steps do
		v_u_3.box(p7, ("Step%*"):format(v14), v15, v_u_6.concrete, "Concrete")
		local v16 = v_u_3.block
		local v17 = CFrame.new(v15.at.x + v15.size.x / 2 - 0.2, v15.size.y + 0.02, v15.at.z)
		local v18 = v15.size.z
		v16(p7, "Nosing", v17, Vector3.new(0.4, 0.04, v18), v_u_6.hazard, "SmoothPlastic", {
			["collide"] = false,
			["shadow"] = false
		})
	end
	local v19 = v_u_3.block
	local v20 = CFrame.new(v9.at.x - 0.5, v9.size.y + 0.05, v9.at.z)
	local v21 = v9.size.x - 3
	local v22 = v9.size.z - 4
	v19(p7, "Deck", v20, Vector3.new(v21, 0.1, v22), v_u_6.steelDeck, "DiamondPlate", {
		["shadow"] = false
	})
end
local function v_u_46(p24, p25) -- name: pedestal
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_6
	local v26 = p25.pedestal
	local v27 = v_u_1.dais.pedestal
	local v28 = v_u_3.model(p24, "Pedestal")
	v_u_3.box(v28, "Body", v26, v_u_6.white, "SmoothPlastic")
	local v29 = v26.at.x + v26.size.x / 2
	for _, v30 in { v26.at.y - v26.size.y / 2 + 0.2, v26.at.y + v26.size.y / 2 + 0.1 } do
		local v31 = v_u_3.block
		local v32 = CFrame.new(v26.at.x, v30, v26.at.z)
		local v33 = v26.size.x + 0.3
		local v34 = v26.size.z + 0.3
		v31(v28, "Band", v32, Vector3.new(v33, 0.4, v34), v_u_6.steel, "Metal")
	end
	local v35 = CFrame.lookAt
	local v36 = v26.at.y + 0.3
	local v37 = v26.at.z
	local v38 = Vector3.new(v29, v36, v37)
	local v39 = v29 + 1
	local v40 = v26.at.y + 0.3
	local v41 = v26.at.z
	local v42 = v35(v38, (Vector3.new(v39, v40, v41)))
	v_u_3.ward(v28, v42 * CFrame.Angles(0, 3.141592653589793, 0) * CFrame.new(0, 0, 0.02), v27.ward, v_u_6.ink, 0.12)
	local v43 = v_u_3.neon
	local v44 = CFrame.new(v29 + 0.03, v26.at.y - v26.size.y / 2 + 0.9, v26.at.z)
	local v45 = v27.ward
	v43(v28, "Seal", v44, Vector3.new(0.08, 0.5, v45), v_u_6.red)
end
local function v_u_73(p47, p48) -- name: screen
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_6, (copy) v_u_2
	local v49 = p48.screen
	local v50 = v_u_1.screen
	local v51 = v_u_3.model(p47, "Screen")
	local v52 = v_u_3.box(v51, "Screen", v49, v_u_6.ink, "SmoothPlastic", {
		["shadow"] = false
	})
	v52:SetAttribute("Face", "Right")
	v_u_2.face(v52)
	local v53 = v50.bezel
	local v54 = v49.at.x + v49.size.x / 2 + 0.2
	local v55 = v49.at.y + v49.size.y / 2
	local v56 = v49.at.y - v49.size.y / 2
	local v57 = v49.size.z / 2
	for _, v58 in { -1, 1 } do
		local v59 = v_u_3.block
		local v60 = "BezelH"
		local v61 = CFrame.new
		local v62 = v54 - 0.4
		local v63
		if v58 > 0 then
			v63 = v55 + v53 / 2
		else
			v63 = v56 - v53 / 2
		end
		local v64 = v61(v62, v63, v49.at.z)
		local v65 = v49.size.z + 2 * v53
		v59(v51, v60, v64, Vector3.new(1.2, v53, v65), v_u_6.steel, "Metal")
		local v66 = v_u_3.block
		local v67 = CFrame.new(v54 - 0.4, v49.at.y, v58 * (v57 + v53 / 2))
		local v68 = v49.size.y
		v66(v51, "BezelV", v67, Vector3.new(1.2, v68, v53), v_u_6.steel, "Metal")
	end
	local v69 = v_u_3.neon
	local v70 = CFrame.new(v49.at.x - v49.size.x / 2 + 0.05, v56 - v53 - 0.5, v49.at.z)
	local v71 = v49.size.z * 0.4
	v69(v51, "Rule", v70, Vector3.new(0.1, 0.25, v71), v_u_6.red)
	local v72 = Instance.new("SurfaceLight")
	v72.Face = Enum.NormalId.Right
	v72.Color = v_u_3.color(v50.light.color)
	v72.Brightness = v50.light.brightness
	v72.Range = v50.light.range
	v72.Angle = v50.light.angle
	v72.Shadows = false
	v72.Parent = v52
	return v52
end
function v5.build(p74, p75) -- name: build
	-- upvalues: (copy) v_u_3, (copy) v_u_23, (copy) v_u_46, (copy) v_u_4, (copy) v_u_1, (copy) v_u_73
	local v76 = v_u_3.model(p74, "Dais")
	v_u_23(v76, p75)
	v_u_46(v76, p75)
	local v77 = v_u_4.place
	local v78 = v_u_4.turned
	local v79 = v_u_1.gantry.x
	v77(v76, "Gantry", v78(Vector3.new(v79, 0, 0), Vector3.new(0, 0, -1), Vector3.new(1, 0, 0)), {
		["name"] = "Gantry"
	})
	return v_u_73(v76, p75)
end
return v5