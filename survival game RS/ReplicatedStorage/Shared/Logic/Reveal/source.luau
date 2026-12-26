require("../Types/Chest")
local v_u_1 = require("../Config/Reveal")
require("../Types/Items")
local v_u_2 = require("../Config/Items")
local v_u_3 = require("./Loot")
local v_u_4 = require("./RevealClimb")
local v_u_14 = {
	["plays"] = function(p5) -- name: plays
		-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_3
		local v6 = v_u_2.def(p5.item)
		if v6 and v_u_1.counter.never[v6.category] then
			return false
		end
		local v7 = p5.tier or v_u_3.tierOf(p5.oneIn)
		return v_u_3.tierRow(v7).counter
	end,
	["flickerTicks"] = function(p8) -- name: flickerTicks
		-- upvalues: (copy) v_u_1
		local v9 = v_u_1.card.flickerS * v_u_1.card.flickerRate
		local v10 = math.floor(v9)
		local v11 = math.max(1, v10)
		local v12 = table.create(v11, 0)
		for v13 = 1, v11 do
			v12[v13] = (v13 - 1) * p8 / v11
		end
		return v12
	end
}
local v_u_15 = nil
function v_u_14.slowTicks() -- name: slowTicks
	-- upvalues: (ref) v_u_15, (copy) v_u_1
	local v16 = v_u_15
	if v16 then
		return v16
	end
	local v17 = v_u_1.slowdown
	local v18 = (1 / 0)
	local v19 = 2
	for v20 = 2, 24 do
		local v21 = (v17.toGapS / v17.fromGapS) ^ (1 / (v20 - 1))
		local v22 = 0
		for v23 = 0, v20 - 1 do
			v22 = v22 + v17.fromGapS * v21 ^ v23
		end
		local v24 = v22 - v17.seconds
		local v25 = math.abs(v24)
		if v25 >= v18 then
			break
		end
		v19 = v20
		v18 = v25
	end
	local v26 = (v17.toGapS / v17.fromGapS) ^ (1 / (v19 - 1))
	local v27 = {}
	local v28 = 0
	for v29 = 0, v19 - 1 do
		local v30 = v17.fromGapS * v26 ^ v29
		table.insert(v27, v30)
		v28 = v28 + v30
	end
	local v31 = v17.seconds / v28
	local v32 = 0
	local v33 = { 0 }
	for v34 = 1, #v27 - 1 do
		v32 = v32 + v27[v34] * v31
		table.insert(v33, v32)
	end
	v_u_15 = v33
	return v33
end
function v_u_14.pace(p35) -- name: pace
	-- upvalues: (copy) v_u_1
	local v36 = v_u_1.pace
	local v37
	if v36 then
		v37 = v36[p35]
	else
		v37 = nil
	end
	return (type(v37) ~= "number" or v37 <= 0) and 1 or v37
