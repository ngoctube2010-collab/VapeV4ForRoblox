local v_u_1 = game:GetService("ReplicatedFirst")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = require(v_u_2.Shared.Logic.ClassMenu)
local v_u_4 = require(v_u_2.Shared.Config.RolesUi)
local v_u_5 = require(v_u_2.Shared.Config.Economy)
local v6 = require(v_u_2.Shared.Util.Log)
local v_u_7 = require(v_u_2.Shared.Config.Roles)
local v_u_8 = require(v_u_2.Shared.Logic.DeckText)
require(v_u_2.Shared.Types.Cards)
require(v_u_2.Shared.Types.Roles)
local v_u_9 = require(v_u_2.Shared.Logic.RolesText)
local v_u_10 = require(v_u_2.Shared.Net.Remotes)
local v_u_11 = require(v_u_2.Shared.Util.Sandbox)
local v12 = require(v_u_2.Shared.Util.Signal)
local v_u_13 = require(v_u_2.Shared.Util.Trove)
local v_u_14 = require(v_u_2.Shared.Config.Ui)
local v_u_15 = require(v_u_2.Client.UI.Button)
local v_u_16 = require(v_u_2.Client.UI.Create)
local v_u_17 = require(v_u_2.Client.UI.MenuStack)
local v_u_18 = require(v_u_2.Client.UI.Scale)
local v_u_19 = require(v_u_2.Client.Audio.Sfx)
local v_u_20 = require(v_u_2.Client.UI.Theme)
local v_u_21 = require(v_u_2.Client.UI.Toast)
local v_u_22 = require(v_u_2.Client.Input.Touches)
local v_u_23 = require(script.Parent.Parent.Roles.ClassPanel)
local v_u_24 = require(script.Parent.Parent.Roles.CoinChip)
local v_u_25 = require(script.Parent.Parent.Roles.Crate)
local v_u_26 = require(script.Parent.Parent.Roles.DeckChip)
local v_u_27 = require(script.Parent.Parent.Roles.Payout)
local v_u_28 = require(script.Parent.Parent.Roles.Picker)
local v_u_29 = require(script.Parent.Parent.Roles.Shop)
local v_u_30 = require(script.Parent.Parent.Roles.Text)
local v_u_31 = v6.scope("RoleController")
local v_u_32 = {
	["Name"] = "RoleController",
	["Priority"] = 14,
	["Changed"] = nil,
	["OpenChanged"] = nil,
	["Changed"] = v12.new(),
	["OpenChanged"] = v12.new()
}
local v_u_33 = {
	["veteran"] = "role.veteran",
	["relevel"] = "role.relevel",
	["provided"] = "role.provided",
	["bought"] = "role.bought"
}
local v_u_34 = v_u_13.new()
local v_u_35 = nil
local v_u_36 = nil
local v_u_37 = 0
local v_u_38 = {}
local v_u_39 = nil
local v_u_40 = nil
local v_u_41 = false
local v_u_42 = false
local v_u_43 = false
local v_u_44 = {}
local v_u_45 = nil
local v_u_46 = 0
local v_u_47 = {}
local v_u_48 = false
local v_u_49 = {}
local v_u_50 = nil
local v_u_51 = nil
local function v_u_90(p52) -- name: read
	-- upvalues: (copy) v_u_7, (copy) v_u_8
	if type(p52) ~= "table" then
		return nil
	end
	local function v56(p53) -- name: ids
		-- upvalues: (ref) v_u_7
		local v54 = {}
		if type(p53) == "table" then
			for _, v55 in p53 do
				if not v_u_7.valid(v55) then
					continue
				end
				table.insert(v54, v55)
			end
		end
		return v54
	end
	local v57 = {}
	local v58 = p52.owned
	if type(v58) == "table" then
		for v59, v60 in p52.owned do
			if not v_u_7.valid(v59) or type(v60) ~= "number" then
				continue
			end
			v57[v59] = v60
		end
	end
	local v61 = {}
	local v62 = p52.prices
	if type(v62) == "table" then
		for v63, v64 in p52.prices do
			if not v_u_7.valid(v63) or type(v64) ~= "table" then
				continue
			end
			local v65 = {}
			local v66 = v64.coins
			local v67
			if type(v66) == "number" then
				v67 = v64.coins
			else
				v67 = nil
			end
			v65.coins = v67
			local v68 = v64.robux
			local v69
			if type(v68) == "number" then
				v69 = v64.robux
			else
				v69 = nil
			end
			v65.robux = v69
			v65.forSale = v64.forSale == true
			v61[v63] = v65
		end
	end
	local v70 = nil
	local v71 = p52.limitedOffer
	if type(v71) == "table" then
		for v72, v73 in p52.limitedOffer do
			if not v_u_7.valid(v72) or v73 ~= true then
				continue
			end
			v70 = v70 or {}
			v70[v72] = true
		end
	end
	local v74 = p52.packs
	local v75
	if type(v74) == "table" then
		v75 = {}
		for v76, v77 in p52.packs do
			if type(v76) ~= "string" or type(v77) ~= "table" then
				continue
			end
			local v78 = v77.robux
			if type(v78) ~= "number" then
				continue
			end
			v75[v76] = {
				["robux"] = v77.robux,
				["forSale"] = v77.forSale == true
			}
		end
	else
		v75 = nil
	end
	local v79 = {}
	local v80 = p52.coins
	v79.coins = (type(v80) ~= "number" or v80 ~= v80) and 0 or v80
	v79.owned = v57
	local v81 = p52.selected
	v79.selected = type(v81) ~= "string" and "" or p52.selected
	v79.free = v56(p52.free)
	local v82 = p52.freeEndsAt
	v79.freeEndsAt = (type(v82) ~= "number" or v82 ~= v82) and 0 or v82
	v79.next = v56(p52.next)
	v79.starter = p52.starter == true
	v79.prices = v61
	v79.locked = p52.locked == true
	v79.busy = p52.busy == true
	local v83 = p52.vet
	local v84
	if type(v83) == "number" and p52.vet > 0 then
		v84 = p52.vet
	else
		v84 = nil
	end
	v79.vet = v84
	v79.relevel = p52.relevel == true and true or nil
	v79.packs = v75
	local v85 = p52.bought
	local v86
	if type(v85) == "number" and p52.bought > 0 then
		v86 = p52.bought
	else
		v86 = nil
	end
	v79.bought = v86
	local v87 = p52.provided
	local v88
	if type(v87) == "number" and p52.provided > 0 then
		v88 = p52.provided
	else
		v88 = nil
	end
	v79.provided = v88
	v79.variant = p52.variant == "cards" and "cards" or (p52.variant == "coins" and "coins" or nil)
	local v89
	if p52.variant == "cards" then
		v89 = v_u_8.wallet(p52.cards)
		v89.crate.offered = v89.crate.offered == true
	else
		v89 = nil
	end
	v79.cards = v89
	v79.limitedOffer = v70
	return v79
