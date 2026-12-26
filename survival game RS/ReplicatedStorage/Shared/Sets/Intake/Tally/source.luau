local v_u_1 = require("../../Config/Leaderboard")
local v_u_2 = require("../../Logic/Leaderboard")
local v_u_3 = require("./Parts")
local v4 = {}
local v_u_5 = v_u_1.board
local v_u_6 = v_u_5.colors
local v_u_7 = {
	["collide"] = false
}
function v4.build(p8) -- name: build
	-- upvalues: (copy) v_u_2, (copy) v_u_5, (copy) v_u_1, (copy) v_u_3, (copy) v_u_6, (copy) v_u_7
	local v9 = v_u_2.layout(v_u_5)
	local v10 = Instance.new("Model")
	v10.Name = v_u_1.modelName
	local v11 = 0
	local v12 = v9.centre.x
	local v13 = v9.centre.y
	local v14 = v9.centre.z
	local v15 = Vector3.new(v12, v13, v14)
	local v16 = v9.facing.x
	local v17 = v9.facing.z
	local v18 = Vector3.new(v16, 0, v17)
	local v19 = v_u_3.facing(v15, v18)
	local v20 = v9.width
	local v21 = v9.height
	local v22 = v_u_5.face.thick
	local v23 = v_u_5.frame.bar
	local v24 = v_u_5.back.thick
	local v25 = v22 + v24 / 2
	local v26 = v19 * CFrame.new(0, 0, v22 / 2)
	local v27 = Vector3.new(v20, v21, v22)
	local v28 = v_u_6.face
	v11 = v11 + 1
	local v29 = v_u_3.block(v10, "Face", v26, v27, v28, "SmoothPlastic", {
		["shadow"] = false
	})
	v29:SetAttribute("Face", "Front")
	local v30 = v19 * CFrame.new(0, 0, v25)
	local v31 = v20 + 2 * v23 - 0.2
	local v32 = v21 + 2 * v23 - 0.2
	local v33 = Vector3.new(v31, v32, v24)
	local v34 = v_u_6.concrete
	v11 = v11 + 1
	v_u_3.block(v10, "Back", v30, v33, v34, "Concrete", nil)
	local v35 = v_u_5.frame.depth / 2 - 0.35
	local v36 = v19 * CFrame.new(0, v21 / 2 + v23 / 2, v35)
	local v37 = v20 + 2 * v23
	local v38 = v_u_5.frame.depth
	local v39 = Vector3.new(v37, v23, v38)
	local v40 = v_u_6.steel
	local v41 = v_u_7
	v11 = v11 + 1
	v_u_3.block(v10, "FrameTop", v36, v39, v40, "Metal", v41)
	local v42 = v19 * CFrame.new(0, -v21 / 2 - v23 / 2, v35)
	local v43 = v20 + 2 * v23
	local v44 = v_u_5.frame.depth
	local v45 = Vector3.new(v43, v23, v44)
	local v46 = v_u_6.steel
	local v47 = v_u_7
	v11 = v11 + 1
	v_u_3.block(v10, "FrameBottom", v42, v45, v46, "Metal", v47)
	local v48 = v11
	for _, v49 in { -1, 1 } do
		local v50 = v49 < 0 and "FrameLeft" or "FrameRight"
		local v51 = v19 * CFrame.new(v49 * (v20 / 2 + v23 / 2), 0, v35)
		local v52 = v_u_5.frame.depth
		local v53 = Vector3.new(v23, v21, v52)
		local v54 = v_u_6.steel
		local v55 = v_u_7
		v11 = v48 + 1
		v_u_3.block(v10, v50, v51, v53, v54, "Metal", v55)
		v48 = v11
	end
	local v56 = v_u_5.header
	local v57 = v21 / 2 + v23 + v56.height / 2
	local v58 = v56.depth / 2 - 0.35 - 0.2
	local v59 = v19 * CFrame.new(0, v57, v58)
	local v60 = v20 + 2 * v23 + 1
	local v61 = v56.height
	local v62 = v56.depth
	local v63 = Vector3.new(v60, v61, v62)
	local v64 = v_u_6.concrete
	local v65 = v_u_7
	v11 = v48 + 1
	v_u_3.block(v10, "Cap", v59, v63, v64, "Concrete", v65)
	local v66 = v19 * CFrame.new(0, v57, -0.5800000000000001)
	local v67 = v20 + 2 * v23 + 1
	local v68 = v56.line
	local v69 = Vector3.new(v67, v68, 0.06)
	local v70 = v_u_6.red
	local v71 = v_u_7
	v11 = v11 + 1
	v_u_3.block(v10, "CapLine", v66, v69, v70, "SmoothPlastic", v71)
	local v72 = v_u_5.legs
	local v73 = v22 + v24 + v72.depth / 2
	local v74 = v9.top - v56.height
	local v75 = v_u_5.footing
	local v76 = v11
	for v77, v78 in v9.feet do
		local v79 = v78.x
		local v80 = v78.z
		local v81 = Vector3.new(v79, 0, v80)
		local v82 = v_u_3.facing(v81, v18)
		local v83 = ("Leg%*"):format(v77)
		local v84 = v82 * CFrame.new(0, v74 / 2, v73)
		local v85 = v72.width
		local v86 = v72.depth
		local v87 = Vector3.new(v85, v74, v86)
		local v88 = v_u_6.steel
		v11 = v76 + 1
		v_u_3.block(v10, v83, v84, v87, v88, "Metal", nil)
		local v89 = ("Footing%*"):format(v77)
		local v90 = v82 * CFrame.new(0, v75.height / 2 - 0.3, v73)
		local v91 = v75.width
		local v92 = v75.height
		local v93 = v75.depth
		local v94 = Vector3.new(v91, v92, v93)
		local v95 = v_u_6.concrete
		v11 = v11 + 1
		v_u_3.block(v10, v89, v90, v94, v95, "Concrete", nil)
		local v96 = v72.width + 0.2
		v76 = v11
		for v97, v98 in { v_u_6.hazard, v_u_6.hazardInk, v_u_6.hazard } do
			local v99 = ("Collar%*_%*"):format(v77, v97)
			local v100 = v82 * CFrame.new(0, v75.height - 0.3 + (v97 - 0.5) * v_u_5.band.height, v73)
			local v101 = v_u_5.band.height
			local v102 = v72.depth + 0.2
			local v103 = Vector3.new(v96, v101, v102)
			local v104 = v_u_7
			v11 = v76 + 1
			v_u_3.block(v10, v99, v100, v103, v98, "SmoothPlastic", v104)
			v76 = v11
		end
	end
	v10:SetAttribute("Parts", v76)
	v10.Parent = p8
	return {
		["model"] = v10,
		["face"] = v29,
		["layout"] = v9,
		["parts"] = v76
	}
end
return v4