local v_u_1 = require("../../Config/Lobby")
require("../../Logic/LobbyLayout")
local v_u_2 = require("./Parts")
local v_u_3 = require("./Structures")
local v4 = {}
local v_u_5 = v_u_1.colors
local v_u_6 = Font.new(v_u_1.signage.font, Enum.FontWeight[v_u_1.signage.weight])
local function v_u_30(p7, p8) -- name: gate
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_3, (copy) v_u_5, (copy) v_u_6
	local v9 = v_u_2.model(p7, "Gate")
	local v10 = v_u_1.gate
	local v11 = p8.gate.leaves
	local v12 = v_u_3.turned
	local v13 = v11.at.x
	local v14 = v11.at.z
	local v15 = v12(Vector3.new(v13, 0, v14), Vector3.new(0, 0, -1), Vector3.new(-1, 0, 0))
	v_u_3.place(v9, "Gate", v15)
	v_u_2.neon(v9, "Observer", CFrame.new(v_u_3.socket("Gate", v15, "Observer").Position), Vector3.new(0.2, 0.2, 0.2), v_u_5.red, 0.3)
	local v16 = v_u_2.neon
	local v17 = CFrame.new(v_u_3.socket("Gate", v15, "Beacon").Position)
	local v18 = v10.beacon.size
	local v19 = v10.beacon.size
	local v20 = v10.beacon.size
	local v21 = v16(v9, "Beacon", v17, Vector3.new(v18, v19, v20), v_u_5.beacon)
	v_u_2.light(v21, "PointLight", v_u_5.beacon, v10.beacon.brightness, v10.beacon.range).Enabled = v10.beacon.lit
	local v22 = v_u_2.block
	local v23 = CFrame.new(v_u_3.socket("Gate", v15, "Sign").Position)
	local v24 = v10.sign.height
	local v25 = v11.size.z * 0.78
	local v26 = v22(v9, "Sign", v23, Vector3.new(0.3, v24, v25), v_u_5.posterInk, "SmoothPlastic", {
		["collide"] = false
	})
	local v27 = Instance.new("SurfaceGui")
	v27.Name = "Words"
	v27.Face = Enum.NormalId.Left
	v27.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	v27.PixelsPerStud = v10.sign.pixelsPerStud
	v27.LightInfluence = 0.4
	v27.MaxDistance = 260
	v27.ResetOnSpawn = false
	local v28 = Instance.new("TextLabel")
	v28.Name = "Line"
	v28.Size = UDim2.fromScale(0.94, 0.7)
	v28.Position = UDim2.fromScale(0.03, 0.08)
	v28.BackgroundTransparency = 1
	v28.FontFace = v_u_6
	v28.TextScaled = true
	v28.TextColor3 = v_u_2.color(v_u_5.posterCream)
	v28.Text = ("%* \194\183 PROCESSING"):format(v_u_1.screenText.hall)
	v28.Parent = v27
	local v29 = Instance.new("Frame")
	v29.Name = "Underline"
	v29.BorderSizePixel = 0
	v29.BackgroundColor3 = v_u_2.color(v_u_5.posterRed)
	v29.Position = UDim2.fromScale(0, 0.84)
	v29.Size = UDim2.fromScale(1, 0.1)
	v29.Parent = v27
	v27.Parent = v26
end
local function v_u_39(p31, p32) -- name: crates
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v33 = v_u_2.folder(p31, "Crates")
	local v34 = v_u_3.meta("IntakeCrate", "size")
	for v35, v36 in p32.crates do
		local v37 = v36.size
		local v38 = CFrame.new(v36.at.x, v36.at.y - v37 / 2, v36.at.z) * CFrame.Angles(0, v36.yaw, 0)
		v_u_3.place(v33, "IntakeCrate", v38, {
			["name"] = ("Crate%*"):format(v35),
			["scale"] = v37 / v34
		})
	end
end
local function v_u_46(p40, p41) -- name: emitters
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v42 = p41.CFrame:Inverse()
	for v43, v44 in p40.emitters do
		local v45 = Instance.new("Attachment")
		v45.Name = ("Emitter%*"):format(v43)
		v45.CFrame = v42 * CFrame.new(v_u_2.v3(v44.at))
		v45:SetAttribute("Sound", v44.sound)
		v45:SetAttribute("Range", v44.range)
		v_u_2.tag(v45, v_u_1.tags.emitter)
		v45.Parent = p41
	end
end
function v4.build(p47, p48, p49) -- name: build
	-- upvalues: (copy) v_u_2, (copy) v_u_30, (copy) v_u_39, (copy) v_u_46
	local v50 = v_u_2.folder(p47, "Fittings")
	v_u_30(v50, p48)
	v_u_39(v50, p48)
	v_u_46(p48, p49)
end
return v4