end
function v_u_32.view() -- name: view
	-- upvalues: (ref) v_u_35, (ref) v_u_36
	local v91 = v_u_35
	if v91 == nil then
		return nil
	end
	local v92 = v_u_36
	if not v92 or v92 == v91.selected then
		return v91
	end
	local v93 = table.clone(v91)
	v93.selected = v92
	return v93
end
function v_u_32.equipped() -- name: equipped
	-- upvalues: (copy) v_u_32, (copy) v_u_9
	local v94 = v_u_32.view()
	if v94 == nil then
		return nil, 1
	end
	local v95, v96 = v_u_9.equipped(v94)
	return v95, v96
end
function v_u_32.owns(p97) -- name: owns
	-- upvalues: (copy) v_u_32, (copy) v_u_9
	local v98 = v_u_32.view()
	if v98 then
		return v_u_9.levelOf(v98, p97)
	else
		return nil
	end
end
function v_u_32.price(p99) -- name: price
	-- upvalues: (copy) v_u_32, (copy) v_u_7, (copy) v_u_9
	local v100 = v_u_32.view()
	if v100 == nil or not v_u_7.valid(p99) then
		return nil
	else
		return v_u_9.price(v100, p99)
	end
end
function v_u_32.locked() -- name: locked
	-- upvalues: (ref) v_u_35, (copy) v_u_38
	if v_u_35 ~= nil and v_u_35.locked then
		return true
	end
	for _, v101 in v_u_38 do
		if not v101 then
			continue
		end
		return true
	end
	return false
end
local function v_u_106() -- name: changed
	-- upvalues: (copy) v_u_32, (copy) v_u_49, (ref) v_u_39, (ref) v_u_40, (ref) v_u_51
	v_u_32.Changed:Fire(v_u_32.view())
	for v102 in v_u_49 do
		v102.refresh()
	end
	local v103 = v_u_39
	if v103 then
		v103.refresh()
	end
	local v104 = v_u_40
	if v104 then
		v104.refresh()
	end
	local v105 = v_u_51
	if v105 then
		v105.refresh()
	end
end
function v_u_32.setLock(p107, p108) -- name: setLock
	-- upvalues: (copy) v_u_32, (copy) v_u_38, (copy) v_u_106
	local v109 = v_u_32.locked()
	if p108 then
		v_u_38[p107] = true
	else
		v_u_38[p107] = nil
	end
	if v_u_32.locked() ~= v109 then
		v_u_106()
	end
end
local function v_u_117(p110) -- name: whenUncovered
	-- upvalues: (ref) v_u_43, (ref) v_u_45, (copy) v_u_1, (ref) v_u_44, (copy) v_u_4, (copy) v_u_34
	if not v_u_43 and (v_u_45 == nil and v_u_1:GetAttribute("CoverLifted") == true) then
		v_u_43 = true
	end
	if v_u_43 then
		p110()
		return
	else
		local v111 = v_u_44
		table.insert(v111, p110)
		if not v_u_45 then
			local v_u_112 = v_u_4.told
			local v116 = task.spawn(function()
				-- upvalues: (ref) v_u_1, (copy) v_u_112, (ref) v_u_43, (ref) v_u_45, (ref) v_u_44
				local v113 = os.clock()
				while v_u_1:GetAttribute("CoverLifted") ~= true and os.clock() - v113 < v_u_112.coverWaitS do
					task.wait(v_u_112.pollS)
				end
				task.wait(v_u_112.afterS)
				v_u_43 = true
				v_u_45 = nil
				local v114 = v_u_44
				v_u_44 = {}
				for _, v115 in v114 do
					v115()
				end
			end)
			v_u_45 = v116
			v_u_34:Add(v116)
		end
	end
end
local function v_u_127(p118, p119, p_u_120) -- name: stateToast
	-- upvalues: (copy) v_u_9, (copy) v_u_33, (copy) v_u_21, (copy) v_u_19, (copy) v_u_117, (ref) v_u_46, (copy) v_u_4, (copy) v_u_34
	local v_u_121 = v_u_9.toast(p118, p119)
	local v_u_122 = v_u_33[p118]
	local function v_u_123() -- name: show
		-- upvalues: (ref) v_u_21, (copy) v_u_121, (copy) v_u_122, (copy) p_u_120, (ref) v_u_19
		v_u_21.show({
			["text"] = nil,
			["sub"] = nil,
			["tone"] = "Friendly",
			["key"] = nil,
			["onShown"] = nil,
			["text"] = v_u_121.text,
			["sub"] = v_u_121.sub,
			["key"] = v_u_122 or "role",
			["onShown"] = p_u_120 and function()
				-- upvalues: (ref) v_u_19, (ref) p_u_120
				v_u_19.ui(p_u_120)
			end or nil
		})
	end
	if v_u_122 == nil then
		v_u_123()
	else
		v_u_117(function()
			-- upvalues: (ref) v_u_46, (ref) v_u_4, (ref) v_u_34, (copy) v_u_123
			local v124 = os.clock()
			local v125 = v_u_46
			local v126 = math.max(v124, v125)
			v_u_46 = v126 + v_u_4.told.gapS
			if v124 < v126 then
				v_u_34:Add(task.delay(v126 - v124, v_u_123))
			else
				v_u_123()
			end
		end)
	end
