local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Common)
local v_u_3 = require(v1.Shared.Config.Map.DustwaterEggs)
local v_u_4 = require(v1.Shared.Sets.Construct.Kit)
require(v1.Shared.Logic.MapGen.Types)
local v5 = {}
local v_u_6 = Vector3.new
local v_u_7 = math.rad
local v_u_8 = {
	["decor"] = true,
	["shadow"] = false
}
local function v_u_17(p9, p10, p11, p12, p13, p14, p15) -- name: lamp
	-- upvalues: (copy) v_u_4
	local v16 = v_u_4.part(p9, p10, p11, p12, "lampOff", {
		["decor"] = true,
		["shadow"] = false,
		["color"] = nil,
		["color"] = p15
	})
	v16:SetAttribute("EggLamp", p13)
	v16:SetAttribute("Egg", p14)
	return v16
end
function v5.cans(p18, p19, _) -- name: cans
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_2, (copy) v_u_6, (copy) v_u_7, (copy) v_u_17
	local v20 = v_u_3.cans
	local v21 = v20.bench
	local v22 = v20.can
	local v23 = v20.cellar
	local v24 = v_u_4.model("TinCans", nil, "Atomic")
	local v25 = v_u_2.origin(p19)
	local v26 = v_u_2.props(v24)
	local v27 = v21.top - v21.thick
	for v28, v29 in { -1, 1 } do
		local v30 = v25 * CFrame.new(v29 * v21.barrelX, v27 / 2, v21.z)
		v_u_4.cylinder(v26, ("Barrel%*"):format(v28), v30, v27, v21.barrelD, "woodDark", {
			["color"] = "#6E5238"
		})
	end
	local v31 = v21.top - v21.thick / 2
	local v32 = v21.z
	local v33 = v_u_6(v21.len, v21.thick, v21.deep)
	v_u_4.part(v26, "Plank", v25 * CFrame.new(0, v31, v32), v33, "wood", {
		["color"] = "#8A6A48"
	})
	local v34 = v22.d + v22.gap
	local v35 = {
		["collide"] = false,
		["query"] = true,
		["shadow"] = false
	}
	for v36 = 1, v20.targets do
		local v37 = (v36 - (v20.targets + 1) / 2) * v34
		local v38 = v_u_4.model(("Can%*"):format(v36), v26)
		local v39 = v25 * CFrame.new(v37, v21.top + v22.h / 2 + 0.01, v21.z)
		local v40 = v_u_4.cylinder
		local v41 = v22.h
		local v42 = v22.d
		local v43 = v22.tin
		local v44 = not v35 and {} or table.clone(v35)
		v44.color = v43
		v40(v38, "Tin", v39, v41, v42, "steel", v44)
		local v45 = v_u_4.cylinder
		local v46 = v39 * CFrame.new(0, -0.05, 0)
		local v47 = v22.h * 0.5
		local v48 = v22.d + 0.05
		local v49 = v22.labels[v36]
		local v50 = not v35 and {} or table.clone(v35)
		v50.color = v49
		v45(v38, "Label", v46, v47, v48, "steel", v50)
		v38:SetAttribute("EggTarget", v36)
		v38:SetAttribute("Egg", v20.id)
	end
	local v51 = v23.wall
	local v52 = v23.z1 - v51
	local v53 = v23.front + v23.rise * v51
	local v54 = v23.front + v23.rise * v52
	local v55 = (v51 + v52) / 2
	local v56 = v23.front / 2
	local v57 = v51 / 2
	local v58 = v_u_6(2 * v23.hx, v23.front, v51)
	v_u_4.part(v26, "Front", v25 * CFrame.new(0, v56, v57), v58, "wood", {
		["color"] = "#6B5440"
	})
	local v59 = v23.head / 2
	local v60 = v23.z1 - v51 / 2
	local v61 = v_u_6(2 * v23.hx, v23.head, v51)
	v_u_4.part(v26, "Back", v25 * CFrame.new(0, v59, v60), v61, "wood", {
		["color"] = "#6B5440"
	})
	local v62 = v51
	for v63, v64 in { -1, 1 } do
		local v65 = v64 * (v23.hx - v62 / 2)
		local v66 = ("Cheek%*"):format(v63)
		local v67 = v53 / 2
		local v68 = v_u_6(v62, v53, v52 - v51)
		v_u_4.part(v26, v66, v25 * CFrame.new(v65, v67, v55), v68, "wood", {
			["color"] = "#6B5440"
		})
		v_u_4.wedge(v26, ("CheekTop%*"):format(v63), v25 * CFrame.new(v65, v53 + (v54 - v53) / 2, v55), v_u_6(v62, v54 - v53, v52 - v51), "wood", {
			["color"] = "#6B5440"
		})
	end
	local v69 = v23.rise
	local v70 = math.atan(v69)
	local v71 = (-0.15 + v52) / 2
	local v72 = (v52 - -0.15) / math.cos(v70)
	local v73 = v23.hx
	for v74, v75 in { -1, 1 } do
		local v76 = v_u_4.model(v75 < 0 and "DoorL" or "DoorR", v24)
		local v77 = v25 * CFrame.new(v75 * v23.hx, v23.front + v23.rise * v71, v71) * CFrame.Angles(-v70, 0, 0) * CFrame.new(0, 0.3, 0)
		local v78 = -v75
		v_u_4.part(v76, "Leaf", v77 * CFrame.new(v78 * v73 / 2, -0.15, 0), v_u_6(v73, 0.3, v72), "wood", {
			["color"] = "#7E6246"
		})
		if v75 > 0 then
			v_u_4.part(v76, "Meeting", v77 * CFrame.new(-v73, 0.09, 0), v_u_6(0.6, 0.18, v72 - 0.2), "wood", {
				["color"] = "#5C4632"
			})
		end
		local v79 = p18.movers
		local v80 = {
			["id"] = nil,
			["kind"] = "seal",
			["model"] = nil,
			["prompt"] = nil,
			["pivot"] = nil,
			["to"] = nil,
			["seconds"] = nil,
			["sound"] = nil,
			["id"] = v20.door.movers[v74],
			["model"] = v76,
			["pivot"] = v77,
			["to"] = CFrame.Angles(0, 0, v_u_7(v20.door.swingDeg) * (v75 < 0 and 1 or -1)),
			["seconds"] = v20.door.seconds,
			["sound"] = v74 ~= 1 and "" or v20.cues.door
		}
		table.insert(v79, v80)
	end
	for v81 = 1, v20.targets do
		local v82 = (v81 - (v20.targets + 1) / 2) * v34
		v_u_17(v26, ("Lamp%*"):format(v81), v25 * CFrame.new(v82, v23.lampY, v52 - 0.1), Vector3.new(0.62, 0.62, 0.2), v81, v20.id, v20.lamps.off)
	end
	return v24
