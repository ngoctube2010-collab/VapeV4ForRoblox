local v1 = require("../Config/Cards")
local v_u_2 = require("../Config/Match")
local v_u_3 = {}
local v_u_4 = require("../Config/Revenge").ui
local v_u_5 = v1.ui.chest.tile
function v_u_3.new() -- name: new
	return {
		["phase"] = "none",
		["shownAt"] = 0,
		["skipped"] = nil,
		["pressed"] = false,
		["skipped"] = {}
	}
end
function v_u_3.fall(p6, p7, p8) -- name: fall
	local v9 = table.clone(p6)
	v9.skipped = table.clone(p6.skipped)
	v9.fellAt = p7
	v9.pressed = false
	local v10
	if p6.struck == nil or p6.struck == "" then
		v10 = nil
	else
		v10 = p6.struck
	end
	v9.stale = v10
	v9.struck = nil
	v9.phase = p8 and "offer" or "intro"
	v9.shownAt = p7
	v9.noteUntil = nil
	return v9
end
function v_u_3.offer(p11, p12, p13, p14, p15, p16) -- name: offer
	-- upvalues: (copy) v_u_4
	local v17 = table.clone(p11)
	v17.skipped = table.clone(p11.skipped)
	local v18 = {}
	if p15 ~= nil and p15 == p11.stale then
		return v17, v18
	end
	local v19
	if p15 == nil then
		v19 = false
	else
		v19 = p15 ~= p11.id
	end
	local v20
	if v19 then
		v20 = nil
	else
		v20 = p11.stage
	end
	v17.id = p15 or p11.id
	v17.stage = p13
	if p13 ~= "open" and p13 ~= "prompting" then
		if p13 == "striking" then
			local v21 = v17.phase
			if (v21 == "intro" or (v21 == "offer" or v21 == "result")) and true or v21 == "watch" then
				v17.phase = "strike"
				v17.shownAt = p12
				v17.noteUntil = nil
				v17.struck = v17.id or ""
			end
			return v17, v18
		end
		if p13 == "done" then
			return v17, v18
		end
		if p14 == "Credited" then
			table.insert(v18, "credited")
		end
		if v17.phase == "offer" then
			if p14 == "KillerDead" or p14 == "KillerLeft" then
				table.insert(v18, "note")
				v17.noteUntil = p12 + v_u_4.closeNoteS
				return v17, v18
			end
			if p14 ~= "MatchOver" then
				v17.phase = "result"
				v17.shownAt = p12
				v17.noteUntil = nil
				return v17, v18
			end
		elseif (v17.phase == "intro" or v17.phase == "strike") and p14 ~= "MatchOver" then
			v17.phase = "result"
			v17.shownAt = p12
			v17.noteUntil = nil
		end
		return v17, v18
	end
	if p13 ~= "open" or v20 == "open" then
		return v17, v18
	end
	if p15 and v17.skipped[p15] then
		table.insert(v18, "skip")
		return v17, v18
	end
	if v17.phase ~= "intro" then
		if v17.phase == "result" or v17.phase == "watch" then
			if not v17.pressed and (v17.phase == "result" and (p16 or 0) >= v_u_4.reofferS) then
				v17.phase = "offer"
				v17.shownAt = p12
				v17.noteUntil = nil
				return v17, v18
			end
			if p15 then
				v17.skipped[p15] = true
				table.insert(v18, "skip")
			end
		end
		return v17, v18
	end
	v17.phase = "offer"
	v17.shownAt = p12
	v17.noteUntil = nil
	return v17, v18
end
function v_u_3.armed(p22, p23) -- name: armed
	-- upvalues: (copy) v_u_4
	return p23 - p22.shownAt >= v_u_4.skip.armS - 1e-9
end
function v_u_3.skip(p24, p25, p26) -- name: skip
	-- upvalues: (copy) v_u_3
	if p24.phase ~= "offer" or (p26 or (p24.noteUntil ~= nil or not v_u_3.armed(p24, p25))) then
		return p24, false
	end
	local v27 = table.clone(p24)
	v27.skipped = table.clone(p24.skipped)
	if v27.id then
		v27.skipped[v27.id] = true
	end
	v27.phase = "result"
	v27.shownAt = p25
	v27.noteUntil = nil
	return v27, true
