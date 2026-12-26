local v_u_1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v_u_1.Shared.Config.Cards)
local v_u_3 = require(v_u_1.Shared.Logic.Cards)
require(v_u_1.Shared.Types.Cards)
local v_u_4 = require(v_u_1.Shared.Logic.ChestOdds)
local v_u_5 = require(v_u_1.Shared.Logic.ChestUi)
local v_u_6 = require(v_u_1.Shared.Logic.Grants)
local v_u_7 = require(v_u_1.Shared.Logic.FirstCrate)
local v8 = require(v_u_1.Shared.Util.Log)
local v_u_9 = require(v_u_1.Shared.Config.Roles)
local v_u_10 = require(v_u_1.Shared.Logic.Rng)
local v_u_11 = require(v_u_1.Shared.Util.Sandbox)
local v12 = require(v_u_1.Shared.Util.Signal)
local v_u_13 = require(v_u_1.Client.Cards.OddsSheet)
local v_u_14 = require(v_u_1.Client.Cards.Opening)
local v_u_15 = require(v_u_1.Client.Audio.Sfx)
local v_u_16 = require(v_u_1.Client.UI.Toast)
local v_u_17 = require(script.Parent.AudioController)
local v_u_18 = require(script.Parent.CardsController)
local v_u_19 = require(script.Parent.RoleController)
local v_u_20 = v8.scope("OpeningController")
local v_u_21 = {
	["Name"] = "OpeningController",
	["Priority"] = 16,
	["Changed"] = nil,
	["Changed"] = v12.new()
}
local v_u_22 = v_u_2.ui.chest
local v_u_23 = v_u_22.sounds
local v_u_24 = nil
local v_u_25 = {}
local v_u_26 = nil
local v_u_27 = {}
local v_u_28 = nil
local v_u_29 = false
local v_u_30 = {}
local v_u_31 = false
local v_u_32 = nil
local v_u_33 = nil
function v_u_21.waiting() -- name: waiting
	-- upvalues: (copy) v_u_18, (copy) v_u_25
	local v34 = v_u_18.wallet()
	local v35 = {}
	if v34 == nil or v_u_18.variant() ~= "cards" then
		return v35
	end
	for _, v36 in v34.pending do
		if v_u_25[v36.id] then
			continue
		end
		table.insert(v35, v36)
	end
	return v35
end
function v_u_21.isOpened(p37) -- name: isOpened
	-- upvalues: (copy) v_u_25
	return v_u_25[p37] == true
end
function v_u_21.asking() -- name: asking
	-- upvalues: (ref) v_u_26
	return v_u_26
end
function v_u_21.refused(p38) -- name: refused
	-- upvalues: (copy) v_u_27
	return v_u_27[p38]
end
function v_u_21.showing() -- name: showing
	-- upvalues: (ref) v_u_24
	local v39 = v_u_24
	local v40
	if v39 == nil then
		v40 = false
	else
		v40 = v39.showing()
	end
	return v40