end
function v_u_32.onCards() -- name: onCards
	-- upvalues: (copy) v_u_8, (ref) v_u_35
	return v_u_8.isCards(v_u_35)
end
function v_u_32.crateOffered() -- name: crateOffered
	-- upvalues: (copy) v_u_8, (ref) v_u_35
	return v_u_8.crateOffered(v_u_35)
end
function v_u_32.useDeck(p128) -- name: useDeck
	-- upvalues: (ref) v_u_50
	v_u_50 = p128
end
local function v_u_132(p129, p130) -- name: refuse
	-- upvalues: (copy) v_u_19, (copy) v_u_14, (copy) v_u_32, (copy) v_u_8, (ref) v_u_48, (copy) v_u_9, (copy) v_u_21
	v_u_19.ui(v_u_14.sounds.denied)
	local v131
	if v_u_32.onCards() and not p130 then
		v131 = v_u_8.reason(p129, v_u_48)
	else
		v131 = v_u_9.reason(p129, v_u_48, p130)
	end
	v_u_21.show({
		["text"] = nil,
		["sub"] = nil,
		["tone"] = "Hazard",
		["key"] = "role",
		["text"] = v131
	})
end
local function v_u_141(p133) -- name: onState
	-- upvalues: (copy) v_u_90, (copy) v_u_31, (ref) v_u_35, (ref) v_u_36, (copy) v_u_8, (copy) v_u_7, (copy) v_u_127, (copy) v_u_9, (copy) v_u_4, (ref) v_u_41, (ref) v_u_42, (ref) v_u_51, (copy) v_u_32, (copy) v_u_106
	local v134 = v_u_90(p133)
	if v134 == nil then
		v_u_31.once("badState", "RoleState that is not a table")
	else
		local v135 = v_u_35
		v_u_35 = v134
		if v_u_36 and v134.selected == v_u_36 then
			v_u_36 = nil
		end
		if v135 and not (v_u_8.isCards(v134) or v_u_8.isCards(v135)) then
			for _, v136 in v_u_7.ids do
				if v134.owned[v136] == nil or v135.owned[v136] ~= nil then
					continue
				end
				v_u_127("unlocked", {
					["NAME"] = v_u_9.name(v136)
				}, v_u_4.sounds.unlock)
			end
		end
		local v137 = v134.vet
		if v137 and not v_u_41 then
			v_u_41 = true
			v_u_127("veteran", {
				["N"] = v_u_9.number(v137)
			})
		end
		if v134.relevel and not v_u_42 then
			v_u_42 = true
			v_u_127("relevel", {}, v_u_4.sounds.unlock)
		end
		local v138 = v134.provided
		if v138 then
			v_u_127("provided", {
				["N"] = v_u_9.number(v138)
			}, v_u_4.sounds.unlock)
		end
		local v139 = v134.bought
		if v139 then
			v_u_127("bought", {
				["N"] = v_u_9.number(v139)
			}, v_u_4.sounds.unlock)
		end
		local v140 = v_u_51
		if v140 and (v140.isOpen() and not v_u_32.crateOffered()) then
			v140.close()
		end
		v_u_106()
	end
end
function v_u_32.act(p142, p143) -- name: act
	-- upvalues: (copy) v_u_32
	local v144 = p142.kind
	if p142.enabled then
		if v144 == "equip" then
			v_u_32.select(p143)
			return
		elseif v144 == "level" then
			v_u_32.levelUp(p143, p142.to)
			return
		elseif v144 == "buy" or v144 == "robux" then
			v_u_32.buy(p143, p142.currency or "coins")
		elseif v144 == "coins" then
			v_u_32.openShop()
		end
	else
		return
	end
end
local function v_u_154() -- name: panelTop
	-- upvalues: (ref) v_u_39, (ref) v_u_40, (ref) v_u_51
	local v145 = nil
	local v146 = v_u_39
	local v147
	if v146 and v146.isOpen() then
		v147 = v146.layout()
	else
		v147 = nil
	end
	if v147 then
		v145 = v147.y
	end
	local v148 = v_u_40
	local v149
	if v148 and v148.isOpen() then
		v149 = v148.layout()
	else
		v149 = nil
	end
	if v149 then
		local v150 = v149.y
		v145 = math.min(v145 or (1 / 0), v150)
	end
	local v151 = v_u_51
	local v152
	if v151 and v151.isOpen() then
		v152 = v151.layout()
	else
		v152 = nil
	end
	if v152 then
		local v153 = v152.y
		v145 = math.min(v145 or (1 / 0), v153)
	end
	return v145
end
local function v_u_155() -- name: fireOpen
	-- upvalues: (copy) v_u_21, (copy) v_u_154, (copy) v_u_32
	v_u_21.setOver((v_u_154()))
	v_u_32.OpenChanged:Fire(v_u_32.isOpen())
end
local function v_u_158() -- name: shopUp
	-- upvalues: (ref) v_u_40
	local v156 = v_u_40
	local v157
	if v156 == nil then
		v157 = false
	else
		v157 = v156.isOpen()
	end
	return v157
end
local function v_u_161() -- name: crateUp
	-- upvalues: (ref) v_u_51
	local v159 = v_u_51
	local v160
	if v159 == nil then
		v160 = false
	else
		v160 = v159.isOpen()
	end
	return v160
end
local function v_u_164() -- name: pickerUp
	-- upvalues: (ref) v_u_39
	local v162 = v_u_39
	local v163
	if v162 == nil then
		v163 = false
	else
		v163 = v162.isOpen()
	end
	return v163
end
local function v_u_168() -- name: ensureShop
	-- upvalues: (ref) v_u_40, (copy) v_u_29, (copy) v_u_17, (copy) v_u_158, (copy) v_u_32, (copy) v_u_155
	local v165 = v_u_40
	if v165 then
		return v165
	end
	local v167 = v_u_29.new(v_u_17.layer("shop", v_u_158), {
		["view"] = v_u_32.view,
		["buy"] = function(p166) -- name: buy
			-- upvalues: (ref) v_u_32
			v_u_32.buyCoins(p166)
		end,
		["opened"] = v_u_155,
		["closed"] = v_u_155
	})
	v_u_40 = v167
	return v167
