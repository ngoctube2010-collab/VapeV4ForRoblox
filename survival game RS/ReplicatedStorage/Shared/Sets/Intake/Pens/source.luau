local v_u_1 = require("../../Config/Lobby")
require("../../Logic/LobbyLayout")
local v_u_2 = require("./Parts")
local v_u_3 = require("./Structures")
local v4 = {}
local v_u_5 = v_u_1.colors
function v4.build(p6, p7) -- name: build
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v8 = v_u_2.folder(p6, "Pens")
	for _, v9 in p7.pens do
		v_u_3.place(v8, "IntakePen", CFrame.new((v9.x0 + v9.x1) / 2, 0, (v9.z0 + v9.z1) / 2), {
			["name"] = ("Pen%*"):format(v9.index)
		})
	end
end
function v4.pads(p10, p11) -- name: pads
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_5
	local v12 = v_u_2.folder(p10, "Pads")
	local v13 = v_u_1.spawns
	local v14 = {}
	for _, v15 in p11.pads do
		local v16 = v_u_2.model(v12, (("Pad%*"):format(v15.index)))
		local v17 = CFrame.new(v15.at.x, 0, v15.at.z)
		v_u_2.disc(v16, "Rim", v17 * CFrame.new(0, 0.1, 0), 0.2, v13.rim, v_u_5.hazard, "SmoothPlastic", {
			["shadow"] = false
		})
		local v18 = v_u_2.disc(v16, "Pad", v17 * CFrame.new(0, v13.height / 2, 0), v13.height, v13.diameter, v_u_5.steelDeck, "DiamondPlate", {
			["shadow"] = false
		})
		v_u_2.disc(v16, "Mark", v17 * CFrame.new(0, v13.height + 0.02, 0), 0.04, 1, v_u_2.over(v_u_5.cyan, v_u_5.steelDeck, v13.mark), "Neon", {
			["collide"] = false,
			["shadow"] = false
		})
		v18:SetAttribute("Index", v15.index)
		v_u_2.tag(v18, v_u_1.tags.pad)
		table.insert(v14, v18)
	end
	return v14
end
return v4