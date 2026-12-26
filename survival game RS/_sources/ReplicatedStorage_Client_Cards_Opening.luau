local v_u_1 = game:GetService("GuiService")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("UserInputService")
local v_u_5 = require(v2.Shared.Config.CardFx)
local v_u_6 = require(v2.Shared.Logic.CardLook)
local v_u_7 = require(v2.Shared.Logic.CardSound)
local v_u_8 = require(v2.Shared.Config.Cards)
local v_u_9 = require(v2.Shared.Config.Halftone)
require(v2.Shared.Types.Cards)
local v_u_10 = require(v2.Shared.Logic.ChestOdds)
local v_u_11 = require(v2.Shared.Logic.ChestMotion)
local v_u_12 = require(v2.Shared.Logic.ChestOpen)
local v_u_13 = require(v2.Shared.Logic.ChestStage)
local v_u_14 = require(v2.Shared.Logic.ChestUi)
local v_u_15 = require(v2.Shared.Logic.DeckText)
local v_u_16 = require(v2.Shared.Logic.FirstCrate)
local v_u_17 = require(v2.Shared.Logic.RolesText)
local v_u_18 = require(v2.Shared.Config.RolesUi).limited
local v_u_19 = require(v2.Shared.Util.Sandbox)
local v_u_20 = require(v2.Shared.Util.Trove)
local v_u_21 = require(v2.Client.UI.Construct.AddressBar)
local v_u_22 = require(v2.Client.UI.Button)
local v_u_23 = require(script.Parent.ChatHold)
local v_u_24 = require(script.Parent.ChestView)
local v_u_25 = require(v2.Client.UI.Create)
local v_u_26 = require(v2.Client.UI.Halftone)
local v_u_27 = require(v2.Client.UI.Motion)
local v_u_28 = require(script.Parent.OddsSheet)
local v_u_29 = require(script.Parent.Pour)
local v_u_30 = require(v2.Client.Quality)
local v_u_31 = require(script.Parent.RevealCard)
local v_u_32 = require(v2.Client.UI.Scale)
local v_u_33 = require(v2.Client.UI.Screen)
local v_u_34 = require(v2.Client.Controllers.SettingsController)
local v_u_35 = require(v2.Client.Audio.Sfx)
local v_u_36 = require(v2.Client.Roles.Limited)
local v_u_37 = require(v2.Client.Roles.Text)
local v_u_38 = require(v2.Client.UI.Theme)
local v39 = {}
local v40 = v_u_8.ui.chest
local v_u_41 = v40.reveal
local v_u_42 = v40.words
local v_u_43 = v40.sounds
local v_u_44 = nil
function v39.devHold(p45) -- name: devHold
	-- upvalues: (copy) v_u_19, (ref) v_u_44
	if v_u_19.studio() then
		v_u_44 = p45
	end
end
local function v_u_53() -- name: reducedMotion
	-- upvalues: (copy) v_u_1, (copy) v_u_34, (copy) v_u_27, (copy) v_u_30
	local function v46()
		-- upvalues: (ref) v_u_1
		return v_u_1.ReducedMotionEnabled == true
	end
	local v47, v48 = pcall(v46)
	if v47 and v48 == true then
		return true
	end
	local v49 = v_u_34.get
	local v50, v51 = pcall(v49, "reducedMotion")
	if v50 and v51 == true then
		return true
	end
	local v52 = not v_u_27.enabled()
	if v52 then
		v52 = not v_u_30.potato()
	end
	return v52
end
local function v_u_56(p54) -- name: rarityColor
	-- upvalues: (copy) v_u_8
	local v55 = v_u_8.ui.rarity
	if v55 then
		v55 = v_u_8.ui.rarity[p54]
	end
	return Color3.fromHex(not v55 and "#A9B0B8" or v55.color)
end
local v_u_57 = Color3.new(1, 1, 1)
local function v_u_59(p58) -- name: centre
	return p58.x + p58.w / 2, p58.y + p58.h / 2
end
local function v_u_68(p60, p61, p62) -- name: lerpRect
	local v63 = {}
	local v64 = p60.x
	v63.x = v64 + (p61.x - v64) * p62
	local v65 = p60.y
	v63.y = v65 + (p61.y - v65) * p62
	local v66 = p60.w
	v63.w = v66 + (p61.w - v66) * p62
	local v67 = p60.h
	v63.h = v67 + (p61.h - v67) * p62
	return v63
end
local function v_u_80(p69, p70, p71, p72, p73, p74, p75) -- name: placeRay
	local v76 = math.rad(p72)
	local v77 = (p73 + p74) / 2
	p69.AnchorPoint = Vector2.new(0.5, 0.5)
	p69.Position = UDim2.fromOffset(p70 + math.sin(v76) * v77, p71 - math.cos(v76) * v77)
	local v78 = UDim2.fromOffset
	local v79 = p74 - p73
	p69.Size = v78(p75, (math.max(0, v79)))
	p69.Rotation = p72
end
local function v_u_83(p81) -- name: fadeOut
	local v82 = Instance.new("UIGradient")
	v82.Rotation = 90
	v82.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.55, 0.35), NumberSequenceKeypoint.new(1, 0) })
	v82.Parent = p81