end
local function v_u_171() -- name: ensureCrate
	-- upvalues: (ref) v_u_51, (copy) v_u_25, (copy) v_u_17, (copy) v_u_161, (copy) v_u_32, (copy) v_u_155
	local v169 = v_u_51
	if v169 then
		return v169
	end
	local v170 = v_u_25.new(v_u_17.layer("crate", v_u_161), {
		["view"] = v_u_32.view,
		["locked"] = v_u_32.locked,
		["buy"] = function() -- name: buy
			-- upvalues: (ref) v_u_32
			v_u_32.buyCrate()
		end,
		["opened"] = v_u_155,
		["closed"] = v_u_155
	})
	v_u_51 = v170
	return v170
end
function v_u_32.openShop() -- name: openShop
	-- upvalues: (copy) v_u_32, (copy) v_u_171, (copy) v_u_19, (copy) v_u_14, (copy) v_u_168
	if v_u_32.onCards() then
		if v_u_32.crateOffered() then
			local v172 = v_u_171()
			if not v172.isOpen() then
				v_u_19.ui(v_u_14.sounds.open)
				v172.open()
			end
		end
	else
		local v173 = v_u_168()
		if not v173.isOpen() then
			v_u_19.ui(v_u_14.sounds.open)
			v173.open()
		end
		return
	end
end
function v_u_32.closeShop() -- name: closeShop
	-- upvalues: (ref) v_u_40, (ref) v_u_51
	local v174 = v_u_40
	if v174 and v174.isOpen() then
		v174.close()
	end
	local v175 = v_u_51
	if v175 and v175.isOpen() then
		v175.close()
	end
end
function v_u_32.shopOpen() -- name: shopOpen
	-- upvalues: (ref) v_u_40, (ref) v_u_51
	local v176 = v_u_40
	local v177 = v_u_51
	local v178 = v176 ~= nil and v176.isOpen()
	if not v178 then
		if v177 == nil then
			v178 = false
		else
			v178 = v177.isOpen()
		end
	end
	return v178
end
local function v_u_182() -- name: ensurePicker
	-- upvalues: (ref) v_u_39, (copy) v_u_28, (copy) v_u_17, (copy) v_u_164, (copy) v_u_32, (copy) v_u_155
	local v179 = v_u_39
	if v179 then
		return v179
	end
	local v181 = v_u_28.new(v_u_17.layer("picker", v_u_164), {
		["view"] = v_u_32.view,
		["locked"] = v_u_32.locked,
		["equip"] = function(p180) -- name: equip
			-- upvalues: (ref) v_u_32
			v_u_32.select(p180)
		end,
		["act"] = v_u_32.act,
		["closed"] = v_u_155,
		["opened"] = v_u_155,
		["coins"] = function() -- name: coins
			-- upvalues: (ref) v_u_32
			v_u_32.openShop()
		end
	})
	v_u_39 = v181
	return v181
end
function v_u_32.open(p183) -- name: open
	-- upvalues: (copy) v_u_182, (copy) v_u_19, (copy) v_u_14, (ref) v_u_48
	local v184 = v_u_182()
	if not v184.isOpen() then
		v_u_19.ui(v_u_14.sounds.open)
		v184.open(p183 or (v_u_48 and "after" or "lobby"))
	end
end
function v_u_32.close() -- name: close
	-- upvalues: (ref) v_u_39, (copy) v_u_32
	local v185 = v_u_39
	if v185 and v185.isOpen() then
		v185.close()
	end
	v_u_32.closeShop()
end
function v_u_32.isOpen() -- name: isOpen
	-- upvalues: (ref) v_u_39, (copy) v_u_32
	local v186 = v_u_39
	return v186 ~= nil and v186.isOpen() or v_u_32.shopOpen()
end
function v_u_32.toggle(p187) -- name: toggle
	-- upvalues: (ref) v_u_39, (copy) v_u_32
	local v188 = v_u_39
	if v_u_32.shopOpen() and not (v188 and v188.isOpen()) then
		v_u_32.closeShop()
		v_u_32.open(p187)
		return
	elseif v_u_32.isOpen() then
		v_u_32.close()
	else
		v_u_32.open(p187)
	end
end
function v_u_32.select(p_u_189) -- name: select
	-- upvalues: (copy) v_u_32, (copy) v_u_132, (copy) v_u_9, (ref) v_u_37, (ref) v_u_36, (copy) v_u_19, (copy) v_u_4, (copy) v_u_106, (copy) v_u_10, (ref) v_u_35, (copy) v_u_21
	local v190 = v_u_32.view()
	if v190 == nil then
		v_u_132("NotReady")
		return
	elseif v_u_32.locked() then
		v_u_132("Locked")
		return
	elseif v_u_9.equipped(v190) ~= p_u_189 then
		v_u_37 = v_u_37 + 1
		local v_u_191 = v_u_37
		v_u_36 = p_u_189
		v_u_19.ui(v_u_4.sounds.equip)
		v_u_106()
		task.spawn(function()
			-- upvalues: (ref) v_u_10, (copy) p_u_189, (copy) v_u_191, (ref) v_u_37, (ref) v_u_36, (ref) v_u_106, (ref) v_u_132, (ref) v_u_35, (ref) v_u_32, (ref) v_u_9, (ref) v_u_21
			local v192, v193 = v_u_10.invoke("RoleSelect", p_u_189)
			if v_u_191 == v_u_37 then
				if v192 then
					local v194 = v_u_35
					if v194 then
						local v195 = table.clone(v194)
						v195.selected = p_u_189
						v_u_35 = v195
					end
					v_u_36 = nil
					local v196 = v_u_32.view()
					local v197 = v196 and (v_u_9.levelOf(v196, p_u_189) or 1) or 1
					local v198 = v_u_9.toast("equipped", {
						["NAME"] = v_u_9.name(p_u_189),
						["N"] = v197
					})
					local v199 = {
						["text"] = nil,
						["sub"] = nil,
						["tone"] = "Neutral",
						["key"] = "role",
						["text"] = v198.text,
						["sub"] = v198.sub
					}
					v_u_21.show(v199)
					v_u_106()
				else
					v_u_36 = nil
					v_u_106()
					v_u_132(v193)
				end
			else
				return
			end
		end)
	end
