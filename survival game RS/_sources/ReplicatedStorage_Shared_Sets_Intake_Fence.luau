local v1 = require("../../Config/Lobby")
require("../../Logic/LobbyLayout")
local v_u_2 = require("./Parts")
local v3 = {}
local v_u_4 = v1.colors
local v_u_5 = v1.fence
function v3.build(p6, p7) -- name: build
	-- upvalues: (copy) v_u_2, (copy) v_u_5, (copy) v_u_4
	local v8 = v_u_2.folder(p6, "Fence")
	local v9 = v_u_2.folder(v8, "Posts")
	for _, v10 in p7.fence.posts do
		local v11 = v_u_2.block
		local v12 = CFrame.new(v10.x, v_u_5.post.height / 2, v10.z)
		local v13 = v_u_5.post.size
		local v14 = v_u_5.post.height
		local v15 = v_u_5.post.size
		v11(v9, "Post", v12, Vector3.new(v13, v14, v15), v_u_4.steel, "Metal")
		local v16 = v_u_2.block
		local v17 = CFrame.new(v10.x, v_u_5.post.height + v_u_5.cap.height / 2, v10.z)
		local v18 = v_u_5.cap.size
		local v19 = v_u_5.cap.height
		local v20 = v_u_5.cap.size
		v16(v9, "Cap", v17, Vector3.new(v18, v19, v20), v_u_4.hazard, "SmoothPlastic", {
			["collide"] = false,
			["shadow"] = false
		})
	end
	local v21 = v_u_2.folder(v8, "Runs")
	for v22, v23 in p7.fence.runs do
		local v24 = v_u_2.model(v21, (("Run%*"):format(v22)))
		local v25 = v23.a.x
		local v26 = v23.a.z
		local v27 = Vector3.new(v25, 0, v26)
		local v28 = v23.b.x
		local v29 = v23.b.z
		local v30 = Vector3.new(v28, 0, v29)
		local v31 = (v27 + v30) / 2
		local v32 = CFrame.lookAt(v31, v30)
		local v33 = (v30 - v27).Magnitude
		local v34 = v_u_2.block
		local v35 = v32 * CFrame.new(0, v_u_5.base.height / 2, 0)
		local v36 = v_u_5.base.thick
		local v37 = v_u_5.base.height
		local v38 = v33 + v_u_5.base.thick
		v34(v24, "Base", v35, Vector3.new(v36, v37, v38), v_u_4.concreteDark, "Concrete")
		for _, v39 in v_u_5.bars.y do
			local v40 = v_u_2.block
			local v41 = v32 * CFrame.new(0, v39, 0)
			local v42 = v_u_5.bars.size
			local v43 = v_u_5.bars.size
			v40(v24, "Bar", v41, Vector3.new(v42, v43, v33), v_u_4.steel, "Metal", {
				["collide"] = false
			})
		end
		local v44 = -v32.Position
		local v45 = v32.RightVector:Dot(v44) >= 0 and 1 or -1
		local v46 = v_u_2.block
		local v47 = v32 * CFrame.new(v45 * (v_u_5.blocker.inset + v_u_5.blocker.thick / 2), v_u_5.blocker.height / 2, 0)
		local v48 = v_u_5.blocker.thick
		local v49 = v_u_5.blocker.height
		local v50 = v33 + 2 * v_u_5.blocker.inset
		local v51 = v46(v24, "Blocker", v47, Vector3.new(v48, v49, v50), v_u_4.steel, "SmoothPlastic", {
			["shadow"] = false,
			["transparency"] = 1
		})
		v51.CanCollide = true
		v51.CanQuery = false
	end
	return v8
end
function v3.castable(p52) -- name: castable
	local v53 = {}
	for _, v54 in p52:GetChildren() do
		if v54.Name == "Fence" then
			for _, v55 in v54:GetChildren() do
				if v55.Name == "Runs" then
					for _, v56 in v55:GetChildren() do
						for _, v57 in v56:GetChildren() do
							if v57.Name == "Blocker" then
								continue
							end
							table.insert(v53, v57)
						end
					end
				else
					table.insert(v53, v55)
				end
			end
		else
			table.insert(v53, v54)
		end
	end
	return v53
end
return v3