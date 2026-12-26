local v_u_1 = game:GetService("GuiService")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = require(v2.Shared.Logic.CoinCount)
local v_u_5 = require(v2.Shared.Util.Sandbox)
local v_u_6 = require(v2.Shared.Config.RolesUi)
require(v2.Shared.Types.Roles)
local v_u_7 = require(v2.Shared.Logic.RolesText)
local v_u_8 = require(v2.Client.UI.Create)
local v_u_9 = require(v2.Client.UI.Motion)
local v_u_10 = require(v2.Client.Quality)
local v_u_11 = require(v2.Client.Controllers.SettingsController)
local v_u_12 = require(v2.Client.Audio.Sfx)
local v_u_13 = require(script.Parent.CoinChip)
local v_u_14 = require(script.Parent.Text)
local v_u_15 = {}
local v_u_16 = v_u_6.payout
local v_u_17 = {
	["countS"] = v_u_16.countS,
	["step"] = v_u_16.step,
	["pitchFrom"] = v_u_16.pitchFrom,
	["pitchTo"] = v_u_16.pitchTo,
	["coins"] = {
		["full"] = v_u_16.coins.full,
		["light"] = v_u_16.coins.light
	},
	["flyS"] = v_u_16.flyS
}
v_u_15.rowWidth = v_u_16.width + 80
local v18 = v_u_16.totalSize * 1.2
v_u_15.height = math.ceil(v18)
local v_u_19 = nil
function v_u_15.devHold(p20) -- name: devHold
	-- upvalues: (copy) v_u_5, (ref) v_u_19
	if v_u_5.studio() then
		v_u_19 = p20
	end
end
local function v_u_25() -- name: reducedMotion
	-- upvalues: (copy) v_u_1, (copy) v_u_11, (copy) v_u_9, (copy) v_u_10
	local function v21()
		-- upvalues: (ref) v_u_1, (ref) v_u_11
		return v_u_1.ReducedMotionEnabled == true and true or v_u_11.get("reducedMotion") == true
	end
	local v22, v23 = pcall(v21)
	local v24 = ((not v22 or v23 ~= true) and true or false) and not v_u_9.enabled()
	if v24 then
		v24 = not v_u_10.potato()
	end
	return v24