end
function v_u_32.buy(p_u_200, p_u_201) -- name: buy
	-- upvalues: (copy) v_u_47, (copy) v_u_32, (copy) v_u_132, (copy) v_u_19, (copy) v_u_14, (copy) v_u_10
	if v_u_47[p_u_200] then
		return
	elseif v_u_32.locked() then
		v_u_132("Locked")
	else
		v_u_47[p_u_200] = true
		v_u_19.ui(v_u_14.sounds.click)
		task.spawn(function()
			-- upvalues: (ref) v_u_10, (copy) p_u_200, (copy) p_u_201, (ref) v_u_47, (ref) v_u_132
			local v202, v203 = v_u_10.invoke("RoleBuy", p_u_200, p_u_201)
			v_u_47[p_u_200] = nil
			if not v202 then
				v_u_132(v203)
			end
		end)
	end
end
function v_u_32.buyCrate() -- name: buyCrate
	-- upvalues: (ref) v_u_50, (copy) v_u_47, (copy) v_u_132, (copy) v_u_32, (copy) v_u_19, (copy) v_u_14
	local v_u_204 = v_u_50
	if v_u_47.crate then
		return
	elseif v_u_204 == nil then
		v_u_132("NotReady")
		return
	elseif v_u_32.crateOffered() then
		if v_u_32.locked() then
			v_u_132("Locked")
		else
			v_u_47.crate = true
			v_u_19.ui(v_u_14.sounds.click)
			task.spawn(function()
				-- upvalues: (copy) v_u_204, (ref) v_u_47, (ref) v_u_132
				local v205, v206 = v_u_204.buyCrate()
				v_u_47.crate = nil
				if not v205 then
					v_u_132(v206)
				end
			end)
		end
	else
		v_u_132("Unavailable")
		return
	end
end
function v_u_32.buyCoins(p_u_207) -- name: buyCoins
	-- upvalues: (copy) v_u_47, (copy) v_u_32, (copy) v_u_132, (copy) v_u_19, (copy) v_u_14, (copy) v_u_10
	if v_u_47[p_u_207] then
		return
	elseif v_u_32.locked() then
		v_u_132("Locked")
	else
		v_u_47[p_u_207] = true
		v_u_19.ui(v_u_14.sounds.click)
		task.spawn(function()
			-- upvalues: (ref) v_u_10, (copy) p_u_207, (ref) v_u_47, (ref) v_u_132
			local v208, v209 = v_u_10.invoke("CoinBuy", p_u_207)
			v_u_47[p_u_207] = nil
			if not v208 then
				v_u_132(v209, true)
			end
		end)
	end
end
function v_u_32.levelUp(p_u_210, p211) -- name: levelUp
	-- upvalues: (copy) v_u_47, (copy) v_u_32, (copy) v_u_9, (copy) v_u_132, (copy) v_u_19, (copy) v_u_14, (ref) v_u_50, (copy) v_u_10, (ref) v_u_39, (copy) v_u_49, (copy) v_u_4, (copy) v_u_21
	if v_u_47[p_u_210] then
		return
	else
		local v212 = v_u_32.view()
		local v213
		if v212 then
			v213 = v_u_9.levelOf(v212, p_u_210)
		else
			v213 = nil
		end
		if v212 == nil or v213 == nil then
			v_u_132(v212 == nil and "NotReady" or "NotOwned")
		else
			local v_u_214 = p211 or v213 + 1
			v_u_47[p_u_210] = true
			v_u_19.ui(v_u_14.sounds.click)
			local v_u_215
			if v_u_32.onCards() then
				v_u_215 = v_u_50
			else
				v_u_215 = nil
			end
			task.spawn(function()
				-- upvalues: (copy) v_u_215, (copy) p_u_210, (ref) v_u_10, (copy) v_u_214, (ref) v_u_47, (ref) v_u_132, (ref) v_u_39, (ref) v_u_32, (ref) v_u_49, (ref) v_u_19, (ref) v_u_4, (ref) v_u_9, (ref) v_u_21
				local v216, v217
				if v_u_215 then
					v216, v217 = v_u_215.levelUp(p_u_210)
				else
					v216, v217 = v_u_10.invoke("RoleLevelUp", p_u_210, v_u_214)
				end
				v_u_47[p_u_210] = nil
				if v216 then
					local v218 = v_u_39
					local v219 = v_u_32.isOpen()
					local v220 = false
					for v221 in v_u_49 do
						local v222 = v221.words()
						if not v222 or (v222.id ~= p_u_210 or (v219 or not v221.showing())) then
							continue
						end
						v221.burst(v_u_214)
						v220 = true
					end
					if v218 and (v218.isOpen() and v218.shownDetail() == p_u_210) then
						v218.burst(p_u_210, v_u_214)
					elseif not v220 then
						v_u_19.ui(v_u_4.sounds.level)
						local v223 = v_u_9.toast("level", {
							["NAME"] = v_u_9.name(p_u_210),
							["N"] = v_u_214
						})
						local v224 = {
							["text"] = nil,
							["sub"] = nil,
							["tone"] = "Friendly",
							["key"] = "role",
							["text"] = v223.text,
							["sub"] = v223.sub
						}
						v_u_21.show(v224)
					end
				else
					v_u_132(v217)
					return
				end
			end)
		end
	end
