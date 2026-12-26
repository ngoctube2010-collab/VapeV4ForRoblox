local v_u_1 = require("../../Config/Lobby")
require("../../Logic/LobbyLayout")
local v_u_2 = require("./Parts")
local v_u_3 = require("./Structures")
local v4 = {}
local v_u_5 = v_u_1.colors
local v_u_6 = {
	["collide"] = false,
	["shadow"] = false
}
local function v_u_43(p7, p8) -- name: paving
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_5, (copy) v_u_6
	local v9 = v_u_1.hall
	v_u_2.box(p7, "Paving", p8.plaza, v_u_5.paving, "Concrete")
	v_u_2.box(p7, "Approach", p8.approach, v_u_5.paving, "Concrete")
	local v10 = v_u_2.folder(p7, "Seams")
	local v11 = p8.plaza
	local v12 = p8.approach
	for _, v13 in p8.seams.x do
		local v14 = v_u_2.block
		local v15 = CFrame.new(v13, 0.01, v11.at.z)
		local v16 = v9.seam
		local v17 = v11.size.z
		v14(v10, "SeamX", v15, Vector3.new(v16, 0.02, v17), v_u_5.seam, "SmoothPlastic", v_u_6)
	end
	for _, v18 in p8.seams.z do
		local v19 = v_u_2.block
		local v20 = CFrame.new(v11.at.x, 0.01, v18)
		local v21 = v11.size.x
		local v22 = v9.seam
		v19(v10, "SeamZ", v20, Vector3.new(v21, 0.02, v22), v_u_5.seam, "SmoothPlastic", v_u_6)
	end
	local v23 = v12.at.x - v12.size.x / 2
	local v24 = v12.at.x + v12.size.x / 2
	local v25 = v12.size.z / 2
	local v26 = v23 / v9.bay
	local v27 = (math.floor(v26) + 1) * v9.bay
	while v27 < v24 - 1e-9 do
		local v28 = v_u_2.block
		local v29 = CFrame.new(v27, 0.01, v12.at.z)
		local v30 = v9.seam
		local v31 = v12.size.z
		v28(v10, "SeamX", v29, Vector3.new(v30, 0.02, v31), v_u_5.seam, "SmoothPlastic", v_u_6)
		v27 = v27 + v9.bay
	end
	local v32 = -v25 / v9.bay
	local v33 = (math.floor(v32) + 1) * v9.bay
	while v33 < v25 - 1e-9 do
		local v34 = v_u_2.block
		local v35 = CFrame.new(v12.at.x, 0.01, v33)
		local v36 = v12.size.x
		local v37 = v9.seam
		v34(v10, "SeamZ", v35, Vector3.new(v36, 0.02, v37), v_u_5.seam, "SmoothPlastic", v_u_6)
		v33 = v33 + v9.bay
	end
	for _, v38 in p8.aisle do
		local v39 = v_u_2.block
		local v40 = CFrame.new(v38.at.x, 0.025, v38.at.z)
		local v41 = v38.size.x
		local v42 = v38.size.z
		v39(v10, "AisleLine", v40, Vector3.new(v41, 0.05, v42), v_u_5.hazard, "SmoothPlastic", v_u_6)
	end
end
local function v_u_59(p44, p45) -- name: squares
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_5, (copy) v_u_6
	local v46 = v_u_2.folder(p44, "Marks")
	local v47 = v_u_1.marks.squares
	local v48 = v47.size / 2
	local v49 = v_u_2.over(v_u_5.white, v_u_5.paving, v47.transparency)
	for _, v50 in p45.squares do
		for _, v51 in {
			{ 0, -1 },
			{ 0, 1 },
			{ -1, 0 },
			{ 1, 0 }
		} do
			local v52 = v51[1]
			local v53 = v51[2]
			local v54
			if v52 == 0 then
				local v55 = v47.size
				local v56 = v47.line
				v54 = Vector3.new(v55, 0.05, v56)
			else
				local v57 = v47.line
				local v58 = v47.size - 2 * v47.line
				v54 = Vector3.new(v57, 0.05, v58)
			end
			v_u_2.block(v46, "Square", CFrame.new(v50.x + v52 * (v48 - v47.line / 2), 0.025, v50.z + v53 * (v48 - v47.line / 2)), v54, v49, "SmoothPlastic", v_u_6)
		end
	end
end
local function v_u_68(p60, p61) -- name: mast
	-- upvalues: (copy) v_u_3
	local v62 = p61.at.z < 0 and 1 or -1
	local v63 = Vector3.new(0, 0, v62)
	local v64 = v_u_3.place
	local v65 = v_u_3.turned
	local v66 = p61.at.x
	local v67 = p61.at.z
	v64(p60, "IntakeMast", v65(Vector3.new(v66, 0, v67), Vector3.new(0, 0, -1), v63), {
		["name"] = ("Mast%*"):format(p61.index)
	})
end
function v4.build(p69, p70) -- name: build
	-- upvalues: (copy) v_u_2, (copy) v_u_43, (copy) v_u_59, (copy) v_u_68
	local v71 = v_u_2.folder(p69, "Shell")
	v_u_43(v71, p70)
	v_u_59(v71, p70)
	local v72 = v_u_2.folder(v71, "Masts")
	for _, v73 in p70.masts do
		v_u_68(v72, v73)
	end
	return v71
end
return v4