end
function v_u_14.timeline(p38, p39) -- name: timeline
	-- upvalues: (copy) v_u_1, (copy) v_u_14, (copy) v_u_4
	local v40 = p39 or {}
	local v41 = v40.tapped and 1 or (v40.tappedFrom or (1 / 0))
	local v42 = v_u_1.card
	local v43 = {}
	local v44 = 0
	for v45, v46 in p38 do
		local v47 = v46.tier
		if v_u_14.plays(v46) then
			local v48 = v_u_4.target(v46.oneIn)
			local v49 = v_u_14.pace(v47)
			local v50 = v_u_4.counterSeconds(v48) * v49
			local v51 = v_u_1.slamHold[v47] or v_u_1.slamHold.RARE
			local v52 = v_u_1.slowdown.seconds * v49
			local v53 = v_u_14.slowTicks()
			local v54
			if v49 == 1 then
				v54 = v53
			else
				local v55 = #v53
				v54 = table.create(v55, 0)
				for v56, v57 in v53 do
					v54[v56] = v57 * v49
				end
			end
			local v58 = {
				["cardIndex"] = nil,
				["kind"] = "slowdown",
				["at"] = nil,
				["seconds"] = nil,
				["tier"] = nil,
				["counter"] = true,
				["oneIn"] = nil,
				["ticks"] = nil,
				["cardIndex"] = v45,
				["at"] = v44,
				["seconds"] = v52,
				["tier"] = v47,
				["ticks"] = v54
			}
			table.insert(v43, v58)
			v44 = v44 + v52
			local v59 = {
				["cardIndex"] = nil,
				["kind"] = "counter",
				["at"] = nil,
				["seconds"] = nil,
				["tier"] = nil,
				["counter"] = true,
				["oneIn"] = nil,
				["ticks"] = nil,
				["cardIndex"] = v45,
				["at"] = v44,
				["seconds"] = v50,
				["tier"] = v47,
				["oneIn"] = v48
			}
			table.insert(v43, v59)
			v44 = v44 + v50
			local v60 = {
				["cardIndex"] = nil,
				["kind"] = "slam",
				["at"] = nil,
				["seconds"] = nil,
				["tier"] = nil,
				["counter"] = true,
				["oneIn"] = nil,
				["ticks"] = nil,
				["cardIndex"] = v45,
				["at"] = v44,
				["seconds"] = v51,
				["tier"] = v47,
				["oneIn"] = v48
			}
			table.insert(v43, v60)
			v44 = v44 + v51
			local v61 = v42.gapS
			local v62 = {
				["cardIndex"] = nil,
				["kind"] = "gap",
				["at"] = nil,
				["seconds"] = nil,
				["tier"] = nil,
				["counter"] = true,
				["oneIn"] = nil,
				["ticks"] = nil,
				["cardIndex"] = v45,
				["at"] = v44,
				["seconds"] = v61,
				["tier"] = v47
			}
			table.insert(v43, v62)
			v44 = v44 + v61
		else
			local v63 = v41 > v45 and 1 or v_u_1.tapSpeedUp
			local v64 = v42.flickerS / v63
			local v65 = {
				["cardIndex"] = nil,
				["kind"] = "flicker",
				["at"] = nil,
				["seconds"] = nil,
				["tier"] = nil,
				["counter"] = false,
				["ticks"] = nil,
				["cardIndex"] = v45,
				["at"] = v44,
				["seconds"] = v64,
				["tier"] = v47,
				["ticks"] = v_u_14.flickerTicks(v64)
			}
			table.insert(v43, v65)
			local v66 = v44 + v64
			local v67 = v42.flipS / v63
			local v68 = {
				["cardIndex"] = nil,
				["kind"] = "flip",
				["at"] = nil,
				["seconds"] = nil,
				["tier"] = nil,
				["counter"] = false,
				["ticks"] = nil,
				["cardIndex"] = v45,
				["at"] = v66,
				["seconds"] = v67,
				["tier"] = v47
			}
			table.insert(v43, v68)
			v66 = v66 + v67
			local v69 = v42.gapS / v63
			local v70 = {
				["cardIndex"] = nil,
				["kind"] = "gap",
				["at"] = nil,
				["seconds"] = nil,
				["tier"] = nil,
				["counter"] = false,
				["ticks"] = nil,
				["cardIndex"] = v45,
				["at"] = v66,
				["seconds"] = v69,
				["tier"] = v47
			}
			table.insert(v43, v70)
			v66 = v66 + v69
			v44 = v66
		end
	end
	return v43, v44
end
function v_u_14.totalSeconds(p71, p72) -- name: totalSeconds
	-- upvalues: (copy) v_u_14
	local _, v73 = v_u_14.timeline(p71, {
		["tapped"] = p72
	})
	return v73
end
function v_u_14.serverMinSeconds(p74) -- name: serverMinSeconds
	-- upvalues: (copy) v_u_14, (copy) v_u_1
	local v75 = v_u_14.totalSeconds(p74, true) - v_u_1.serverSlackS
	return math.max(0, v75)
end
function v_u_14.claimSeconds(p76) -- name: claimSeconds
	-- upvalues: (copy) v_u_1, (copy) v_u_14
	local v77 = v_u_1.minClaimS
	local v78 = v_u_14.totalSeconds(p76, false) + v_u_1.claimPadS
	return math.max(v77, v78)
end
function v_u_14.faceAt(p79, p80) -- name: faceAt
	for _, v81 in p79 do
		if v81.cardIndex ~= p80 then
			continue
		end
		if v81.kind == "flip" then
			return v81.at + v81.seconds / 2
		end
		if v81.kind ~= "slam" then
			continue
		end
		return v81.at
	end
	return nil
end
return v_u_14