end
function v_u_15.new(p26, p27, p28) -- name: new
	-- upvalues: (copy) v_u_15, (copy) v_u_16, (copy) v_u_8, (copy) v_u_14, (copy) v_u_7, (copy) v_u_6, (copy) v_u_13, (copy) v_u_12, (copy) v_u_9, (copy) v_u_4, (copy) v_u_17, (copy) v_u_10, (copy) v_u_25, (ref) v_u_19, (copy) v_u_3
	local v_u_29 = p28 or {}
	local v_u_30 = p26.ZIndex + 1
	local v_u_31 = (v_u_15.rowWidth - v_u_16.walletGap) / 2
	local v_u_32 = v_u_29.stacked
	local v_u_33
	if v_u_32 then
		v_u_33 = v_u_32.width
	else
		v_u_33 = v_u_15.rowWidth
	end
	local v34
	if v_u_32 then
		v34 = v_u_32.glyph + v_u_32.gap + v_u_32.earned + v_u_32.gap + v_u_32.wallet
	else
		v34 = v_u_15.height
	end
	local v_u_35 = v_u_8.frame({
		["Name"] = "Payout",
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(v_u_33, v34),
		["ZIndex"] = v_u_30,
		["Parent"] = p26
	})
	local v36 = v_u_14.label
	local v37 = {
		["Name"] = "Total",
		["Parent"] = nil,
		["Text"] = nil,
		["Size"] = nil,
		["Color"] = nil,
		["XAlign"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v_u_35,
		["Text"] = v_u_7.fill(v_u_6.text.payout.total, {
			["N"] = v_u_7.number(0)
		})
	}
	local v38
	if v_u_32 then
		v38 = v_u_32.earnedSize
	else
		v38 = v_u_16.totalSize
	end
	v37.Size = v38
	v37.Color = v_u_14.coinColor
	local v39
	if v_u_32 then
		v39 = Enum.TextXAlignment.Center
	else
		v39 = Enum.TextXAlignment.Right
	end
	v37.XAlign = v39
	local v40
	if v_u_32 then
		v40 = UDim2.fromOffset(v_u_33, v_u_32.earned)
	else
		v40 = UDim2.fromOffset(v_u_31, v_u_15.height)
	end
	v37.Box = v40
	v37.ZIndex = v_u_30
	local v_u_41 = v36(v37)
	local v42 = v_u_8.frame({
		["Name"] = "WalletBox",
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(v_u_31 + v_u_16.walletGap, 0),
		["Size"] = UDim2.fromOffset(v_u_31, v_u_15.height),
		["ZIndex"] = v_u_30,
		["Parent"] = v_u_35
	})
	if v_u_32 then
		local v43 = v_u_13.coin(v_u_35, v_u_32.glyph)
		v43.Name = "Glyph"
		v43.AnchorPoint = Vector2.new(0.5, 0)
		v43.Position = UDim2.fromScale(0.5, 0)
		v_u_41.Position = UDim2.fromOffset(0, v_u_32.glyph + v_u_32.gap)
		v42.Position = UDim2.fromOffset(0, v_u_32.glyph + v_u_32.gap + v_u_32.earned + v_u_32.gap)
		v42.Size = UDim2.fromOffset(v_u_33, v_u_32.wallet)
	end
	local v44 = v_u_13.new
	local v45 = {}
	local v46
	if v_u_32 then
		v46 = v_u_32.walletSize
	else
		v46 = v_u_16.walletSize
	end
	v45.textSize = v46
	local v47
	if v_u_32 then
		v47 = v_u_32.wallet
	else
		v47 = v_u_15.height
	end
	v45.height = v47
	local v_u_48 = v44(v42, v45)
	local v49 = v_u_48.root
	local v50
	if v_u_32 then
		v50 = Vector2.new(0.5, 0.5)
	else
		v50 = Vector2.new(0, 0.5)
	end
	v49.AnchorPoint = v50
	local v51 = v_u_48.root
	local v52
	if v_u_32 then
		v52 = UDim2.fromScale(0.5, 0.5)
	else
		v52 = UDim2.fromScale(0, 0.5)
	end
	v51.Position = v52
	v_u_48.root.Visible = false
	local v_u_53 = Instance.new("UIScale")
	v_u_53.Parent = v_u_48.root
	local v54 = p27.total
	local v55 = math.floor(v54)
	local v_u_56 = math.max(0, v55)
	local v_u_57 = nil
	local v_u_58 = false
	local v_u_59 = false
	local v_u_60 = true
	local v_u_61 = {}
	local v_u_62 = nil
	local v_u_63 = 0
	local v_u_64 = nil
	local v_u_65 = 0
	local v_u_66 = {}
	local v67 = v_u_31 + v_u_16.walletGap
	local v68 = v_u_16.walletSize * 0.95
	v_u_66.x = v67 + math.floor(v68) / 2
	v_u_66.y = v_u_15.height / 2
	local v69 = v_u_7.fill(v_u_6.text.payout.total, {
		["N"] = v_u_7.number(v_u_56)
	})
	local v_u_70 = (utf8.len(v69) or #v69) * v_u_16.totalSize * v_u_16.em
	local function v_u_76(p71, p72) -- name: leaveAt
		-- upvalues: (copy) v_u_31, (copy) v_u_70, (ref) v_u_16, (ref) v_u_15
		local v73 = v_u_31 - v_u_70 * v_u_16.leaveFrom
		local v74 = v_u_31 - v_u_70 * v_u_16.leaveTo
		local v75 = p72 <= 1 and 1 or (p71 - 1) / (p72 - 1)
		return {
			["x"] = v73 + (v74 - v73) * v75,
			["y"] = v_u_15.height * v_u_16.leaveY
		}
	end
	if v_u_32 then
		local v_u_77 = (utf8.len(v69) or #v69) * v_u_32.earnedSize * v_u_16.em
		local v78 = v_u_32.glyph + v_u_32.gap + v_u_32.earned + v_u_32.gap + v_u_32.wallet / 2
		v_u_66 = {
			["x"] = v_u_33 / 2 - v_u_32.walletSize,
			["y"] = v78
		}
		v_u_76 = function(p79, p80)
			-- upvalues: (copy) v_u_33, (copy) v_u_77, (copy) v_u_32
			local v81 = v_u_33 / 2 - v_u_77 * 0.3
			local v82 = v_u_33 / 2 + v_u_77 * 0.1
			local v83 = p80 <= 1 and 1 or (p79 - 1) / (p80 - 1)
			return {
				["x"] = v81 + (v82 - v81) * v83,
				["y"] = v_u_32.glyph + v_u_32.gap + v_u_32.earned * 0.5
			}
		end
	end
	local function v_u_91(p84) -- name: finish
		-- upvalues: (ref) v_u_62, (copy) v_u_61, (ref) v_u_59, (ref) v_u_63, (ref) v_u_64, (copy) v_u_41, (ref) v_u_7, (ref) v_u_6, (copy) v_u_48, (ref) v_u_57, (ref) v_u_12, (ref) v_u_9, (copy) v_u_53, (ref) v_u_16
		local v85 = v_u_62
		v_u_62 = nil
		if v85 then
			v85:Disconnect()
		end
		for _, v86 in v_u_61 do
			v86:Destroy()
		end
		local v87 = v_u_61
		table.clear(v87)
		v_u_59 = false
		local v88 = p84.earned
		local v89 = p84.to
		v_u_63 = v88
		v_u_64 = v89
		v_u_41.Text = v_u_7.fill(v_u_6.text.payout.total, {
			["N"] = v_u_7.number(v88)
		})
		if v89 then
			v_u_48.root.Visible = true
			v_u_48.set(v89, true)
		end
		local v90 = v_u_57
		if v90 and (p84.to and v90 ~= p84.to) then
			v_u_48.set(v90)
		end
		if p84.pop then
			v_u_12.ui(v_u_6.sounds.pop)
			v_u_9.pop(v_u_53, v_u_16.pop)
		end
	end
	local function v119() -- name: play
		-- upvalues: (ref) v_u_58, (ref) v_u_60, (copy) v_u_29, (ref) v_u_4, (copy) v_u_56, (ref) v_u_57, (ref) v_u_17, (ref) v_u_63, (ref) v_u_64, (copy) v_u_41, (ref) v_u_7, (ref) v_u_6, (copy) v_u_48, (ref) v_u_10, (ref) v_u_25, (copy) v_u_91, (ref) v_u_59, (ref) v_u_19, (ref) v_u_12, (ref) v_u_13, (copy) v_u_35, (ref) v_u_16, (copy) v_u_30, (copy) v_u_61, (ref) v_u_76, (ref) v_u_66, (ref) v_u_65, (copy) v_u_53, (ref) v_u_62, (ref) v_u_3
		if v_u_58 or not v_u_60 then
			return
		else
			v_u_58 = true
			if v_u_29.still then
				local v92 = v_u_4.plan(v_u_56, v_u_57, "plain", v_u_17)
				local v93 = v92.earned
				local v94 = v92.to
				v_u_63 = v93
				v_u_64 = v94
				v_u_41.Text = v_u_7.fill(v_u_6.text.payout.total, {
					["N"] = v_u_7.number(v93)
				})
				if v94 then
					v_u_48.root.Visible = true
					v_u_48.set(v94, true)
				end
				return
			else
				local v95 = v_u_4.tier(v_u_10.potato(), (v_u_25()))
				local v_u_96 = v_u_4.plan(v_u_56, v_u_57, v95, v_u_17)
				if v_u_96.from == nil then
					v_u_96.coins = {}
				end
				if v95 == "plain" or (v_u_96.pop == nil or #v_u_96.steps <= 1) then
					v_u_91(v_u_96)
				else
					v_u_59 = true
					local v97 = v_u_96.from
					v_u_63 = 0
					v_u_64 = v97
					v_u_41.Text = v_u_7.fill(v_u_6.text.payout.total, {
						["N"] = v_u_7.number(0)
					})
					if v97 then
						v_u_48.root.Visible = true
						v_u_48.set(v97, true)
					end
					local v_u_98 = os.clock()
					local v_u_99 = 1
					local v_u_100 = 1
					local v_u_101 = {}
					local function v118() -- name: frame
						-- upvalues: (ref) v_u_60, (ref) v_u_98, (ref) v_u_19, (ref) v_u_99, (copy) v_u_96, (ref) v_u_4, (ref) v_u_63, (ref) v_u_64, (ref) v_u_41, (ref) v_u_7, (ref) v_u_6, (ref) v_u_48, (ref) v_u_12, (ref) v_u_100, (ref) v_u_13, (ref) v_u_35, (ref) v_u_16, (ref) v_u_30, (ref) v_u_61, (copy) v_u_101, (ref) v_u_76, (ref) v_u_66, (ref) v_u_65, (ref) v_u_53, (ref) v_u_91
						if v_u_60 then
							local v102 = os.clock() - v_u_98
							local v103 = v_u_19
							if v103 == nil then
								v103 = v102
							else
								v_u_98 = os.clock() - v103
							end
							local v104 = nil
							while v_u_99 <= #v_u_96.steps and v_u_96.steps[v_u_99].t <= v103 + 1e-6 do
								v104 = v_u_96.steps[v_u_99].pitch
								v_u_99 = v_u_99 + 1
							end
							if v104 then
								local v105, v106 = v_u_4.at(v_u_96, v103)
								v_u_63 = v105
								v_u_64 = v106
								v_u_41.Text = v_u_7.fill(v_u_6.text.payout.total, {
									["N"] = v_u_7.number(v105)
								})
								if v106 then
									v_u_48.root.Visible = true
									v_u_48.set(v106, true)
								end
								v_u_12.ui(v_u_6.sounds.tick, {
									["pitch"] = v104
								})
							end
							while v_u_100 <= #v_u_96.coins and v_u_96.coins[v_u_100] <= v103 + 1e-6 do
								local v107 = v_u_13.coin(v_u_35, v_u_16.coinSize)
								v107.Name = "FlyingCoin"
								v107.AnchorPoint = Vector2.new(0.5, 0.5)
								v107.ZIndex = v_u_30 + 4
								for _, v108 in v107:GetDescendants() do
									if not v108:IsA("GuiObject") then
										continue
									end
									v108.ZIndex = v_u_30 + 5
								end
								local v109 = v_u_61
								table.insert(v109, v107)
								local v110 = v_u_101
								local v111 = {
									["coin"] = v107,
									["at"] = v_u_96.coins[v_u_100],
									["from"] = v_u_76(v_u_100, #v_u_96.coins),
									["to"] = v_u_66
								}
								table.insert(v110, v111)
								v_u_65 = v_u_65 + 1
								v_u_100 = v_u_100 + 1
							end
							for v112 = #v_u_101, 1, -1 do
								local v113 = v_u_101[v112]
								local v114 = v_u_96.flyS <= 0 and 1 or (v103 - v113.at) / v_u_96.flyS
								if v114 >= 1 then
									v113.coin:Destroy()
									table.remove(v_u_101, v112)
									local v115 = table.find(v_u_61, v113.coin)
									if v115 then
										table.remove(v_u_61, v115)
									end
									v_u_53.Scale = 1.08
								else
									local v116, v117 = v_u_4.arc(v113.from, v113.to, v_u_16.lift, v114)
									v113.coin.Position = UDim2.fromOffset(v116, v117)
								end
							end
							if v_u_53.Scale > 1 and #v_u_101 == 0 then
								v_u_53.Scale = 1
							end
							if v_u_96.pop - 1e-6 <= v103 then
								v_u_91(v_u_96)
							end
						end
					end
					v_u_62 = v_u_3.Heartbeat:Connect(v118)
					v118()
				end
			end
		end
	end
	if not v_u_29.hold then
		task.defer(v119)
	end
	return {
		["root"] = v_u_35,
		["total"] = v_u_41,
		["wallet"] = v_u_48,
		["setBalance"] = function(p120) -- name: setBalance
			-- upvalues: (ref) v_u_57, (ref) v_u_58, (ref) v_u_59, (copy) v_u_48
			local v121 = math.floor(p120)
			local v122 = math.max(0, v121)
			v_u_57 = v122
			if v_u_58 and not v_u_59 then
				v_u_48.root.Visible = true
				v_u_48.set(v122)
			end
		end,
		["play"] = v119,
		["state"] = function() -- name: state
			-- upvalues: (ref) v_u_63, (ref) v_u_64, (ref) v_u_59, (ref) v_u_58, (ref) v_u_65
			return {
				["earned"] = v_u_63,
				["wallet"] = v_u_64,
				["playing"] = v_u_59,
				["played"] = v_u_58,
				["coins"] = v_u_65
			}
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_60, (ref) v_u_62, (copy) v_u_61, (copy) v_u_48, (copy) v_u_35
			v_u_60 = false
			local v123 = v_u_62
			v_u_62 = nil
			if v123 then
				v123:Disconnect()
			end
			for _, v124 in v_u_61 do
				v124:Destroy()
			end
			local v125 = v_u_61
			table.clear(v125)
			v_u_48.destroy()
			v_u_35:Destroy()
		end
	}
end
return v_u_15