end
function v_u_3.tick(p28, p29) -- name: tick
	-- upvalues: (copy) v_u_4
	if p28.phase == "intro" and (p28.fellAt and p29 - p28.fellAt >= v_u_4.offerWaitS - 1e-9) then
		local v30 = table.clone(p28)
		v30.skipped = table.clone(p28.skipped)
		v30.phase = "result"
		v30.shownAt = p29
		v30.noteUntil = nil
		return v30
	end
	if p28.phase ~= "offer" or (not p28.noteUntil or p28.noteUntil - 1e-9 > p29) then
		return p28
	end
	local v31 = table.clone(p28)
	v31.skipped = table.clone(p28.skipped)
	v31.phase = "result"
	v31.shownAt = p29
	v31.noteUntil = nil
	return v31
end
function v_u_3.press(p32) -- name: press
	if p32.pressed then
		return p32
	end
	local v33 = table.clone(p32)
	v33.skipped = table.clone(p32.skipped)
	v33.pressed = true
	return v33
end
function v_u_3.watch(p34) -- name: watch
	if p34.phase ~= "result" then
		return p34
	end
	local v35 = table.clone(p34)
	v35.skipped = table.clone(p34.skipped)
	v35.pressed = true
	local v36 = p34.shownAt
	v35.phase = "watch"
	v35.shownAt = v36
	v35.noteUntil = nil
	return v35
end
function v_u_3.ended(p37) -- name: ended
	local v38 = table.clone(p37)
	v38.skipped = table.clone(p37.skipped)
	local v39 = p37.shownAt
	v38.phase = "end"
	v38.shownAt = v39
	v38.noteUntil = nil
	return v38
end
function v_u_3.stood(p40) -- name: stood
	local v41 = table.clone(p40)
	v41.skipped = table.clone(p40.skipped)
	v41.fellAt = nil
	v41.pressed = false
	v41.struck = nil
	v41.stale = nil
	local v42 = p40.shownAt
	v41.phase = "none"
	v41.shownAt = v42
	v41.noteUntil = nil
	return v41
end
function v_u_3.chained(p43) -- name: chained
	return p43.struck ~= nil
end
function v_u_3.mode(p44) -- name: mode
	local v45 = p44.phase
	return v45 == "watch" and "spectate" or (v45 == "end" and "victor" or (v45 == "none" and "play" or "dead"))
end
function v_u_3.reward(p46) -- name: reward
	-- upvalues: (copy) v_u_5
	return p46.variant == "coins" and (p46.paid and "ready" or "sealing") or (p46.opened and "opened" or (p46.asking and "asking" or (p46.teamPending and "pending" or (p46.locked and "kept" or (p46.endingSoon and "late" or (p46.final and p46.picked and "ready" or (p46.waitedS >= v_u_5.waitS and "late" or "sealing")))))))
end
function v_u_3.tap(p47, p48) -- name: tap
	if p48 then
		return p47 == "ready" and "open" or (p47 == "sealing" and "remember" or nil)
	else
		return nil
	end
end
function v_u_3.endItem(p49, p50) -- name: endItem
	return p49 == "coins" and "panel" or (not p50 and "chest" or nil)
end
function v_u_3.again(p51, p52) -- name: again
	return not p52 and "join" or (p51 == "ready" and "open" or (p51 == "sealing" and "remember" or (p51 ~= "asking" and "join" or nil)))
end
function v_u_3.slot(p53, p54, p55) -- name: slot
	if p55 then
		return nil
	else
		return p53 and "row" or (p54 and "panel" or nil)
	end
end
function v_u_3.pulse(p56, p57) -- name: pulse
	if p57 then
		p57 = p56 == "ready"
	end
	return p57
end
function v_u_3.endingSoon(p58, p59, p60) -- name: endingSoon
	-- upvalues: (copy) v_u_2, (copy) v_u_5
	if p60 then
		return false
	else
		return v_u_2.rules.endedS - (p59 - p58) < v_u_5.endCutoffS
	end
end
return v_u_3