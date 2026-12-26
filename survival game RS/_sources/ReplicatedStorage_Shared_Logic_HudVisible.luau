local v_u_1 = require("../Config/Hud")
local v2 = {}
local v_u_3 = v_u_1.show
function v2.isScreen(p4) -- name: isScreen
	-- upvalues: (copy) v_u_3
	local v5
	if type(p4) == "string" then
		v5 = v_u_3.screens[p4] ~= nil
	else
		v5 = false
	end
	return v5
end
function v2.compute(p6) -- name: compute
	-- upvalues: (copy) v_u_3
	local v7 = v_u_3.screens[p6.screen] or v_u_3.screens.play
	local v8
	if v_u_3.phases[p6.phase] == true then
		v8 = not p6.hidden
	else
		v8 = false
	end
	local v9 = v8 and p6.alive
	if v9 then
		v9 = v7.fight
	end
	local v10
	if v9 then
		v10 = p6.chest
	else
		v10 = v9
	end
	local v11
	if v9 then
		if p6.inventory == true then
			v11 = not v10
		else
			v11 = false
		end
	else
		v11 = v9
	end
	local v12 = v8 and not v9
	if v12 then
		v12 = p6.watchPanel == true
	end
	local v13
	if v10 or (v11 or v12) then
		v13 = p6.compact
	else
		v13 = v12
	end
	local v14
	if v9 then
		v14 = not v10
		if v14 then
			v14 = not v11
		end
	else
		v14 = v9
	end
	local v15 = not p6.hidden and (p6.phase ~= "ended" and v7.settings)
	if v15 then
		local v16
		if v11 then
			v16 = p6.compact
		else
			v16 = v11
		end
		v15 = not v16
	end
	local v17 = v8 and (not v9 and v7.watch)
	if v17 then
		v17 = p6.watching == true
	end
	local v18
	if v17 then
		v18 = p6.watchPanel ~= true
	else
		v18 = v17
	end
	if p6.stripUp == true then
		if v10 then
			v17 = v10
		elseif v17 then
			v17 = p6.watchPanel == true
		end
	else
		v17 = false
	end
	local v19 = {
		["fighting"] = v9
	}
	if v9 then
		v9 = v7.compass
		if v9 then
			v9 = not v13
		end
	end
	v19.compass = v9
	local v20
	if v8 then
		v20 = v7.top
		if v20 then
			v20 = not v13
		end
	else
		v20 = v8
	end
	v19.top = v20
	local v21 = v8 and (v7.feed and not v13)
	if v21 then
		v21 = not v10
		if v21 then
			v21 = not v12
		end
	end
	v19.feed = v21
	v19.settings = v15
	local v22 = v15 and v7.view
	if v22 then
		v22 = p6.alive or v_u_3.phases[p6.phase] ~= true
	end
	v19.view = v22
	v19.hotbar = v14 or (v18 or v17)
	v19.vitals = v14 or v18
	v19.centre = v14
	local v23
	if v14 then
		v23 = p6.touch
	else
		v23 = v14
	end
	v19.attack = v23
	local v24
	if v14 then
		v24 = p6.touch
	else
		v24 = v14
	end
	v19.sprint = v24
	v19.watch = v18
	v19.strip = v17
	if v14 then
		v14 = p6.touch
	end
	v19.slide = v14
	v19.inventory = v11
	return v19
end
function v2.lobbyKey(p25, p26) -- name: lobbyKey
	local v27 = p25.settings
	if v27 then
		v27 = not p26
	end
	return v27
end
function v2.lobbyPress(p28) -- name: lobbyPress
	-- upvalues: (copy) v_u_3
	return p28.bound and "none" or (p28.out and "go" or (v_u_3.phases[p28.phase] == true and (p28.alive and "forfeit" or "go") or "ask"))
end
function v2.truce(p29, p30, p31) -- name: truce
	local v32 = p29.centre
	if v32 then
		v32 = not p30.frozen
	end
	local v33
	if v32 then
		v33 = p31.gamepad and "PAD" or (p31.keyboard and "T" or nil)
	else
		v33 = nil
	end
	local v34 = {}
	local v35
	if v32 then
		v35 = p30.touch
	else
		v35 = v32
	end
	v34.key = v35
	if v32 then
		v32 = not p30.touch
	end
	v34.tile = v32
	v34.cap = v33
	return v34