end
function v_u_21.open(p41, p42) -- name: open
	-- upvalues: (ref) v_u_24, (copy) v_u_21, (ref) v_u_26, (ref) v_u_28, (copy) v_u_27, (ref) v_u_31, (copy) v_u_17, (copy) v_u_23, (copy) v_u_20, (copy) v_u_5, (copy) v_u_18, (copy) v_u_22, (copy) v_u_15, (copy) v_u_16, (copy) v_u_25, (copy) v_u_1
	local v_u_43 = v_u_24
	local v44 = v_u_21.waiting()
	local v46
	if p41 == nil then
		v46 = v44[1]
	else
		for _, v46 in v44 do
			if v46.id ~= p41 then
				continue
			end
		end
		v46 = nil
	end
	if v_u_43 == nil or (v46 == nil or v_u_26 ~= nil) then
		return false
	end
	local v47 = v_u_43.phase()
	if v47 == "burst" or v47 == "reveal" then
		return false
	end
	local v_u_48 = v46.id
	v_u_26 = v_u_48
	v_u_28 = v46
	v_u_27[v_u_48] = nil
	if v_u_31 ~= true then
		v_u_31 = true
		local v_u_49 = true
		local function v50()
			-- upvalues: (copy) v_u_49, (ref) v_u_17, (ref) v_u_23
			if v_u_49 then
				v_u_17.duck(v_u_23.duck or "opening", "opening")
			else
				v_u_17.unduck("opening")
			end
		end
		local v51, v52 = pcall(v50)
		if not v51 then
			v_u_20.warn((("the opening\'s duck: %*"):format(v52)))
		end
	end
	local v53 = v_u_43.ask
	local v54 = {
		["id"] = v_u_48,
		["tier"] = v46.tier,
		["source"] = v46.source,
		["first"] = v_u_5.firstOf(v46, v_u_18.wallet()),
		["played"] = v46.played
	}
	local v55
	if p42 then
		v55 = p42.from
	else
		v55 = nil
	end
	v54.from = v55
	v53(v54)
	v_u_21.Changed:Fire()
	task.spawn(function()
		-- upvalues: (ref) v_u_18, (copy) v_u_48, (ref) v_u_22, (ref) v_u_26, (ref) v_u_27, (copy) v_u_43, (ref) v_u_15, (ref) v_u_16, (ref) v_u_25, (ref) v_u_21, (ref) v_u_1
		local v56, v57 = v_u_18.open(v_u_48)
		local v58 = v_u_22.askAgain
		local v59 = 0
		while not v56 and (v57 == "TooFast" and (v_u_26 == v_u_48 and v59 < v58.tries)) do
			v59 = v59 + 1
			task.wait(v58.waitS)
			if v_u_26 ~= v_u_48 then
				return
			end
			v56, v57 = v_u_18.open(v_u_48)
		end
		if v_u_26 == v_u_48 then
			if v56 then
				task.delay(v_u_22.askS, function()
					-- upvalues: (ref) v_u_26, (ref) v_u_48, (ref) v_u_43, (ref) v_u_1, (ref) v_u_22, (ref) v_u_16, (ref) v_u_21
					if v_u_26 == v_u_48 then
						v_u_26 = nil
						if v_u_43.phase() == "asking" then
							v_u_43.close()
						end
						local v60 = v_u_1:FindFirstChild("Place")
						local v61
						if v60 == nil then
							v61 = false
						else
							v61 = v60:GetAttribute("Place") == "arena"
						end
						local v62
						if v61 then
							v62 = v_u_22.reasons.Late
						else
							v62 = v_u_22.reasons.LateLobby or v_u_22.reasons.Late
						end
						v_u_16.show({
							["text"] = nil,
							["tone"] = "Neutral",
							["key"] = "chest-opening",
							["text"] = v62
						})
						v_u_21.Changed:Fire()
					end
				end)
			else
				v_u_26 = nil
				v_u_27[v_u_48] = v57 or "Error"
				if v_u_43.phase() == "asking" then
					v_u_43.close()
				end
				local v63 = v57 == "Locked"
				if not v63 then
					v_u_15.ui("UiDenied")
				end
				local v64 = v_u_22.reasons[v57 or "Error"] or v_u_22.reasons.Error
				v_u_16.show({
					["text"] = nil,
					["tone"] = nil,
					["key"] = "chest-opening",
					["text"] = v64,
					["tone"] = v63 and "Neutral" or "Hostile"
				})
				if v57 == "Gone" then
					v_u_25[v_u_48] = true
				end
				v_u_21.Changed:Fire()
			end
		else
			return
		end
	end)
	return true