end
function v_u_32.chip(p225, p_u_226) -- name: chip
	-- upvalues: (copy) v_u_13, (copy) v_u_26, (copy) v_u_32, (copy) v_u_8, (copy) v_u_24, (copy) v_u_16, (copy) v_u_20, (copy) v_u_30, (copy) v_u_22, (copy) v_u_15, (copy) v_u_4, (copy) v_u_9
	local v_u_227 = v_u_13.new()
	if p_u_226 == "deck" then
		local v228 = {
			["face"] = true,
			["tap"] = nil,
			["tap"] = function() -- name: tap
				-- upvalues: (ref) v_u_32
				v_u_32.openShop()
			end
		}
		local v_u_229 = v_u_26.new(p225, v228)
		v_u_227:Add(v_u_229.destroy)
		local function v231() -- name: set
			-- upvalues: (ref) v_u_32, (copy) v_u_229, (ref) v_u_8
			local v230 = v_u_32.view()
			v_u_229.root.Visible = v_u_8.crateOffered(v230)
			v_u_229.set(v230)
		end
		local v232 = v_u_32.view()
		v_u_229.root.Visible = v_u_8.crateOffered(v232)
		v_u_229.set(v232)
		v_u_227:Connect(v_u_32.Changed, v231)
		return {
			["root"] = v_u_229.root,
			["destroy"] = function() -- name: destroy
				-- upvalues: (copy) v_u_227
				v_u_227:Clean()
			end
		}
	end
	if p_u_226 == "coins" then
		local v233 = {
			["face"] = true,
			["tap"] = nil,
			["tap"] = function() -- name: tap
				-- upvalues: (ref) v_u_32
				v_u_32.openShop()
			end
		}
		local v_u_234 = v_u_24.new(p225, v233)
		v_u_227:Add(v_u_234.destroy)
		local v235 = v_u_32.view()
		local v236 = v_u_234.root
		local v237
		if v235 == nil then
			v237 = false
		else
			v237 = not v_u_8.isCards(v235)
		end
		v236.Visible = v237
		if v235 then
			v_u_234.set(v235.coins, true)
		end
		v_u_227:Connect(v_u_32.Changed, function()
			-- upvalues: (ref) v_u_32, (copy) v_u_234, (ref) v_u_8
			local v238 = v_u_32.view()
			local v239 = v_u_234.root
			local v240
			if v238 == nil then
				v240 = false
			else
				v240 = not v_u_8.isCards(v238)
			end
			v239.Visible = v240
			if v238 then
				v_u_234.set(v238.coins, false)
			end
		end)
		return {
			["root"] = v_u_234.root,
			["destroy"] = function() -- name: destroy
				-- upvalues: (copy) v_u_227
				v_u_227:Clean()
			end
		}
	end
	local v241 = v_u_16.button
	local v242 = {
		["Name"] = nil,
		["Size"] = nil,
		["AutomaticSize"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Text"] = "",
		["Active"] = nil,
		["Selectable"] = nil,
		["Corner"] = 6,
		["Padding"] = nil,
		["List"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Name"] = p_u_226 == "class" and "ClassRow" or "NextChip",
		["Size"] = UDim2.fromOffset(0, 44),
		["AutomaticSize"] = Enum.AutomaticSize.X,
		["BackgroundColor3"] = v_u_20.Color.Soot,
		["BackgroundTransparency"] = v_u_20.Alpha.Panel,
		["Active"] = p_u_226 == "next",
		["Selectable"] = p_u_226 == "next",
		["Padding"] = {
			["Left"] = 12,
			["Right"] = nil,
			["Right"] = p_u_226 == "class" and 4 or 12
		},
		["List"] = {
			["Dir"] = "Horizontal",
			["Gap"] = 10,
			["VAlign"] = "Center"
		},
		["ZIndex"] = p225.ZIndex + 1,
		["Parent"] = p225
	}
	local v_u_243 = v241(v242)
	v_u_227:Add(v_u_243)
	local v_u_244 = v_u_30.label({
		["Name"] = "Words",
		["Parent"] = nil,
		["Size"] = 18,
		["ZIndex"] = nil,
		["Parent"] = v_u_243,
		["ZIndex"] = v_u_243.ZIndex + 1
	})
	v_u_244.LayoutOrder = 1
	local v_u_245 = p_u_226 == "class" and "pregame" or "after"
	local v_u_246 = nil
	if p_u_226 == "class" then
		local v247 = v_u_16.button
		local v248 = {
			["Name"] = "ChangeHit",
			["Size"] = nil,
			["BackgroundTransparency"] = 1,
			["Text"] = "",
			["Selectable"] = false,
			["ZIndex"] = nil,
			["Parent"] = nil
		}
		local v249 = UDim2.fromOffset
		local v250 = v_u_20.Size.Target
		v248.Size = v249(math.max(110, v250), v_u_20.Size.Target)
		v248.ZIndex = v_u_243.ZIndex + 1
		v248.Parent = v_u_243
		v_u_246 = v247(v248)
		v_u_246.LayoutOrder = 2
		v_u_227:Add(v_u_22.activated(v_u_246, function()
			-- upvalues: (ref) v_u_32, (copy) v_u_245
			v_u_32.open(v_u_245)
		end))
		local v251 = v_u_15.new(v_u_246, v_u_4.text.arena.change, function()
			-- upvalues: (ref) v_u_32, (copy) v_u_245
			v_u_32.open(v_u_245)
		end)
		v251.frame.AnchorPoint = Vector2.new(0.5, 0.5)
		v251.frame.Position = UDim2.fromScale(0.5, 0.5)
		v251.frame.Size = UDim2.fromOffset(110, 38)
		v251.frame.ZIndex = v_u_246.ZIndex + 1
		v_u_227:Add(v251.destroy)
	else
		v_u_227:Add(v_u_22.activated(v_u_243, function()
			-- upvalues: (ref) v_u_32, (copy) v_u_245
			v_u_32.open(v_u_245)
		end))
	end
	local function v257() -- name: set
		-- upvalues: (ref) v_u_32, (copy) v_u_243, (copy) p_u_226, (copy) v_u_244, (ref) v_u_9, (ref) v_u_20, (ref) v_u_246
		local v252 = v_u_32.view()
		v_u_243.Visible = v252 ~= nil
		if v252 ~= nil then
			if p_u_226 == "class" then
				local v253 = v_u_32.locked()
				v_u_244.Text = v_u_9.classRow(v252, v253)
				local v254 = v_u_244
				local v255
				if v253 then
					v255 = v_u_20.Color.BoneDim
				else
					v255 = v_u_20.Color.Bone
				end
				v254.TextColor3 = v255
				local v256 = v_u_246
				if v256 then
					v256.Visible = not v253
					return
				end
			else
				v_u_244.Text = v_u_9.nextRow(v252)
			end
		end
	end
	v257()
	v_u_227:Connect(v_u_32.Changed, v257)
	return {
		["root"] = v_u_243,
		["destroy"] = function() -- name: destroy
			-- upvalues: (copy) v_u_227
			v_u_227:Clean()
		end
	}
end
function v_u_32.payout(p258, p259, p260) -- name: payout
	-- upvalues: (copy) v_u_27, (copy) v_u_32
	local v_u_261 = v_u_27.new(p258, p259, p260)
	local v262 = v_u_32.view()
	if v262 then
		v_u_261.setBalance(v262.coins)
	end
	local v_u_264 = v_u_32.Changed:Connect(function(p263)
		-- upvalues: (copy) v_u_261
		if p263 then
			v_u_261.setBalance(p263.coins)
		end
	end)
	local v_u_265 = v_u_261.destroy
	function v_u_261.destroy()
		-- upvalues: (copy) v_u_264, (copy) v_u_265
		v_u_264:Disconnect()
		v_u_265()
	end
	return v_u_261
end
function v_u_32.classPanelAct(p266, p267) -- name: classPanelAct
	-- upvalues: (copy) v_u_32
	if p266.kind == "level" then
		v_u_32.levelUp(p267, p266.to)
	elseif p266.kind == "buy" or p266.kind == "robux" then
		v_u_32.buy(p267, p266.currency or "coins")
	end
end
function v_u_32.classPanel(p268, p269) -- name: classPanel
	-- upvalues: (copy) v_u_23, (copy) v_u_4, (copy) v_u_32, (copy) v_u_49
	local v270 = p269 or {}
	local v_u_272 = v_u_23.new(p268, {
		["width"] = v270.width or v_u_4.panel.cardWidth,
		["view"] = v_u_32.view,
		["locked"] = v_u_32.locked,
		["act"] = v_u_32.classPanelAct,
		["open"] = function(p271) -- name: open
			-- upvalues: (ref) v_u_32
			v_u_32.openOn(p271, "after")
		end,
		["touched"] = v270.touched
	})
	v_u_49[v_u_272] = true
	local v_u_273 = v_u_272.destroy
	function v_u_272.destroy()
		-- upvalues: (ref) v_u_49, (ref) v_u_272, (copy) v_u_273
		v_u_49[v_u_272] = nil
		v_u_273()
	end
	return v_u_272
end
function v_u_32.openOn(p274, p275) -- name: openOn
	-- upvalues: (copy) v_u_32, (ref) v_u_39, (copy) v_u_7
	v_u_32.open(p275)
	local v276 = v_u_39
	if v276 and (v276.isOpen() and v_u_7.valid(p274)) then
		v276.detail(p274)
	end
end
function v_u_32.devState() -- name: devState
	-- upvalues: (copy) v_u_11, (ref) v_u_39, (ref) v_u_48, (ref) v_u_35, (copy) v_u_32, (ref) v_u_36, (copy) v_u_38, (ref) v_u_40
	if not v_u_11.studio() then
		return nil
	end
	local v277 = v_u_39
	local v278 = {
		["place"] = v_u_48 and "arena" or "lobby",
		["view"] = v_u_35,
		["shown"] = v_u_32.view(),
		["pending"] = v_u_36,
		["locked"] = v_u_32.locked(),
		["locks"] = v_u_38,
		["equipped"] = v_u_32.equipped(),
		["open"] = v_u_32.isOpen()
	}
	local v279
	if v277 then
		v279 = v277.devLayout()
	else
		v279 = nil
	end
	v278.layout = v279
	local v280
	if v_u_40 then
		v280 = v_u_40.devLayout()
	else
		v280 = nil
	end
	v278.shop = v280
	v278.crateOffered = v_u_32.crateOffered()
	return v278
end
function v_u_32.devOpen(p281, p282) -- name: devOpen
	-- upvalues: (copy) v_u_11, (copy) v_u_32, (copy) v_u_182, (copy) v_u_7
	if not v_u_11.studio() then
		return nil
	end
	local v283 = p281 == "pregame" and "pregame" or (p281 == "after" and "after" or "lobby")
	v_u_32.open(v283)
	local v284 = v_u_182()
	if p282 and v_u_7.valid(p282) then
		v284.detail(p282)
	end
	return v284.devLayout()
end
function v_u_32.devClose() -- name: devClose
	-- upvalues: (copy) v_u_11, (copy) v_u_32
	if not v_u_11.studio() then
		return false
	end
	v_u_32.close()
	return true
end
function v_u_32.devDetail(p285) -- name: devDetail
	-- upvalues: (ref) v_u_39, (copy) v_u_11, (copy) v_u_7
	local v286 = v_u_39
	if not v_u_11.studio() or (v286 == nil or not v286.isOpen()) then
		return nil
	end
	local v287 = v286.detail
	if not (p285 and v_u_7.valid(p285)) then
		p285 = nil
	end
	v287(p285)
	return v286.devLayout()
end
function v_u_32.devView(p288) -- name: devView
	-- upvalues: (copy) v_u_11, (copy) v_u_141, (ref) v_u_35
	if not v_u_11.studio() then
		return nil
	end
	v_u_141(p288)
	return v_u_35
end
function v_u_32.devAct(p289) -- name: devAct
	-- upvalues: (ref) v_u_39, (copy) v_u_32, (copy) v_u_11, (copy) v_u_3
	local v290 = v_u_39
	local v291 = v_u_32.view()
	if not v_u_11.studio() or (v290 == nil or v291 == nil) then
		return nil
	end
	local v292 = v290.shownDetail()
	if v292 == nil then
		return nil
	end
	local v293 = v_u_3.actions(v291, v292, v_u_32.locked())[p289]
	if v293 == nil then
		return nil
	end
	v_u_32.act(v293, v292)
	return {
		["kind"] = v293.kind,
		["label"] = v293.label,
		["enabled"] = v293.enabled
	}
end
function v_u_32.devEquip(p294) -- name: devEquip
	-- upvalues: (copy) v_u_11, (copy) v_u_32, (ref) v_u_36
	if not v_u_11.studio() then
		return nil
	end
	v_u_32.select(p294)
	return v_u_36
end
function v_u_32.devBurst(p295, p296) -- name: devBurst
	-- upvalues: (ref) v_u_39, (copy) v_u_11
	local v297 = v_u_39
	if not v_u_11.studio() or v297 == nil then
		return false
	end
	local v298 = p296 or v297.shownDetail()
	if v298 == nil then
		return false
	end
	if v297.shownDetail() ~= v298 then
		v297.detail(v298)
	end
	v297.burst(v298, p295 or 3)
	return true
end
function v_u_32.devScale(p299) -- name: devScale
	-- upvalues: (copy) v_u_11, (copy) v_u_18
	if not v_u_11.studio() then
		return nil
	end
	local v300 = v_u_18.force
	if type(p299) ~= "number" then
		p299 = nil
	end
	v300(p299)
	return v_u_18.get()
end
function v_u_32.devShop(p301) -- name: devShop
	-- upvalues: (copy) v_u_11, (copy) v_u_32, (copy) v_u_168
	if v_u_11.studio() then
		if p301 == false then
			v_u_32.closeShop()
			return false
		else
			v_u_32.openShop()
			return v_u_168().devLayout()
		end
	else
		return nil
	end
end
function v_u_32.devCrate(p302) -- name: devCrate
	-- upvalues: (copy) v_u_11, (copy) v_u_32, (copy) v_u_171
	if not v_u_11.studio() then
		return nil
	end
	if p302 == false then
		v_u_32.closeShop()
		return false
	end
	local v303 = v_u_171()
	if not v303.isOpen() then
		v303.open()
	end
	return v303.devLayout()
end
function v_u_32.devCoinBuy(p304) -- name: devCoinBuy
	-- upvalues: (copy) v_u_11, (copy) v_u_32
	if not v_u_11.studio() then
		return false
	end
	v_u_32.buyCoins(p304)
	return true
end
function v_u_32.devPanel(p305) -- name: devPanel
	-- upvalues: (copy) v_u_11, (copy) v_u_49, (copy) v_u_32
	if not v_u_11.studio() then
		return nil
	end
	local v306 = {}
	local v307 = false
	for v308 in v_u_49 do
		local v309 = v308.words()
		local v310 = v308.root
		local v311 = v308.showing()
		local v312 = {
			["words"] = v309,
			["visible"] = v311,
			["at"] = { v310.AbsolutePosition.X, v310.AbsolutePosition.Y },
			["size"] = { v310.AbsoluteSize.X, v310.AbsoluteSize.Y }
		}
		table.insert(v306, v312)
		local v313
		if v309 then
			v313 = v309.key
		else
			v313 = nil
		end
		if not p305 or (v307 or not (v311 and (v309 and (v313 and v313.enabled)))) then
			continue
		end
		v_u_32.classPanelAct(v313, v309.id)
		v307 = true
	end
	return {
		["panels"] = v306,
		["pressed"] = v307
	}
end
function v_u_32.devArt(p314) -- name: devArt
	-- upvalues: (copy) v_u_11, (copy) v_u_7, (copy) v_u_5, (ref) v_u_39, (copy) v_u_32, (ref) v_u_40
	if not v_u_11.studio() or type(p314) ~= "table" then
		return false
	end
	for v315, v316 in p314 do
		if type(v316) ~= "number" then
			continue
		end
		local v317 = v_u_7.def(v315)
		if v317 then
			v317.art = v316
		end
		for _, v318 in v_u_5.coinPacks do
			if v318.id ~= v315 then
				continue
			end
			v318.icon = v316
		end
	end
	local v319
	if v_u_39 == nil then
		v319 = false
	else
		v319 = v_u_39.isOpen()
	end
	v_u_32.close()
	local v320 = v_u_40
	v_u_40 = nil
	if v320 then
		v320.destroy()
	end
	local v321 = v_u_39
	v_u_39 = nil
	if v321 then
		v321.destroy()
	end
	if v319 then
		v_u_32.open()
	end
	return true
end
function v_u_32.init() -- name: init
	-- upvalues: (copy) v_u_2, (ref) v_u_48
	local v322 = v_u_2:FindFirstChild("Place")
	local v323
	if v322 == nil then
		v323 = false
	else
		v323 = v322:GetAttribute("Place") == "arena"
	end
	v_u_48 = v323
end
function v_u_32.start() -- name: start
	-- upvalues: (copy) v_u_34, (copy) v_u_10, (copy) v_u_141, (copy) v_u_31, (ref) v_u_40, (ref) v_u_51, (ref) v_u_39
	local function v324()
		-- upvalues: (ref) v_u_34, (ref) v_u_10, (ref) v_u_141
		v_u_34:Add(v_u_10.onClient("RoleState", v_u_141))
	end
	local v325, v326 = pcall(v324)
	if not v325 then
		v_u_31.warn((("RoleController start failed: no RoleState (%*)"):format(v326)))
	end
	v_u_34:Add(function()
		-- upvalues: (ref) v_u_40, (ref) v_u_51, (ref) v_u_39
		local v327 = v_u_40
		v_u_40 = nil
		if v327 then
			v327.destroy()
		end
		local v328 = v_u_51
		v_u_51 = nil
		if v328 then
			v328.destroy()
		end
		local v329 = v_u_39
		v_u_39 = nil
		if v329 then
			v329.destroy()
		end
	end)
end
return v_u_32