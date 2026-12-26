local v_u_1 = {
	["config"] = require("../Config/Bots").spare
}
local v_u_2 = {
	"distract",
	"reposition",
	"heal",
	"cover",
	"walkOff"
}
function v_u_1.new(p3) -- name: new
	return {
		["inputAt"] = nil,
		["anchor"] = nil,
		["attackAt"] = (-1 / 0),
		["dealtAt"] = (-1 / 0),
		["moveAt"] = (-1 / 0),
		["eatAt"] = (-1 / 0),
		["coverNow"] = false,
		["handsAt"] = nil,
		["handsUp"] = false,
		["handsSeen"] = nil,
		["handsDownAt"] = nil,
		["lastTry"] = nil,
		["takenSince"] = 0,
		["pushedUntil"] = (-1 / 0),
		["track"] = nil,
		["forced"] = nil,
		["inputAt"] = p3,
		["lastTry"] = p3,
		["track"] = {}
	}
end
function v_u_1.note(p4, p5, p6) -- name: note
	if p5 == "attack" then
		local v7 = p4.attackAt
		p4.attackAt = math.max(v7, p6)
		local v8 = p4.lastTry
		p4.lastTry = math.max(v8, p6)
		local v9 = p4.inputAt
		p4.inputAt = math.max(v9, p6)
		p4.takenSince = 0
		return
	elseif p5 == "dealt" then
		local v10 = p4.dealtAt
		p4.dealtAt = math.max(v10, p6)
		local v11 = p4.lastTry
		p4.lastTry = math.max(v11, p6)
		local v12 = p4.inputAt
		p4.inputAt = math.max(v12, p6)
		p4.takenSince = 0
	else
		local v13 = p4.inputAt
		p4.inputAt = math.max(v13, p6)
	end
end
function v_u_1.taken(p14, p15, p16) -- name: taken
	p14.takenSince = p14.takenSince + 1
	local v17 = p14.pushedUntil
	local v18 = p15 + p16.pushS
	p14.pushedUntil = math.max(v17, v18)
