local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Construct.Kit)
local v3 = require(v1.Shared.Config.Map.Mechanics)
local v_u_4 = {}
local v_u_5 = v3.sled
local v_u_6 = v_u_5.model
local v_u_7 = {
	["decor"] = true,
	["shadow"] = false
}
local v_u_8 = {
	["decor"] = true
}
v_u_4.SPRAY = "Spray"
local _ = math.rad
function v_u_4.build(p9, p10, p11) -- name: build
	-- upvalues: (copy) v_u_2, (copy) v_u_6, (copy) v_u_8, (copy) v_u_7, (copy) v_u_5, (copy) v_u_4
	local v12 = v_u_2.model(p11 or "Sled")
	local v13 = v_u_6.deck
	local v14 = v13[1]
	local v15 = v13[2]
	local v16 = v13[3]
	local v17 = v_u_6.deckZ
	local v18 = v17 - v16 / 2
	local v19 = v17 + v16 / 2
	local v20 = v_u_2.part(v12, "Deck", p10 * CFrame.new(0, -v15 / 2, v17), Vector3.new(v14, v15, v16), "polymer", v_u_8)
	local v21 = p10 * CFrame.new(0, -v15 / 2, v18) * CFrame.Angles(0.6108652381980153, 0, 0) * CFrame.new(0, 0, -0.8)
	v_u_2.part(v12, "Nose", v21, Vector3.new(v14, v15, 1.6), "polymer", v_u_8)
	local v22 = v_u_2.part
	local v23 = v21 * CFrame.new(0, v15 / 2 + 0.02, 0.1)
	local v24 = v14 + 0.02
	v22(v12, "Stripe", v23, Vector3.new(v24, 0.05, 0.45), "hazardRed", v_u_7)
	local v25 = v_u_2.part
	local v26 = v21 * CFrame.new(0, 0.05, -0.8200000000000001)
	local v27 = v14 - 0.4
	v25(v12, "Strip", v26, Vector3.new(v27, 0.14, 0.1), "scanCyan", v_u_7)
	for _, v28 in { -1, 1 } do
		local v29 = v_u_2.part
		local v30 = p10 * CFrame.new(v28 * (v14 / 2 + 0.03), -v15 / 2, v17)
		local v31 = v15 + 0.04
		v29(v12, "Stripe", v30, Vector3.new(0.08, v31, v16), "ink", v_u_7)
	end
	local v32 = v_u_2.part
	local v33 = p10 * CFrame.new(0, -v15 / 2, v19 + 0.05)
	local v34 = v15 + 0.04
	v32(v12, "Stripe", v33, Vector3.new(v14, v34, 0.12), "ink", v_u_7)
	local v35 = v_u_6.runners
	local v36 = v35.size
	local v37 = v17 - 0.1
	local v38 = -v15 - v36[2] / 2
	for _, v39 in { -1, 1 } do
		local v40 = v39 * v35.x
		local v41 = v_u_2.part
		local v42 = p10 * CFrame.new(v40, v38, v37)
		local v43 = v36[1]
		local v44 = v36[2]
		local v45 = v36[3]
		v41(v12, "Runner", v42, Vector3.new(v43, v44, v45), "steel", v_u_7)
		local v46 = p10 * CFrame.new(v40, v38, v37 - v36[3] / 2) * CFrame.Angles(0.7330382858376184, 0, 0) * CFrame.new(0, 0, -0.6)
		local v47 = v_u_2.part
		local v48 = v36[1]
		local v49 = v36[2] * 0.8
		v47(v12, "RunnerTip", v46, Vector3.new(v48, v49, 1.2), "steel", v_u_7)
	end
	local v50 = v_u_5.rootOverDeck + v_u_5.handsOverRoot
	local v51 = v_u_6.mastX
	local v52 = v_u_6.mastZ
	local v53 = v50 + 0.35
	for _, v54 in { -1, 1 } do
		local v55 = v54 * v51
		v_u_2.part(v12, "Mast", p10 * CFrame.new(v55, v53 / 2, v52), Vector3.new(0.26, v53, 0.5), "steel", v_u_7)
		local v56 = v_u_2.part
		local v57 = p10 * CFrame.new(v55, v53 - 0.1, v52 / 2)
		local v58 = math.abs(v52) + 0.22
		v56(v12, "Arm", v57, Vector3.new(0.22, 0.22, v58), "steel", v_u_7)
		local v59 = v_u_2.part
		local v60 = p10 * CFrame.new(v55, (v53 + v50) / 2 - 0.05, 0)
		local v61 = v53 - v50
		v59(v12, "Hanger", v60, Vector3.new(0.16, v61, 0.16), "steel", v_u_7)
		v_u_2.ball(v12, "Lamp", p10 * CFrame.new(v55, v53 + 0.12, v52), 0.3, "signalRed", v_u_7)
	end
	local v62 = v_u_6.bar
	local v63 = v_u_2.part
	local v64 = p10 * CFrame.new(0, v50, 0)
	local v65 = v62[1]
	local v66 = v62[2]
	local v67 = v62[3]
	v63(v12, "Handle", v64, Vector3.new(v65, v66, v67), "iron", v_u_7)
	for _, v68 in { -1, 1 } do
		v_u_2.part(v12, "Grip", p10 * CFrame.new(v68 * 0.8, v50, 0), Vector3.new(0.5, 0.3, 0.3), "ink", v_u_7)
	end
	v_u_2.attach(v20, v_u_4.SPRAY, p10 * CFrame.new(0, -v15 - v36[2], v19))
	v12.PrimaryPart = v20
	if p9 then
		v12.Parent = p9
	end
	return v12
end
return v_u_4