end
function v39.new(p_u_84) -- name: new
	-- upvalues: (copy) v_u_33, (copy) v_u_20, (copy) v_u_25, (copy) v_u_38, (copy) v_u_41, (copy) v_u_26, (copy) v_u_9, (copy) v_u_32, (copy) v_u_35, (copy) v_u_43, (copy) v_u_21, (copy) v_u_13, (copy) v_u_57, (copy) v_u_83, (copy) v_u_80, (copy) v_u_5, (copy) v_u_37, (copy) v_u_31, (copy) v_u_6, (copy) v_u_14, (copy) v_u_42, (copy) v_u_10, (copy) v_u_28, (copy) v_u_16, (copy) v_u_17, (copy) v_u_15, (copy) v_u_18, (copy) v_u_36, (copy) v_u_22, (copy) v_u_24, (copy) v_u_59, (copy) v_u_23, (copy) v_u_12, (copy) v_u_30, (copy) v_u_53, (copy) v_u_7, (copy) v_u_29, (copy) v_u_8, (copy) v_u_56, (copy) v_u_11, (ref) v_u_44, (copy) v_u_68, (copy) v_u_3, (copy) v_u_4
	local v85 = v_u_33.layer("Overlay")
	local v_u_86 = v_u_20.new()
	local v_u_87 = v_u_25.frame({
		["Name"] = "ChestOpening",
		["Size"] = nil,
		["ZIndex"] = 80,
		["Visible"] = false,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = v85.root
	})
	v_u_86:Add(v_u_87)
	local v_u_88 = v_u_25.button({
		["Name"] = "Backdrop",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Text"] = "",
		["AutoButtonColor"] = false,
		["Selectable"] = false,
		["ZIndex"] = 80,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = v_u_38.Color.Soot,
		["BackgroundTransparency"] = v_u_41.dim,
		["Parent"] = v_u_87
	})
	v_u_88.Modal = true
	v_u_26.mount(v_u_88, {
		["preset"] = "Backdrop",
		["budget"] = nil,
		["budget"] = v_u_9.surfaces.backdrop.budget
	})
	local v89 = v_u_25.frame({
		["Name"] = "Safe",
		["Size"] = nil,
		["ZIndex"] = 81,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = v_u_87
	})
	v_u_32.padding().Parent = v89
	local v_u_90 = v_u_25.frame({
		["Name"] = "Content",
		["Size"] = nil,
		["ZIndex"] = 81,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = v89
	})
	local v91 = v_u_25.button({
		["Name"] = "Catch",
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["Text"] = "",
		["AutoButtonColor"] = false,
		["Selectable"] = false,
		["ZIndex"] = 91,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = v_u_90
	})
	local v_u_92 = "closed"
	local v_u_93 = nil
	local v_u_94 = v_u_86:Extend()
	local v_u_95 = v_u_94:Extend()
	local v_u_96 = {}
	local v_u_97 = nil
	local v_u_98 = 0
	local v_u_99 = "full"
	local v_u_100 = "worn"
	local v_u_101 = "match"
	local v_u_102 = false
	local v_u_103 = nil
	local v_u_104 = 0
	local v_u_105 = nil
	local v_u_106 = false
	local v_u_107 = {
		["first"] = false,
		["more"] = 0
	}
	local v_u_108 = nil
	local v_u_109 = nil
	local v_u_110 = 0
	local v_u_111 = 0
	local v_u_112 = nil
	local v_u_113 = nil
	local v_u_114 = 0
	local v_u_115 = nil
	local v_u_116 = 0
	local v_u_117 = nil
	local v_u_118 = -1
	local v_u_119 = false
	local v_u_120 = 0
	local v_u_121 = 0
	local v_u_122 = nil
	local v_u_123 = false
	local v_u_124 = false
	local v_u_125 = false
	local v_u_126 = false
	local v_u_127 = false
	local v_u_128 = 0
	local v_u_129 = 0
	local v_u_130 = nil
	local v_u_131 = nil
	local v_u_132 = 0
	local v_u_133 = -1
	local v_u_134 = nil
	local v_u_135 = nil
	local v_u_136 = nil
	local v_u_137 = 0
	local v_u_138 = {}
	local v_u_139 = {}
	local v_u_140 = nil
	local v_u_141 = nil
	local v_u_142 = nil
	local v_u_143 = ""
	local v_u_144 = {}
	local v_u_145 = {}
	local v_u_146 = nil
	local v_u_147 = nil
	local v_u_148 = nil
	local v_u_149 = nil
	local v_u_150 = nil
	local v_u_151 = nil
	local v_u_152 = nil
	local v_u_153 = nil
	local v_u_154 = nil
	local v_u_155 = nil
	local v_u_156 = nil
	local v_u_157 = -1
	local v_u_158 = {}
	local v_u_159 = nil
	local v_u_160 = nil
	local v_u_161 = {}
	local function v_u_165(p162, p163) -- name: play
		-- upvalues: (copy) v_u_138, (ref) v_u_35
		if p162 == nil or p162 == "" then
			return nil
		end
		local v164 = v_u_138
		table.insert(v164, p162)
		if #v_u_138 > 32 then
			table.remove(v_u_138, 1)
		end
		return v_u_35.ui(p162, p163 and {
			["pitch"] = p163
		} or nil)
	end
	local function v_u_191(p_u_166, p167, p168, p_u_169, p_u_170, p_u_171, p172, p173) -- name: bloom
		-- upvalues: (ref) v_u_25, (ref) v_u_57, (copy) v_u_90, (ref) v_u_94, (copy) v_u_161
		for v174 = 1, p168 do
			local v_u_175 = v174 / p168
			local v176 = v_u_25.frame
			local v177 = {
				["Name"] = "Bloom",
				["AnchorPoint"] = nil,
				["BackgroundColor3"] = nil,
				["BackgroundTransparency"] = 1,
				["Corner"] = nil,
				["ZIndex"] = nil,
				["Parent"] = nil,
				["AnchorPoint"] = Vector2.new(0.5, 0.5)
			}
			local v178 = p168 / 3
			local v179
			if v174 <= math.ceil(v178) then
				v179 = v_u_57
			else
				v179 = p167:Lerp(v_u_57, 0.2)
			end
			v177.BackgroundColor3 = v179
			v177.Corner = UDim.new(0.5, 0)
			v177.ZIndex = p173
			v177.Parent = v_u_90
			local v_u_180 = v176(v177)
			local function v189(p181)
				-- upvalues: (copy) p_u_169, (copy) p_u_170, (copy) v_u_175, (copy) p_u_166, (copy) v_u_180, (copy) p_u_171
				local v182 = p_u_169
				local v183 = p_u_170
				local v184 = 1 - math.clamp(p181, 0, 1)
				local v185 = 1 - v184 * v184 * v184
				local v186 = (v182 + (v183 - v182) * v185) * v_u_175
				local v187, v188 = p_u_166()
				v_u_180.Position = UDim2.fromOffset(v187, v188)
				v_u_180.Size = UDim2.fromOffset(v186, v186)
				v_u_180.BackgroundTransparency = p_u_171 + (1 - p_u_171) * math.clamp(p181, 0, 1) ^ 0.7
			end
			v_u_94:Add(v_u_180)
			local v190 = v_u_161
			table.insert(v190, {
				["frame"] = nil,
				["t"] = 0,
				["dur"] = nil,
				["step"] = nil,
				["frame"] = v_u_180,
				["dur"] = p172,
				["step"] = v189
			})
			v189(0)
		end
	end
	local function v_u_217(p_u_192, p193, p194, p_u_195, p_u_196, p_u_197, p_u_198, p_u_199, p200, p201, p_u_202) -- name: beams
		-- upvalues: (ref) v_u_25, (copy) v_u_90, (ref) v_u_83, (ref) v_u_80, (ref) v_u_94, (copy) v_u_161
		for v203 = 1, p194 do
			local v204 = {
				["Name"] = "Ray",
				["BackgroundColor3"] = nil,
				["BackgroundTransparency"] = 1,
				["ZIndex"] = nil,
				["Parent"] = nil,
				["BackgroundColor3"] = p193,
				["ZIndex"] = p201,
				["Parent"] = v_u_90
			}
			local v_u_205 = v_u_25.frame(v204)
			v_u_83(v_u_205)
			local v_u_206 = (v203 - 1) * 360 / p194
			local v_u_207 = v203 % 2 == 0 and 0.72 or 1
			local function v215(p208)
				-- upvalues: (copy) p_u_192, (ref) v_u_80, (copy) v_u_205, (copy) v_u_206, (copy) p_u_202, (copy) p_u_199, (copy) p_u_197, (copy) p_u_198, (copy) v_u_207, (copy) p_u_195, (copy) p_u_196
				local v209 = 1 - math.clamp(p208, 0, 1)
				local v210 = 1 - v209 * v209 * v209
				local v211, v212 = p_u_192()
				local v213 = p_u_197
				local v214 = p_u_195
				v_u_80(v_u_205, v211, v212, v_u_206 + p_u_202 * p208, p_u_199 * 0.2, p_u_199 * (v213 + (p_u_198 - v213) * v210) * v_u_207, v214 + (p_u_196 - v214) * p208)
				v_u_205.BackgroundTransparency = p208 * p208 * 1 + 0
			end
			v_u_94:Add(v_u_205)
			local v216 = v_u_161
			table.insert(v216, {
				["frame"] = nil,
				["t"] = 0,
				["dur"] = nil,
				["step"] = nil,
				["frame"] = v_u_205,
				["dur"] = p200,
				["step"] = v215
			})
			v215(0)
		end
	end
	local function v_u_241(p_u_218, p219, p_u_220, p_u_221, p_u_222, p223, p224, p225) -- name: ring
		-- upvalues: (ref) v_u_25, (copy) v_u_90, (ref) v_u_94, (copy) v_u_161
		local v226 = v_u_25.frame
		local v227 = {
			["Name"] = p225,
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Corner"] = UDim.new(0.5, 0),
			["Stroke"] = {
				["Color"] = nil,
				["Thickness"] = nil,
				["Transparency"] = 0.05,
				["Color"] = p219,
				["Thickness"] = p_u_220
			},
			["ZIndex"] = p224,
			["Parent"] = v_u_90
		}
		local v_u_228 = v226(v227)
		local v_u_229 = v_u_228:FindFirstChildOfClass("UIStroke")
		local function v239(p230)
			-- upvalues: (copy) p_u_221, (copy) p_u_222, (copy) p_u_218, (copy) v_u_228, (copy) v_u_229, (copy) p_u_220
			local v231 = p_u_221
			local v232 = p_u_222
			local v233 = 1 - math.clamp(p230, 0, 1)
			local v234 = 1 - v233 * v233 * v233
			local v235 = v231 + (v232 - v231) * v234
			local v236, v237 = p_u_218()
			v_u_228.Position = UDim2.fromOffset(v236, v237)
			v_u_228.Size = UDim2.fromOffset(v235, v235)
			if v_u_229 then
				v_u_229.Transparency = p230 * 0.95 + 0.05
				local v238 = p_u_220
				v_u_229.Thickness = v238 + (p_u_220 * 0.35 - v238) * p230
			end
		end
		v_u_94:Add(v_u_228)
		local v240 = v_u_161
		table.insert(v240, {
			["frame"] = nil,
			["t"] = 0,
			["dur"] = nil,
			["step"] = nil,
			["frame"] = v_u_228,
			["dur"] = p223,
			["step"] = v239
		})
		v239(0)
	end
	local function v_u_270(p_u_242, p_u_243, p244, p245, p246, p247, p248) -- name: shards
		-- upvalues: (ref) v_u_41, (ref) v_u_25, (copy) v_u_90, (ref) v_u_94, (copy) v_u_161
		local v249 = v_u_41.sparkSize[1]
		local v250 = v_u_41.sparkSize[2]
		for v251 = 1, p245 do
			local v252 = v251 * 5 % p245 / p245
			local v_u_253 = v249 + (v250 - v249) * v252
			local v_u_254 = v_u_25.frame({
				["Name"] = "Spark",
				["AnchorPoint"] = nil,
				["Size"] = nil,
				["BackgroundColor3"] = nil,
				["BackgroundTransparency"] = 0,
				["Rotation"] = 45,
				["ZIndex"] = nil,
				["Parent"] = nil,
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Size"] = UDim2.fromOffset(v_u_253, v_u_253),
				["BackgroundColor3"] = p244[v251 % #p244 + 1],
				["ZIndex"] = p248,
				["Parent"] = v_u_90
			})
			local v255 = v251 * 137.508
			local v_u_256 = math.rad(v255)
			local v257 = v_u_41.sparkReach[1]
			local v258 = v_u_41.sparkReach[2]
			local v259 = v251 * 7 % p245 / p245
			local v_u_260 = p246 * (v257 + (v258 - v257) * v259)
			local v_u_261 = v251 % 2 == 0 and 1 or -1
			local function v268(p262)
				-- upvalues: (copy) v_u_254, (copy) p_u_242, (copy) v_u_256, (copy) v_u_260, (copy) p_u_243, (ref) v_u_41, (copy) v_u_253, (copy) v_u_261
				local v263 = 1 - math.clamp(p262, 0, 1)
				local v264 = 1 - v263 * v263 * v263
				local v265 = 1 - p262 * 0.6
				local v266 = v_u_256
				local v267 = v_u_256
				v_u_254.Position = UDim2.fromOffset(p_u_242 + math.sin(v266) * v_u_260 * v264, p_u_243 - math.cos(v267) * v_u_260 * v264 + v_u_41.sparkFall * p262 * p262)
				v_u_254.Size = UDim2.fromOffset(v_u_253 * v265, v_u_253 * v265)
				v_u_254.Rotation = p262 * 300 * v_u_261 + 45
				v_u_254.BackgroundTransparency = p262 * p262
			end
			v_u_94:Add(v_u_254)
			local v269 = v_u_161
			table.insert(v269, {
				["frame"] = nil,
				["t"] = 0,
				["dur"] = nil,
				["step"] = nil,
				["frame"] = v_u_254,
				["dur"] = p247,
				["step"] = v268
			})
			v268(0)
		end
	end
	local v_u_271 = nil
	local function v_u_300() -- name: makeRig
		-- upvalues: (ref) v_u_271, (ref) v_u_25, (copy) v_u_90, (ref) v_u_94, (ref) v_u_99, (ref) v_u_5, (ref) v_u_37, (ref) v_u_38, (ref) v_u_57, (ref) v_u_83
		local v272 = v_u_271
		if v272 then
			return v272
		end
		local function v277(p273, p274, p275) -- name: sheet
			-- upvalues: (ref) v_u_25, (ref) v_u_90, (ref) v_u_94
			local v276 = v_u_25.frame({
				["Name"] = nil,
				["AnchorPoint"] = nil,
				["Position"] = nil,
				["Size"] = nil,
				["BackgroundColor3"] = nil,
				["BackgroundTransparency"] = 1,
				["ZIndex"] = nil,
				["Visible"] = false,
				["Parent"] = nil,
				["Name"] = p273,
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromScale(0.5, 0.5),
				["Size"] = UDim2.fromScale(4, 4),
				["BackgroundColor3"] = p274,
				["ZIndex"] = p275,
				["Parent"] = v_u_90
			})
			v_u_94:Add(v276)
			return v276
		end
		local function v285(p278, p279, p280, p281) -- name: many
			-- upvalues: (ref) v_u_25, (ref) v_u_90, (ref) v_u_94
			local v282 = {}
			for v283 = 1, p278 do
				local v284 = v_u_25.frame({
					["Name"] = nil,
					["AnchorPoint"] = nil,
					["BackgroundTransparency"] = 1,
					["ZIndex"] = nil,
					["Visible"] = false,
					["Parent"] = nil,
					["Name"] = ("%*%*"):format(p279, v283),
					["AnchorPoint"] = Vector2.new(0.5, 0.5),
					["ZIndex"] = p280,
					["Parent"] = v_u_90
				})
				p281(v284)
				v_u_94:Add(v284)
				table.insert(v282, v284)
			end
			return v282
		end
		local v286
		if v_u_99 == "full" then
			v286 = v_u_5.halo.discs
		else
			v286 = v_u_5.halo.light
		end
		local v287 = 0
		for _, v288 in v_u_5.rays.count do
			v287 = math.max(v287, v288)
		end
		local v289 = v_u_37.label
		local v290 = {
			["Name"] = "PlusCount",
			["Parent"] = nil,
			["Text"] = "",
			["Size"] = nil,
			["XAlign"] = nil,
			["AnchorPoint"] = nil,
			["Box"] = nil,
			["ZIndex"] = 89,
			["Visible"] = false,
			["Parent"] = v_u_90,
			["Size"] = v_u_5.plus.size,
			["XAlign"] = Enum.TextXAlignment.Center,
			["AnchorPoint"] = Vector2.new(0.5, 0.5)
		}
		local v291 = UDim2.fromOffset
		local v292 = v_u_5.plus.size * 4
		local v293 = v_u_5.plus.size * 1.3
		v290.Box = v291(v292, (math.ceil(v293)))
		local v294 = v289(v290)
		v_u_94:Add(v294)
		local v295 = Instance.new("UIStroke")
		v295.Color = v_u_38.Color.Soot
		v295.Thickness = 4
		v295.Parent = v294
		local v296 = Instance.new("UIScale")
		v296.Parent = v294
		local v299 = {
			["dark"] = nil,
			["white"] = nil,
			["halo"] = nil,
			["rays"] = nil,
			["glints"] = nil,
			["shimmer"] = nil,
			["plus"] = nil,
			["plusScale"] = nil,
			["plusStroke"] = nil,
			["color"] = nil,
			["alt"] = nil,
			["rarity"] = "COMMON",
			["dark"] = v277("Dark", v_u_38.Color.Soot, 84),
			["white"] = v277("StageWhite", v_u_57, 90),
			["halo"] = v285(v286, "Halo", 85, function(p297)
				-- upvalues: (ref) v_u_25
				v_u_25.new("UICorner", {
					["CornerRadius"] = UDim.new(0.5, 0),
					["Parent"] = p297
				})
			end),
			["rays"] = v285(v_u_99 ~= "full" and 0 or v287, "Sunray", 85, function(p298)
				-- upvalues: (ref) v_u_83
				v_u_83(p298)
			end),
			["glints"] = v285(v_u_99 ~= "full" and 0 or v_u_5.sparks.pool, "Glint", 89, function() end),
			["shimmer"] = v285(v_u_99 ~= "full" and 0 or v_u_5.grand.shimmer.n, "Shimmer", 89, function() end),
			["plus"] = v294,
			["plusScale"] = v296,
			["plusStroke"] = v295,
			["color"] = v_u_57
		}
		v_u_271 = v299
		return v299
	end
	local function v_u_304() -- name: hideRig
		-- upvalues: (ref) v_u_271, (copy) v_u_90
		local v301 = v_u_271
		if v301 ~= nil then
			v301.dark.Visible = false
			v301.white.Visible = false
			v301.plus.Visible = false
			for _, v302 in {
				v301.halo,
				v301.rays,
				v301.glints,
				v301.shimmer
			} do
				for _, v303 in v302 do
					v303.Visible = false
				end
			end
			v_u_90.Position = UDim2.fromOffset(0, 0)
		end
	end
	local function v_u_389(p305, p306, p307, p308, p309) -- name: drawRig
		-- upvalues: (ref) v_u_271, (ref) v_u_97, (ref) v_u_31, (copy) v_u_90, (ref) v_u_5, (ref) v_u_57, (ref) v_u_80, (ref) v_u_121, (ref) v_u_6, (ref) v_u_14, (ref) v_u_42
		local v310 = v_u_271
		local v311 = v_u_97
		if v310 == nil or v311 == nil then
			return
		else
			local v312 = v311.card.w
			local v313 = v311.card.h
			local v314 = p308 + p305.dx
			local v315 = p309 + p305.dy
			local v316 = p305.tint
			local v317
			if v316 then
				v317 = v_u_31.tint(v316)
			else
				v317 = nil
			end
			v_u_90.Position = UDim2.fromOffset(p305.sx, p305.sy)
			v310.dark.Visible = p305.dark > 0.01
			local v318 = v310.dark
			local v319 = p305.dark
			v318.BackgroundTransparency = 1 - math.clamp(v319, 0, 1)
			v310.white.Visible = p305.stage > 0.01
			local v320 = v310.white
			local v321 = p305.stage
			v320.BackgroundTransparency = 1 - math.clamp(v321, 0, 1)
			local v322 = v_u_5.halo
			local v323
			if v317 then
				v323 = v310.color:Lerp(v317, 0.6)
			else
				v323 = v310.color
			end
			local v324 = #v310.halo
			for v325, v326 in v310.halo do
				local v327 = v324 <= 1 and 1 or 0.45 + 0.55 * (v325 - 1) / (v324 - 1)
				local v328 = v313 * v322.size * v327
				local v329 = p305.halo
				local v330 = v328 * (math.min(1.6, v329) * 0.15 + 0.85)
				v326.Visible = p305.halo > 0.01
				v326.Position = UDim2.fromOffset(v314, v315)
				v326.Size = UDim2.fromOffset(v330, v330)
				local v331
				if v325 == 1 then
					v331 = v323:Lerp(v_u_57, 0.35)
				else
					v331 = v323
				end
				v326.BackgroundColor3 = v331
				local v332 = 1 - v322.alpha
				local v333 = p305.halo
				v326.BackgroundTransparency = 1 - v332 * math.clamp(v333, 0, 1.6)
			end
			local v334 = #v310.rays
			local v335 = v_u_5.rays.count[v310.rarity] or 0
			local v336 = math.min(v334, v335)
			local v337 = v_u_5.rays
			for v338, v339 in v310.rays do
				local v340
				if v338 <= v336 then
					v340 = p305.rays > 0.01
				else
					v340 = false
				end
				v339.Visible = v340
				if not v340 then
					continue
				end
				local v341 = v338 % 2 == 0 and 0.72 or 1
				local v342
				if v310.alt and v338 % 2 == 0 then
					v342 = v310.alt
				else
					v342 = v310.color
				end
				if v317 then
					v342 = v342:Lerp(v317, 0.55)
				end
				v339.BackgroundColor3 = v342
				v_u_80(v339, v314, v315, (v338 - 1) * 360 / v336 + p305.spin, v313 * 0.15, v313 * p305.reach * v341, v312 * v337.w)
				local v343 = 1 - v337.alpha
				local v344 = p305.rays
				v339.BackgroundTransparency = 1 - v343 * math.clamp(v344, 0, 1.4)
			end
			local v345 = p305.burst
			local v346 = v_u_5.sparks
			local v347
			if v345 and #v310.glints > 0 then
				local v348 = v_u_121 - v345.t0
				local v349 = v346.s
				local v350 = v348 / math.max(v349, 1e-6)
				local v351 = math.clamp(v350, 0, 1)
				local v352, v353
				if v345.at == "pill" then
					local v354 = p307.spot("pill") * p307.scale.Scale
					v352 = v314 + v354.X
					v353 = v315 + v354.Y
				else
					v352 = v314
					v353 = v315
				end
				local v355
				if v345.kind == "flip" then
					v355 = v310.color
				else
					v355 = v_u_31.tint(v345.kind)
				end
				local v356 = #v310.glints
				local v357 = v346.n[v345.kind] or 0
				v347 = math.min(v356, v357)
				for v358 = 1, v347 do
					local v359 = v_u_6.spark(v358, v347, v351)
					local v360 = v310.glints[v358]
					v360.Visible = true
					v360.Position = UDim2.fromOffset(v352 + v359.x * v313, v353 + v359.y * v313 + v359.fall)
					v360.Size = UDim2.fromOffset(v359.size, v359.size)
					v360.Rotation = v359.rotation
					v360.BackgroundTransparency = v359.fade
					local v361
					if v358 % 3 == 0 then
						v361 = v_u_57
					elseif v310.alt and v358 % 3 == 1 then
						v361 = v310.alt
					else
						v361 = v355:Lerp(v_u_57, v358 % 2 * 0.35)
					end
					v360.BackgroundColor3 = v361
				end
			else
				v347 = 0
			end
			for v362 = v347 + 1, #v310.glints do
				v310.glints[v362].Visible = false
			end
			local v363 = v_u_5.grand.shimmer
			for v364, v365 in v310.shimmer do
				v365.Visible = p305.shimmer
				if not p305.shimmer then
					continue
				end
				local v366, v367, v368 = v_u_6.shimmer(v364, #v310.shimmer, v_u_121)
				local v369 = v363.size[1]
				local v370 = v363.size[2]
				local v371 = v364 * 3 % #v310.shimmer / #v310.shimmer
				local v372 = v369 + (v370 - v369) * v371
				v365.Position = UDim2.fromOffset(v314 + v366 * v363.spread * v312, v315 + v313 * 0.55 - v367 * v313 * v363.climb)
				v365.Size = UDim2.fromOffset(v372, v372)
				v365.Rotation = 45
				local v373
				if v310.alt and v364 % 2 == 0 then
					v373 = v310.alt
				else
					v373 = v310.color:Lerp(v_u_57, 0.4)
				end
				v365.BackgroundColor3 = v373
				v365.BackgroundTransparency = math.max(0.05, v368)
			end
			local v374 = p305.plus
			if v374 then
				local v375, v376, v377 = v_u_6.plusAt(v374)
				local v378 = p307.scale.Scale
				local v379 = p307.spot("foot") * v378
				local v380 = p307.spot("bar") * v378
				v310.plus.Visible = true
				v310.plus.Text = v_u_14.fill(v_u_42.more, {
					["N"] = v_u_14.number(p306.count)
				})
				v310.plus.TextColor3 = v310.color
				local v381 = v310.plus
				local v382 = UDim2.fromOffset
				local v383 = v379.X
				local v384 = v314 + (v383 + (v380.X - v383) * v376)
				local v385 = v379.Y
				v381.Position = v382(v384, v315 + (v385 + (v380.Y - v385) * v376))
				local v386 = v310.plusScale
				local v387 = v_u_5.plus.min / v_u_5.plus.size
				local v388 = v311.cardScale
				v386.Scale = v375 * math.max(v387, v388)
				v310.plus.TextTransparency = v377
				v310.plusStroke.Transparency = v377
			else
				v310.plus.Visible = false
			end
		end
	end
	local function v_u_398(p390, p391, p392, p393, p394, p395, p396) -- name: label
		-- upvalues: (ref) v_u_37, (copy) v_u_90, (ref) v_u_95
		local v397 = v_u_37.label({
			["Name"] = nil,
			["Parent"] = nil,
			["Text"] = nil,
			["Size"] = nil,
			["Font"] = nil,
			["Color"] = nil,
			["XAlign"] = nil,
			["Box"] = nil,
			["Position"] = nil,
			["ZIndex"] = 82,
			["Name"] = p390,
			["Parent"] = v_u_90,
			["Text"] = p391,
			["Size"] = p392,
			["Font"] = p395,
			["Color"] = p393,
			["XAlign"] = p396 or Enum.TextXAlignment.Center,
			["Box"] = UDim2.fromOffset(p394.w, p394.h),
			["Position"] = UDim2.fromOffset(p394.x, p394.y)
		})
		v_u_95:Add(v397)
		return v397
	end
	local function v_u_401() -- name: openOdds
		-- upvalues: (copy) p_u_84, (ref) v_u_101, (ref) v_u_103, (ref) v_u_28, (ref) v_u_10, (ref) v_u_100, (ref) v_u_102
		local v399 = p_u_84.odds
		local v400
		if v399 then
			v400 = v399()
		else
			v400 = {
				["levels"] = {}
			}
		end
		if v_u_101 == "match" then
			v400.played = v_u_103
		end
		v_u_28.open(v_u_10.kindOf(v_u_100, v_u_101, v_u_102), v400)
	end
	local v_u_402 = nil
	local v_u_403 = nil
	local function v_u_486() -- name: drawStatic
		-- upvalues: (ref) v_u_95, (ref) v_u_94, (copy) v_u_144, (copy) v_u_145, (ref) v_u_140, (ref) v_u_141, (ref) v_u_142, (ref) v_u_143, (ref) v_u_97, (ref) v_u_14, (ref) v_u_100, (ref) v_u_101, (copy) v_u_398, (ref) v_u_41, (ref) v_u_37, (ref) v_u_92, (ref) v_u_107, (copy) p_u_84, (ref) v_u_16, (ref) v_u_42, (ref) v_u_17, (ref) v_u_108, (ref) v_u_102, (ref) v_u_104, (ref) v_u_38, (ref) v_u_28, (copy) v_u_90, (copy) v_u_401, (ref) v_u_25, (copy) v_u_139, (ref) v_u_402, (ref) v_u_93, (ref) v_u_15, (ref) v_u_18, (ref) v_u_36, (ref) v_u_403, (ref) v_u_13, (ref) v_u_22
		v_u_95:Clean()
		v_u_95 = v_u_94:Extend()
		for _, v404 in v_u_144 do
			v404.destroy()
		end
		local v405 = v_u_144
		table.clear(v405)
		local v406 = v_u_145
		table.clear(v406)
		v_u_140 = nil
		v_u_141 = nil
		v_u_142 = nil
		v_u_143 = ""
		local v407 = v_u_97
		if v407 ~= nil then
			local v408 = v_u_14.look(v_u_100, v_u_101)
			local v409 = v_u_398("Title", v408.name, v_u_41.titleSize, Color3.fromHex(v408.color), v407.title, nil, Enum.TextXAlignment.Left)
			v_u_37.fit(v409, v_u_41.titleSize, v_u_41.titleMin)
			v_u_140 = v409
			local v410 = ""
			local v411
			if v_u_92 == "summary" and (v_u_107.equip ~= nil or v_u_107.again == true) then
				local v412 = v_u_107.equip
				local v413 = p_u_84.equipped
				local v414 = v_u_16.summary
				local v415 = {
					["more"] = v_u_107.more
				}
				local v416
				if v_u_107.more == 1 then
					v416 = v_u_42.nextOne
				else
					local v417 = v_u_14.fill
					local v418 = v_u_42.next
					local v419 = {}
					local v420 = v_u_107.more
					v419.N = tostring(v420)
					v416 = v417(v418, v419)
				end
				v415.next = v416
				v415.done = v_u_42.done
				v415.target = v412
				local v421
				if v412 then
					v421 = v_u_17.name(v412)
				else
					v421 = nil
				end
				v415.name = v421
				local v422
				if v413 then
					v422 = v413()
				else
					v422 = nil
				end
				v415.equipped = v422
				local v423
				if v_u_107.again == true then
					v423 = p_u_84.again ~= nil
				else
					v423 = false
				end
				v415.again = v423
				v411 = v414(v415)
			else
				v411 = nil
			end
			if v_u_92 == "summary" then
				local v424 = v_u_108
				local v425 = v_u_14.fill(v_u_42.total, {
					["N"] = v_u_14.number(not v424 and 0 or v424.total)
				})
				local v426
				if v411 then
					v426 = v411.sub
				else
					v426 = nil
				end
				v410 = v426 or v425
			elseif v_u_102 then
				v410 = v_u_42.first
			elseif v_u_92 == "ready" and v_u_104 > 1 then
				local v427 = v_u_14.fill
				local v428 = v_u_42.waitingMany
				local v429 = {}
				local v430 = v_u_104
				v429.N = tostring(v430)
				v410 = v427(v428, v429)
			end
			v_u_141 = v_u_398("Sub", v410, v_u_41.subSize, v_u_38.Color.BoneDim, v407.sub, "Body", Enum.TextXAlignment.Left)
			local v431
			if v_u_92 == "burst" or v_u_92 == "reveal" then
				v431 = v407.hint
			else
				v431 = v407.readyHint
			end
			if v_u_92 == "ready" then
				v_u_142 = v_u_398("Hint", v_u_42.tapOpen, v_u_41.tapOpen.size, v_u_38.Color.Bone, v431)
			else
				v_u_142 = v_u_398("Hint", "", v_u_41.hintSize, v_u_38.Color.BoneDim, v431, "Body")
			end
			if v_u_92 == "ready" or v_u_92 == "summary" then
				local v432 = {
					["z"] = 92,
					["run"] = nil,
					["run"] = v_u_401
				}
				local v433 = v_u_28.key(v_u_90, v432)
				v433.button.Position = UDim2.fromOffset(v407.cornerHit.x + (v407.cornerHit.w - v433.button.Size.X.Offset) / 2, v407.cornerHit.y)
				v_u_95:Add(v433.destroy)
				v_u_143 = v_u_42.oddsKey
			elseif v_u_92 == "burst" or v_u_92 == "reveal" then
				local v434 = v_u_41.corner
				local v435 = v_u_25.button({
					["Name"] = "SkipKey",
					["Position"] = nil,
					["Size"] = nil,
					["BackgroundTransparency"] = 1,
					["Text"] = "",
					["AutoButtonColor"] = false,
					["ZIndex"] = 92,
					["Parent"] = nil,
					["Position"] = UDim2.fromOffset(v407.cornerHit.x, v407.cornerHit.y),
					["Size"] = UDim2.fromOffset(v407.cornerHit.w, v407.cornerHit.h),
					["Parent"] = v_u_90
				})
				local v436 = v_u_25.frame({
					["Name"] = "Pill",
					["AnchorPoint"] = nil,
					["Position"] = nil,
					["Size"] = nil,
					["BackgroundColor3"] = nil,
					["BackgroundTransparency"] = 0.2,
					["Corner"] = nil,
					["Stroke"] = nil,
					["ZIndex"] = 92,
					["Parent"] = nil,
					["AnchorPoint"] = Vector2.new(0.5, 0.5),
					["Position"] = UDim2.fromScale(0.5, 0.5),
					["Size"] = UDim2.fromOffset(v434.w, v434.h),
					["BackgroundColor3"] = v_u_38.Color.Soot,
					["Corner"] = UDim.new(0.5, 0),
					["Stroke"] = {
						["Color"] = nil,
						["Thickness"] = 1.5,
						["Transparency"] = 0.4,
						["Color"] = v_u_38.Color.Bone
					},
					["Parent"] = v435
				})
				v_u_37.label({
					["Name"] = "Label",
					["Parent"] = nil,
					["Text"] = nil,
					["Size"] = nil,
					["XAlign"] = nil,
					["YAlign"] = nil,
					["Box"] = nil,
					["ZIndex"] = 92,
					["Parent"] = v436,
					["Text"] = v_u_42.skip,
					["Size"] = v434.text,
					["XAlign"] = Enum.TextXAlignment.Center,
					["YAlign"] = Enum.TextYAlignment.Center,
					["Box"] = UDim2.fromOffset(v434.w, v434.h)
				})
				v_u_95:Add(v435)
				v_u_95:Connect(v435.Activated, function()
					-- upvalues: (ref) v_u_139, (ref) v_u_402
					local v437 = v_u_139
					table.insert(v437, "SkipKey")
					v_u_402()
				end)
				v_u_143 = v_u_42.skip
			end
			v_u_93 = nil
			if v_u_92 == "summary" and v_u_101 == "crate" then
				local v438 = p_u_84.odds
				local v439
				if v438 then
					v439 = v_u_15.limitedWords(v438().limited)
				else
					v439 = nil
				end
				if v439 then
					local v440 = v_u_18.bar
					local v441 = v_u_14.textWidth(v408.name, v_u_41.titleSize)
					local v442 = v_u_14.textWidth
					local v443 = v_u_41.subSize
					local v444 = math.max(v441, v442(v410, v443))
					local v445 = v407.corner.x - v_u_41.gap
					local v446 = v440.wide
					local v447 = v445 - v444 - v_u_41.gap
					local v448 = math.min(v446, v447)
					if v440.wide * 0.6 <= v448 then
						local v449 = v_u_25.frame({
							["Name"] = "LimitedBar",
							["Position"] = nil,
							["Size"] = nil,
							["ZIndex"] = 83,
							["Parent"] = nil,
							["Position"] = UDim2.fromOffset(v445 - v448, (v_u_41.head - v440.height) / 2),
							["Size"] = UDim2.fromOffset(v448, v440.height),
							["Parent"] = v_u_90
						})
						v_u_95:Add(v449)
						local v450 = v_u_36.bar(v449, 83)
						v450.set(v439.words, v439.share)
						v_u_95:Add(v450.destroy)
						v_u_93 = v439.words
					end
				end
			end
			local v451 = {}
			if v411 then
				for _, v452 in v411.keys do
					local v453
					if v452.name == "NextKey" then
						v453 = function()
							-- upvalues: (ref) p_u_84
							p_u_84.next()
						end
					elseif v452.name == "EquipKey" then
						v453 = function()
							-- upvalues: (ref) p_u_84, (ref) v_u_107
							local v454 = p_u_84.equip
							local v455 = v_u_107.equip
							if v454 and v455 then
								v454(v455)
							end
						end
					elseif v452.name == "AgainKey" then
						v453 = function()
							-- upvalues: (ref) v_u_403, (ref) p_u_84
							v_u_403()
							local v456 = p_u_84.again
							if v456 then
								v456()
							end
						end
					else
						v453 = function()
							-- upvalues: (ref) v_u_403
							v_u_403()
						end
					end
					local v457 = {
						["text"] = v452.text,
						["run"] = v453,
						["primary"] = v452.primary,
						["name"] = v452.name,
						["enabled"] = v452.enabled
					}
					table.insert(v451, v457)
				end
			elseif v_u_92 == "ready" then
				local v458 = {
					["text"] = nil,
					["run"] = nil,
					["primary"] = false,
					["name"] = "LaterKey",
					["text"] = v_u_42.later,
					["run"] = function() -- name: run
						-- upvalues: (ref) v_u_403, (ref) p_u_84
						v_u_403()
						p_u_84.later()
					end
				}
				table.insert(v451, v458)
			elseif v_u_92 == "summary" then
				if v_u_107.more > 0 then
					local v459 = {
						["text"] = nil,
						["run"] = nil,
						["primary"] = true,
						["name"] = "NextKey"
					}
					local v460
					if v_u_107.more == 1 then
						v460 = v_u_42.nextOne
					else
						local v461 = v_u_14.fill
						local v462 = v_u_42.next
						local v463 = {}
						local v464 = v_u_107.more
						v463.N = tostring(v464)
						v460 = v461(v462, v463)
					end
					v459.text = v460
					function v459.run() -- name: run
						-- upvalues: (ref) p_u_84
						p_u_84.next()
					end
					table.insert(v451, v459)
				end
				local v465 = {
					["text"] = nil,
					["run"] = nil,
					["primary"] = nil,
					["name"] = "DoneKey",
					["text"] = v_u_42.done,
					["run"] = function() -- name: run
						-- upvalues: (ref) v_u_403
						v_u_403()
					end,
					["primary"] = v_u_107.more == 0
				}
				table.insert(v451, v465)
			end
			local v466 = {}
			local v467 = 0
			for _, v468 in v451 do
				local v469 = v_u_41.keys.w
				local v470 = v_u_14.textWidth(v468.text, v_u_41.keys.text) + 40
				local v471 = math.ceil(v470)
				local v472 = math.max(v469, v471)
				table.insert(v466, v472)
				v467 = v467 + (v472 + (#v466 <= 1 and 0 or v_u_41.keys.gap))
			end
			if v411 and (v407.keys.w < v467 and #v466 > 0) then
				local v473 = (v407.keys.w - v_u_41.keys.gap * (#v466 - 1)) / #v466
				local v474 = math.floor(v473)
				for v475 in v466 do
					local v476 = v466[v475]
					v466[v475] = math.min(v476, v474)
				end
			end
			local v477 = v_u_13.keys(v407.keys, v466)
			for v478, v_u_479 in v451 do
				local function v482() -- name: pressKey
					-- upvalues: (ref) v_u_139, (copy) v_u_479
					local v480 = v_u_139
					local v481 = v_u_479.name
					table.insert(v480, v481)
					v_u_479.run()
				end
				local v483 = v_u_22.new(v_u_90, v_u_479.text, v482, {
					["style"] = v_u_479.primary and "Primary" or "Default"
				})
				if v_u_479.enabled ~= false then
					v_u_145[v_u_479.name] = v482
				end
				if v_u_479.enabled == false then
					v483.setEnabled(false)
				end
				v483.frame.Name = v_u_479.name
				v483.frame.Position = UDim2.fromOffset(v477[v478].x, v477[v478].y)
				v483.frame.Size = UDim2.fromOffset(v477[v478].w, v477[v478].h)
				v483.frame.ZIndex = 92
				for _, v484 in v483.frame:GetDescendants() do
					if not v484:IsA("GuiObject") then
						continue
					end
					v484.ZIndex = 92
				end
				local v485 = v_u_144
				table.insert(v485, v483)
			end
		end
	end
	local function v_u_495() -- name: makeChest
		-- upvalues: (ref) v_u_146, (ref) v_u_25, (ref) v_u_41, (copy) v_u_90, (ref) v_u_94, (ref) v_u_24, (ref) v_u_100, (ref) v_u_101, (ref) v_u_147, (ref) v_u_148, (ref) v_u_38, (ref) v_u_150, (ref) v_u_37, (ref) v_u_149
		if v_u_146 == nil then
			local v487 = v_u_25.frame({
				["Name"] = "Chest",
				["AnchorPoint"] = nil,
				["Size"] = nil,
				["ZIndex"] = 83,
				["Parent"] = nil,
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Size"] = UDim2.fromOffset(v_u_41.chest.size, v_u_41.chest.size),
				["Parent"] = v_u_90
			})
			v_u_94:Add(v487)
			local v488 = Instance.new("UIScale")
			v488.Parent = v487
			local v489 = v_u_41.chest.view
			local v490 = v_u_24.new(v487, {
				["size"] = nil,
				["tier"] = nil,
				["source"] = nil,
				["z"] = 83,
				["overscan"] = nil,
				["lift"] = nil,
				["size"] = v_u_41.chest.size,
				["tier"] = v_u_100,
				["source"] = v_u_101,
				["overscan"] = v489.overscan,
				["lift"] = v489.lift
			})
			v490.root.Size = UDim2.fromScale(1, 1)
			v_u_94:Add(v490.destroy)
			v_u_146 = v487
			v_u_147 = v488
			v_u_148 = v490
			local v491 = v_u_41.badge
			local v492 = v_u_25.frame
			local v493 = {
				["Name"] = "Badge",
				["AnchorPoint"] = nil,
				["Size"] = nil,
				["BackgroundColor3"] = nil,
				["BackgroundTransparency"] = 0,
				["Corner"] = nil,
				["Stroke"] = nil,
				["ZIndex"] = 88,
				["Visible"] = false,
				["Parent"] = nil,
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Size"] = UDim2.fromOffset(v491.size, v491.size),
				["BackgroundColor3"] = v_u_38.Color.SignalRed,
				["Corner"] = UDim.new(0.5, 0),
				["Stroke"] = {
					["Color"] = nil,
					["Thickness"] = 2,
					["Color"] = v_u_38.Color.Soot
				},
				["Parent"] = v_u_90
			}
			local v494 = v492(v493)
			v_u_94:Add(v494)
			Instance.new("UIScale").Parent = v494
			v_u_150 = v_u_37.label({
				["Name"] = "Left",
				["Parent"] = nil,
				["Text"] = "",
				["Size"] = nil,
				["XAlign"] = nil,
				["YAlign"] = nil,
				["Box"] = nil,
				["ZIndex"] = 88,
				["Parent"] = v494,
				["Size"] = v491.text,
				["XAlign"] = Enum.TextXAlignment.Center,
				["YAlign"] = Enum.TextYAlignment.Center,
				["Box"] = UDim2.fromOffset(v491.size, v491.size)
			})
			v_u_149 = v494
		end
	end
	local function v_u_498() -- name: chestAt
		-- upvalues: (ref) v_u_146, (ref) v_u_97, (ref) v_u_59
		local v496 = v_u_146
		if v496 then
			return v496.Position.X.Offset, v496.Position.Y.Offset
		else
			local v497 = v_u_97
			if v497 then
				return v_u_59(v497.ready)
			else
				return 0, 0
			end
		end
	end
	local function v_u_508(p499, p500) -- name: placeBadge
		-- upvalues: (ref) v_u_149, (ref) v_u_97, (ref) v_u_150, (ref) v_u_14
		local v501 = v_u_149
		local v502 = v_u_97
		if v501 ~= nil and v502 ~= nil then
			v501.Visible = p499 > 0
			local v503 = v502.badge
			local v504 = v503.x + v503.w / 2
			local v505 = v503.y + v503.h / 2
			v501.Position = UDim2.fromOffset(v504, v505)
			local v506 = v501:FindFirstChildOfClass("UIScale")
			if v506 then
				v506.Scale = p500 or 1
			end
			local v507 = v_u_150
			if v507 then
				v507.Text = v_u_14.number(p499)
			end
		end
	end
	local function v_u_521() -- name: reset
		-- upvalues: (ref) v_u_136, (ref) v_u_35, (ref) v_u_43, (ref) v_u_154, (ref) v_u_155, (ref) v_u_156, (ref) v_u_157, (ref) v_u_159, (ref) v_u_160, (ref) v_u_151, (ref) v_u_153, (copy) v_u_304, (ref) v_u_131, (ref) v_u_152, (copy) v_u_158, (ref) v_u_94, (copy) v_u_86, (ref) v_u_95, (copy) v_u_144, (copy) v_u_145, (copy) v_u_161, (ref) v_u_140, (ref) v_u_141, (ref) v_u_142, (ref) v_u_143, (ref) v_u_146, (ref) v_u_147, (ref) v_u_148, (ref) v_u_149, (ref) v_u_150, (ref) v_u_117, (ref) v_u_118, (ref) v_u_115, (ref) v_u_271, (copy) v_u_90, (ref) v_u_108, (ref) v_u_109, (ref) v_u_110, (ref) v_u_111, (ref) v_u_113, (ref) v_u_114, (ref) v_u_116, (ref) v_u_119, (ref) v_u_120, (ref) v_u_121, (ref) v_u_122, (ref) v_u_137, (ref) v_u_127, (copy) v_u_88, (ref) v_u_41, (ref) v_u_28
		local v509 = v_u_136
		if v509 then
			v_u_136 = nil
			v_u_35.stop(v509, v_u_43.buildStopS or 0.15)
		end
		local v510 = v_u_154
		if v510 then
			v_u_154 = nil
			v_u_155 = nil
			v_u_156 = nil
			v510:Destroy()
		end
		v_u_157 = -1
		local v511 = v_u_159
		v_u_160 = nil
		if v511 then
			v_u_159 = nil
			v511.destroy()
		end
		local v512 = v_u_151
		if v512 then
			v_u_151 = nil
			v512.destroy()
		end
		local v513 = v_u_153
		if v513 then
			v513.hide(1)
		end
		v_u_304()
		v_u_131 = nil
		local v514 = v_u_152
		if v514 then
			v_u_152 = nil
			v514.card.destroy()
		end
		for _, v515 in v_u_158 do
			v515.destroy()
		end
		local v516 = v_u_158
		table.clear(v516)
		v_u_94:Clean()
		v_u_94 = v_u_86:Extend()
		v_u_95 = v_u_94:Extend()
		for _, v517 in v_u_144 do
			v517.destroy()
		end
		local v518 = v_u_144
		table.clear(v518)
		local v519 = v_u_145
		table.clear(v519)
		local v520 = v_u_161
		table.clear(v520)
		v_u_140 = nil
		v_u_141 = nil
		v_u_142 = nil
		v_u_143 = ""
		v_u_146 = nil
		v_u_147 = nil
		v_u_148 = nil
		v_u_149 = nil
		v_u_150 = nil
		v_u_117 = nil
		v_u_118 = -1
		v_u_115 = nil
		v_u_153 = nil
		v_u_271 = nil
		v_u_131 = nil
		v_u_90.Position = UDim2.fromOffset(0, 0)
		v_u_108 = nil
		v_u_109 = nil
		v_u_110 = 0
		v_u_111 = 0
		v_u_113 = nil
		v_u_114 = 0
		v_u_116 = 0
		v_u_119 = false
		v_u_120 = 0
		v_u_121 = 0
		v_u_122 = nil
		v_u_137 = 0
		v_u_127 = false
		v_u_88.BackgroundTransparency = v_u_41.dim
		v_u_28.close()
	end
	v_u_403 = function()
		-- upvalues: (ref) v_u_92, (copy) v_u_521, (copy) v_u_87, (ref) v_u_98, (ref) v_u_21, (ref) v_u_23, (copy) v_u_96, (copy) p_u_84
		if v_u_92 ~= "closed" then
			v_u_92 = "closed"
			v_u_521()
			v_u_87.Visible = false
			v_u_98 = 0
			v_u_21.hold("opening", false)
			v_u_23.release(v_u_96)
			p_u_84.closed()
		end
	end
	local function v_u_525(p522) -- name: rectOf
		-- upvalues: (ref) v_u_32, (copy) v_u_90
		local v523 = v_u_32.get()
		if v523 <= 0 or p522.AbsoluteSize.X <= 0 then
			return nil
		end
		local v524 = v_u_90.AbsolutePosition
		return {
			["x"] = (p522.AbsolutePosition.X - v524.X) / v523,
			["y"] = (p522.AbsolutePosition.Y - v524.Y) / v523,
			["w"] = p522.AbsoluteSize.X / v523,
			["h"] = p522.AbsoluteSize.Y / v523
		}
	end
	local function v546(p526, p527, p528) -- name: ready
		-- upvalues: (copy) v_u_521, (ref) v_u_92, (ref) v_u_105, (ref) v_u_104, (ref) v_u_100, (ref) v_u_101, (ref) v_u_102, (ref) v_u_103, (ref) v_u_106, (ref) v_u_99, (ref) v_u_12, (ref) v_u_30, (ref) v_u_53, (ref) v_u_97, (ref) v_u_98, (ref) v_u_21, (ref) v_u_32, (ref) v_u_38, (ref) v_u_13, (copy) v_u_87, (ref) v_u_23, (copy) v_u_96, (copy) v_u_486, (copy) v_u_495, (ref) v_u_113, (ref) v_u_111, (ref) v_u_41, (ref) v_u_112, (ref) v_u_119, (ref) v_u_146, (ref) v_u_148
		v_u_521()
		v_u_92 = "ready"
		v_u_105 = p526
		v_u_104 = p527
		local v529 = p526.tier
		local v530 = p526.source
		v_u_100 = v529
		v_u_101 = v530
		local v531 = p528 == true
		local v532 = p526.played
		v_u_102 = v531
		v_u_103 = v532
		v_u_106 = false
		v_u_99 = v_u_12.motion(v_u_30.potato(), (v_u_53()))
		local v533 = v_u_98
		local v534 = v_u_21.bottom
		v_u_98 = math.max(v533, v534())
		local v535 = v_u_32.canvas()
		local v536 = v_u_32.insets()
		local v537 = v_u_38.Space.Edge
		local v538 = v535.X - v536.left - v536.right - v537 * 2
		local v539 = v535.Y - v536.top - v536.bottom - v537 * 2
		v_u_97 = v_u_13.layout(v538, v539, 0, v_u_98)
		v_u_87.Visible = true
		v_u_23.hide(v_u_96)
		v_u_486()
		v_u_495()
		v_u_113 = nil
		v_u_111 = v_u_99 == "plain" and 0 or v_u_41.dropS
		v_u_112 = v_u_99 ~= "plain" and "drop" or nil
		v_u_119 = v_u_99 == "plain"
		local v540 = v_u_97
		if v540 then
			local v541 = v540.ready
			local v542 = v_u_146
			if v542 ~= nil then
				local v543 = v541.x + v541.w / 2
				local v544 = v541.y + v541.h / 2
				v542.Position = UDim2.fromOffset(v543, v544)
				v542.Size = UDim2.fromOffset(v541.w * 1, v541.h * 1)
				v542.Rotation = 0
			end
		end
		local v545 = v_u_148
		if v545 and v_u_99 ~= "plain" then
			v545.setIdle(true, true)
		end
	end
	local function v570(p547) -- name: ask
		-- upvalues: (ref) v_u_92, (copy) v_u_521, (copy) v_u_525, (ref) v_u_100, (ref) v_u_101, (ref) v_u_102, (ref) v_u_103, (ref) v_u_106, (ref) v_u_99, (ref) v_u_12, (ref) v_u_30, (ref) v_u_53, (ref) v_u_110, (ref) v_u_97, (ref) v_u_98, (ref) v_u_21, (ref) v_u_32, (ref) v_u_38, (ref) v_u_13, (copy) v_u_87, (ref) v_u_23, (copy) v_u_96, (copy) v_u_486, (ref) v_u_111, (ref) v_u_112, (ref) v_u_119, (ref) v_u_148, (copy) v_u_495, (ref) v_u_113, (ref) v_u_41, (ref) v_u_146, (ref) v_u_114, (ref) v_u_116, (ref) v_u_137, (copy) v_u_165, (ref) v_u_43, (ref) v_u_7
		local v548 = v_u_92 == "ready"
		if not v548 then
			v_u_521()
		end
		local v549 = p547.from
		local v550
		if v549 and not v548 then
			v550 = v_u_525(v549)
		else
			v550 = nil
		end
		v_u_92 = "asking"
		local v551 = p547.tier
		local v552 = p547.source
		v_u_100 = v551
		v_u_101 = v552
		local v553 = p547.first == true
		local v554 = p547.played
		v_u_102 = v553
		v_u_103 = v554
		v_u_106 = true
		v_u_99 = v_u_12.motion(v_u_30.potato(), (v_u_53()))
		v_u_110 = 0
		if not v548 then
			local v555 = v_u_98
			local v556 = v_u_21.bottom
			v_u_98 = math.max(v555, v556())
			local v557 = v_u_32.canvas()
			local v558 = v_u_32.insets()
			local v559 = v_u_38.Space.Edge
			local v560 = v557.X - v558.left - v558.right - v559 * 2
			local v561 = v557.Y - v558.top - v558.bottom - v559 * 2
			v_u_97 = v_u_13.layout(v560, v561, 0, v_u_98)
		end
		v_u_87.Visible = true
		v_u_23.hide(v_u_96)
		v_u_486()
		if v548 then
			v_u_111 = 0
			v_u_112 = nil
			v_u_119 = true
			local v562 = v_u_148
			if v562 then
				v562.setIdle(false)
				if v562.look() ~= (v_u_101 == "crate" and "crate" or v_u_100) then
					v562.set(v_u_100, v_u_101)
				end
			end
		else
			v_u_495()
			v_u_113 = v550
			local v563
			if v_u_99 == "plain" then
				v563 = 0
			elseif v550 then
				v563 = v_u_41.flyS
			else
				v563 = v_u_41.dropS
			end
			v_u_111 = v563
			v_u_112 = v_u_99 ~= "plain" and (v550 and "fly" or "drop") or nil
			v_u_119 = v_u_99 == "plain"
			local v564 = v_u_97
			if v564 then
				local v565 = v564.ready
				local v566 = v_u_146
				if v566 ~= nil then
					local v567 = v565.x + v565.w / 2
					local v568 = v565.y + v565.h / 2
					v566.Position = UDim2.fromOffset(v567, v568)
					v566.Size = UDim2.fromOffset(v565.w * 1, v565.h * 1)
					v566.Rotation = 0
				end
			end
		end
		local v569 = v_u_41.wind
		v_u_114 = v569[v_u_101 == "crate" and "crate" or v_u_100] or v569.worn
		v_u_116 = 0
		v_u_21.hold("opening", true)
		v_u_137 = v_u_137 + 1
		v_u_165(v_u_43.knock, v_u_7.knockPitch(v_u_137))
	end
	local v_u_571 = nil
	local v_u_572 = nil
	local function v_u_600(p573) -- name: showEquip
		-- upvalues: (ref) v_u_97, (ref) v_u_107, (ref) v_u_159, (copy) p_u_84, (ref) v_u_41, (ref) v_u_14, (ref) v_u_16, (ref) v_u_13, (copy) v_u_139, (ref) v_u_22, (copy) v_u_90, (ref) v_u_160
		local v574 = v_u_97
		local v_u_575 = v_u_107.equip
		if v_u_159 == nil and (v574 ~= nil and (v_u_575 ~= nil and (p573.role == v_u_575 and p_u_84.equip ~= nil))) then
			local v576 = false
			for _, v577 in p573.steps do
				v576 = v576 or v577.kind == "unlock"
			end
			if v576 then
				local v578 = v_u_41.keys.w
				local v579 = v_u_14.textWidth(v_u_16.equipKey(v_u_575).text, v_u_41.keys.text) + 40
				local v580 = math.ceil(v579)
				local v581 = { (math.max(v578, v580)) }
				local v582 = v_u_13.keys(v574.keys, v581)[1]
				local v583 = v_u_41.keys.gap * 2
				local v584 = {
					["x"] = v574.card.x + v574.card.w + v583,
					["y"] = v574.card.y + v574.card.h - v582.h,
					["w"] = v582.w,
					["h"] = v582.h
				}
				local v585 = v584.x + v584.w > v574.w and {
					["x"] = v582.x,
					["y"] = v574.hint.y - v582.h - v_u_41.keys.gap,
					["w"] = v582.w,
					["h"] = v582.h
				} or v584
				local function v591() -- name: pressEquip
					-- upvalues: (ref) v_u_159, (ref) v_u_16, (copy) v_u_575, (ref) p_u_84, (ref) v_u_139
					if v_u_159 ~= nil then
						local v586 = v_u_16.equipKey
						local v587 = v_u_575
						local v588
						if p_u_84.equipped then
							v588 = p_u_84.equipped()
						else
							v588 = nil
						end
						if v586(v587, v588).enabled then
							local v589 = v_u_139
							table.insert(v589, "EquipKey")
							local v590 = p_u_84.equip
							if v590 then
								v590(v_u_575)
							end
							return
						end
					end
				end
				local v592 = v_u_22.new(v_u_90, "", v591, {
					["style"] = "Primary"
				})
				v_u_160 = v591
				v592.frame.Name = "EquipKey"
				v592.frame.Position = UDim2.fromOffset(v585.x, v585.y)
				v592.frame.Size = UDim2.fromOffset(v585.w, v585.h)
				v592.frame.ZIndex = 92
				for _, v593 in v592.frame:GetDescendants() do
					if not v593:IsA("GuiObject") then
						continue
					end
					v593.ZIndex = 92
				end
				v_u_159 = v592
				local v594 = v_u_159
				local v595 = v_u_107.equip
				if v594 ~= nil then
					if v595 == nil then
						return
					end
					local v596 = p_u_84.equipped
					local v597 = v_u_16.equipKey
					local v598
					if v596 then
						v598 = v596()
					else
						v598 = nil
					end
					local v599 = v597(v595, v598)
					v594.setLabel(v599.text)
					v594.setEnabled(v599.enabled)
				end
			end
		else
			return
		end
	end
	local v_u_601 = nil
	local function v_u_624() -- name: burst
		-- upvalues: (ref) v_u_108, (ref) v_u_97, (ref) v_u_92, (ref) v_u_110, (copy) v_u_486, (ref) v_u_21, (copy) v_u_165, (ref) v_u_7, (ref) v_u_100, (ref) v_u_101, (ref) v_u_148, (ref) v_u_117, (ref) v_u_118, (ref) v_u_99, (ref) v_u_41, (ref) v_u_14, (copy) v_u_191, (copy) v_u_498, (copy) v_u_241, (ref) v_u_57, (copy) v_u_217, (ref) v_u_146, (copy) v_u_270, (copy) v_u_508, (ref) v_u_571
		local v602 = v_u_108
		local v603 = v_u_97
		if v602 ~= nil and v603 ~= nil then
			v_u_92 = "burst"
			v_u_110 = 0
			v_u_486()
			v_u_21.hold("opening", true)
			v_u_165(v_u_7.burst(v_u_100, v_u_101))
			local v604 = v_u_148
			if v604 then
				v604.setIdle(false)
				v_u_117 = 0
				v_u_118 = -1
				if v_u_99 == "plain" then
					v604.setOpen(true)
				else
					v604.at("open", 0)
				end
			end
			if v_u_99 == "full" then
				local v605 = v_u_41.burstLook[v_u_101 == "crate" and "crate" or v_u_100] or {}
				local v606 = Color3.fromHex(v605.color or v_u_14.look(v_u_100, v_u_101).color)
				local v607 = v603.ready.w
				local v608 = v_u_41.bloom
				local v609 = v_u_191
				local v610 = v_u_498
				local v611 = v608.discs
				local v612 = v607 * v608.from
				local v613 = v603.w
				local v614 = v603.h
				v609(v610, v606, v611, v612, math.max(v613, v614) * v608.to, v605.alpha or v608.alpha, v608.bloomS, 81)
				v_u_241(v_u_498, v606:Lerp(v_u_57, 0.3), v_u_41.ringW, v607 * 0.6, v607 * 2.8, v_u_41.burstS, 82, "BurstRing")
				v_u_217(v_u_498, v606:Lerp(v_u_57, 0.35), v605.rays or v_u_41.rays, v_u_41.rayW[1], v_u_41.rayW[2], v_u_41.rayReach[1], v_u_41.rayReach[2], v607, v_u_41.burstS + 0.15, 82, 25)
				local v615 = v_u_146
				local v616, v617
				if v615 then
					v616 = v615.Position.X.Offset
					v617 = v615.Position.Y.Offset
				else
					local v618 = v_u_97
					if v618 then
						local v619 = v618.ready
						v616 = v619.x + v619.w / 2
						v617 = v619.y + v619.h / 2
					else
						v616 = 0
						v617 = 0
					end
				end
				v_u_270(v616, v617, { v606, v_u_57, v606:Lerp(v_u_57, 0.5) }, v605.sparks or v_u_41.sparks, v607, v_u_41.burstS + 0.3, 84)
			end
			if v602.burstS <= 0 then
				local v620 = v603.deal
				local v621 = v_u_146
				if v621 ~= nil then
					local v622 = v620.x + v620.w / 2
					local v623 = v620.y + v620.h / 2
					v621.Position = UDim2.fromOffset(v622, v623)
					v621.Size = UDim2.fromOffset(v620.w * 1, v620.h * 1)
					v621.Rotation = 0
				end
				v_u_508(v602.total)
				v_u_571(1)
			end
		end
	end
	v_u_571 = function(p625, p626)
		-- upvalues: (ref) v_u_108, (ref) v_u_97, (ref) v_u_601, (ref) v_u_92, (ref) v_u_120, (copy) v_u_486, (ref) v_u_121, (ref) v_u_122, (ref) v_u_123, (ref) v_u_124, (ref) v_u_125, (ref) v_u_126, (ref) v_u_127, (ref) v_u_128, (ref) v_u_129, (ref) v_u_130, (ref) v_u_131, (ref) v_u_132, (ref) v_u_133, (ref) v_u_134, (ref) v_u_135, (ref) v_u_21, (ref) v_u_142, (ref) v_u_31, (copy) v_u_90, (ref) v_u_99, (copy) v_u_300, (ref) v_u_8, (ref) v_u_36, (copy) v_u_304, (ref) v_u_151, (ref) v_u_154, (ref) v_u_155, (ref) v_u_156, (ref) v_u_157, (ref) v_u_153, (ref) v_u_29, (ref) v_u_41, (ref) v_u_94, (ref) v_u_56, (ref) v_u_37, (ref) v_u_38, (ref) v_u_146, (copy) v_u_508, (ref) v_u_12, (ref) v_u_572
		local v627 = v_u_108
		local v628 = v_u_97
		if v627 == nil or v628 == nil then
			return
		else
			local v629 = v627.stacks[p625]
			if v629 == nil then
				v_u_601()
			else
				v_u_92 = "reveal"
				if v_u_120 == 0 then
					v_u_486()
				end
				v_u_120 = p625
				v_u_121 = 0
				v_u_122 = nil
				v_u_123 = false
				v_u_124 = false
				v_u_125 = false
				v_u_126 = false
				v_u_127 = false
				v_u_128 = 0
				v_u_129 = 0
				v_u_130 = nil
				v_u_131 = nil
				v_u_132 = 0
				v_u_133 = -1
				v_u_134 = nil
				v_u_135 = nil
				v_u_21.hold("opening", true)
				local v630 = v_u_142
				if v630 then
					v630.Text = ""
					v630.TextTransparency = 0
				end
				local v631 = v_u_31.new(v_u_90, {
					["role"] = nil,
					["rarity"] = nil,
					["w"] = nil,
					["h"] = nil,
					["z"] = 87,
					["motion"] = nil,
					["role"] = v629.role,
					["rarity"] = v629.rarity,
					["w"] = v628.card.w,
					["h"] = v628.card.h,
					["motion"] = v_u_99
				})
				v631.setFace(v_u_99 == "plain")
				if v_u_99 == "plain" then
					v_u_304()
				else
					local v632 = v_u_300()
					v632.rarity = v629.rarity
					local v633 = v629.rarity
					local v634 = v_u_8.ui.rarity
					if v634 then
						v634 = v_u_8.ui.rarity[v633]
					end
					v632.color = Color3.fromHex(not v634 and "#A9B0B8" or v634.color)
					local v635
					if v629.rarity == "LIMITED" then
						v635 = v_u_36.pink
					else
						v635 = nil
					end
					v632.alt = v635
				end
				v631.setCount(0)
				v631.setBar(v629.from.have, v629.from.need, v629.from.level, v629.from.level <= 0)
				v631.setLevel(v629.from.level)
				local v636 = v628.card
				local v637 = v636.x + v636.w / 2
				local v638 = v636.y + v636.h / 2
				v631.place(v637, v638)
				v_u_151 = v631
				local v639 = v_u_154
				if v639 then
					v_u_154 = nil
					v_u_155 = nil
					v_u_156 = nil
					v639:Destroy()
				end
				v_u_157 = -1
				if v629.big then
					if v_u_153 == nil then
						local v640 = v_u_29.new
						local v641 = v_u_90
						local v642 = 88
						local v643
						if v_u_99 == "light" then
							v643 = v_u_41.light.live
						else
							v643 = v_u_41.pour.live
						end
						local v644 = v640(v641, v642, v643, 86)
						v_u_94:Add(v644.destroy)
						v_u_153 = v644
					end
					local v645 = v_u_153
					if v645 then
						v645.dress(v629.role, v_u_56(v629.rarity))
					end
					local v646 = v_u_41.counter
					local v647 = v646.min
					local v648 = v646.size * v628.cardScale
					local v649 = math.floor(v648)
					local v650 = math.max(v647, v649)
					local v651 = v628.card.x + v628.card.w
					local v652 = v650 * 3
					local v653 = v628.w - v651 - v_u_41.gap
					local v654 = math.max(v652, v653)
					local v655 = v_u_37.label
					local v656 = {
						["Name"] = "Counter",
						["Parent"] = nil,
						["Text"] = "",
						["Size"] = nil,
						["Color"] = nil,
						["XAlign"] = nil,
						["AnchorPoint"] = nil,
						["Position"] = nil,
						["Box"] = nil,
						["ZIndex"] = 89,
						["Visible"] = false,
						["Parent"] = v_u_90,
						["Size"] = v650
					}
					local v657 = v629.rarity
					local v658 = v_u_8.ui.rarity
					if v658 then
						v658 = v_u_8.ui.rarity[v657]
					end
					v656.Color = Color3.fromHex(not v658 and "#A9B0B8" or v658.color)
					v656.XAlign = Enum.TextXAlignment.Center
					v656.AnchorPoint = Vector2.new(0.5, 0.5)
					local v659 = UDim2.fromOffset
					local v660 = v651 + v_u_41.gap + v654 / 2
					local v661 = v628.w - v650 * 1.5
					v656.Position = v659(math.min(v660, v661), v638)
					local v662 = UDim2.fromOffset
					local v663 = v650 * 1.3
					v656.Box = v662(v654, (math.ceil(v663)))
					local v664 = v655(v656)
					local v665 = Instance.new("UIStroke")
					v665.Color = v_u_38.Color.Soot
					v665.Thickness = 4
					v665.Parent = v664
					local v666 = Instance.new("UIScale")
					v666.Parent = v664
					v_u_154 = v664
					v_u_155 = v666
					v_u_156 = v665
				end
				local v667 = v628.deal
				local v668 = v_u_146
				if v668 ~= nil then
					local v669 = v667.x + v667.w / 2
					local v670 = v667.y + v667.h / 2
					v668.Position = UDim2.fromOffset(v669, v670)
					v668.Size = UDim2.fromOffset(v667.w * 1, v667.h * 1)
					v668.Rotation = 0
				end
				v_u_508(v_u_12.left(v627, p625, 0))
				if not p626 then
					v_u_572()
				end
			end
		end
	end
	local function v_u_687(p671, p672) -- name: momentSound
		-- upvalues: (ref) v_u_43, (copy) v_u_138, (ref) v_u_35, (copy) v_u_165, (ref) v_u_7, (ref) v_u_12, (ref) v_u_97, (ref) v_u_99, (ref) v_u_41, (ref) v_u_31, (copy) v_u_191, (copy) v_u_217, (ref) v_u_57, (copy) v_u_241
		local v673 = p671.steps[p672]
		if v673.max then
			local v674 = v_u_43.levelUpBig
			if v674 ~= nil and v674 ~= "" then
				local v675 = v_u_138
				table.insert(v675, v674)
				if #v_u_138 > 32 then
					table.remove(v_u_138, 1)
				end
				v_u_35.ui(v674, nil)
			end
		elseif v673.kind == "unlock" then
			local v676 = v_u_43.unlock
			if v676 ~= nil and v676 ~= "" then
				local v677 = v_u_138
				table.insert(v677, v676)
				if #v_u_138 > 32 then
					table.remove(v_u_138, 1)
				end
				v_u_35.ui(v676, nil)
			end
		else
			v_u_165(v_u_7.levelUp(v673.special), v_u_12.levelPitch(v_u_12.levelIndex(p671, p672)))
		end
		local v678 = v_u_97
		local v679 = v673 ~= nil and (v673.max and "max" or (v673.kind == "unlock" and "unlock" or "level")) or nil
		if v_u_99 == "full" and (v678 and v679) then
			local v680 = v_u_41.moment
			local v681 = v_u_31.tint(v679)
			local v682 = v678.card
			local v_u_683 = v682.x + v682.w / 2
			local v_u_684 = v682.y + v682.h / 2
			local function v685() -- name: at
				-- upvalues: (copy) v_u_683, (copy) v_u_684
				return v_u_683, v_u_684
			end
			local v686 = v678.card.h
			v_u_191(v685, v681, v680.discs, v686 * 0.6, v686 * v680.reach * 2, v_u_41.bloom.alpha, v680.fxS, 85)
			v_u_217(v685, v681:Lerp(v_u_57, 0.25), v680.rays, v680.rayW, v680.rayW * 0.4, 0.8, v680.reach, v686, v680.fxS, 85, 30)
			v_u_241(v685, v681, 10, v686 * 0.7, v686 * 2, v680.fxS * 0.7, 85, "MomentRing")
		end
	end
	v_u_572 = function()
		-- upvalues: (ref) v_u_108, (ref) v_u_97, (ref) v_u_151, (ref) v_u_120, (ref) v_u_12, (ref) v_u_121, (ref) v_u_8, (ref) v_u_130, (copy) v_u_88, (ref) v_u_41, (ref) v_u_99, (ref) v_u_6, (ref) v_u_131, (ref) v_u_123, (ref) v_u_43, (copy) v_u_138, (ref) v_u_35, (ref) v_u_125, (ref) v_u_7, (ref) v_u_136, (copy) v_u_165, (copy) v_u_389, (ref) v_u_124, (ref) v_u_132, (ref) v_u_133, (ref) v_u_128, (copy) v_u_687, (ref) v_u_129, (ref) v_u_134, (ref) v_u_154, (ref) v_u_14, (ref) v_u_157, (ref) v_u_122, (ref) v_u_155, (ref) v_u_156, (ref) v_u_153, (ref) v_u_126, (ref) v_u_31, (ref) v_u_29, (copy) v_u_90, (ref) v_u_94, (copy) v_u_161, (copy) v_u_600, (ref) v_u_42, (ref) v_u_142, (copy) v_u_508
		local v688 = v_u_108
		local v689 = v_u_97
		local v690 = v_u_151
		if v688 == nil or (v689 == nil or v690 == nil) then
			return
		else
			local v691 = v688.stacks[v_u_120]
			local v692 = v_u_12.beat(v691, v_u_121)
			local v693 = v689.card
			local v_u_694 = v693.x + v693.w / 2
			local v_u_695 = v693.y + v693.h / 2
			local v696 = v689.mouth
			local v697 = v691.rarity
			local v698 = v_u_8.ui.rarity
			if v698 then
				v698 = v_u_8.ui.rarity[v697]
			end
			local v699 = Color3.fromHex(not v698 and "#A9B0B8" or v698.color)
			local v700 = v_u_130
			v_u_130 = nil
			v_u_88.BackgroundTransparency = v_u_41.dim
			local v701
			if v_u_99 == "plain" then
				v701 = nil
			else
				v701 = v_u_6.at(v691, v_u_121, v_u_99, {
					["mx"] = v696.x - v_u_694,
					["my"] = v696.y - v_u_695,
					["w"] = v689.card.w,
					["h"] = v689.card.h
				})
			end
			v_u_131 = v701
			if v701 then
				v690.place(v_u_694 + v701.dx, v_u_695 + v701.dy)
				v690.scale.Scale = v701.scale
				v690.root.Rotation = v701.rotation
				v690.setFlip(v701.flip)
				v690.setFace(v701.face)
				v690.white(v701.white)
				v690.shine(v701.shine)
			else
				v690.place(v_u_694, v_u_695)
				v690.scale.Scale = 1
				v690.root.Rotation = 0
				v690.setFlip(1)
				v690.setFace(v692.beat ~= "emerge")
				v690.white(0)
				v690.shine(nil)
			end
			if v692.beat == "emerge" then
				if not v_u_123 then
					v_u_123 = true
					local v702 = v_u_43.deal
					if v702 ~= nil and v702 ~= "" then
						local v703 = v_u_138
						table.insert(v703, v702)
						if #v_u_138 > 32 then
							table.remove(v_u_138, 1)
						end
						v_u_35.ui(v702, nil)
					end
				end
				if v692.holding then
					local v704 = v691.rarity
					if v704 == "LEGENDARY" and true or v704 == "LIMITED" then
						v_u_88.BackgroundTransparency = v_u_41.darkDim
					end
				end
				if not v_u_125 and v_u_121 >= v691.emergeS - (v_u_43.buildS or 1.25) then
					v_u_125 = true
					local v705 = v691.rarity
					local v706 = (v705 == "LEGENDARY" and true or v705 == "LIMITED") and v_u_7.buildUp(v691.holdS)
					if v706 then
						local v707 = v_u_165
						local v708 = v691.rarity
						local v709 = v_u_43.rarityPitch
						local v710
						if type(v709) == "table" then
							v710 = v709[v708]
						else
							v710 = nil
						end
						v_u_136 = v707(v706, v710)
					end
				end
				if v701 then
					v_u_389(v701, v691, v690, v_u_694, v_u_695)
				end
			else
				if not v_u_124 and (v692.beat ~= "flip" or v692.u >= 0.5) then
					v_u_124 = true
					local v711 = v_u_136
					if v711 then
						v_u_136 = nil
						v_u_35.stop(v711, v_u_43.buildStopS or 0.15)
					end
					local v712 = v_u_165
					local v713 = (v_u_43.rarity or {})[v691.rarity]
					local v714 = v691.rarity
					local v715 = v_u_43.rarityPitch
					local v716
					if type(v715) == "table" then
						v716 = v715[v714]
					else
						v716 = nil
					end
					v712(v713, v716)
				end
				v690.setCount(v692.count)
				local v717 = v692.step
				v690.setBar(v692.have, v692.need, v692.level, v692.locked, v692.full, v700)
				local v718 = v690.setLevel
				local v719 = v692.level
				local v720
				if v701 then
					v720 = v701.turn
				else
					v720 = nil
				end
				v718(v719, v720)
				if v_u_132 < v692.landed then
					v_u_132 = v692.landed
					if v_u_133 < 0 or v_u_121 - v_u_133 >= v_u_41.tick.cooldownS then
						v_u_133 = v_u_121
						local v721 = v_u_43.count
						local v722 = v_u_165
						local v723
						if v721 then
							v723 = v721.name
						else
							v723 = nil
						end
						v722(v723, v_u_7.tickPitch(v692.tickShare, v691.big))
					end
				end
				if v_u_99 == "plain" then
					while v_u_128 < #v691.steps and v_u_121 >= v691.steps[v_u_128 + 1].startW - 1e-9 do
						v_u_128 = v_u_128 + 1
						v_u_687(v691, v_u_128)
					end
				else
					while v_u_129 < v692.started do
						v_u_129 = v_u_129 + 1
						local v724 = v691.steps[v_u_129]
						if not v724 or (v724.kind ~= "unlock" or v_u_6.lead(v724, v_u_99) <= 0) then
							continue
						end
						v_u_165(v_u_43.deal, 1.25)
					end
					local v725
					if v701 then
						v725 = v701.hits
					else
						v725 = v692.started
					end
					while v_u_128 < v725 do
						v_u_128 = v_u_128 + 1
						v_u_687(v691, v_u_128)
					end
				end
				local v726 = v_u_134
				if v726 then
					v690.setStamp(v726.kind, v726.more, 1, v726.level)
				elseif v_u_99 == "plain" then
					local v727 = v691.steps[v_u_128]
					local v728 = v690.setStamp
					local v729 = v727 ~= nil and (v727.max and "max" or (v727.kind == "unlock" and "unlock" or "level")) or nil
					local v730 = not v727 and 0 or v727.fold
					local v731 = 1
					local v732
					if v727 then
						v732 = v727.level
					else
						v732 = nil
					end
					v728(v729, v730, v731, v732)
				elseif v692.beat == "moment" and (v717 and (v701 and v701.slam)) then
					v690.setStamp(v717 ~= nil and (v717.max and "max" or (v717.kind == "unlock" and "unlock" or "level")) or nil, v717.fold, v701.slam, v717.level)
				elseif v692.beat == "rest" and (v717 and v692.since < 0.2) then
					v690.setStamp(v717 ~= nil and (v717.max and "max" or (v717.kind == "unlock" and "unlock" or "level")) or nil, v717.fold, 1, v717.level)
				else
					v690.setStamp(nil)
				end
				if v692.beat == "rest" then
					local v733, v734 = v_u_12.ribbon(v691)
					v690.setRibbon(v733, v734)
				else
					v690.setRibbon(nil)
				end
				local v735 = v_u_154
				if v735 then
					local v736 = v_u_41.counter
					local v737
					if v691.count > 0 then
						local v738 = v692.count / v691.count
						v737 = math.clamp(v738, 0, 1)
					else
						v737 = 1
					end
					local v739 = v692.beat == "count" and true or v692.beat == "moment"
					if (v739 or v692.beat == "rest") and v692.count > 0 then
						v735.Visible = true
						v735.Text = v_u_14.countText(v692.count)
						if v692.landed > 0 and (v_u_157 < 0 or v_u_121 - v_u_157 >= v736.popS) and v739 then
							v_u_157 = v_u_121
						end
						local v740
						if v_u_157 >= 0 then
							local v741 = v_u_121 - v_u_157
							local v742 = v736.popS
							local v743 = v741 / math.max(v742, 1e-6)
							v740 = math.clamp(v743, 0, 1)
						else
							v740 = 1
						end
						local v744
						if v692.beat == "rest" then
							local v745 = v_u_121 - (v_u_122 or v_u_121)
							local v746 = v745 - 0.15
							local v747 = v736.fadeS
							local v748 = v746 / math.max(v747, 1e-6)
							v744 = math.clamp(v748, 0, 1)
							local v749 = v736.popS * 2
							local v750 = v745 / math.max(v749, 1e-6)
							v740 = math.clamp(v750, 0, 1)
						else
							v744 = 0
						end
						local v751 = v_u_155
						if v751 then
							local v752 = v737 * 0.25 + 1
							local v753
							if v692.beat == "rest" then
								v753 = v736.pop + 0.1
							else
								v753 = v736.pop
							end
							local v754 = 1 - math.clamp(v740, 0, 1)
							local v755 = 1 - v754 * v754 * v754
							v751.Scale = v752 * (v753 + (1 - v753) * v755)
						end
						v735.TextTransparency = v744
						local v756 = v_u_156
						if v756 then
							v756.Transparency = v744
						end
					else
						v735.Visible = false
					end
				end
				local v757 = v_u_153
				if v757 then
					if v691.big and (v692.beat == "count" or v692.beat == "moment") then
						local v758
						if v692.cut >= 0 then
							v758 = v692.cut
						else
							v758 = nil
						end
						local v759 = v_u_12.inAir(v691, v692.clock, v758)
						for v760, v761 in v759 do
							local v762, v763 = v_u_12.arc(v696, {
								["x"] = v_u_694,
								["y"] = v_u_695
							}, v761.s, v761.lane)
							v757.place(v760, v762, v763, v699, v761.s)
						end
						v757.hide(#v759 + 1)
					else
						v757.hide(1)
					end
					if v691.big then
						local v764
						if v691.count > 0 then
							local v765 = v692.count / v691.count
							v764 = math.clamp(v765, 0, 1)
						else
							v764 = 1
						end
						local v766 = v757.pile
						local v767 = v764 * v_u_41.pile.most - 1e-9
						v766(math.ceil(v767), v_u_694, v_u_695, v689.card.w, v689.card.h, v699)
					else
						v757.pile(0, v_u_694, v_u_695, v689.card.w, v689.card.h, v699)
					end
				end
				if v692.beat == "rest" then
					if v_u_122 == nil then
						v_u_122 = v_u_121
					end
					if not v_u_126 then
						v_u_126 = true
						v_u_165(v_u_7.countEnd(v691.count))
						local v768 = v_u_31.countScale(v690)
						if v768 and v_u_99 ~= "plain" then
							v768.Scale = v691.big and 1.2 or 1.08
						end
						if v691.big and v_u_99 == "full" then
							local v_u_769 = v_u_41.shower
							for v770 = 1, v_u_769.n do
								local v_u_771 = v_u_29.mini(v_u_90, 86, v_u_41.mini.w, v_u_41.mini.h)
								v_u_771.dress(v691.role, v699)
								local v_u_772 = v_u_771.frame
								v_u_772.Name = "Shower"
								v_u_772.Visible = true
								local v773 = v770 * 137.508
								local v_u_774 = math.rad(v773)
								local v775 = v689.card.h
								local v776 = v_u_769.reach[1]
								local v777 = v_u_769.reach[2]
								local v778 = v770 * 7 % v_u_769.n / v_u_769.n
								local v_u_779 = v775 * (v776 + (v777 - v776) * v778)
								local v_u_780 = (v770 % 2 == 0 and -1 or 1) * (v_u_769.spin + v_u_769.spinStep * (v770 % 5))
								local v781 = v_u_769.s
								local function v787(p782)
									-- upvalues: (copy) v_u_772, (copy) v_u_694, (copy) v_u_774, (copy) v_u_779, (copy) v_u_695, (copy) v_u_769, (copy) v_u_780, (copy) v_u_771
									local v783 = 1 - math.clamp(p782, 0, 1)
									local v784 = 1 - v783 * v783 * v783
									local v785 = v_u_774
									local v786 = v_u_774
									v_u_772.Position = UDim2.fromOffset(v_u_694 + math.sin(v785) * v_u_779 * v784, v_u_695 - math.cos(v786) * v_u_779 * v784 + v_u_769.fall * p782 * p782)
									v_u_772.Rotation = v_u_780 * p782
									v_u_771.fade(p782 * p782)
								end
								v_u_94:Add(v_u_772)
								local v788 = v_u_161
								table.insert(v788, {
									["frame"] = nil,
									["t"] = 0,
									["dur"] = nil,
									["step"] = nil,
									["frame"] = v_u_772,
									["dur"] = v781,
									["step"] = v787
								})
								v787(0)
							end
						end
					end
					local v789 = v_u_31.countScale(v690)
					if v789 then
						local v790 = v789.Scale - 0.02
						v789.Scale = math.max(1, v790)
					end
					v_u_600(v691)
					local v791 = v_u_121 - (v_u_122 or v_u_121)
					if v_u_41.idleHintS <= v791 then
						local v792 = v_u_42.tap
						local v793 = v_u_142
						if v793 then
							v793.Text = v792
							v793.TextTransparency = 0
						end
						local v794 = v_u_142
						if v794 and v_u_99 ~= "plain" then
							local v795 = (v791 - v_u_41.idleHintS) * 2 * 3.141592653589793 / 0.8
							v794.TextTransparency = math.cos(v795) * 0.325 + 0.325
						end
					end
				end
				if v701 then
					v_u_389(v701, v691, v690, v_u_694, v_u_695)
				end
				v_u_508(v_u_12.left(v688, v_u_120, v692.count))
			end
		end
	end
	v_u_601 = function(p796)
		-- upvalues: (ref) v_u_108, (ref) v_u_136, (ref) v_u_35, (ref) v_u_43, (ref) v_u_92, (ref) v_u_110, (ref) v_u_154, (ref) v_u_155, (ref) v_u_156, (ref) v_u_157, (ref) v_u_159, (ref) v_u_160, (ref) v_u_151, (ref) v_u_153, (copy) v_u_304, (ref) v_u_131, (ref) v_u_152, (copy) v_u_161, (ref) v_u_146, (ref) v_u_149, (copy) v_u_88, (ref) v_u_41, (ref) v_u_21, (ref) v_u_97, (ref) v_u_98, (ref) v_u_32, (ref) v_u_38, (ref) v_u_13, (copy) v_u_486, (copy) v_u_158, (ref) v_u_31, (copy) v_u_90, (ref) v_u_99, (ref) v_u_12, (copy) v_u_138
		local v797 = v_u_108
		if v797 ~= nil then
			local v798 = v_u_136
			if v798 then
				v_u_136 = nil
				v_u_35.stop(v798, v_u_43.buildStopS or 0.15)
			end
			v_u_92 = "summary"
			if not p796 then
				v_u_110 = 0
			end
			local v799 = v_u_154
			if v799 then
				v_u_154 = nil
				v_u_155 = nil
				v_u_156 = nil
				v799:Destroy()
			end
			v_u_157 = -1
			local v800 = v_u_159
			v_u_160 = nil
			if v800 then
				v_u_159 = nil
				v800.destroy()
			end
			local v801 = v_u_151
			if v801 then
				v_u_151 = nil
				v801.destroy()
			end
			local v802 = v_u_153
			if v802 then
				v802.hide(1)
			end
			v_u_304()
			v_u_131 = nil
			local v803 = v_u_152
			if v803 then
				v_u_152 = nil
				v803.card.destroy()
			end
			for _, v804 in v_u_161 do
				v804.frame:Destroy()
			end
			local v805 = v_u_161
			table.clear(v805)
			local v806 = v_u_146
			if v806 then
				v806.Visible = false
			end
			local v807 = v_u_149
			if v807 then
				v807.Visible = false
			end
			v_u_88.BackgroundTransparency = v_u_41.dim
			v_u_21.hold("opening", false)
			local v808 = #v797.stacks
			local v809 = v_u_98
			local v810 = v_u_21.bottom
			v_u_98 = math.max(v809, v810())
			local v811 = v_u_32.canvas()
			local v812 = v_u_32.insets()
			local v813 = v_u_38.Space.Edge
			local v814 = v811.X - v812.left - v812.right - v813 * 2
			local v815 = v811.Y - v812.top - v812.bottom - v813 * 2
			v_u_97 = v_u_13.layout(v814, v815, v808, v_u_98)
			v_u_486()
			for _, v816 in v_u_158 do
				v816.destroy()
			end
			local v817 = v_u_158
			table.clear(v817)
			local v818 = v_u_97
			for v819, v820 in v797.stacks do
				local v821 = v818.summary[v819]
				local v822 = v_u_31.new(v_u_90, {
					["role"] = nil,
					["rarity"] = nil,
					["w"] = nil,
					["h"] = nil,
					["z"] = 85,
					["motion"] = nil,
					["tile"] = true,
					["role"] = v820.role,
					["rarity"] = v820.rarity,
					["w"] = v821.w,
					["h"] = v821.h,
					["motion"] = v_u_99
				})
				v822.root.Name = ("Stack%*"):format(v819)
				v822.setFace(true)
				v822.setCount(v820.count)
				v822.setBar(v820.to.have, v820.to.need, v820.to.level, v820.to.level <= 0)
				v822.setLevel(v820.to.level)
				local v823, v824 = v_u_12.ribbon(v820)
				v822.setRibbon(v823, v824)
				local v825 = v821.x + v821.w / 2
				local v826 = v821.y + v821.h / 2
				v822.place(v825, v826)
				v822.scale.Scale = (v_u_99 == "plain" or p796) and 1 or 0
				local v827 = v_u_158
				table.insert(v827, v822)
			end
			if not p796 then
				local v828 = v_u_43.summary
				if v828 ~= nil then
					if v828 == "" then
						return
					end
					local v829 = v_u_138
					table.insert(v829, v828)
					if #v_u_138 > 32 then
						table.remove(v_u_138, 1)
					end
					v_u_35.ui(v828, nil)
				end
			end
		end
	end
	local function v_u_843() -- name: nextCard
		-- upvalues: (ref) v_u_108, (ref) v_u_151, (ref) v_u_120, (ref) v_u_128, (ref) v_u_12, (ref) v_u_43, (copy) v_u_138, (ref) v_u_35, (copy) v_u_165, (ref) v_u_7, (ref) v_u_137, (ref) v_u_99, (ref) v_u_152, (ref) v_u_154, (ref) v_u_155, (ref) v_u_156, (ref) v_u_157, (ref) v_u_159, (ref) v_u_160, (ref) v_u_153, (copy) v_u_304, (ref) v_u_131, (ref) v_u_601, (ref) v_u_571
		local v830 = v_u_108
		local v831 = v_u_151
		if v830 == nil then
			return
		else
			local v832 = v830.stacks[v_u_120]
			if v832 and v_u_128 < #v832.steps then
				local v833 = v_u_12.unheard(v832, v_u_128)
				if v833.sound == "max" then
					local v834 = v_u_43.levelUpBig
					if v834 ~= nil and v834 ~= "" then
						local v835 = v_u_138
						table.insert(v835, v834)
						if #v_u_138 > 32 then
							table.remove(v_u_138, 1)
						end
						v_u_35.ui(v834, nil)
					end
				elseif v833.sound == "level" then
					v_u_165(v_u_7.levelUp(v833.special))
				elseif v833.sound == "unlock" then
					local v836 = v_u_43.unlock
					if v836 ~= nil and v836 ~= "" then
						local v837 = v_u_138
						table.insert(v837, v836)
						if #v_u_138 > 32 then
							table.remove(v_u_138, 1)
						end
						v_u_35.ui(v836, nil)
					end
				end
				v_u_128 = #v832.steps
			end
			v_u_137 = v_u_137 + 1
			v_u_165(v_u_43.knock, v_u_7.knockPitch(v_u_137))
			if v831 and v_u_99 ~= "plain" then
				local v838 = v_u_152
				if v838 then
					v838.card.destroy()
				end
				v_u_152 = {
					["card"] = nil,
					["t"] = 0,
					["card"] = v831
				}
				v_u_151 = nil
			else
				local v839 = v_u_154
				if v839 then
					v_u_154 = nil
					v_u_155 = nil
					v_u_156 = nil
					v839:Destroy()
				end
				v_u_157 = -1
				local v840 = v_u_159
				v_u_160 = nil
				if v840 then
					v_u_159 = nil
					v840.destroy()
				end
				local v841 = v_u_151
				if v841 then
					v_u_151 = nil
					v841.destroy()
				end
				local v842 = v_u_153
				if v842 then
					v842.hide(1)
				end
				v_u_304()
				v_u_131 = nil
			end
			if v_u_120 >= #v830.stacks then
				v_u_601()
			else
				v_u_571(v_u_120 + 1)
			end
		end
	end
	local function v_u_863() -- name: finishCard
		-- upvalues: (ref) v_u_108, (ref) v_u_120, (ref) v_u_12, (ref) v_u_121, (ref) v_u_136, (ref) v_u_35, (ref) v_u_43, (ref) v_u_124, (copy) v_u_165, (ref) v_u_123, (ref) v_u_125, (copy) v_u_138, (ref) v_u_7, (ref) v_u_128, (ref) v_u_129, (ref) v_u_134, (ref) v_u_135, (ref) v_u_132, (ref) v_u_122, (ref) v_u_153, (ref) v_u_572
		local v844 = v_u_108
		if v844 ~= nil then
			local v845 = v844.stacks[v_u_120]
			local v846 = v_u_12.finish(v845, v_u_121)
			local v847 = v_u_136
			if v847 then
				v_u_136 = nil
				v_u_35.stop(v847, v_u_43.buildStopS or 0.15)
			end
			if not v_u_124 then
				v_u_124 = true
				local v848 = v_u_165
				local v849 = (v_u_43.rarity or {})[v845.rarity]
				local v850 = v845.rarity
				local v851 = v_u_43.rarityPitch
				local v852
				if type(v851) == "table" then
					v852 = v851[v850]
				else
					v852 = nil
				end
				v848(v849, v852)
			end
			v_u_123 = true
			v_u_125 = true
			if v846.sound == "max" then
				local v853 = v_u_43.levelUpBig
				if v853 ~= nil and v853 ~= "" then
					local v854 = v_u_138
					table.insert(v854, v853)
					if #v_u_138 > 32 then
						table.remove(v_u_138, 1)
					end
					v_u_35.ui(v853, nil)
				end
			elseif v846.sound == "level" then
				v_u_165(v_u_7.levelUp(v846.special))
			elseif v846.sound == "unlock" then
				local v855 = v_u_43.unlock
				if v855 ~= nil and v855 ~= "" then
					local v856 = v_u_138
					table.insert(v856, v855)
					if #v_u_138 > 32 then
						table.remove(v_u_138, 1)
					end
					v_u_35.ui(v855, nil)
				end
			end
			local v857 = #v845.steps
			local v858 = #v845.steps
			v_u_128 = v857
			v_u_129 = v858
			local v859 = v846.stamp
			local v860
			if v846.sound == nil then
				v860 = nil
			else
				v860 = {
					["kind"] = v859 ~= nil and (v859.max and "max" or (v859.kind == "unlock" and "unlock" or "level")) or nil,
					["more"] = v846.more
				}
				local v861
				if v859 then
					v861 = v859.level
				else
					v861 = nil
				end
				v860.level = v861
			end
			v_u_134 = v860
			v_u_135 = v846.hold
			v_u_121 = v845.endS
			v_u_132 = #v845.land
			v_u_122 = v_u_121
			local v862 = v_u_153
			if v862 then
				v862.hide(1)
			end
			v_u_572()
		end
	end
	local function v_u_874(p864, p865) -- name: resumeAt
		-- upvalues: (ref) v_u_108, (ref) v_u_154, (ref) v_u_155, (ref) v_u_156, (ref) v_u_157, (ref) v_u_159, (ref) v_u_160, (ref) v_u_151, (ref) v_u_153, (copy) v_u_304, (ref) v_u_131, (ref) v_u_571, (ref) v_u_121, (ref) v_u_12, (ref) v_u_123, (ref) v_u_125, (ref) v_u_124, (ref) v_u_126, (ref) v_u_128, (ref) v_u_99, (ref) v_u_6, (ref) v_u_129, (ref) v_u_132, (ref) v_u_122, (ref) v_u_572
		local v866 = v_u_108
		if v866 ~= nil and v866.stacks[p864] ~= nil then
			local v867 = v_u_154
			if v867 then
				v_u_154 = nil
				v_u_155 = nil
				v_u_156 = nil
				v867:Destroy()
			end
			v_u_157 = -1
			local v868 = v_u_159
			v_u_160 = nil
			if v868 then
				v_u_159 = nil
				v868.destroy()
			end
			local v869 = v_u_151
			if v869 then
				v_u_151 = nil
				v869.destroy()
			end
			local v870 = v_u_153
			if v870 then
				v870.hide(1)
			end
			v_u_304()
			v_u_131 = nil
			v_u_571(p864, true)
			local v871 = v866.stacks[p864]
			v_u_121 = math.max(0, p865)
			local v872 = v_u_12.beat(v871, v_u_121)
			v_u_123 = true
			v_u_125 = true
			v_u_124 = v_u_121 >= v871.emergeS + v871.flipS * 0.5
			v_u_126 = v872.beat == "rest"
			local v873
			if v_u_99 == "plain" then
				v873 = #v871.steps
			else
				v873 = v_u_6.hits(v871, v_u_121, v_u_99)
			end
			v_u_128 = v873
			v_u_129 = v872.started
			v_u_132 = v872.landed
			if v872.beat == "rest" then
				v_u_122 = v_u_121
			end
			v_u_572()
		end
	end
	v_u_402 = function()
		-- upvalues: (ref) v_u_108, (ref) v_u_92, (ref) v_u_109, (ref) v_u_136, (ref) v_u_35, (ref) v_u_43, (ref) v_u_120, (ref) v_u_12, (ref) v_u_121, (ref) v_u_128, (copy) v_u_138, (copy) v_u_165, (ref) v_u_7, (ref) v_u_601
		local v875 = v_u_108
		local v876
		if v_u_92 == "burst" then
			v876 = true
		elseif v_u_92 == "asking" then
			v876 = v_u_109 ~= nil
		else
			v876 = false
		end
		if v875 ~= nil and (v876 or v_u_92 == "reveal") then
			local v877 = v_u_136
			if v877 then
				v_u_136 = nil
				v_u_35.stop(v877, v_u_43.buildStopS or 0.15)
			end
			local v878 = v876 and 1 or v_u_120
			local v879 = v_u_12.skipped
			local v880 = v876 and 0 or v_u_121
			local v881
			if v876 then
				v881 = nil
			else
				v881 = v_u_128
			end
			local v882 = v879(v875, v878, v880, v881)
			if v882.max then
				local v883 = v_u_43.levelUpBig
				if v883 ~= nil and v883 ~= "" then
					local v884 = v_u_138
					table.insert(v884, v883)
					if #v_u_138 > 32 then
						table.remove(v_u_138, 1)
					end
					v_u_35.ui(v883, nil)
				end
			elseif v882.level then
				v_u_165(v_u_7.levelUp(v882.special))
			elseif v882.unlock then
				local v885 = v_u_43.unlock
				if v885 ~= nil and v885 ~= "" then
					local v886 = v_u_138
					table.insert(v886, v885)
					if #v_u_138 > 32 then
						table.remove(v_u_138, 1)
					end
					v_u_35.ui(v885, nil)
				end
			end
			v_u_601()
		end
	end
	local function v912(p887, p888) -- name: show
		-- upvalues: (ref) v_u_92, (ref) v_u_109, (ref) v_u_107, (ref) v_u_100, (ref) v_u_101, (ref) v_u_102, (ref) v_u_103, (ref) v_u_108, (ref) v_u_12, (ref) v_u_99, (ref) v_u_148, (ref) v_u_115, (ref) v_u_114, (ref) v_u_110, (ref) v_u_111, (ref) v_u_11, (copy) v_u_521, (ref) v_u_106, (ref) v_u_30, (ref) v_u_53, (ref) v_u_97, (ref) v_u_98, (ref) v_u_21, (ref) v_u_32, (ref) v_u_38, (ref) v_u_13, (copy) v_u_87, (ref) v_u_23, (copy) v_u_96, (copy) v_u_486, (copy) v_u_495, (ref) v_u_113, (ref) v_u_41, (ref) v_u_112, (ref) v_u_119, (ref) v_u_146
		if v_u_92 == "asking" then
			v_u_109 = {
				["data"] = p887,
				["ctx"] = p888
			}
			v_u_107 = p888
			local v889 = p887.tier
			local v890 = p887.source
			v_u_100 = v889
			v_u_101 = v890
			v_u_102 = p888.first
			local v891
			if p887.source == "match" then
				v891 = p888.played
			else
				v891 = nil
			end
			v_u_103 = v891
			v_u_108 = v_u_12.plan(p887, v_u_99)
			local v892 = v_u_148
			if v892 and v892.look() ~= (v_u_101 == "crate" and "crate" or v_u_100) then
				v892.set(v_u_100, v_u_101)
			end
			local v893 = v_u_114
			local v894 = v_u_110 - v_u_111
			local v895 = math.max(0, v894) + v_u_11.TIMES.crouchS
			v_u_115 = math.max(v893, v895)
		else
			v_u_521()
			v_u_92 = "asking"
			v_u_106 = false
			local v896 = p887.tier
			local v897 = p887.source
			v_u_100 = v896
			v_u_101 = v897
			v_u_102 = p888.first
			local v898
			if p887.source == "match" then
				v898 = p888.played
			else
				v898 = nil
			end
			v_u_103 = v898
			v_u_99 = v_u_12.motion(v_u_30.potato(), (v_u_53()))
			v_u_107 = p888
			v_u_108 = v_u_12.plan(p887, v_u_99)
			v_u_109 = {
				["data"] = p887,
				["ctx"] = p888
			}
			local v899 = v_u_98
			local v900 = v_u_21.bottom
			v_u_98 = math.max(v899, v900())
			local v901 = v_u_32.canvas()
			local v902 = v_u_32.insets()
			local v903 = v_u_38.Space.Edge
			local v904 = v901.X - v902.left - v902.right - v903 * 2
			local v905 = v901.Y - v902.top - v902.bottom - v903 * 2
			v_u_97 = v_u_13.layout(v904, v905, 0, v_u_98)
			v_u_87.Visible = true
			v_u_23.hide(v_u_96)
			v_u_486()
			v_u_495()
			v_u_113 = nil
			v_u_111 = v_u_99 == "plain" and 0 or v_u_41.dropS
			v_u_112 = v_u_99 ~= "plain" and "drop" or nil
			v_u_119 = v_u_99 == "plain"
			local v906 = v_u_97
			if v906 then
				local v907 = v906.ready
				local v908 = v_u_146
				if v908 ~= nil then
					local v909 = v907.x + v907.w / 2
					local v910 = v907.y + v907.h / 2
					v908.Position = UDim2.fromOffset(v909, v910)
					v908.Size = UDim2.fromOffset(v907.w * 1, v907.h * 1)
					v908.Rotation = 0
				end
			end
			local v911 = v_u_41.wind
			v_u_114 = v911[v_u_101 == "crate" and "crate" or v_u_100] or v911.worn
			v_u_115 = v_u_114
			v_u_21.hold("opening", true)
		end
	end
	local function v_u_1007(p913) -- name: step
		-- upvalues: (ref) v_u_92, (ref) v_u_97, (ref) v_u_44, (copy) v_u_161, (ref) v_u_152, (ref) v_u_41, (ref) v_u_117, (ref) v_u_146, (ref) v_u_148, (ref) v_u_99, (ref) v_u_11, (ref) v_u_30, (ref) v_u_118, (ref) v_u_121, (ref) v_u_127, (ref) v_u_130, (ref) v_u_572, (ref) v_u_110, (ref) v_u_111, (ref) v_u_113, (ref) v_u_68, (ref) v_u_119, (ref) v_u_43, (copy) v_u_138, (ref) v_u_35, (ref) v_u_112, (ref) v_u_147, (ref) v_u_142, (ref) v_u_12, (ref) v_u_114, (ref) v_u_116, (copy) v_u_165, (ref) v_u_109, (ref) v_u_115, (ref) v_u_106, (ref) v_u_42, (copy) v_u_624, (ref) v_u_108, (copy) v_u_508, (ref) v_u_571, (copy) v_u_158
		if v_u_92 == "closed" then
			return
		else
			local v914 = v_u_97
			if v914 == nil then
				return
			else
				local v915 = math.clamp(p913, 0, 0.25)
				local v916 = v_u_44
				for v917 = #v_u_161, 1, -1 do
					local v918 = v_u_161[v917]
					v918.t = v918.t + v915
					local v919 = v918.t
					local v920 = v918.dur
					local v921 = v919 / math.max(v920, 1e-6)
					local v922 = math.clamp(v921, 0, 1)
					v918.step(v922)
					if v922 < 1 then
						continue
					end
					v918.frame:Destroy()
					table.remove(v_u_161, v917)
				end
				local v923 = v_u_152
				if v923 then
					v923.t = v923.t + v915
					local v924 = v923.t / v_u_41.leaveS
					local v925 = math.clamp(v924, 0, 1)
					local v926 = v914.card
					local v927 = v926.x + v926.w / 2
					local v928 = v926.y + v926.h / 2
					v923.card.place(v927 + v914.stage.w * 0.25 * v925, v928)
					v923.card.scale.Scale = v925 * -0.55 + 1
					if v925 >= 1 then
						v_u_152 = nil
						v923.card.destroy()
					end
				end
				local v929 = v_u_117
				local v930 = v_u_146
				if v929 ~= nil and (v_u_92 == "burst" or v_u_92 == "reveal") and (v930 ~= nil and v930.Visible) then
					local v931
					if v916 == nil or v_u_92 ~= "burst" then
						v931 = v929 + v915
					else
						v931 = v916
					end
					v_u_117 = v931
					local v932 = v_u_148
					local v933 = v_u_41.chest.view
					if v932 and v_u_99 ~= "plain" then
						local v934 = v_u_11.TIMES.restS + 0.2 < v931
						local v935
						if v_u_99 == "full" then
							v935 = v_u_30.tier() == "High" and true or v_u_30.tier() == "Mid"
						else
							v935 = false
						end
						if not v934 or v935 and v931 - v_u_118 >= 1 / v933.holdHz then
							v_u_118 = v931
							v932.at("open", v931)
						end
					end
				end
				if v_u_92 == "reveal" then
					if v916 == nil then
						if not v_u_127 then
							v_u_121 = v_u_121 + v915
						end
					else
						v_u_121 = v916
					end
					v_u_130 = v915
					v_u_572()
					return
				else
					if v916 == nil then
						v916 = v_u_110 + v915
					end
					v_u_110 = v916
					if v_u_92 == "ready" or v_u_92 == "asking" then
						local v936 = v914.ready
						local v937 = v_u_110
						local v938 = 0
						local v939 = v_u_148
						local v940 = v_u_11.TIMES
						if v937 < v_u_111 then
							local v941 = v937 / v_u_111
							local v942 = v_u_113
							if v942 then
								local v943 = 1 - math.clamp(v941, 0, 1)
								v936 = v_u_68(v942, v936, 1 - v943 * v943 * v943)
								v938 = v938 - v941 * 160 * (1 - v941)
							else
								local v944 = 0.6 * v914.stage.h
								local v945 = 1 - math.clamp(v941, 0, 1)
								v938 = v938 - v944 * (1 - (1 - v945 * v945 * v945))
							end
							if v939 and v_u_99 ~= "plain" then
								local v946 = v_u_11.at(v939.look(), "drop", v941 * v940.land)
								v946.hop = 0
								v939.pose(v946)
							end
						else
							if not v_u_119 then
								v_u_119 = true
								local v947 = v_u_43.land
								if v947 ~= nil and v947 ~= "" then
									local v948 = v_u_138
									table.insert(v948, v947)
									if #v_u_138 > 32 then
										table.remove(v_u_138, 1)
									end
									v_u_35.ui(v947, nil)
								end
							end
							local v949 = v937 - v_u_111
							if v_u_92 == "ready" and v_u_99 ~= "plain" then
								local v950 = v_u_41.bob.units
								local v951 = v949 * 2 * 3.141592653589793 / v_u_41.bob.periodS
								v938 = v938 + v950 * math.sin(v951)
								if v939 then
									if v_u_112 == nil or v949 >= v940.settleS - v940.land then
										v939.at("idle", v949)
									else
										v939.at("drop", v940.land + v949)
									end
								end
							end
						end
						local v952 = v_u_147
						if v952 then
							local v953 = v_u_41.pulse
							local v954 = v937 - v_u_111
							local v955 = math.max(0, v954) * 2 * 3.141592653589793 / v953.periodS
							local v956 = 0.5 - math.cos(v955) * 0.5
							local v957
							if v_u_92 == "ready" and v_u_99 ~= "plain" then
								v957 = v_u_111 <= v937
							else
								v957 = false
							end
							v952.Scale = not v957 and 1 or 1 + v953.amp * v956
							local v958 = v_u_142
							if v957 and v958 then
								v958.TextTransparency = (1 - v956) * 0.3
							end
						end
						if v_u_92 == "asking" then
							local v959 = v937 - v_u_111
							if v959 >= 0 and v_u_99 ~= "plain" then
								local _, _, _, v960, v961 = v_u_12.shake(v959, v_u_114)
								if v_u_116 < v961 then
									v_u_116 = v961
									local v962 = v_u_41.shake.pitch
									local v963 = v_u_165
									local v964 = v_u_43.shake
									local v965 = v962[1]
									v963(v964, v965 + (v962[2] - v965) * v960)
								end
								if v939 then
									local v966 = v939.at
									local v967 = "wind"
									local v968
									if v_u_109 == nil then
										v968 = nil
									else
										v968 = v_u_115 or v_u_114
									end
									v966(v967, v959, v968)
								end
							end
							if v_u_106 and v_u_41.wind.momentS <= v937 then
								local v969 = v_u_142
								if v969 and v969.Text ~= v_u_42.wait then
									local v970 = v_u_42.wait
									local v971 = v_u_142
									if v971 then
										v971.Text = v970
										v971.TextTransparency = 0
									end
								end
							end
							if v_u_109 ~= nil and (v_u_99 == "plain" and 0 or (v_u_115 or v_u_114)) <= v959 then
								v_u_624()
								return
							end
						end
						local v972 = {
							["x"] = v936.x + 0,
							["y"] = v936.y + v938,
							["w"] = v936.w,
							["h"] = v936.h
						}
						local v973 = v_u_146
						if v973 ~= nil then
							local v974 = v972.x + v972.w / 2
							local v975 = v972.y + v972.h / 2
							v973.Position = UDim2.fromOffset(v974, v975)
							v973.Size = UDim2.fromOffset(v972.w * 1, v972.h * 1)
							v973.Rotation = 0
						end
					else
						if v_u_92 == "burst" then
							local v976 = v_u_108
							local v977 = v_u_110
							local v978 = v_u_41.jumpS
							local v979 = v977 - v978
							local v980 = v976.burstS - v978
							local v981 = v979 / math.max(1e-6, v980)
							local v982 = math.clamp(v981, 0, 1)
							local v983
							if v977 < v978 then
								v983 = v977 / v978 * 0.25 + 1
							else
								v983 = v982 * -0.25 + 1.25
							end
							local v984 = v_u_68
							local v985 = v914.ready
							local v986 = v914.deal
							local v987 = 1 - math.clamp(v982, 0, 1)
							local v988 = v984(v985, v986, 1 - v987 * v987 * v987)
							local v989 = v_u_146
							if v989 ~= nil then
								local v990 = v988.x + v988.w / 2
								local v991 = v988.y + v988.h / 2
								v989.Position = UDim2.fromOffset(v990, v991)
								v989.Size = UDim2.fromOffset(v988.w * 1, v988.h * 1)
								v989.Rotation = 0
							end
							local v992 = v_u_147
							if v992 then
								v992.Scale = v983
							end
							if v977 >= 0.3 then
								local v993 = v_u_508
								local v994 = v976.total
								local v995 = (v977 - 0.3) / 0.1
								v993(v994, math.clamp(v995, 0, 1) * -0.1499999999999999 + 1.15)
							end
							if v976.burstS <= v977 then
								if v992 then
									v992.Scale = 1
								end
								local v996 = v914.deal
								local v997 = v_u_146
								if v997 ~= nil then
									local v998 = v996.x + v996.w / 2
									local v999 = v996.y + v996.h / 2
									v997.Position = UDim2.fromOffset(v998, v999)
									v997.Size = UDim2.fromOffset(v996.w * 1, v996.h * 1)
									v997.Rotation = 0
								end
								v_u_508(v976.total)
								v_u_571(1)
								return
							end
						elseif v_u_92 == "summary" then
							for v1000, v1001 in v_u_158 do
								local v1002 = (v_u_110 - (v1000 - 1) * v_u_41.summary.staggerS) / 0.15
								local v1003 = math.clamp(v1002, 0, 1)
								local v1004 = v1001.scale
								local v1005
								if v_u_99 == "plain" then
									v1005 = 1
								else
									local v1006 = 1 - math.clamp(v1003, 0, 1)
									v1005 = 1 - v1006 * v1006 * v1006
								end
								v1004.Scale = v1005
							end
						end
						return
					end
				end
			end
		end
	end
	v_u_86:Connect(v_u_3.Heartbeat, function(p_u_1008)
		-- upvalues: (copy) v_u_1007
		local function v1009()
			-- upvalues: (ref) v_u_1007, (copy) p_u_1008
			v_u_1007(p_u_1008)
		end
		local v1010, v1011 = pcall(v1009)
		if not v1010 then
			warn((("ChestOpening: a frame failed: %*"):format(v1011)))
		end
	end)
	local function v_u_1031()
		-- upvalues: (ref) v_u_28, (ref) v_u_127, (ref) v_u_110, (ref) v_u_92, (ref) v_u_108, (ref) v_u_120, (ref) v_u_12, (ref) v_u_121, (ref) v_u_122, (ref) v_u_135, (ref) v_u_106, (ref) v_u_41, (ref) v_u_109, (ref) v_u_99, (copy) v_u_624, (ref) v_u_111, (ref) v_u_115, (ref) v_u_114, (ref) v_u_11, (ref) v_u_105, (copy) p_u_84, (ref) v_u_97, (copy) v_u_161, (ref) v_u_147, (ref) v_u_146, (copy) v_u_508, (ref) v_u_571, (copy) v_u_863, (copy) v_u_843, (ref) v_u_403
		if not v_u_28.showing() then
			v_u_127 = false
			local v1012 = nil
			local v1013 = v_u_110
			local v1014 = nil
			if v_u_92 == "reveal" then
				local v1015 = v_u_108
				local v1016
				if v1015 and v1015.stacks[v_u_120] then
					v1016 = v_u_12.beat(v1015.stacks[v_u_120], v_u_121)
				else
					v1016 = nil
				end
				if v1016 then
					v1012 = v1016.beat
				else
					v1012 = nil
				end
				v1013 = not v_u_122 and 0 or v_u_121 - v_u_122
				if v1016 and v1016.beat == "moment" then
					v1013 = v1016.since
					v1014 = v1016.step
				elseif v1016 and v1016.beat == "rest" then
					v1014 = v_u_135
				end
			elseif v_u_92 == "asking" then
				if v_u_106 then
					v1013 = v_u_110 - v_u_41.wind.momentS
				else
					v1013 = -1
				end
			end
			local v1017 = v_u_12.tap(v_u_92, v1012, v1013, v1014)
			if v_u_92 == "asking" and v_u_109 ~= nil then
				v1017 = "none"
				if v_u_99 == "plain" then
					v_u_624()
				else
					local v1018 = v_u_110 - v_u_111
					local v1019 = v_u_115 or v_u_114
					local v1020 = math.max(0, v1018) + v_u_11.TIMES.crouchS
					v_u_115 = math.min(v1019, v1020)
				end
			end
			if v1017 == "open" then
				local v1021 = v_u_105
				if v1021 then
					p_u_84.open(v1021.id)
					return
				end
			elseif v1017 == "hurry" then
				local v1022 = v_u_108
				local v1023 = v_u_97
				if v1022 and v1023 then
					for _, v1024 in v_u_161 do
						v1024.frame:Destroy()
					end
					local v1025 = v_u_161
					table.clear(v1025)
					local v1026 = v_u_147
					if v1026 then
						v1026.Scale = 1
					end
					local v1027 = v1023.deal
					local v1028 = v_u_146
					if v1028 ~= nil then
						local v1029 = v1027.x + v1027.w / 2
						local v1030 = v1027.y + v1027.h / 2
						v1028.Position = UDim2.fromOffset(v1029, v1030)
						v1028.Size = UDim2.fromOffset(v1027.w * 1, v1027.h * 1)
						v1028.Rotation = 0
					end
					v_u_508(v1022.total)
					v_u_571(1)
					return
				end
			else
				if v1017 == "finish" then
					v_u_863()
					return
				end
				if v1017 == "next" then
					v_u_843()
					return
				end
				if v1017 == "close" then
					v_u_403()
				end
			end
		end
	end
	v_u_86:Connect(v_u_88.Activated, v_u_1031)
	v_u_86:Connect(v91.Activated, v_u_1031)
	v_u_86:Connect(v_u_4.InputBegan, function(p1032, p1033)
		-- upvalues: (ref) v_u_92, (ref) v_u_28, (ref) v_u_1031, (ref) v_u_403, (copy) p_u_84, (ref) v_u_109, (ref) v_u_402
		if v_u_92 == "closed" or (p1033 or (v_u_28.showing() or v_u_28.took(p1032))) then
			return
		else
			local v1034 = p1032.KeyCode
			if v1034 == Enum.KeyCode.Return or (v1034 == Enum.KeyCode.Space or v1034 == Enum.KeyCode.ButtonA) then
				v_u_1031()
			elseif v1034 == Enum.KeyCode.ButtonB or v1034 == Enum.KeyCode.Backspace then
				if v_u_92 == "ready" then
					v_u_403()
					p_u_84.later()
					return
				end
				if v_u_92 == "burst" or (v_u_92 == "reveal" or v_u_92 == "asking" and v_u_109 ~= nil) then
					v_u_402()
					return
				end
				v_u_403()
			end
		end
	end)
	local v_u_1035 = false
	local function v_u_1051() -- name: relayout
		-- upvalues: (ref) v_u_1035, (ref) v_u_92, (ref) v_u_108, (ref) v_u_97, (ref) v_u_98, (ref) v_u_21, (ref) v_u_32, (ref) v_u_38, (ref) v_u_13, (ref) v_u_601, (copy) v_u_486, (ref) v_u_134, (ref) v_u_135, (ref) v_u_127, (copy) v_u_874, (ref) v_u_120, (ref) v_u_121
		v_u_1035 = false
		if v_u_92 ~= "closed" then
			local function v1048()
				-- upvalues: (ref) v_u_92, (ref) v_u_108, (ref) v_u_97, (ref) v_u_98, (ref) v_u_21, (ref) v_u_32, (ref) v_u_38, (ref) v_u_13, (ref) v_u_601, (ref) v_u_486, (ref) v_u_134, (ref) v_u_135, (ref) v_u_127, (ref) v_u_874, (ref) v_u_120, (ref) v_u_121
				local v1036
				if v_u_92 == "summary" then
					local v1037 = v_u_108
					v1036 = v1037 and #v1037.stacks or 0
				else
					v1036 = 0
				end
				local v1038 = v_u_98
				local v1039 = v_u_21.bottom
				v_u_98 = math.max(v1038, v1039())
				local v1040 = v_u_32.canvas()
				local v1041 = v_u_32.insets()
				local v1042 = v_u_38.Space.Edge
				local v1043 = v1040.X - v1041.left - v1041.right - v1042 * 2
				local v1044 = v1040.Y - v1041.top - v1041.bottom - v1042 * 2
				v_u_97 = v_u_13.layout(v1043, v1044, v1036, v_u_98)
				if v_u_92 == "summary" then
					v_u_601(true)
				else
					v_u_486()
					if v_u_92 == "reveal" then
						local v1045 = v_u_134
						local v1046 = v_u_135
						local v1047 = v_u_127
						v_u_874(v_u_120, v_u_121)
						v_u_134 = v1045
						v_u_135 = v1046
						v_u_127 = v1047
					end
				end
			end
			local v1049, v1050 = pcall(v1048)
			if not v1049 then
				warn((("ChestOpening: the relayout failed: %*"):format(v1050)))
			end
		end
	end
	local function v1052() -- name: queueRelayout
		-- upvalues: (ref) v_u_92, (ref) v_u_1035, (copy) v_u_1051
		if v_u_92 ~= "closed" and not v_u_1035 then
			v_u_1035 = true
			task.defer(v_u_1051)
		end
	end
	v_u_86:Connect(v_u_21.Reach, function()
		-- upvalues: (ref) v_u_21, (ref) v_u_98, (ref) v_u_92, (ref) v_u_1035, (copy) v_u_1051
		if v_u_98 < v_u_21.bottom() and (v_u_92 ~= "closed" and not v_u_1035) then
			v_u_1035 = true
			task.defer(v_u_1051)
		end
	end)
	v_u_86:Connect(v_u_32.Changed, v1052)
	local function v_u_1061() -- name: fxState
		-- upvalues: (ref) v_u_131, (ref) v_u_271
		local v1053 = v_u_131
		local v1054 = v_u_271
		if v1053 == nil or v1054 == nil then
			return nil
		end
		local v1055 = 0
		local v1056 = 0
		for _, v1057 in v1054.glints do
			v1055 = v1055 + (v1057.Visible and 1 or 0)
		end
		for _, v1058 in v1054.rays do
			v1056 = v1056 + (v1058.Visible and 1 or 0)
		end
		local v1059 = {
			["scale"] = v1053.scale,
			["flip"] = v1053.flip,
			["dark"] = v1053.dark,
			["white"] = v1053.white,
			["stage"] = v1053.stage,
			["halo"] = v1053.halo,
			["rays"] = v1056,
			["glints"] = v1055,
			["shine"] = v1053.shine,
			["slam"] = v1053.slam,
			["turn"] = v1053.turn,
			["shimmer"] = v1053.shimmer
		}
		local v1060
		if v1054.plus.Visible then
			v1060 = v1054.plus.Text
		else
			v1060 = nil
		end
		v1059.plus = v1060
		v1059.hits = v1053.hits
		v1059.shake = v1053.sx ~= 0 and true or v1053.sy ~= 0
		return v1059
	end
	return {
		["ready"] = v546,
		["ask"] = v570,
		["show"] = v912,
		["setMore"] = function(p1062) -- name: setMore
			-- upvalues: (ref) v_u_107, (ref) v_u_92, (copy) v_u_486
			if v_u_107.more ~= p1062 then
				v_u_107.more = p1062
				if v_u_92 == "summary" then
					v_u_486()
				end
			end
		end,
		["tap"] = function() -- name: tap
			-- upvalues: (ref) v_u_1031
			v_u_1031()
		end,
		["skip"] = v_u_402,
		["close"] = v_u_403,
		["refresh"] = function() -- name: refresh
			-- upvalues: (ref) v_u_92, (ref) v_u_107, (copy) v_u_486, (ref) v_u_159, (copy) p_u_84, (ref) v_u_16
			if v_u_92 == "summary" and (v_u_107.equip ~= nil or v_u_107.again == true) then
				v_u_486()
			end
			local v1063 = v_u_159
			local v1064 = v_u_107.equip
			if v1063 ~= nil then
				if v1064 == nil then
					return
				end
				local v1065 = p_u_84.equipped
				local v1066 = v_u_16.equipKey
				local v1067
				if v1065 then
					v1067 = v1065()
				else
					v1067 = nil
				end
				local v1068 = v1066(v1064, v1067)
				v1063.setLabel(v1068.text)
				v1063.setEnabled(v1068.enabled)
			end
		end,
		["devPress"] = function(p1069) -- name: devPress
			-- upvalues: (copy) v_u_145, (ref) v_u_92, (ref) v_u_160
			local v1070 = v_u_145[p1069]
			if v1070 == nil and (p1069 == "EquipKey" and v_u_92 == "reveal") then
				v1070 = v_u_160
			end
			if not v1070 then
				return false
			end
			v1070()
			return true
		end,
		["showing"] = function() -- name: showing
			-- upvalues: (ref) v_u_92
			return v_u_92 ~= "closed"
		end,
		["phase"] = function() -- name: phase
			-- upvalues: (ref) v_u_92
			return v_u_92
		end,
		["state"] = function() -- name: state
			-- upvalues: (ref) v_u_108, (ref) v_u_97, (ref) v_u_92, (ref) v_u_120, (ref) v_u_12, (ref) v_u_121, (copy) v_u_144, (copy) v_u_158, (ref) v_u_151, (ref) v_u_153, (ref) v_u_150, (ref) v_u_149, (ref) v_u_100, (ref) v_u_101, (ref) v_u_99, (ref) v_u_102, (ref) v_u_103, (ref) v_u_109, (ref) v_u_112, (ref) v_u_110, (copy) v_u_138, (ref) v_u_159, (ref) v_u_107, (copy) v_u_139, (ref) v_u_142, (ref) v_u_143, (ref) v_u_140, (ref) v_u_141, (ref) v_u_93, (ref) v_u_154, (ref) v_u_28, (ref) v_u_98, (ref) v_u_23, (copy) v_u_96, (ref) v_u_21, (ref) v_u_44, (copy) v_u_88, (ref) v_u_115, (ref) v_u_117, (copy) v_u_1061
			local v1071 = v_u_108
			local v1072 = v_u_97
			local v1073, v1074
			if v_u_92 == "reveal" and (v1071 and v1071.stacks[v_u_120]) then
				local v1075 = v_u_12.beat(v1071.stacks[v_u_120], v_u_121)
				v1073 = v1075.beat
				v1074 = v1075.count
			else
				v1073 = nil
				v1074 = nil
			end
			local v1076 = {}
			for _, v1077 in v_u_144 do
				local v1078 = v1077.button.Text
				table.insert(v1076, v1078)
			end
			local v1079 = {}
			for _, v1080 in v_u_158 do
				local v1081 = v1080.texts
				table.insert(v1079, v1081())
			end
			local v1082 = v_u_151
			local v1083 = v_u_153
			local v1084 = v_u_150
			local v1085 = v_u_149
			local v1086 = {
				["phase"] = v_u_92,
				["tier"] = v_u_100,
				["source"] = v_u_101,
				["motion"] = v_u_99,
				["first"] = v_u_102,
				["played"] = v_u_103
			}
			local v1087
			if v_u_109 == nil then
				v1087 = false
			else
				v1087 = v_u_92 == "asking"
			end
			v1086.waiting = v1087
			v1086.entry = v_u_112
			v1086.k = v_u_120
			local v1088 = v_u_108
			v1086.stacks = v1088 and #v1088.stacks or 0
			v1086.total = not v1071 and 0 or v1071.total
			v1086.beat = v1073
			v1086.cardT = v_u_121
			v1086.clock = v_u_110
			v1086.count = v1074
			local v1089
			if v1082 then
				v1089 = v1082.texts()
			else
				v1089 = nil
			end
			v1086.card = v1089
			local v1090
			if v1085 and (v1085.Visible and v1084) then
				v1090 = v1084.Text
			else
				v1090 = nil
			end
			v1086.badge = v1090
			v1086.sounds = table.clone(v_u_138)
			v1086.keys = v1076
			local v1091
			if v_u_159 then
				v1091 = v_u_159.button.Text
			else
				v1091 = nil
			end
			v1086.equip = v1091
			v1086.equipTarget = v_u_107.equip
			v1086.again = v_u_107.again
			v1086.pressed = table.clone(v_u_139)
			local v1092
			if v_u_142 then
				v1092 = v_u_142.Text
			else
				v1092 = nil
			end
			v1086.hint = v1092
			v1086.corner = v_u_143
			local v1093
			if v_u_140 then
				v1093 = v_u_140.Text
			else
				v1093 = nil
			end
			v1086.title = v1093
			local v1094
			if v_u_141 then
				v1094 = v_u_141.Text
			else
				v1094 = nil
			end
			v1086.sub = v1094
			v1086.summary = v1079
			v1086.limited = v_u_93
			v1086.more = v_u_107.more
			v1086.pour = v1083 and {
				["shown"] = v1083.shown(),
				["made"] = v1083.made(),
				["piled"] = v1083.piled()
			} or nil
			local v1095
			if v_u_154 and v_u_154.Visible then
				v1095 = v_u_154.Text
			else
				v1095 = nil
			end
			v1086.counter = v1095
			v1086.odds = v_u_28.showing()
			v1086.reserve = v_u_98
			local v1096
			if v1072 then
				v1096 = v1072.top
			else
				v1096 = nil
			end
			v1086.top = v1096
			v1086.head = v1072 and {
				["x"] = v1072.title.x,
				["y"] = v1072.title.y,
				["w"] = v1072.title.w,
				["h"] = v1072.title.h
			} or nil
			local v1097
			if v1072 then
				v1097 = v1072.cardScale
			else
				v1097 = nil
			end
			v1086.cardScale = v1097
			v1086.chatHidden = v_u_23.held(v_u_96)
			v1086.addressHeld = v_u_21.held()
			v1086.held = v_u_44
			v1086.dim = v_u_88.BackgroundTransparency
			v1086.burstAt = v_u_115
			v1086.openT = v_u_117
			v1086.fx = v_u_1061()
			return v1086
		end,
		["devAt"] = function(p1098, p1099) -- name: devAt
			-- upvalues: (ref) v_u_108, (ref) v_u_92, (copy) v_u_874, (ref) v_u_127
			local v1100 = v_u_108
			if v1100 ~= nil and (v_u_92 == "reveal" or v_u_92 == "burst") then
				local v1101 = v_u_874
				local v1102 = #v1100.stacks
				v1101(math.clamp(p1098, 1, v1102), p1099)
				v_u_127 = true
			end
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_136, (ref) v_u_35, (ref) v_u_43, (ref) v_u_28, (ref) v_u_92, (ref) v_u_21, (ref) v_u_23, (copy) v_u_96, (copy) v_u_86
			local v1103 = v_u_136
			if v1103 then
				v_u_136 = nil
				v_u_35.stop(v1103, v_u_43.buildStopS or 0.15)
			end
			v_u_28.close()
			if v_u_92 ~= "closed" then
				v_u_21.hold("opening", false)
			end
			v_u_23.release(v_u_96)
			v_u_86:Clean()
		end
	}
end
return v39