end
function v5.express(p83, p84, _) -- name: express
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_2, (copy) v_u_6, (copy) v_u_17, (copy) v_u_8, (copy) v_u_7
	local v85 = v_u_3.safe
	local v86 = v85.dock
	local v87 = v85.safe
	local v88 = v85.paint
	local v89 = v_u_4.model("ExpressSafe", nil, "Atomic")
	local v90 = v_u_2.origin(p84)
	local v91 = v_u_2.props(v89)
	local v92 = v86.top
	local v93 = v92 / 2
	local v94 = (v86.z0 + v86.z1) / 2
	local v95 = v_u_6(2 * v86.hx, v92, v86.z1 - v86.z0)
	v_u_4.part(v91, "Deck", v90 * CFrame.new(0, v93, v94), v95, "wood", {
		["color"] = "#7A5E40"
	})
	v_u_4.wedge(v91, "Ramp", v90 * CFrame.new(0, v92 / 2, v86.z0 - v86.ramp / 2), v_u_6(2 * v86.hx, v92, v86.ramp), "wood", {
		["color"] = "#6E5438"
	})
	local v96 = -v86.hx + 1.6
	local v97 = v92 + 1.25
	local v98 = v86.z0 + 2
	v_u_4.part(v91, "Crate", v90 * CFrame.new(v96, v97, v98), Vector3.new(2.6, 2.5, 2.6), "wood", {
		["color"] = "#8A6A48"
	})
	local v99 = v87.w / 2
	local v100 = v87.d / 2
	local v101 = v87.wall
	local v102 = v87.h - 0.8
	local v103 = {
		["color"] = v88.iron
	}
	local v104 = v87.doorW / 2
	local v105 = v92 + v102 / 2
	local v106 = v100 - v101 / 2
	local v107 = v_u_6(v87.w, v102, v101)
	v_u_4.part(v91, "Back", v90 * CFrame.new(0, v105, v106), v107, "iron", v103)
	for v108, v109 in { -1, 1 } do
		local v110 = ("Side%*"):format(v108)
		local v111 = v109 * (v99 - v101 / 2)
		local v112 = v92 + v102 / 2
		local v113 = -v101 / 2
		local v114 = v_u_6(v101, v102, v87.d - v101)
		v_u_4.part(v91, v110, v90 * CFrame.new(v111, v112, v113), v114, "iron", v103)
		local v115 = v99 - v101 - v104
		local v116 = ("Front%*"):format(v108)
		local v117 = v109 * (v104 + v115 / 2)
		local v118 = v92 + v102 / 2
		local v119 = -v100 + v101 / 2
		local v120 = v_u_6(v115, v102, v101)
		v_u_4.part(v91, v116, v90 * CFrame.new(v117, v118, v119), v120, "iron", v103)
	end
	local v121 = v102 - v87.doorH
	local v122 = v92 + v87.doorH + v121 / 2
	local v123 = -v100 + v101 / 2
	local v124 = v_u_6(v87.doorW, v121, v101)
	v_u_4.part(v91, "Header", v90 * CFrame.new(0, v122, v123), v124, "iron", v103)
	local v125 = v92 + v102 + 0.4
	local v126 = v_u_6(v87.w + 0.4, 0.8, v87.d + 0.4)
	local v127 = {
		["color"] = v88.ironDark
	}
	v_u_4.part(v91, "Roof", v90 * CFrame.new(0, v125, 0), v126, "iron", v127)
	local v128 = v92 + v102 - 0.3
	local v129 = v_u_6(v87.w + 0.12, 0.3, v87.d + 0.12)
	local v130 = v88.gold
	local v131 = {
		["material"] = "Metal"
	}
	local v132 = not v131 and {} or table.clone(v131)
	v132.color = v130
	v_u_4.part(v91, "Band", v90 * CFrame.new(0, v128, 0), v129, "iron", v132)
	local v133 = -v100
	local v134 = v92 + v87.h + 0.4 + 0.85
	local v135 = -v100 + 0.2
	local v136 = {
		["color"] = v88.plate
	}
	local v137 = v_u_4.part(v91, "Sign", v90 * CFrame.new(0, v134, v135), Vector3.new(8.4, 1.7, 0.3), "iron", v136)
	local v138 = Instance.new("SurfaceGui")
	v138.Name = "Letters"
	v138.Face = Enum.NormalId.Front
	v138.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	v138.PixelsPerStud = 40
	v138.LightInfluence = 1
	v138.MaxDistance = 220
	v138.ResetOnSpawn = false
	v138.Parent = v137
	local v139 = Instance.new("TextLabel")
	v139.Name = "Text"
	v139.BackgroundTransparency = 1
	v139.Position = UDim2.fromScale(0.04, 0.08)
	v139.Size = UDim2.fromScale(0.92, 0.84)
	v139.FontFace = Font.new("rbxasset://fonts/families/Bangers.json", Enum.FontWeight.Regular)
	v139.TextScaled = true
	v139.TextColor3 = v_u_4.color(v88.ink)
	v139.Text = v88.letters
	v139.Parent = v138
	local v140 = v_u_17(v91, "Lamp", v90 * CFrame.new(0, v134 + 1.2, -v100 + 0.2), Vector3.new(0.9, 0.7, 0.7), 0, v85.id, v85.lamps.off)
	v_u_4.pointLight(v140, {
		["color"] = v85.lamps.idle,
		["range"] = v85.lamps.range,
		["brightness"] = v85.lamps.brightness
	})
	local v141 = v87.doorW + 2 * v87.lap
	local v142 = v87.doorH + v87.lap - 0.02
	local v143 = v90 * CFrame.new(v141 / 2, v92 + 0.02, v133 - 0.02 - v87.leafT)
	local v144 = v_u_4.model("Door", v89)
	local v145 = v88.gold
	local v146 = {
		["material"] = "Metal",
		["decor"] = true
	}
	local v147 = not v146 and {} or table.clone(v146)
	v147.color = v145
	local v148 = v_u_4.part
	local v149 = v142 / 2
	local v150 = v87.leafT / 2
	v148(v144, "Leaf", v143 * CFrame.new(0 - v141 / 2, v149, v150), v_u_6(v141, v142, v87.leafT), "iron", {
		["color"] = v88.ironDark
	})
	local v151 = v_u_4.part
	local v152 = v142 / 2
	v151(v144, "Trim", v143 * CFrame.new(0 - v141 / 2, v152, -0.03), v_u_6(v141 - 0.6, v142 - 0.7, 0.06), "iron", v147)
	local v153 = v_u_4.part
	local v154 = v142 / 2
	local v155 = v143 * CFrame.new(0 - v141 / 2, v154, -0.08)
	local v156 = v_u_6(v141 - 0.95, v142 - 1.05, 0.1)
	local v157 = v88.iron
	local v158 = v_u_8
	local v159 = not v158 and {} or table.clone(v158)
	v159.color = v157
	v153(v144, "Panel", v155, v156, "iron", v159)
	local v160 = CFrame.Angles(1.5707963267948966, 0, 0)
	local v161 = v_u_4.cylinder
	local v162 = v143 * CFrame.new(0 - v141 / 2, 4.380000000000001, -0.2) * v160
	local v163 = v88.brass
	local v164 = {
		["material"] = "Metal",
		["decor"] = true
	}
	local v165 = not v164 and {} or table.clone(v164)
	v165.color = v163
	v161(v144, "Dial", v162, 0.3, 2.5, "iron", v165)
	local v166 = v_u_4.cylinder(v144, "Knob", v143 * CFrame.new(0 - v141 / 2, 4.380000000000001, -0.5) * v160, 0.4, 0.75, "iron", v147)
	v_u_4.part(v144, "Handle", v143 * CFrame.new(-1.6 - v141 / 2, 2.2800000000000007, -0.2), Vector3.new(1.6, 0.4, 0.4), "iron", v147)
	local v167 = p83.movers
	local v168 = {
		["id"] = nil,
		["kind"] = "seal",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = nil,
		["sound"] = nil,
		["id"] = v85.door.movers[1],
		["model"] = v144,
		["pivot"] = v143,
		["to"] = CFrame.Angles(0, v_u_7(-v85.door.swingDeg), 0),
		["seconds"] = v85.door.seconds,
		["sound"] = v85.cues.door
	}
	table.insert(v167, v168)
	local v169 = v_u_4.attach(v166, v85.prompt.name, v143 * CFrame.new(0 - v141 / 2, 4.380000000000001, -1.1))
	v_u_4.prompt(v169, v85.prompt.action, v85.prompt.object, v85.prompt.holdS, v85.prompt.reach, true):SetAttribute("Pad", v85.pad)
	return v89
end
return v5