end
function v_u_21.ready() -- name: ready
	-- upvalues: (ref) v_u_24, (ref) v_u_29, (copy) v_u_21, (copy) v_u_5, (copy) v_u_18
	local v65 = v_u_24
	if v65 == nil or (v_u_29 or v65.showing()) then
		return false
	end
	local v66 = v_u_21.waiting()
	if #v66 == 0 then
		return false
	end
	v_u_29 = true
	v65.ready(v66[1], #v66, v_u_5.firstOf(v66[1], v_u_18.wallet()))
	v_u_21.Changed:Fire()
	return true
end
v_u_21.offer = v_u_21.ready
function v_u_21.offerChest(p67) -- name: offerChest
	-- upvalues: (ref) v_u_24, (ref) v_u_26, (copy) v_u_21, (ref) v_u_29, (copy) v_u_5, (copy) v_u_18
	local v68 = v_u_24
	if v68 == nil or (v68.showing() or v_u_26 ~= nil) then
		return false
	end
	local v69 = v_u_21.waiting()
	local v71
	if p67 == nil then
		v71 = v69[1]
	else
		for _, v71 in v69 do
			if v71.id ~= p67 then
				continue
			end
		end
		v71 = nil
	end
	if v71 == nil then
		return false
	end
	v_u_29 = true
	v68.ready(v71, #v_u_21.waiting(), v_u_5.firstOf(v71, v_u_18.wallet()))
	v_u_21.Changed:Fire()
	return true
end
local function v_u_80() -- name: onView
	-- upvalues: (copy) v_u_18, (ref) v_u_32, (copy) v_u_6, (copy) v_u_25, (copy) v_u_1, (copy) v_u_21
	if v_u_18.variant() == "cards" then
		local v72 = v_u_18.wallet()
		if v72 == nil then
			return
		else
			local v73 = v_u_32
			if v73 == nil then
				local v74 = {}
				for _, v75 in v72.pending do
					if v_u_6.sourceOf(v75.id) == nil then
						continue
					end
					v74[v75.id] = true
				end
				v_u_32 = v74
			else
				local v_u_76 = nil
				for _, v77 in v72.pending do
					if v73[v77.id] or v_u_6.sourceOf(v77.id) == nil then
						continue
					end
					v73[v77.id] = true
					if v77.source ~= "match" or (v_u_76 ~= nil or v_u_25[v77.id]) then
						continue
					end
					v_u_76 = v77.id
				end
				if v_u_76 ~= nil then
					local v78 = v_u_1:FindFirstChild("Place")
					local v79
					if v78 == nil then
						v79 = false
					else
						v79 = v78:GetAttribute("Place") == "arena"
					end
					if not v79 then
						task.defer(function()
							-- upvalues: (ref) v_u_21, (copy) v_u_76
							v_u_21.offerChest(v_u_76)
						end)
					end
				end
			end
		end
	else
		return
	end
end
local function v_u_91(p81) -- name: contextOf
	-- upvalues: (copy) v_u_18, (ref) v_u_28, (copy) v_u_5, (copy) v_u_1, (copy) v_u_7, (copy) v_u_2, (ref) v_u_33
	local v82 = v_u_18.wallet()
	local v83
	if v_u_28 and v_u_28.id == p81.id then
		v83 = v_u_28
	else
		v83 = nil
	end
	if v83 == nil and v82 then
		for _, v84 in v82.pending do
			if v84.id ~= p81.id then
				continue
			end
			v83 = v84
		end
	end
	local v85
	if p81.first == nil then
		v85 = v_u_5.firstOpening(p81, v82, v83)
	else
		v85 = p81.first == true
	end
	local v86
	if p81.source == "match" then
		if p81.played then
			v86 = p81.played
		elseif v83 then
			v86 = v83.played
		else
			v86 = nil
		end
	else
		v86 = nil
	end
	local v87
	if v85 then
		local v88 = v_u_1:FindFirstChild("Place")
		if v88 == nil then
			v87 = false
		else
			v87 = v88:GetAttribute("Place") == "arena"
		end
		if v87 then
			if v82 == nil or v82.firstCrate ~= true then
				v87 = false
			else
				v87 = p81.source == "match"
			end
		end
	else
		v87 = v85
	end
	local v89 = {
		["first"] = nil,
		["more"] = 0,
		["played"] = nil,
		["equip"] = nil,
		["again"] = nil,
		["first"] = v85,
		["played"] = v86
	}
	local v90
	if v87 then
		v90 = v_u_7.equipTarget(p81.unlocked, v_u_2.firstChest.role)
	else
		v90 = nil
	end
	v89.equip = v90
	v89.again = v87 and v_u_33 ~= nil and true or nil
	return v89
end
local function v_u_103(p92) -- name: onOpened
	-- upvalues: (ref) v_u_24, (copy) v_u_91, (copy) v_u_25, (ref) v_u_26, (copy) v_u_19, (copy) v_u_30, (copy) v_u_21, (ref) v_u_31, (copy) v_u_17, (copy) v_u_23, (copy) v_u_20
	local v93 = v_u_24
	if v93 == nil then
		return
	else
		local v94 = v_u_91(p92)
		v_u_25[p92.id] = true
		local v95 = v_u_26 == p92.id
		if v95 then
			v_u_26 = nil
		end
		if p92.source == "crate" then
			local v96 = v_u_19.closeShop
			pcall(v96)
		end
		local v97 = v93.phase()
		if v97 == "burst" or (v97 == "reveal" or v97 == "asking" and (not v95 and v_u_26 ~= nil)) then
			local v98 = v_u_30
			table.insert(v98, {
				["data"] = p92,
				["ctx"] = v94
			})
			v93.setMore(#v_u_21.waiting() + #v_u_30)
			v_u_21.Changed:Fire()
		else
			v94.more = #v_u_21.waiting() + #v_u_30
			if v_u_31 ~= true then
				v_u_31 = true
				local v_u_99 = true
				local function v100()
					-- upvalues: (copy) v_u_99, (ref) v_u_17, (ref) v_u_23
					if v_u_99 then
						v_u_17.duck(v_u_23.duck or "opening", "opening")
					else
						v_u_17.unduck("opening")
					end
				end
				local v101, v102 = pcall(v100)
				if not v101 then
					v_u_20.warn((("the opening\'s duck: %*"):format(v102)))
				end
			end
			v93.show(p92, v94)
			v_u_21.Changed:Fire()
		end
	end
end
local function v_u_110() -- name: openNext
	-- upvalues: (ref) v_u_24, (copy) v_u_30, (copy) v_u_21, (ref) v_u_31, (copy) v_u_17, (copy) v_u_23, (copy) v_u_20
	local v104 = v_u_24
	if v104 == nil then
		return
	else
		local v105 = table.remove(v_u_30, 1)
		if v105 then
			v105.ctx.more = #v_u_21.waiting() + #v_u_30
			if v_u_31 ~= true then
				v_u_31 = true
				local v_u_106 = true
				local function v107()
					-- upvalues: (copy) v_u_106, (ref) v_u_17, (ref) v_u_23
					if v_u_106 then
						v_u_17.duck(v_u_23.duck or "opening", "opening")
					else
						v_u_17.unduck("opening")
					end
				end
				local v108, v109 = pcall(v107)
				if not v108 then
					v_u_20.warn((("the opening\'s duck: %*"):format(v109)))
				end
			end
			v104.show(v105.data, v105.ctx)
			v_u_21.Changed:Fire()
		elseif not v_u_21.open(nil) then
			v104.close()
		end
	end
end
local function v_u_112() -- name: oddsCtx
	-- upvalues: (copy) v_u_18
	local _, v111 = v_u_18.odds("worn")
	return v111
end
local v_u_113 = 0
function v_u_21.devState() -- name: devState
	-- upvalues: (copy) v_u_11, (ref) v_u_24, (copy) v_u_18, (copy) v_u_25, (copy) v_u_21, (copy) v_u_30, (ref) v_u_26, (ref) v_u_29, (ref) v_u_31, (copy) v_u_13
	if not v_u_11.studio() then
		return nil
	end
	local v114 = v_u_24
	local v115 = v_u_18.wallet()
	local v116 = {}
	for v117 in v_u_25 do
		table.insert(v116, v117)
	end
	local v118 = {
		["variant"] = v_u_18.variant()
	}
	local v119
	if v115 then
		v119 = v115.pending
	else
		v119 = nil
	end
	v118.pending = v119
	v118.waiting = #v_u_21.waiting()
	v118.queued = #v_u_30
	v118.opened = v116
	v118.asking = v_u_26
	v118.offered = v_u_29
	v118.ducked = v_u_31
	v118.progress = v_u_18.progress()
	local v120
	if v114 then
		v120 = v114.state()
	else
		v120 = nil
	end
	v118.opening = v120
	v118.odds = v_u_13.state()
	return v118
end
function v_u_21.devCards(p121, p122, p123, p124) -- name: devCards
	-- upvalues: (copy) v_u_11, (copy) v_u_19, (copy) v_u_21, (ref) v_u_113, (copy) v_u_22, (copy) v_u_9, (copy) v_u_3, (copy) v_u_2
	if not v_u_11.studio() then
		return nil
	end
	local v125 = table.clone(v_u_19.view() or {})
	if p121 == false then
		v125.variant = "coins"
		v125.cards = nil
		v_u_19.devView(v125)
		return v_u_21.devState()
	end
	local v126 = os.time()
	local v127 = {}
	for v128 = 1, math.max(0, p122 or 2) do
		v_u_113 = v_u_113 + 1
		local v129 = {
			["id"] = nil,
			["tier"] = nil,
			["source"] = "match",
			["at"] = nil,
			["first"] = nil,
			["played"] = nil,
			["id"] = ("dev-%*"):format(v_u_113),
			["tier"] = v_u_22.order[(v128 - 1) % #v_u_22.order + 1],
			["at"] = v126 - (10 - v128),
			["first"] = p123 == true and v128 == 1 and true or nil
		}
		local v130
		if p124 and (p124 ~= "" and (p123 ~= true or v128 ~= 1)) then
			v130 = p124
		else
			v130 = nil
		end
		v129.played = v130
		table.insert(v127, v129)
	end
	local v131 = {}
	local v132 = {}
	for _, v133 in v_u_9.list do
		v131[v133.id] = v133.id == "baker" and 3 or 2
		v132[v133.id] = v_u_3.need(v133.id, v133.id == "baker" and 1 or 0)
	end
	v125.variant = "cards"
	v125.cards = {
		["have"] = nil,
		["need"] = nil,
		["pending"] = nil,
		["crate"] = nil,
		["opened"] = 1,
		["crates"] = 0,
		["have"] = v131,
		["need"] = v132,
		["pending"] = v127,
		["crate"] = {
			["robux"] = nil,
			["forSale"] = true,
			["robux"] = v_u_2.products.first.robux
		}
	}
	v125.owned = v125.owned or {
		["baker"] = 1
	}
	v_u_19.devView(v125)
	return v_u_21.devState()
end
function v_u_21.devProgress(p134, p135, p136, p137) -- name: devProgress
	-- upvalues: (copy) v_u_11, (copy) v_u_5, (copy) v_u_22, (copy) v_u_18, (copy) v_u_21
	if not v_u_11.studio() then
		return nil
	end
	local v138 = (not p134 or v_u_5.rank(p134) <= 0) and "worn" or p134
	local v139 = v_u_5.rank(v138)
	local v140 = v_u_22.order[v139 + 1]
	local v141 = p135 ~= "kill" and (p135 ~= "place" and p135 ~= "final") and "start" or p135
	v_u_18.devProgress({
		["tier"] = nil,
		["reason"] = nil,
		["kills"] = nil,
		["place"] = nil,
		["next"] = nil,
		["toNext"] = nil,
		["tier"] = v138,
		["reason"] = v141,
		["kills"] = p136 or 0,
		["next"] = v140,
		["toNext"] = p137
	})
	return v_u_21.devState()
end
local function v_u_156(p142, p143, p144, p145, p146, p147) -- name: built
	-- upvalues: (copy) v_u_3
	local v148 = {}
	for _, v149 in p145 do
		local v150 = p147[v149.role] or 0
		v148[v149.role] = {
			["have"] = p146[v149.role] or 0,
			["need"] = v_u_3.need(v149.role, v150),
			["level"] = v150
		}
	end
	local v151 = table.clone(p146)
	local v152 = table.clone(p147)
	local v153, v154, v155 = v_u_3.apply(v151, v152, p145)
	return {
		["id"] = p142,
		["tier"] = p143,
		["source"] = p144,
		["cards"] = p145,
		["unlocked"] = v153,
		["after"] = v154,
		["before"] = v148,
		["gains"] = v155
	}
end
function v_u_21.devOpening(p157, p158, p159, p160, p161) -- name: devOpening
	-- upvalues: (copy) v_u_11, (ref) v_u_113, (copy) v_u_5, (copy) v_u_2, (copy) v_u_3, (copy) v_u_18, (copy) v_u_156, (copy) v_u_21
	if not v_u_11.studio() then
		return nil
	end
	v_u_113 = v_u_113 + 1
	local v162 = (not p157 or v_u_5.rank(p157) <= 0) and "gilded" or p157
	local v163 = p158 == "crate" and "crate" or "match"
	local v164 = {
		"baker",
		"scavenger",
		"fighter",
		"hunter",
		"assassin"
	}
	if p160 == nil then
		p160 = "fighter"
	elseif p160 == "" then
		p160 = nil
	end
	local v165 = #v164
	local v166 = {}
	for v167 = 1, math.clamp(p159 or 3, 1, v165) do
		local v168 = v164[v167]
		table.insert(v166, v168)
	end
	if p160 and not table.find(v166, p160) then
		v166[#v166] = p160
	end
	table.sort(v166, function(p169, p170)
		-- upvalues: (ref) v_u_5, (ref) v_u_2
		return v_u_5.rarityRank(v_u_2.rarity[p169] or "") < v_u_5.rarityRank(v_u_2.rarity[p170] or "")
	end)
	local v171 = {
		["baker"] = 2
	}
	local v172 = {}
	local v173 = {}
	for v174, v175 in v166 do
		local v176 = v171[v175] or 0
		local v177 = v_u_2.rarity[v175] or "COMMON"
		local v178 = v177 == "LEGENDARY" and 1 or (v177 == "EPIC" and 3 or 6)
		if v175 == p160 then
			v171[v175] = nil
			v173[v175] = v_u_3.unlockOf(v175) - 2
			v178 = math.max(v178, 4)
		elseif v174 == 1 and (p161 or 0) > 0 then
			v173[v175] = 0
			local v179 = 0
			for v180 = 1, p161 do
				v179 = v179 + v_u_3.need(v175, v176 + v180 - 1)
			end
			local v181 = v179 + 2
			v178 = math.max(v178, v181)
		else
			v173[v175] = 1
		end
		if v163 == "crate" then
			v178 = v178 * 6
		end
		table.insert(v172, {
			["role"] = v175,
			["count"] = v178
		})
	end
	v_u_18.devOpening((v_u_156(("dev-open-%*"):format(v_u_113), v162, v163, v172, v173, v171)))
	return v_u_21.devState()
end
function v_u_21.devCrate(p182) -- name: devCrate
	-- upvalues: (copy) v_u_11, (ref) v_u_113, (copy) v_u_10, (copy) v_u_3, (copy) v_u_18, (copy) v_u_156, (copy) v_u_21
	if not v_u_11.studio() then
		return nil
	end
	v_u_113 = v_u_113 + 1
	local v183 = p182 == "later" and {
		["baker"] = 4,
		["scavenger"] = 2,
		["fighter"] = 1
	} or {
		["baker"] = 1
	}
	local v184 = v_u_10.new(v_u_113 * 7919)
	local v185 = v_u_3.rollCrate(v184, {
		["levels"] = nil,
		["have"] = nil,
		["crates"] = 0,
		["levels"] = v183,
		["have"] = {}
	})
	v_u_18.devOpening((v_u_156(("dev-crate-%*"):format(v_u_113), "construct", "crate", v185, {}, v183)))
	return v_u_21.devState()
end
function v_u_21.devFirst() -- name: devFirst
	-- upvalues: (copy) v_u_11, (ref) v_u_113, (copy) v_u_3, (copy) v_u_10, (copy) v_u_156, (copy) v_u_18, (copy) v_u_21
	if not v_u_11.studio() then
		return nil
	end
	v_u_113 = v_u_113 + 1
	local v186 = v_u_3.rollFirst(v_u_10.new(v_u_113))
	local v187 = v_u_156(("dev-first-%*"):format(v_u_113), "worn", "match", v186, {}, {})
	v187.first = true
	v_u_18.devOpening(v187)
	return v_u_21.devState()
end
function v_u_21.devOffer() -- name: devOffer
	-- upvalues: (copy) v_u_11, (ref) v_u_29, (copy) v_u_21
	if not v_u_11.studio() then
		return nil
	end
	v_u_29 = false
	v_u_21.ready()
	return v_u_21.devState()
end
function v_u_21.devSkip() -- name: devSkip
	-- upvalues: (ref) v_u_24, (copy) v_u_11, (copy) v_u_21
	local v188 = v_u_24
	if not v_u_11.studio() or v188 == nil then
		return nil
	end
	v188.skip()
	return v_u_21.devState()
end
function v_u_21.devTap() -- name: devTap
	-- upvalues: (ref) v_u_24, (copy) v_u_11, (copy) v_u_21
	local v189 = v_u_24
	if not v_u_11.studio() or v189 == nil then
		return nil
	end
	v189.tap()
	return v_u_21.devState()
end
function v_u_21.devKey(p190) -- name: devKey
	-- upvalues: (ref) v_u_24, (copy) v_u_11, (copy) v_u_21
	local v191 = v_u_24
	return v_u_11.studio() and (v191 ~= nil and type(p190) == "string") and {
		["ran"] = v191.devPress(p190),
		["state"] = v_u_21.devState()
	} or nil
end
function v_u_21.devClose() -- name: devClose
	-- upvalues: (ref) v_u_24, (copy) v_u_11, (copy) v_u_21
	local v192 = v_u_24
	if not v_u_11.studio() or v192 == nil then
		return nil
	end
	v192.close()
	return v_u_21.devState()
end
function v_u_21.devAsk(p193) -- name: devAsk
	-- upvalues: (ref) v_u_24, (copy) v_u_11, (copy) v_u_5, (copy) v_u_21
	local v194 = v_u_24
	if not v_u_11.studio() or v194 == nil then
		return nil
	end
	v194.ask({
		["tier"] = nil,
		["source"] = "match",
		["tier"] = (not p193 or v_u_5.rank(p193) <= 0) and "iron" or p193
	})
	v_u_21.Changed:Fire()
	return v_u_21.devState()
end
function v_u_21.devAt(p195, p196) -- name: devAt
	-- upvalues: (ref) v_u_24, (copy) v_u_11, (copy) v_u_21
	local v197 = v_u_24
	if not v_u_11.studio() or v197 == nil then
		return nil
	end
	v197.devAt(p195 or 1, p196 or 0)
	return v_u_21.devState()
end
function v_u_21.devOdds(p198) -- name: devOdds
	-- upvalues: (copy) v_u_11, (ref) v_u_24, (copy) v_u_4, (copy) v_u_13, (copy) v_u_18, (copy) v_u_21
	if not v_u_11.studio() then
		return nil
	end
	local v199 = v_u_24
	local v200
	if v199 then
		v200 = v199.state()
	else
		v200 = nil
	end
	local v201 = p198 or (not (v200 and v200.tier) and "worn" or v_u_4.kindOf(v200.tier, v200.source, v200.first))
	local v202 = v_u_13.open
	local _, v203 = v_u_18.odds("worn")
	v202(v201, v203)
	return v_u_21.devState()
end
function v_u_21.devHold(p204) -- name: devHold
	-- upvalues: (copy) v_u_11, (copy) v_u_14, (copy) v_u_21
	if not v_u_11.studio() then
		return nil
	end
	v_u_14.devHold(p204)
	return v_u_21.devState()
end
function v_u_21.setAgain(p205) -- name: setAgain
	-- upvalues: (ref) v_u_33
	v_u_33 = p205
end
function v_u_21.init() -- name: init end
function v_u_21.start() -- name: start
	-- upvalues: (ref) v_u_24, (copy) v_u_14, (copy) v_u_21, (copy) v_u_110, (ref) v_u_31, (copy) v_u_17, (copy) v_u_23, (copy) v_u_20, (copy) v_u_30, (copy) v_u_112, (copy) v_u_19, (ref) v_u_33, (copy) v_u_18, (copy) v_u_103, (copy) v_u_80
	local function v215()
		-- upvalues: (ref) v_u_24, (ref) v_u_14, (ref) v_u_21, (ref) v_u_110, (ref) v_u_31, (ref) v_u_17, (ref) v_u_23, (ref) v_u_20, (ref) v_u_30, (ref) v_u_112, (ref) v_u_19, (ref) v_u_33, (ref) v_u_18, (ref) v_u_103, (ref) v_u_80
		local v213 = {
			["open"] = function(p206) -- name: open
				-- upvalues: (ref) v_u_21
				v_u_21.open(p206)
			end,
			["next"] = v_u_110,
			["later"] = function() -- name: later end,
			["closed"] = function() -- name: closed
				-- upvalues: (ref) v_u_31, (ref) v_u_17, (ref) v_u_23, (ref) v_u_20, (ref) v_u_21, (ref) v_u_30, (ref) v_u_110
				if v_u_31 ~= false then
					v_u_31 = false
					local v_u_207 = false
					local function v208()
						-- upvalues: (copy) v_u_207, (ref) v_u_17, (ref) v_u_23
						if v_u_207 then
							v_u_17.duck(v_u_23.duck or "opening", "opening")
						else
							v_u_17.unduck("opening")
						end
					end
					local v209, v210 = pcall(v208)
					if not v209 then
						v_u_20.warn((("the opening\'s duck: %*"):format(v210)))
					end
				end
				v_u_21.Changed:Fire()
				if #v_u_30 > 0 then
					task.defer(v_u_110)
				end
			end,
			["odds"] = v_u_112,
			["equip"] = function(p211) -- name: equip
				-- upvalues: (ref) v_u_19
				v_u_19.select(p211)
			end,
			["equipped"] = function() -- name: equipped
				-- upvalues: (ref) v_u_19
				return v_u_19.equipped()
			end,
			["again"] = function() -- name: again
				-- upvalues: (ref) v_u_33
				local v212 = v_u_33
				if v212 then
					v212()
				end
			end
		}
		v_u_24 = v_u_14.new(v213)
		v_u_18.opened:Connect(v_u_103)
		v_u_19.Changed:Connect(v_u_80)
		v_u_19.Changed:Connect(function()
			-- upvalues: (ref) v_u_24
			local v214 = v_u_24
			if v214 then
				v214.refresh()
			end
		end)
		v_u_80()
	end
	local v216, v217 = pcall(v215)
	if not v216 then
		v_u_20.warn((("OpeningController start failed: %*"):format(v217)))
	end
end
return v_u_21