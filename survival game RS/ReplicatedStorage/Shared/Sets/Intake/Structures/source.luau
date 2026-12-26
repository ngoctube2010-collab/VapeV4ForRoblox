local v_u_1 = require("../Dressed")
local v_u_2 = require("../../Meshes/MeshFactory")
local v_u_3 = require("./Parts")
local v_u_4 = {
	["NAME"] = "Structure"
}
local function v_u_6(p5) -- name: frameOf
	if #p5 == 3 then
		return CFrame.new(p5[1], p5[2], p5[3])
	else
		return CFrame.new(p5[1], p5[2], p5[3], p5[4], p5[5], p5[6], p5[7], p5[8], p5[9], p5[10], p5[11], p5[12])
	end
end
function v_u_4.place(p7, p8, p9, p10) -- name: place
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_3
	local v11 = table.clone(p10 or {})
	v11.name = v11.name or v_u_4.NAME
	local v12 = v_u_1.place(p7, p8, p9, v11)
	local v13 = ("Sets/Intake: no mesh data for %*"):format(p8)
	assert(v12, v13)
	local v14 = 0
	for _, v15 in v12:GetDescendants() do
		if not v15:IsA("BasePart") then
			continue
		end
		v14 = v14 + 1
	end
	v_u_3.add(v14)
	return v12
end
function v_u_4.socket(p16, p17, p18) -- name: socket
	-- upvalues: (copy) v_u_2, (copy) v_u_6
	for _, v19 in v_u_2.data(p16).sockets do
		if v19.name ~= p18 then
			continue
		end
		return p17 * v_u_6(v19.frame)
	end
	error((("Sets/Intake: %* has no %* socket"):format(p16, p18)))
end
function v_u_4.meta(p20, p21) -- name: meta
	-- upvalues: (copy) v_u_2
	local v22 = v_u_2.data(p20).meta
	if v22 then
		return v22[p21]
	else
		return nil
	end
end
function v_u_4.turned(p23, p24, p25) -- name: turned
	local v26 = CFrame.new(p23)
	local v27 = CFrame.Angles
	local v28 = -p25.X
	local v29 = -p25.Z
	local v30 = math.atan2(v28, v29)
	local v31 = -p24.X
	local v32 = -p24.Z
	return v26 * v27(0, v30 - math.atan2(v31, v32), 0)
end
return v_u_4