local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.CardFx)
local v_u_3 = require(v1.Shared.Config.Cards)
local v_u_4 = require(v1.Shared.Config.Halftone)
local v_u_5 = require(v1.Shared.Logic.ChestStage)
local v_u_6 = require(v1.Shared.Logic.ChestUi)
local v_u_7 = require(v1.Shared.Config.Roles)
local v_u_8 = require(v1.Client.Roles.Art)
local v_u_9 = require(v1.Client.UI.Create)
local v_u_10 = require(v1.Client.UI.Halftone)
local v_u_11 = require(v1.Client.Roles.Limited)
local v_u_12 = require(v1.Client.Roles.Premium)
local v_u_13 = require(v1.Client.Roles.Text)
local v_u_14 = require(v1.Client.UI.Theme)
local v_u_15 = {}
local v16 = v_u_3.ui.chest
local v_u_17 = v16.reveal
local v_u_18 = v16.words
local v_u_19 = Color3.fromHex("#E8B53A")
local v_u_20 = Color3.new(1, 1, 1)
function v_u_15.new(p21, p22) -- name: new
	-- upvalues: (copy) v_u_7, (copy) v_u_3, (copy) v_u_17, (copy) v_u_5, (copy) v_u_9, (copy) v_u_14, (copy) v_u_4, (copy) v_u_10, (copy) v_u_20, (copy) v_u_12, (copy) v_u_13, (copy) v_u_11, (copy) v_u_8, (copy) v_u_6, (copy) v_u_2, (copy) v_u_19, (copy) v_u_18, (copy) v_u_15
	local v_u_23 = v_u_7.byId[p22.role]
	local v24 = p22.rarity == "LEGENDARY"
	local v25 = p22.rarity == "LIMITED"
	local v26 = p22.rarity
	local v27 = v_u_3.ui.rarity
	if v27 then
		v27 = v_u_3.ui.rarity[v26]
	end
	local v_u_28 = Color3.fromHex(not v27 and "#A9B0B8" or v27.color)
	local v_u_29 = p22.w
	local v_u_30 = p22.h
	local v_u_31 = p22.z
	local v_u_32 = p22.tile == true
	local v_u_33 = p22.bare == true
	local v34
	if v_u_32 then
		v34 = v_u_17.summary
	else
		v34 = v_u_17.card
	end
	local v35 = v_u_30 / v34.h
	local v36 = v_u_17.card
	local v_u_37 = v_u_5.text(v36.text, v35)
	local v_u_38 = v_u_9.frame({
		["Name"] = "RevealCard",
		["AnchorPoint"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v_u_29, v_u_30),
		["ZIndex"] = v_u_31,
		["Parent"] = p21
	})
	local v39 = Instance.new("UIScale")
	v39.Parent = v_u_38
	local v_u_40 = v_u_9.frame({
		["Name"] = "Holder",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(1, 1),
		["ZIndex"] = v_u_31,
		["Parent"] = v_u_38
	})
	local function v43(p41) -- name: layer
		-- upvalues: (ref) v_u_9, (copy) v_u_31, (copy) v_u_29, (copy) v_u_30
		local v42 = v_u_9.frame({
			["Name"] = "Clip",
			["Size"] = nil,
			["ClipsDescendants"] = true,
			["ZIndex"] = nil,
			["Parent"] = nil,
			["Size"] = UDim2.fromScale(1, 1),
			["ZIndex"] = v_u_31,
			["Parent"] = p41
		})
		return v_u_9.frame({
			["Name"] = "Inner",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["ZIndex"] = nil,
			["Parent"] = nil,
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromOffset(v_u_29, v_u_30),
			["ZIndex"] = v_u_31,
			["Parent"] = v42
		})
	end
	local v44 = v_u_9.frame
	local v45 = {
		["Name"] = "Back",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = 10,
		["Stroke"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = v_u_14.Color.SootSoft,
		["Stroke"] = {
			["Color"] = v_u_28,
			["Thickness"] = (v24 or v25) and 4 or 3
		},
		["ZIndex"] = v_u_31,
		["Parent"] = v_u_40
	}
	local v_u_46 = v44(v45)
	local v47 = v43(v_u_46)
	v_u_9.frame({
		["Name"] = "Mark",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0.35,
		["Rotation"] = 45,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v_u_29 * 0.34, v_u_29 * 0.34),
		["BackgroundColor3"] = v_u_28,
		["ZIndex"] = v_u_31 + 1,
		["Parent"] = v47
	})
	if not v_u_32 then
		local v48 = v_u_4.presets.Card.band
		local v49 = v_u_10.mount
		local v50 = {
			["preset"] = "Card",
			["color"] = nil,
			["transparency"] = nil,
			["budget"] = nil,
			["pitch"] = nil,
			["band"] = nil,
			["corner"] = 10,
			["color"] = v_u_28,
			["transparency"] = v_u_4.surfaces.revealCard.alpha + 0.1
		}
		local v51 = v_u_4.surfaces.revealCard.budget * 0.6
		v50.budget = math.floor(v51)
		v50.pitch = v_u_4.presets.Card.pitch * math.min(1, v35)
		local v52
		if v48 then
			v52 = v48 * math.min(1, v35)
		else
			v52 = nil
		end
		v50.band = v52
		v49(v47, v50)
	end
	local v53 = v_u_9.frame
	local v54 = {
		["Name"] = "Face",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0.02,
		["Corner"] = 10,
		["Stroke"] = nil,
		["ZIndex"] = nil,
		["Visible"] = false,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1)
	}
	local v55
	if v24 then
		v55 = Color3.fromHex("#2B1F0A")
	else
		v55 = v_u_14.Color.SootSoft
	end
	v54.BackgroundColor3 = v55
	v54.Stroke = {
		["Color"] = v_u_28,
		["Thickness"] = (v24 or v25) and 3 or 2
	}
	v54.ZIndex = v_u_31
	v54.Parent = v_u_40
	local v_u_56 = v53(v54)
	local v57 = v43(v_u_56)
	local v_u_58 = v_u_9.frame({
		["Name"] = "WhiteOut",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 1,
		["Corner"] = 10,
		["ZIndex"] = nil,
		["Visible"] = false,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = v_u_20,
		["ZIndex"] = v_u_31 + 1,
		["Parent"] = v_u_40
	})
	local v_u_59
	if v24 and (p22.motion == "full" and not v_u_32) then
		v_u_59 = v_u_12.shine(v_u_56, 10).destroy
	else
		v_u_59 = nil
	end
	local v60 = 6 * v35
	local v61 = math.floor(v60)
	local v_u_62 = math.max(4, v61)
	local v63 = v_u_37 * 1.2
	local v_u_64 = math.ceil(v63)
	local v65 = v_u_5.text
	local v66
	if v_u_32 then
		v66 = v_u_17.summary.name
	else
		v66 = v36.name
	end
	local v67 = v65(v66, v35)
	local v68 = v67 * 1.2
	local v69 = math.ceil(v68)
	local v70 = 4
	local v71
	if v_u_32 then
		v71 = v_u_17.summary.bar
	else
		v71 = v36.bar
	end
	local v72 = v71 * v35
	local v73 = math.floor(v72)
	local v74 = math.max(v70, v73)
	local v75 = v_u_37 * 1.2
	local v76 = math.ceil(v75)
	local v_u_77
	if v_u_33 then
		local v78 = v_u_29 * 0.86
		local v79 = v_u_30 - (v_u_62 * 3 + v_u_64 + v69)
		local v80 = math.min(v78, v79)
		local v81 = math.floor(v80)
		v_u_77 = math.max(24, v81)
	else
		local v82 = v_u_29 * 0.78
		local v83 = v_u_30 - (v_u_62 * 3 + v_u_64 + v69 + v74 + 3 + v76)
		local v84 = math.min(v82, v83)
		local v85 = math.floor(v84)
		v_u_77 = math.max(24, v85)
	end
	local v86 = v_u_62 + v_u_64 + v_u_77 + v69 + 2 + v74
	local v87
	if v_u_33 then
		v87 = v_u_30 - (v_u_62 + v_u_64 + v_u_77 + v69)
	else
		v87 = v_u_30 - (v86 + 3 + v76)
	end
	local v88 = v_u_4.presets.Card.pitch * math.min(1, v35)
	local v89 = v88 * 2.5 <= v87
	local v90 = v_u_10.mount
	local v91 = {
		["preset"] = "Card",
		["color"] = nil,
		["transparency"] = nil,
		["budget"] = nil,
		["pitch"] = nil,
		["from"] = nil,
		["band"] = nil,
		["corner"] = 10,
		["color"] = v_u_28,
		["transparency"] = v_u_4.surfaces.revealCard.alpha,
		["budget"] = v_u_32 and 60 or v_u_4.surfaces.revealCard.budget,
		["pitch"] = v88,
		["from"] = v89 and 0 or nil
	}
	local v92
	if v89 then
		v92 = v87 - 2
	else
		local v93 = v88 * 2
		local v94 = v_u_30 - v86 - 1
		v92 = math.max(v93, v94)
	end
	v91.band = v92
	v90(v57, v91)
	local v95 = v_u_13.label
	local v96 = {
		["Name"] = "Rarity",
		["Parent"] = nil,
		["Text"] = nil,
		["Size"] = nil,
		["Font"] = "Body",
		["Color"] = nil,
		["XAlign"] = nil,
		["Position"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v57
	}
	local v97 = p22.rarity
	local v98 = v_u_3.ui.rarity
	if v98 then
		v98 = v_u_3.ui.rarity[v97]
	end
	if v98 then
		v97 = v98.name
	end
	v96.Text = v97
	v96.Size = v_u_37
	v96.Color = v_u_28
	v96.XAlign = Enum.TextXAlignment.Center
	v96.Position = UDim2.fromOffset(0, v_u_62)
	v96.Box = UDim2.fromOffset(v_u_29, v_u_64)
	v96.ZIndex = v_u_31 + 2
	local v_u_99 = v95(v96)
	local v_u_100 = {}
	if v25 then
		local v101 = v_u_32 or p22.motion ~= "full"
		for _, v102 in { v_u_46, v_u_56 } do
			local v103 = v102:FindFirstChildOfClass("UIStroke")
			if not v103 then
				continue
			end
			local v104 = v_u_11.paint
			table.insert(v_u_100, v104(v103, {
				["still"] = v101
			}))
		end
		local v105 = v_u_11.paint
		table.insert(v_u_100, v105(v_u_99, {
			["still"] = v101
		}))
	end
	local v106 = v36.pill
	local v107 = v106.w * v35
	local v108 = v_u_37 * 2.6
	local v_u_109 = math.max(v107, v108)
	local v110 = v106.h * v35
	local v111 = v_u_37 * 1.25
	local v112 = math.ceil(v111)
	local v_u_113 = math.max(v110, v112)
	local v_u_114 = v_u_9.frame({
		["Name"] = "Pill",
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = nil,
		["ClipsDescendants"] = true,
		["ZIndex"] = nil,
		["Visible"] = false,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(v_u_62, v_u_62 + v_u_64 + v_u_77 - v_u_113),
		["Size"] = UDim2.fromOffset(v_u_109, v_u_113),
		["BackgroundColor3"] = v_u_28,
		["Corner"] = UDim.new(0.5, 0),
		["ZIndex"] = v_u_31 + 3,
		["Parent"] = v57
	})
	local function v116(p115) -- name: pillLabel
		-- upvalues: (ref) v_u_13, (copy) v_u_114, (copy) v_u_37, (ref) v_u_14, (copy) v_u_109, (copy) v_u_113, (copy) v_u_31
		return v_u_13.label({
			["Name"] = nil,
			["Parent"] = nil,
			["Text"] = "",
			["Size"] = nil,
			["Color"] = nil,
			["XAlign"] = nil,
			["Box"] = nil,
			["ZIndex"] = nil,
			["Name"] = p115,
			["Parent"] = v_u_114,
			["Size"] = v_u_37,
			["Color"] = v_u_14.Color.Soot,
			["XAlign"] = Enum.TextXAlignment.Center,
			["Box"] = UDim2.fromOffset(v_u_109, v_u_113),
			["ZIndex"] = v_u_31 + 4
		})
	end
	local v_u_117 = v116("Level")
	local v_u_118 = v116("Was")
	v_u_118.Visible = false
	local v119 = v_u_9.frame({
		["Name"] = "ArtBox",
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset((v_u_29 - v_u_77) / 2, v_u_62 + v_u_64),
		["Size"] = UDim2.fromOffset(v_u_77, v_u_77),
		["ZIndex"] = v_u_31 + 1,
		["Parent"] = v57
	})
	local v120 = v_u_8.new
	local v121 = {
		["image"] = not v_u_23 and 0 or v_u_23.art,
		["size"] = v_u_77
	}
	local v122
	if v24 and p22.motion ~= "light" then
		v122 = v_u_12.gold
	else
		v122 = nil
	end
	v121.glow = v122
	v121.z = v_u_31 + 1
	function v121.fallback(p123) -- name: fallback
		-- upvalues: (ref) v_u_13, (copy) v_u_23, (copy) v_u_77, (copy) v_u_28
		local v124 = v_u_13.emblem
		local v125
		if v_u_23 then
			v125 = v_u_23.icon
		else
			v125 = nil
		end
		local v126 = v_u_77 * 0.7
		local v127 = math.floor(v126)
		local v128 = v_u_28
		local v129
		if v_u_23 then
			local v130 = v_u_23.name
			v129 = string.sub(v130, 1, 1)
		else
			v129 = "?"
		end
		v124(p123, v125, v127, v128, v129).root.ZIndex = p123.ZIndex
	end
	local v_u_131 = v120(v119, v121)
	local v132 = v36.countMin
	local v133
	if v_u_32 then
		v133 = v_u_17.summary.count
	else
		v133 = v36.count
	end
	local v134 = v133 * v35
	local v135 = math.floor(v134)
	local v136 = math.max(v132, v135)
	if v_u_32 then
		local v137 = v_u_37 + 3
		local v138 = v_u_17.summary.count * v35
		local v139 = math.floor(v138)
		v136 = math.max(v137, v139)
	end
	local v140 = v_u_13.label
	local v141 = {
		["Name"] = "Count",
		["Parent"] = nil,
		["Text"] = nil,
		["Size"] = nil,
		["Color"] = nil,
		["XAlign"] = nil,
		["Position"] = nil,
		["AnchorPoint"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v57,
		["Text"] = v_u_6.countText(0),
		["Size"] = v136,
		["Color"] = v_u_28,
		["XAlign"] = Enum.TextXAlignment.Right
	}
	local v142 = UDim2.fromOffset
	local v143 = v_u_29 - v_u_62 - 2
	local v144 = v_u_62 + v_u_64 + v_u_77
	local v145 = v136 * 1.2
	v141.Position = v142(v143, v144 - math.ceil(v145))
	v141.AnchorPoint = Vector2.new(1, 0)
	v141.ZIndex = v_u_31 + 5
	local v_u_146 = v140(v141)
	local v147 = Instance.new("UIStroke")
	v147.Color = v_u_14.Color.Soot
	v147.Thickness = 2
	v147.Parent = v_u_146
	v_u_146.Visible = not v_u_33
	Instance.new("UIScale").Parent = v_u_146
	local v148 = v_u_13.label
	local v149 = {
		["Name"] = "Name",
		["Parent"] = nil,
		["Text"] = nil,
		["Size"] = nil,
		["XAlign"] = nil,
		["Position"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v57
	}
	local v150
	if v_u_23 then
		v150 = v_u_23.name
	else
		v150 = string.upper(p22.role)
	end
	v149.Text = v150
	v149.Size = v67
	v149.XAlign = Enum.TextXAlignment.Center
	v149.Position = UDim2.fromOffset(2, v_u_62 + v_u_64 + v_u_77)
	v149.Box = UDim2.fromOffset(v_u_29 - 4, v69)
	v149.ZIndex = v_u_31 + 2
	local v_u_151 = v148(v149)
	v_u_13.fit(v_u_151, v67, v_u_37)
	local v152 = v_u_62 + v_u_64 + v_u_77 + v69 + 2
	local v153 = v_u_9.frame({
		["Name"] = "Bar",
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = nil,
		["ZIndex"] = nil,
		["Visible"] = nil,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(v_u_62 + 2, v152),
		["Size"] = UDim2.fromOffset(v_u_29 - v_u_62 * 2 - 4, v74),
		["BackgroundColor3"] = v_u_14.Color.Soot,
		["Corner"] = UDim.new(0.5, 0),
		["ZIndex"] = v_u_31 + 2,
		["Visible"] = not v_u_33,
		["Parent"] = v57
	})
	local v_u_154 = v_u_9.frame({
		["Name"] = "Fill",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(0, 1),
		["BackgroundColor3"] = v_u_28,
		["Corner"] = UDim.new(0.5, 0),
		["ZIndex"] = v_u_31 + 3,
		["Parent"] = v153
	})
	local v_u_155
	if v25 then
		local v156 = v_u_11.paint
		table.insert(v_u_100, v156(v_u_114, {
			["still"] = true
		}))
		v_u_155 = v_u_11.paint(v_u_154, {
			["still"] = true
		})
		table.insert(v_u_100, v_u_155)
	else
		v_u_155 = nil
	end
	if v25 then
		v_u_28 = v_u_20
	end
	local v157 = v74 * 2.3
	local v158 = math.floor(v157)
	local v159 = math.max(16, v158)
	local v_u_160 = v_u_9.frame({
		["Name"] = "UpArrow",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = nil,
		["Stroke"] = nil,
		["ZIndex"] = nil,
		["Visible"] = false,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromOffset(v_u_62 + 2, v_u_62 + v_u_64 + v_u_77 + v69 + 2 + v74 / 2),
		["Size"] = UDim2.fromOffset(v159, v159),
		["BackgroundColor3"] = v_u_14.Color.ClearGreen,
		["Corner"] = UDim.new(0.5, 0),
		["Stroke"] = {
			["Color"] = nil,
			["Thickness"] = 2,
			["Color"] = v_u_14.Color.Bone
		},
		["ZIndex"] = v_u_31 + 4,
		["Parent"] = v57
	})
	local v_u_161 = Instance.new("UIScale")
	v_u_161.Parent = v_u_160
	local v162 = v159 * 0.15
	local v163 = math.floor(v162)
	local v164 = math.max(2, v163)
	local v165 = v159 * 0.4
	local v166 = -v159 * 0.24
	local v167 = v165 * 0.5 * 0.7071067811865476
	for v168, v169 in { -1, 1 } do
		v_u_9.frame({
			["Name"] = nil,
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = 0,
			["Rotation"] = nil,
			["ZIndex"] = nil,
			["Parent"] = nil,
			["Name"] = ("Arm%*"):format(v168),
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.new(0.5, v169 * v167, 0.5, v166 + v167),
			["Size"] = UDim2.fromOffset(v164, v165),
			["BackgroundColor3"] = v_u_14.Color.Soot,
			["Rotation"] = -v169 * 45,
			["ZIndex"] = v_u_31 + 5,
			["Parent"] = v_u_160
		})
	end
	v_u_9.frame({
		["Name"] = "Stem",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.new(0.5, 0, 0.5, v166),
		["Size"] = UDim2.fromOffset(v164, v159 * 0.52),
		["BackgroundColor3"] = v_u_14.Color.Soot,
		["ZIndex"] = v_u_31 + 5,
		["Parent"] = v_u_160
	})
	local v_u_170 = v_u_13.label({
		["Name"] = "Progress",
		["Parent"] = nil,
		["Text"] = "",
		["Size"] = nil,
		["Font"] = "Body",
		["Color"] = nil,
		["XAlign"] = nil,
		["Position"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v57,
		["Size"] = v_u_37,
		["Color"] = v_u_14.Color.BoneDim,
		["XAlign"] = Enum.TextXAlignment.Center,
		["Position"] = UDim2.fromOffset(0, v152 + v74 + 3),
		["Box"] = UDim2.fromOffset(v_u_29, v76),
		["ZIndex"] = v_u_31 + 2
	})
	v_u_170.Visible = not v_u_33
	local v171 = Instance.new("UIStroke")
	v171.Color = v_u_14.Color.Soot
	v171.Thickness = v89 and 1 or 2
	v171.Parent = v_u_170
	local v172 = v_u_37 + 3
	local v173 = v36.stamp * v35
	local v174 = math.floor(v173)
	local v175 = math.max(v172, v174)
	local v176 = v_u_13.label
	local v177 = {
		["Name"] = "Stamp",
		["Parent"] = nil,
		["Text"] = "",
		["Size"] = nil,
		["Color"] = nil,
		["XAlign"] = nil,
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Visible"] = false,
		["Parent"] = v_u_38,
		["Size"] = v175,
		["Color"] = v_u_14.Color.Soot,
		["XAlign"] = Enum.TextXAlignment.Center,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromOffset(v_u_29 / 2, v_u_62 + v_u_64 + v_u_77 / 2)
	}
	local v178 = UDim2.fromOffset
	local v179 = v_u_29 * v36.stampW
	local v180 = math.floor(v179)
	local v181 = v175 * 1.35
	v177.Box = v178(v180, (math.ceil(v181)))
	v177.ZIndex = v_u_31 + 6
	local v_u_182 = v176(v177)
	v_u_182.Rotation = -6
	v_u_182.BackgroundColor3 = v_u_14.Color.ClearGreen
	v_u_182.BackgroundTransparency = 0
	local v183 = Instance.new("UIStroke")
	v183.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v183.Color = v_u_14.Color.Bone
	v183.Thickness = 3
	v183.Parent = v_u_182
	local v_u_184 = Instance.new("UIScale")
	v_u_184.Parent = v_u_182
	local v185 = Instance.new("UIGradient")
	v185.Rotation = 90
	v185.Color = ColorSequence.new(v_u_20, Color3.fromRGB(196, 196, 196))
	v185.Parent = v_u_182
	local v186 = v_u_2.stamp.shadow * math.max(0.6, v35)
	local v_u_187 = v_u_9.frame({
		["Name"] = "StampShadow",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0.35,
		["Rotation"] = -6,
		["ZIndex"] = nil,
		["Visible"] = false,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromOffset(v_u_29 / 2 + v186, v_u_62 + v_u_64 + v_u_77 / 2 + v186),
		["Size"] = v_u_182.Size,
		["BackgroundColor3"] = v_u_14.Color.Soot,
		["ZIndex"] = v_u_31 + 5,
		["Parent"] = v_u_38
	})
	local v_u_188 = Instance.new("UIScale")
	v_u_188.Parent = v_u_187
	local v_u_189 = v_u_13.label({
		["Name"] = "More",
		["Parent"] = nil,
		["Text"] = "",
		["Size"] = nil,
		["Color"] = nil,
		["XAlign"] = nil,
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Visible"] = false,
		["Parent"] = v_u_38,
		["Size"] = v_u_37,
		["Color"] = v_u_14.Color.Bone,
		["XAlign"] = Enum.TextXAlignment.Center,
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.fromOffset(v_u_29 / 2, v_u_62 + v_u_64 + v_u_77 / 2 + v175 * 0.9),
		["Box"] = UDim2.fromOffset(v_u_29 - 8, v76),
		["ZIndex"] = v_u_31 + 6
	})
	local v190 = v_u_13.label
	local v191 = {
		["Name"] = "Ribbon",
		["Parent"] = nil,
		["Text"] = "",
		["Size"] = nil,
		["Color"] = nil,
		["XAlign"] = nil,
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Visible"] = false,
		["Parent"] = v_u_38,
		["Size"] = v_u_37,
		["Color"] = v_u_14.Color.Soot,
		["XAlign"] = Enum.TextXAlignment.Center,
		["AnchorPoint"] = Vector2.new(1, 1),
		["Position"] = UDim2.fromOffset(v_u_29 + 4, v_u_62 + 1)
	}
	local v192 = UDim2.fromOffset
	local v193 = v_u_37 * 3.6
	local v194 = math.max(44, v193)
	local v195 = v_u_37 * 1.25
	v191.Box = v192(v194, (math.ceil(v195)))
	v191.ZIndex = v_u_31 + 7
	local v_u_196 = v190(v191)
	v_u_196.BackgroundTransparency = 0
	v_u_196.BackgroundColor3 = v_u_14.Color.ClearGreen
	local v197 = v_u_37 * 1.25
	local v_u_198 = math.ceil(v197)
	local v199 = v_u_37 * 3.6
	local v_u_200 = math.max(44, v199)
	local v201 = v_u_2.shine
	local v_u_202 = v_u_9.frame({
		["Name"] = "Shine",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = 10,
		["ZIndex"] = nil,
		["Visible"] = false,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = v_u_20,
		["ZIndex"] = v_u_31 + 6,
		["Parent"] = v57
	})
	local v_u_203 = Instance.new("UIGradient")
	v_u_203.Rotation = v201.rotation
	v_u_203.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.5 - v201.w / 2, 1),
		NumberSequenceKeypoint.new(0.5, v201.alpha),
		NumberSequenceKeypoint.new(0.5 + v201.w / 2, 1),
		NumberSequenceKeypoint.new(1, 1)
	})
	v_u_203.Parent = v_u_202
	local v_u_204 = nil
	local v_u_205 = 0
	local v_u_206 = v_u_2.bar
	local v_u_207 = v_u_62 + v_u_64 + v_u_77 + v69 + 2 + v74 / 2
	local v_u_208 = -1
	return {
		["root"] = v_u_38,
		["scale"] = v39,
		["place"] = function(p209, p210) -- name: place
			-- upvalues: (copy) v_u_38
			v_u_38.Position = UDim2.fromOffset(p209, p210)
		end,
		["setFace"] = function(p211) -- name: setFace
			-- upvalues: (copy) v_u_46, (copy) v_u_56
			v_u_46.Visible = not p211
			v_u_56.Visible = p211
		end,
		["setFlip"] = function(p212) -- name: setFlip
			-- upvalues: (copy) v_u_40
			v_u_40.Size = UDim2.fromScale(math.clamp(p212, 0, 1), 1)
		end,
		["setCount"] = function(p213) -- name: setCount
			-- upvalues: (copy) v_u_146, (ref) v_u_6, (copy) v_u_33
			v_u_146.Text = v_u_6.countText(p213)
			local v214 = v_u_146
			local v215
			if p213 > 0 then
				v215 = not v_u_33
			else
				v215 = false
			end
			v214.Visible = v215
		end,
		["setBar"] = function(p216, p217, p218, p219, p220, p221) -- name: setBar
			-- upvalues: (ref) v_u_204, (copy) v_u_206, (copy) v_u_154, (ref) v_u_19, (ref) v_u_14, (copy) v_u_28, (ref) v_u_155, (copy) v_u_160, (copy) v_u_32, (copy) v_u_33, (ref) v_u_205, (copy) v_u_161, (copy) v_u_170, (ref) v_u_6
			local v222
			if p217 > 0 then
				local v223 = p216 / p217
				v222 = math.clamp(v223, 0, 1)
			else
				v222 = 1
			end
			local v224 = p220 and 1 or v222
			local v225 = v_u_204
			if p221 == nil or (v225 == nil or v224 < v225) then
				v_u_204 = v224
			else
				local v226 = v224 - v225
				local v227 = -v_u_206.rate * math.max(0, p221)
				local v228 = v225 + v226 * (1 - math.exp(v227))
				if v224 - v228 < 0.002 then
					v228 = v224
				end
				v_u_204 = v228
			end
			v_u_154.Size = UDim2.fromScale(v_u_204, 1)
			local v229
			if p217 <= 0 then
				v229 = not p219
			else
				v229 = false
			end
			local v230 = not v229
			if v230 then
				if p217 > 0 then
					v230 = v224 >= 1
				else
					v230 = false
				end
			end
			local v231 = v_u_154
			local v232
			if v229 then
				v232 = v_u_19
			elseif v230 then
				v232 = v_u_14.Color.ClearGreen
			else
				v232 = v_u_28
			end
			v231.BackgroundColor3 = v232
			local v233 = v_u_155
			if v233 then
				v233.gradient.Enabled = not (v229 or v230)
			end
			local v234 = v_u_160
			local v235 = v230 and not v_u_32
			if v235 then
				v235 = not v_u_33
			end
			v234.Visible = v235
			if v230 and (not v_u_32 and p221 ~= nil) then
				v_u_205 = v_u_205 + math.max(0, p221)
				local v236 = v_u_161
				local v237 = v_u_206.arrowPulse
				local v238 = v_u_205 * 2 * 3.141592653589793 * v_u_206.arrowHz
				v236.Scale = 1 + v237 * (math.sin(v238) * 0.5 + 0.5)
			elseif not v230 then
				v_u_205 = 0
				v_u_161.Scale = 1
			end
			v_u_170.Text = v_u_6.barText(p216, p217, p218, p219)
		end,
		["setLevel"] = function(p239, p240) -- name: setLevel
			-- upvalues: (copy) v_u_114, (copy) v_u_33, (ref) v_u_6, (ref) v_u_18, (ref) v_u_208, (copy) v_u_118, (copy) v_u_113, (copy) v_u_117
			local v241 = v_u_114
			local v242
			if p239 > 0 then
				v242 = not v_u_33
			else
				v242 = false
			end
			v241.Visible = v242
			local v243 = v_u_6.fill(v_u_18.level, {
				["L"] = tostring(p239)
			})
			if p240 == nil or (p240 >= 1 or (v_u_208 < 1 or v_u_208 == p239)) then
				v_u_118.Visible = false
				v_u_117.Text = v243
				v_u_117.Position = UDim2.fromOffset(0, 0)
				v_u_208 = p239
			else
				v_u_118.Visible = true
				local v244 = v_u_118
				local v245 = v_u_6.fill
				local v246 = v_u_18.level
				local v247 = {}
				local v248 = v_u_208
				v247.L = tostring(v248)
				v244.Text = v245(v246, v247)
				v_u_118.Position = UDim2.fromOffset(0, -v_u_113 * p240)
				v_u_117.Text = v243
				v_u_117.Position = UDim2.fromOffset(0, v_u_113 * (1 - p240))
			end
		end,
		["setStamp"] = function(p249, p250, p251, p252) -- name: setStamp
			-- upvalues: (copy) v_u_182, (copy) v_u_187, (copy) v_u_189, (ref) v_u_15, (copy) v_u_184, (copy) v_u_188, (ref) v_u_6, (ref) v_u_18
			if p249 == nil then
				v_u_182.Visible = false
				v_u_187.Visible = false
				v_u_189.Visible = false
			else
				v_u_182.Text = v_u_15.stampText(p249, p252)
				v_u_182.BackgroundColor3 = v_u_15.tint(p249)
				v_u_182.Visible = true
				v_u_187.Visible = true
				v_u_184.Scale = v_u_15.slamScale((math.clamp(p251 or 1, 0, 1)))
				v_u_188.Scale = v_u_184.Scale
				local v253 = p250 or 0
				v_u_189.Visible = v253 >= 2
				v_u_189.Text = v253 < 2 and "" or v_u_6.fill(v_u_18.more, {
					["N"] = tostring(v253)
				})
			end
		end,
		["setRibbon"] = function(p254, p255) -- name: setRibbon
			-- upvalues: (ref) v_u_15, (copy) v_u_196, (ref) v_u_14, (copy) v_u_200, (ref) v_u_6, (copy) v_u_37, (copy) v_u_198
			local v256 = v_u_15.ribbonText(p254, p255)
			if v256 == nil then
				v_u_196.Visible = false
			else
				v_u_196.Text = v256
				local v257 = v_u_196
				local v258
				if p254 == "new" then
					v258 = v_u_14.Color.ClearGreen
				else
					v258 = v_u_14.Color.Ember
				end
				v257.BackgroundColor3 = v258
				local v259 = v_u_196
				local v260 = UDim2.fromOffset
				local v261 = v_u_200
				local v262 = v_u_6.textWidth(v256, v_u_37) + 14
				v259.Size = v260(math.max(v261, v262), v_u_198)
				v_u_196.Visible = true
			end
		end,
		["texts"] = function() -- name: texts
			-- upvalues: (copy) v_u_99, (copy) v_u_151, (copy) v_u_146, (copy) v_u_114, (copy) v_u_117, (copy) v_u_170, (copy) v_u_182, (copy) v_u_189, (copy) v_u_196, (copy) v_u_56
			return {
				["rarity"] = v_u_99.Text,
				["name"] = v_u_151.Text,
				["count"] = not v_u_146.Visible and "" or v_u_146.Text,
				["level"] = not v_u_114.Visible and "" or v_u_117.Text,
				["bar"] = v_u_170.Text,
				["stamp"] = not v_u_182.Visible and "" or v_u_182.Text,
				["more"] = not v_u_189.Visible and "" or v_u_189.Text,
				["ribbon"] = not v_u_196.Visible and "" or v_u_196.Text,
				["face"] = v_u_56.Visible and "up" or "down"
			}
		end,
		["white"] = function(p263) -- name: white
			-- upvalues: (copy) v_u_58
			local v264 = math.clamp(p263, 0, 1)
			v_u_58.Visible = v264 > 0.01
			v_u_58.BackgroundTransparency = 1 - v264
		end,
		["shine"] = function(p265) -- name: shine
			-- upvalues: (copy) v_u_202, (copy) v_u_203
			if p265 == nil or (p265 >= 1 or p265 < 0) then
				v_u_202.Visible = false
			else
				v_u_202.Visible = true
				v_u_203.Offset = Vector2.new(-1 + 2 * p265, 0)
			end
		end,
		["spot"] = function(p266) -- name: spot
			-- upvalues: (copy) v_u_207, (copy) v_u_30, (copy) v_u_62, (copy) v_u_109, (copy) v_u_29, (copy) v_u_64, (copy) v_u_77, (copy) v_u_113
			if p266 == "bar" then
				return Vector2.new(0, v_u_207 - v_u_30 / 2)
			elseif p266 == "pill" then
				return Vector2.new(v_u_62 + v_u_109 / 2 - v_u_29 / 2, v_u_62 + v_u_64 + v_u_77 - v_u_113 / 2 - v_u_30 / 2)
			else
				return Vector2.new(0, v_u_62 + v_u_64 + v_u_77 * 0.78 - v_u_30 / 2)
			end
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_59, (copy) v_u_100, (copy) v_u_131, (copy) v_u_38
			local v267 = v_u_59
			if v267 then
				v267()
			end
			for _, v268 in v_u_100 do
				v268.destroy()
			end
			local v269 = v_u_100
			table.clear(v269)
			v_u_131.destroy()
			v_u_38:Destroy()
		end
	}
end
function v_u_15.countScale(p270) -- name: countScale
	local v271 = p270.root:FindFirstChild("Count", true)
	if v271 then
		return v271:FindFirstChildOfClass("UIScale")
	else
		return nil
	end
end
function v_u_15.slamScale(p272) -- name: slamScale
	-- upvalues: (copy) v_u_2
	local v273 = v_u_2.stamp
	local v274 = math.clamp(p272, 0, 1)
	if v274 < 0.65 then
		local v275 = v274 / 0.65
		return v273.from + (v273.under - v273.from) * v275 * v275
	else
		local v276 = (v274 - 0.65) / 0.35
		return v273.under + (1 - v273.under) * (1 - (1 - v276) * (1 - v276))
	end
end
function v_u_15.tint(p277) -- name: tint
	-- upvalues: (copy) v_u_14, (copy) v_u_19
	if p277 == "unlock" then
		return v_u_14.Color.ClearGreen
	elseif p277 == "max" then
		return v_u_19
	else
		return v_u_14.Color.Ember
	end
end
function v_u_15.stampText(p278, p279) -- name: stampText
	-- upvalues: (copy) v_u_18, (copy) v_u_6
	if p278 == "unlock" then
		return v_u_18.newClass
	elseif p278 == "max" then
		return v_u_18.top
	elseif p279 then
		return v_u_6.fill(v_u_18.levelTo, {
			["L"] = tostring(p279)
		})
	else
		return v_u_18.levelUp
	end
end
function v_u_15.ribbonText(p280, p281) -- name: ribbonText
	-- upvalues: (copy) v_u_6, (copy) v_u_18
	local v282 = p281 or 0
	if p280 == "new" then
		if v282 > 0 then
			return v_u_6.fill(v_u_18.ribbonNewUp, {
				["N"] = tostring(v282)
			})
		else
			return v_u_18.ribbonNew
		end
	else
		if p280 ~= "up" then
			return nil
		end
		local v283 = v_u_6.fill
		local v284 = v_u_18.ribbonUp
		local v285 = {}
		local v286 = math.max(1, v282)
		v285.N = tostring(v286)
		return v283(v284, v285)
	end
end
return v_u_15