end
function v_u_1.purposeful(p19, p20, p21) -- name: purposeful
	local v22 = p19.track
	local v23 = v22[#v22]
	local v24 = nil
	local v25 = false
	local v26 = 0
	for _, v27 in v22 do
		if p20 - v27.t > p21.moveS then
			continue
		end
		if v24 == nil then
			v25 = v27.pushed
			v24 = v27
		else
			v25 = v25 or v27.pushed
			if v27.t - v24.t < p21.moveStepS and v27 ~= v23 then
				continue
			end
			if not v25 then
				local v28 = v27.x - v24.x
				local v29 = v27.z - v24.z
				local v30 = v28 * v28 + v29 * v29
				v26 = v26 + math.sqrt(v30)
			end
			v25 = v27.pushed
			v24 = v27
		end
	end
	if p21.moveStuds <= v26 then
		return true
	end
	local v31 = 0
	for v32 = 2, #v22 do
		local v33 = v22[v32 - 1]
		local v34 = v22[v32]
		if p20 - v33.t > p21.awayS or (v33.pushed or (v34.pushed or not (v33.d and v34.d))) then
			continue
		end
		v31 = v31 + (v34.d - v33.d)
	end
	return p21.awayStuds <= v31
end
function v_u_1.sample(p35, p36, p37, p38) -- name: sample
	-- upvalues: (copy) v_u_1
	if p36.frozen then
		local v39 = p35.inputAt
		p35.inputAt = math.max(v39, p37)
		p35.anchor = {
			["x"] = p36.x,
			["y"] = p36.y,
			["z"] = p36.z,
			["yaw"] = p36.yaw,
			["pitch"] = p36.pitch,
			["held"] = p36.held
		}
		local v40 = p35.track
		table.clear(v40)
	else
		local v41 = p37 < p35.pushedUntil
		local v42 = p35.anchor
		if v42 == nil then
			p35.anchor = {
				["x"] = p36.x,
				["y"] = p36.y,
				["z"] = p36.z,
				["yaw"] = p36.yaw,
				["pitch"] = p36.pitch,
				["held"] = p36.held
			}
		else
			local v43 = p36.x - v42.x
			local v44 = p36.y - v42.y
			local v45 = p36.z - v42.z
			local v46 = v43 * v43 + v44 * v44 + v45 * v45
			local v47 = math.sqrt(v46) >= p38.anchorStuds
			local v48 = (p36.yaw - v42.yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
			local v49 = math.abs(v48)
			local v50 = p38.anchorDeg
			local v51 = math.rad(v50) <= v49
			local v52 = p36.pitch - v42.pitch
			local v53 = math.abs(v52) >= p38.pitchDeg
			local v54 = p36.held ~= v42.held
			local v55
			if p36.vy > 12 then
				v55 = not v41
			else
				v55 = false
			end
			if v47 and not v41 or (v51 or (v53 or (v54 or v55))) then
				local v56 = p35.inputAt
				p35.inputAt = math.max(v56, p37)
				p35.anchor = {
					["x"] = p36.x,
					["y"] = p36.y,
					["z"] = p36.z,
					["yaw"] = p36.yaw,
					["pitch"] = p36.pitch,
					["held"] = p36.held
				}
			elseif v47 and v41 then
				local v57 = p36.x
				local v58 = p36.y
				local v59 = p36.z
				v42.x = v57
				v42.y = v58
				v42.z = v59
			end
		end
		local v60 = p36.threat
		local v61
		if v60 then
			local v62 = p36.x - v60.x
			local v63 = p36.z - v60.z
			local v64 = v62 * v62 + v63 * v63
			v61 = math.sqrt(v64)
		else
			v61 = nil
		end
		local v65 = p35.track
		local v66 = {
			["t"] = p37,
			["x"] = p36.x,
			["z"] = p36.z,
			["pushed"] = v41,
			["d"] = v61
		}
		table.insert(v65, v66)
		local v67 = p38.moveS
		local v68 = p38.awayS
		local v69 = math.max(v67, v68) + 0.5
		while #v65 > 0 and v69 < p37 - v65[1].t do
			table.remove(v65, 1)
		end
		if v_u_1.purposeful(p35, p37, p38) then
			p35.moveAt = p37
			local v70 = p35.lastTry
			p35.lastTry = math.max(v70, p37)
			local v71 = p35.inputAt
			p35.inputAt = math.max(v71, p37)
			p35.takenSince = 0
		end
		if p36.act == "eat" then
			p35.eatAt = p37
			local v72 = p35.lastTry
			p35.lastTry = math.max(v72, p37)
			local v73 = p35.inputAt
			p35.inputAt = math.max(v73, p37)
			p35.takenSince = 0
		elseif p36.act == "draw" or (p36.act == "aim" or p36.act == "raise") then
			if p36.aimed == false then
				local v74 = p35.inputAt
				p35.inputAt = math.max(v74, p37)
			else
				local v75 = p35.attackAt
				p35.attackAt = math.max(v75, p37)
				local v76 = p35.lastTry
				p35.lastTry = math.max(v76, p37)
				local v77 = p35.inputAt
				p35.inputAt = math.max(v77, p37)
				p35.takenSince = 0
			end
		end
		p35.coverNow = p36.hidden or p36.prone
		if p35.coverNow then
			local v78 = p35.lastTry
			p35.lastTry = math.max(v78, p37)
			local v79 = p35.inputAt
			p35.inputAt = math.max(v79, p37)
			p35.takenSince = 0
		end
		local v80 = p36.hands
		if v80 == nil then
			if p35.handsUp and p35.handsDownAt == nil then
				p35.handsDownAt = p37
			end
		else
			if v80 ~= p35.handsSeen then
				local v81 = p35.inputAt
				p35.inputAt = math.max(v81, p37)
				local v82 = p35.handsDownAt
				if p35.handsAt == nil or v82 ~= nil and v80 - v82 >= p38.handsS then
					p35.handsAt = v80
				end
				p35.handsSeen = v80
			end
			p35.handsDownAt = nil
		end
		p35.handsUp = v80 ~= nil
		local v83 = p35.handsAt
		if v80 ~= nil and (v83 ~= nil and p37 - v83 <= p38.handsS) then
			local v84 = p35.lastTry
			p35.lastTry = math.max(v84, p37)
			local v85 = p35.inputAt
			p35.inputAt = math.max(v85, p37)
			p35.takenSince = 0
		end
	end
end
function v_u_1.trying(p86, p87, p88) -- name: trying
	local v89 = p86.handsAt
	local v90 = p87 - p86.attackAt > p88.attackS and (p87 - p86.dealtAt > p88.dealtS and (p87 - p86.moveAt > p88.moveS and p87 - p86.eatAt > p88.eatS)) and (not p86.coverNow and p86.handsUp)
	if v90 then
		if v89 == nil then
			v90 = false
		else
			v90 = p87 - v89 <= p88.handsS
		end
	end
	return v90
end
function v_u_1.state(p91, p92, p93) -- name: state
	-- upvalues: (copy) v_u_1
	return not p91.forced and (p92 - p91.inputAt >= p93.afkS and "afk" or (v_u_1.trying(p91, p92, p93) and "trying" or (p92 - p91.lastTry >= p93.passiveS and p91.takenSince >= p93.passiveHits and "passive" or "doubt"))) or p91.forced
end
function v_u_1.verdict(p94, p95, p96, p97) -- name: verdict
	-- upvalues: (copy) v_u_1
	if not p96.on then
		return "finish"
	end
	local v98 = p96.liftAtKills
	if v98 ~= nil and v98 <= (p97 or 0) then
		return "finish"
	end
	if p94 == nil then
		return "spare"
	end
	local v99 = v_u_1.state(p94, p95, p96)
	return (v99 == "afk" or v99 == "passive") and "finish" or "spare"
end
function v_u_1.aimed(p100, p101, p102, p103, p104, p105) -- name: aimed
	if not p105.aimedOnly or p102 == nil then
		return true
	end
	local v106 = p102.x * p102.x + p102.z * p102.z
	local v107 = math.sqrt(v106)
	local v108 = p100 == "swing"
	for _, v109 in p103 do
		local v110 = v109.x - p101.x
		local v111 = v109.z - p101.z
		local v112 = v110 * v110 + v111 * v111
		local v113 = math.sqrt(v112)
		if not v108 then
			if v113 > p105.lineRange or (v113 <= 0.001 or v107 < 0.001) then
				continue
			end
			local v114 = (v110 * p102.x + v111 * p102.z) / v107
			if v114 <= 0 then
				continue
			end
			local v115 = v113 * v113 - v114 * v114
			local v116 = math.max(v115, 0)
			if math.sqrt(v116) > p105.lineStuds then
				local v117 = v114 / v113
				local v118 = p105.lineDeg
				local v119 = math.rad(v118)
				if math.cos(v119) > v117 then
					continue
				end
			end
			return true
		end
		if v113 <= p105.aimNearStuds then
			return true
		end
		if v113 > p104 + p105.aimSlackStuds then
			continue
		end
		if v107 < 0.001 then
			return true
		end
		local v120 = (v110 * p102.x + v111 * p102.z) / (v113 * v107)
		local v121 = p105.aimDeg
		local v122 = math.rad(v121)
		if math.cos(v122) > v120 then
			continue
		end
		return true
	end
	return false
end
function v_u_1.lethal(p123, p124, p125) -- name: lethal
	return p123 <= p124 * p125.lethalMargin
end
function v_u_1.whiff(p126, p127, p128, p129) -- name: whiff
	return p127 + p128 - p129 <= p126
end
function v_u_1.clamp(p130, p131, p132, p133) -- name: clamp
	local v134 = p131 + p132 - p133
	local v135 = math.min(p130, v134)
	return math.max(0, v135)
end
function v_u_1.credit(p136, p137, p138, p139, p140, p141) -- name: credit
	if p136 == "fall" or p136 == "hazard" then
		if p137 == nil or p137 >= 0 then
			if p138 == nil or (p139 == nil or (p138 >= 0 or p140 - p139 > p141.creditS)) then
				return nil
			else
				return p138
			end
		else
			return p137
		end
	else
		return nil
	end
end
function v_u_1.pick(p142, p143, p144) -- name: pick
	-- upvalues: (copy) v_u_2
	local v145 = 0
	for _, v146 in v_u_2 do
		local v147 = p142[v146] or 0
		v145 = v145 + math.max(v147, 0)
	end
	local v148 = "walkOff"
	if v145 > 0 then
		local v149 = math.clamp(p144, 0, 0.999999999) * v145
		for _, v150 in v_u_2 do
			local v151 = p142[v150] or 0
			local v152 = math.max(v151, 0)
			if v152 <= 0 then
				continue
			end
			if v149 < v152 then
				v148 = v150
				break
			end
			v149 = v149 - v152
		end
	end
	return v148 ~= "walkOff" and p143[v148] ~= true and ((v148 == "distract" or not p143.distract) and ((v148 == "reposition" or not p143.reposition) and "walkOff" or "reposition") or "distract") or v148
end
function v_u_1.floor(p153, p154) -- name: floor
	local v155 = p154.floorHp
	return v155[1] + (v155[2] - v155[1]) * math.clamp(p153, 0, 1)
end
function v_u_1.reply(p156, p157) -- name: reply
	local v158 = p157.replyScale
	return {
		["fight"] = p156.fight * v158.fight,
		["eat"] = p156.eat * v158.eat,
		["cover"] = p156.cover,
		["flee"] = p156.flee * v158.flee
	}
end
return v_u_1