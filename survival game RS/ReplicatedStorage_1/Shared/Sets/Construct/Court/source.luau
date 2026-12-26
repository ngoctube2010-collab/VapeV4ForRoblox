local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Devices)
local v_u_3 = require(v1.Shared.Sets.Dressed)
local v_u_4 = require(script.Parent.Kit)
require(v1.Shared.Logic.MapGen.Plan)
local v_u_5 = require(v1.Shared.Logic.WardGeometry)
local v_u_6 = {}
local v_u_7 = {
	["decor"] = true,
	["shadow"] = false
}
function v_u_6.pairBearing(p8, p9) -- name: pairBearing
	local v10 = 360 / p9.count
	return p9.startDeg + v10 * (p8 * 2 - 2) + v10 / 2
end
local function v_u_35(p11, p12, p13) -- name: inlay
	-- upvalues: (copy) v_u_4, (copy) v_u_5
	local v14 = v_u_4.model("Ward", p11)
	local v15 = p13.size
	local v16 = p13.rim
	for v17, v18 in v_u_5.rects() do
		local v19 = v_u_5.strokes[v17].name
		local v20 = (v18.x + v18.w / 2 - 0.5) * v15
		local v21 = (v18.y + v18.h / 2 - 0.5) * v15
		local v22 = v18.w * v15
		local v23 = v18.h * v15
		local v24 = v_u_4.part
		local v25 = ("%*Base"):format(v19)
		local v26 = p12 * CFrame.new(v20, p13.base / 2, v21)
		local v27 = v22 + 2 * v16
		local v28 = p13.base
		local v29 = v23 + 2 * v16
		v24(v14, v25, v26, Vector3.new(v27, v28, v29), "ink", {
			["shadow"] = false
		})
		local v30 = v_u_4.part
		local v31 = p12 * CFrame.new(v20, p13.base + p13.top / 2, v21)
		local v32 = p13.top
		v30(v14, v19, v31, Vector3.new(v22, v32, v23), "polymer", {
			["shadow"] = false
		})
	end
	local v33 = p13.base + p13.top + 0.01
	v_u_4.cylinder(v14, "Lens", p12 * CFrame.new(0, v33 + p13.lens.h / 2, 0), p13.lens.h, p13.lens.d, "ink", {
		["shadow"] = false
	})
	local v34 = v_u_4.cylinder(v14, "Iris", p12 * CFrame.new(0, v33 + p13.iris.h / 2, 0), p13.iris.h, p13.iris.d, "lampOff", {
		["shadow"] = false
	})
	v_u_4.pointLight(v34, p13.eyeLight).Enabled = false
	v34:SetAttribute("Lit", false)
	v34:AddTag("WardEye")
end
local function v_u_67(p36, p37, p38) -- name: pylons
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_7, (copy) v_u_2
	local v39 = p38.pylons
	local v40 = v_u_4.model("Pylons", p36)
	local v41 = v_u_3.socket("CourtPylon", "Beacon") or CFrame.new(0, 19.5, 0)
	local v42 = v_u_3.socket("CourtPylon", "Camera") or CFrame.new(0, v39.cameraY, -v39.shaft[3] / 2)
	for _, v43 in {
		{ -1, -1 },
		{ 1, -1 },
		{ 1, 1 },
		{ -1, 1 }
	} do
		local v44 = v43[1] * v39.at
		local v45 = v43[2] * v39.at
		local v46 = p37 * Vector3.new(v44, 0, v45)
		local v47 = p37 * Vector3.new(0, 0, 0)
		local v48 = CFrame.lookAt
		local v49 = v47.X
		local v50 = v46.Y
		local v51 = v47.Z
		local v52 = v48(v46, (Vector3.new(v49, v50, v51)))
		local v53 = v_u_4.model("Pylon", v40)
		local v54 = v_u_3.place(v53, "CourtPylon", v52)
		assert(v54, "Court: no Meshes/Data for CourtPylon")
		v54.ModelStreamingMode = Enum.ModelStreamingMode.Default
		local v55 = v_u_4.part
		local v56 = v52 * v41
		local v57 = v39.beacon
		local v58 = v39.beacon
		local v59 = v39.beacon
		v55(v53, "Beacon", v56, Vector3.new(v57, v58, v59), "signalRed", v_u_7)
		local v60 = v52 * v42
		local v61 = CFrame.lookAt
		local v62 = v60.Position
		local v63 = v47.X
		local v64 = v60.Position.Y
		local v65 = v47.Z
		local v66 = v61(v62, (Vector3.new(v63, v64, v65)))
		v_u_2.camera(v53, v66)
	end
end
local function v_u_83(p68, p69, p70) -- name: paving
	-- upvalues: (copy) v_u_4, (copy) v_u_6, (copy) v_u_3
	local v71 = p70.cfg
	local v72 = v71.plates
	local v73 = v71.cornucopia
	local v74 = not v73.berm and 0 or v73.berm.height
	local v75 = v72.paving
	local v76 = v74 + v72.feetY - v75.topUnderFeet
	local v77 = (v75.inner + v75.outer) / 2
	local v78 = v_u_4.model("Paving", p68)
	for v79 = 1, v72.pairs do
		local v80 = v_u_6.pairBearing(v79, v72)
		local v81 = p69 * CFrame.Angles(0, -math.rad(v80), 0) * CFrame.new(v77, v76, 0) * CFrame.Angles(0, 1.5707963267948966, 0)
		local v82 = v_u_3.place(v78, "CourtSlab", v81)
		assert(v82, "Court: no Meshes/Data for CourtSlab")
		v82.ModelStreamingMode = Enum.ModelStreamingMode.Default
	end
end
function v_u_6.build(p84, p85) -- name: build
	-- upvalues: (copy) v_u_4, (copy) v_u_35, (copy) v_u_67, (copy) v_u_83
	local v86 = p85.cfg.cornucopia
	local v87 = p85.cornucopia
	local v88 = v_u_4.model("Cornucopia", p84, "Persistent")
	local v89 = CFrame.new(v87.x, v87.y, v87.z)
	local v90 = CFrame.Angles
	local v91 = v87.yaw
	local v92 = v89 * v90(0, math.rad(v91), 0)
	v_u_35(v88, v92, v86.court)
	v_u_67(v88, v92, v86.court)
	v_u_83(v88, v92, p85)
	return v88
end
return v_u_6