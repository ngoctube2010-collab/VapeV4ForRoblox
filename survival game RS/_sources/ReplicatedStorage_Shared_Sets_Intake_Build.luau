local v_u_1 = require("../../Config/Lobby")
local v_u_2 = require("../../Logic/LobbyLayout")
local v_u_3 = require("./Banners")
local v_u_4 = require("./Billboards")
local v_u_5 = require("./Dais")
local v_u_6 = require("./Devices")
local v_u_7 = require("./Fence")
local v_u_8 = require("./Fittings")
local v_u_9 = require("./Ground")
local v_u_10 = require("./Parts")
local v_u_11 = require("./Pens")
local v_u_12 = require("./Shell")
local v_u_13 = require("./Tubes")
return {
	["build"] = function(p14, p15) -- name: build
		-- upvalues: (copy) v_u_10, (copy) v_u_2, (copy) v_u_1, (copy) v_u_12, (copy) v_u_5, (copy) v_u_13, (copy) v_u_11, (copy) v_u_6, (copy) v_u_3, (copy) v_u_8, (copy) v_u_7, (copy) v_u_4, (copy) v_u_9
		v_u_10.reset()
		local v16 = v_u_2.compute(v_u_1)
		local v17 = Instance.new("Model")
		v17.Name = v_u_1.modelName
		local v18 = v_u_12.build(v17, v16):FindFirstChild("Paving")
		local v19 = v_u_5.build(v17, v16)
		local v20 = v_u_13.build(v17, v16)
		v_u_11.build(v17, v16)
		local v21 = v_u_11.pads(v17, v16)
		v_u_6.build(v17, v16)
		v_u_3.build(v17, v16)
		v_u_8.build(v17, v16, v18)
		v_u_7.build(v17, v16)
		local v22 = v_u_4.build(v17, v16)
		v_u_9.perimeter(v17)
		local v23 = v_u_10.count()
		v17:SetAttribute("Parts", v23)
		local v24 = v_u_9.terrain(p15)
		v17.Parent = p14
		return {
			["model"] = v17,
			["screen"] = v19,
			["tubes"] = v20,
			["pads"] = v21,
			["billboards"] = v22,
			["layout"] = v16,
			["parts"] = v23,
			["terrain"] = v24
		}
	end
}