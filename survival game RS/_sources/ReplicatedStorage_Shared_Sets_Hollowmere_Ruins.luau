local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Common)
local v_u_3 = require(v1.Shared.Sets.Construct.Kit)
require(v1.Shared.Logic.MapGen.Types)
local v4 = {}
local v_u_5 = v_u_2.box
function v4.Amphitheatre(p6, p7, p8) -- name: Amphitheatre
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_5
	local v9 = p8.dims
	local v10 = v_u_2.origin(p7)
	local v11 = v_u_3.model("Amphitheatre", nil, "Atomic")
	v_u_2.dress(v11, "AmphitheatreStage", v10, 0, 0, 0)
	local v12 = v9.stageTop
	local v13 = v9.hole
	local v14 = v12 - 0.6
	local v15 = v_u_3.model("CryptSlab", v11)
	local v16 = v_u_5(v15, "Slab", v10, v13.lx, v14 + 0.02, v13.lz, v13.sx - 0.1, 0.56, v13.sz - 0.1, "stoneMid")
	for _, v17 in { -3, 1.5 } do
		v_u_5(v15, "Crack", v10, v13.lx + v17, v14 + 0.6, v13.lz, 0.3, 0.04, v13.sz - 0.6, "grime", {
			["decor"] = true
		})
	end
	local v18 = v_u_3.attach(v16, "Prompt", v10 * CFrame.new(v13.lx, v12 + 1.2, v13.lz))
	local v19 = v_u_3.prompt(v18, "PUSH", "SLAB", 0.8, 8)
	local v20 = p6.movers
	local v21 = {
		["id"] = "crypt",
		["kind"] = "slab",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = 1.4,
		["sound"] = "MapSlabGrind",
		["model"] = v15,
		["prompt"] = v19,
		["pivot"] = v10 * CFrame.new(v13.lx, v14, v13.lz),
		["to"] = CFrame.new(0, 0.58, v13.sz + 0.6)
	}
	table.insert(v20, v21)
	local v22 = p6.plan.switches[p8.switch.index]
	local v23 = v_u_2.switch
	local v24 = CFrame.new(v22.x, v22.y, v22.z)
	local v25 = CFrame.Angles
	local v26 = v22.yaw
	v23(p6, v11, v24 * v25(0, math.rad(v26), 0), v22.index)
	local v27 = v_u_2.props(v11)
	for _, v28 in v9.candles do
		v_u_5(v27, "Candle", v10, v28[1], v9.floor, v28[2], 0.3, 0.9, 0.3, "bone", {
			["decor"] = true
		})
		local v29 = v_u_5(v11, "Flame", v10, v28[1], v9.floor + 0.9, v28[2], 0.18, 0.3, 0.18, "ember", {
			["decor"] = true
		})
		v_u_3.pointLight(v29, {
			["color"] = "#FFB060",
			["range"] = 14,
			["brightness"] = 0.9
		})
	end
	return v11
end
function v4.BrokenArch(_, p30, _) -- name: BrokenArch
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v31 = v_u_2.origin(p30)
	local v32 = v_u_3.model("BrokenArch", nil, "Atomic")
	v_u_2.dress(v32, "BrokenArch", v31, 0, 0, 0)
	return v32
end
return v4