end
function v2.throwTile(p36, p37, p38, p39) -- name: throwTile
	local v40 = p36.centre and not p37.frozen and (not p37.touch and (p39 and p38.keyboard))
	if v40 then
		v40 = not p38.gamepad
	end
	return v40
end
function v2.prone(p41, p42, p43, p44) -- name: prone
	local v45 = p41.centre and not p42.frozen
	if v45 then
		v45 = p44.allowed
	end
	local v46
	if v45 then
		v46 = p43.gamepad and "PAD" or (p43.keyboard and "Z" or nil)
	else
		v46 = nil
	end
	local v47 = {}
	local v48 = v45 and p42.touch
	if v48 then
		v48 = not p44.spear
	end
	v47.key = v48
	v47.cap = v46
	return v47
end
function v2.proneWords(p49, p50) -- name: proneWords
	-- upvalues: (copy) v_u_1
	local v51 = v_u_1.prone.words
	if p50 == "TooFast" then
		return nil
	elseif p50 == nil or p50 == "Busy" then
		if p49 then
			return v51.busy
		else
			return v51.noRoom
		end
	else
		return v51.notNow
	end
end
function v2.proneRefused(p52, p53, p54, p55, p56) -- name: proneRefused
	local v57
	if p52 == nil or (p53 > p54 or p55 == p52) then
		v57 = false
	else
		v57 = p56 ~= p52
	end
	return v57
end
function v2.marked(p58, p59) -- name: marked
	local v60 = p58.compass
	if v60 then
		if p59 == nil then
			v60 = false
		else
			local v61 = p59.id
			if type(v61) == "number" then
				v60 = p59.m == true
			else
				v60 = false
			end
		end
	end
	return v60
end
function v2.sharp(p62) -- name: sharp
	if type(p62) ~= "number" or (p62 ~= p62 or (p62 <= 0 or p62 == (1 / 0))) then
		return 0
	end
	local v63 = p62 * 2
	return math.floor(v63) / 2
end
function v2.sharpBonus(p64, p65) -- name: sharpBonus
	local v66
	if p65 then
		v66 = p65.sharp
	else
		v66 = nil
	end
	if v66 == nil or (type(p64) ~= "number" or (p64 ~= p64 or p64 <= 0)) then
		return 0
	end
	local v67 = v66.max
	local v68 = math.max(0, v67)
	local v69 = math.clamp(p64, 0, v68)
	local v70 = v66.perKill
	local v71 = math.max(0, v70) * v69 * 1000 + 0.5
	return math.floor(v71) / 10
end
function v2.sharpText(p72) -- name: sharpText
	-- upvalues: (copy) v_u_1
	local v73
	if p72 % 1 == 0 then
		v73 = string.format("%d", p72)
	else
		v73 = string.format("%.1f", p72)
	end
	return string.gsub(v_u_1.buffs.sharp.text, "{N}", v73)
end
function v2.zipHint(p74, p75, p76) -- name: zipHint
	local v77 = p74.centre
	if v77 then
		v77 = p75.riding
	end
	local v78
	if v77 then
		v78 = p76.gamepad and "PAD" or (p76.keyboard and "SPACE" or nil)
	else
		v78 = nil
	end
	local v79 = {
		["shown"] = v77
	}
	if v77 then
		v77 = p75.hurts
	end
	v79.hurts = v77
	v79.cap = v78
	return v79
end
function v2.bag(p80, p81) -- name: bag
	local v82 = p81.gamepad and "PAD" or (p81.keyboard and "TAB" or nil)
	local v83 = p80.hotbar
	if v83 then
		v83 = p80.strip
	end
	local v84 = p80.hotbar
	if v84 then
		v84 = not v83
	end
	return {
		["tile"] = v84,
		["cap"] = v82,
		["at"] = p80.hotbar and v82 ~= nil and (v83 and "head" or "tile") or nil,
		["numbers"] = p81.keyboard
	}
end
return v2