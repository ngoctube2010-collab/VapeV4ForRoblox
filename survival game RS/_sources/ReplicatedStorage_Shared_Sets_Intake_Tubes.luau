local v_u_1 = require("../../Config/Lobby")
require("../../Logic/LobbyLayout")
local v_u_2 = require("./Parts")
local v_u_3 = require("./Structures")
local v4 = {}
local v_u_5 = v_u_1.colors
local v_u_6 = v_u_1.tubes
local v_u_7 = Font.new("rbxasset://fonts/families/Michroma.json", Enum.FontWeight.Regular)
local function v_u_18(p8, p9) -- name: tube
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_3, (copy) v_u_6, (copy) v_u_5
	local v10 = v_u_2.model(p8, (("Tube%*"):format(p9.index)))
	v10:SetAttribute("Index", p9.index)
	v10:SetAttribute("Contestant", 0)
	v10:SetAttribute("LitAt", 0)
	v_u_2.tag(v10, v_u_1.tags.tube)
	local v11 = CFrame.new(v_u_2.v3(p9.at))
	v_u_3.place(v10, "TubePad", v11, {
		["name"] = "Foot",
		["materials"] = nil,
		["materials"] = {
			["Pad"] = "Metal"
		}
	})
	local v12 = v_u_6.ring.thickness
	local v13 = v_u_2.disc(v10, "RingLow", v11 * CFrame.new(0, v_u_6.pad.height + v12 / 2, 0), v12, v_u_6.ring.diameter, v_u_5.cyan, "Neon", {
		["collide"] = false,
		["shadow"] = false,
		["transparency"] = nil,
		["transparency"] = v_u_6.idleTransparency
	})
	local v14 = v_u_6.pad.height + v12
	v_u_2.disc(v10, "Glass", v11 * CFrame.new(0, v14 + v_u_6.glass.height / 2, 0), v_u_6.glass.height, v_u_6.glass.diameter, v_u_5.glass, "Glass", {
		["transparency"] = nil,
		["shadow"] = false,
		["transparency"] = v_u_6.glass.transparency
	})
	local v15 = v14 + v_u_6.glass.height
	v_u_2.disc(v10, "RingHigh", v11 * CFrame.new(0, v15 + v12 / 2, 0), v12, v_u_6.ring.diameter, v_u_5.cyan, "Neon", {
		["collide"] = false,
		["shadow"] = false,
		["transparency"] = nil,
		["transparency"] = v_u_6.idleTransparency
	})
	local v16 = v15 + v12
	v_u_2.disc(v10, "Cap", v11 * CFrame.new(0, v16 + v_u_6.cap.height / 2, 0), v_u_6.cap.height, v_u_6.cap.diameter, v_u_5.steel, "Metal")
	local v17 = v_u_2.light(v13, "PointLight", v_u_5.cyan, v_u_6.light.brightness, v_u_6.light.range)
	v_u_2.tag(v17, v_u_1.tags.minorLight)
	return v10
end
local function v_u_34(p19, p20) -- name: sign
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_6, (copy) v_u_5, (copy) v_u_7
	local v21 = p20.tubes[1]
	local v22 = p20.tubes[#p20.tubes]
	local v23 = v21.bay.x0 + 1.2
	local v24 = v22.bay.x1 - 1.2
	local v25 = -v_u_1.terrace.panel.face + 0.2
	local v26 = v_u_2.block
	local v27 = CFrame.new((v23 + v24) / 2, v_u_6.sign.y, v25)
	local v28 = v24 - v23
	local v29 = v_u_6.sign.height
	local v30 = v26(p19, "TubeSign", v27, Vector3.new(v28, v29, 0.4), v_u_5.white, "SmoothPlastic", {
		["collide"] = false
	})
	local v31 = Instance.new("SurfaceGui")
	v31.Name = "Numbers"
	v31.Face = Enum.NormalId.Back
	v31.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	v31.PixelsPerStud = v_u_6.sign.pixelsPerStud
	v31.LightInfluence = 1
	v31.MaxDistance = 260
	v31.ResetOnSpawn = false
	for _, v32 in p20.tubes do
		local v33 = Instance.new("TextLabel")
		v33.Name = ("Tube%*"):format(v32.index)
		v33.AnchorPoint = Vector2.new(0.5, 0.5)
		v33.Position = UDim2.fromScale((v32.at.x - v23) / (v24 - v23), 0.5)
		v33.Size = UDim2.new(0, 260, 0.8, 0)
		v33.BackgroundTransparency = 1
		v33.FontFace = v_u_7
		v33.TextScaled = true
		v33.TextColor3 = v_u_2.color(v_u_5.ink)
		v33.Text = string.format("TUBE %02d", v32.index)
		v33.Parent = v31
	end
	v31.Parent = v30
end
local function v_u_51(p35, p36) -- name: terrace
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_3, (copy) v_u_5
	local v37 = p36.terrace
	local v38 = v_u_1.terrace
	local v39 = v_u_2.model(p35, "Terrace")
	local v40 = -v38.panel.face
	for _, v41 in p36.tubes do
		local v42 = (v41.bay.x0 + v41.bay.x1) / 2
		v_u_3.place(v39, "TubeTerraceBay", v_u_3.turned(Vector3.new(v42, 0, v40), Vector3.new(0, 0, -1), Vector3.new(0, 0, 1)), {
			["name"] = ("Bay%*"):format(v41.index)
		})
	end
	for v43, v44 in v37.returns do
		local v45 = v_u_3.place
		local v46 = v_u_3.turned
		local v47 = v44.at.x
		local v48 = v44.at.z
		v45(v39, "TubeTerraceEnd", v46(Vector3.new(v47, 0, v48), Vector3.new(0, 0, -1), Vector3.new(0, 0, 1)), {
			["name"] = ("Return%*"):format(v43)
		})
	end
	local v49 = v_u_2.over(v_u_5.cyan, v_u_5.concreteDark, v38.rib.transparency)
	for _, v50 in v37.ribs do
		v_u_2.neon(v39, "RibLight", CFrame.new(v_u_2.v3(v50.at)), v_u_2.v3(v50.size), v49)
	end
end
function v4.build(p52, p53) -- name: build
	-- upvalues: (copy) v_u_2, (copy) v_u_51, (copy) v_u_18, (copy) v_u_34, (copy) v_u_3
	local v54 = v_u_2.folder(p52, "Tubes")
	v_u_51(v54, p53)
	local v55 = {}
	for _, v56 in p53.tubes do
		local v57 = v_u_18(v54, v56)
		table.insert(v55, v57)
	end
	v_u_34(v54, p53)
	for _, v58 in p53.tubes do
		local v59 = (v58.bay.x0 + v58.bay.x1) / 2
		local v60 = p53.tubeBand.at.z
		local v61 = Vector3.new(v59, 0, v60)
		v_u_3.place(v54, "TubeWalkway", CFrame.new(v61), {
			["name"] = ("Walkway%*"):format(v58.index),
			["materials"] = {
				["Deck"] = "DiamondPlate",
				["Frame"] = "Metal"
			}
		})
	end
	return v55
end
return v4