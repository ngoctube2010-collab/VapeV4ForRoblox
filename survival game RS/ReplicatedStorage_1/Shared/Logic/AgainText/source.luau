local v1 = require("../Config/Address")
local v2 = require("../Config/Lobby")
local v_u_3 = require("./LobbyText")
require("../Types/Party")
require("../Types/Queue")
local v_u_4 = {}
local v_u_5 = v1.labels
local v_u_6 = v2.hud.reasons
local v_u_7 = v2.hud.rejoining
local function v_u_25(p8, p9) -- name: votePill
	-- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_4
	local v10 = 0
	local v11 = nil
	local v12 = 0
	local v13 = nil
	for v14, v15 in p8.members do
		if v15.vote then
			v10 = v10 + 1
			v11 = v11 or v15
		end
		if not v15.fights or v14 <= 1 then
			continue
		end
		v12 = v12 + 1
		v13 = v13 or v15
	end
	if v11 == nil then
		return nil, "Neutral"
	end
	if not v13 then
		local v16
		if v10 == 1 and v11 ~= p8.members[1] then
			local v17
			if v11.vote == "again" then
				v17 = v_u_5.mateVotedAgain
			else
				v17 = v_u_5.mateVotedLobby
			end
			local v_u_18 = { v_u_3.name(v11.name, 12) }
			v16 = string.gsub(v17, "{(%d+)}", function(p19)
				-- upvalues: (copy) v_u_18
				return v_u_18[tonumber(p19)] or ""
			end)
		elseif (p8.leading or v11.vote) == "again" then
			v16 = v_u_5.partyAgain
		else
			v16 = v_u_5.partyLobby
		end
		local v20 = p8.endsAt
		if v20 then
			v16 = ("%* \194\183 %*"):format(v16, (v_u_4.countdown(v20, p9)))
		end
		return v16, "Scan"
	end
	local v21 = v_u_5.partyWaits
	local v_u_22 = { v_u_3.name(v13.name, 12) }
	local v24 = string.gsub(v21, "{(%d+)}", function(p23)
		-- upvalues: (copy) v_u_22
		return v_u_22[tonumber(p23)] or ""
	end)
	if v12 > 1 then
		v24 = ("%* +%*"):format(v24, v12 - 1)
	end
	return v24, "Neutral"
end
function v_u_4.countdown(p26, p27) -- name: countdown
	-- upvalues: (copy) v_u_3
	local v28 = p26 - p27
	local v29 = v28 ~= v28 and 0 or v28
	local v30 = v_u_3.clock
	local v31 = v29 - 1e-6
	local v32 = math.ceil(v31)
	return v30((math.max(0, v32)))
end
function v_u_4.asker(p33, p34) -- name: asker
	local v35 = p33.partnerName
	local v36 = p33.pairUntil
	if p33.state == "idle" and (p33.partner ~= nil and (v35 ~= nil and (v35 ~= "" and v36 ~= nil))) then
		if v36 <= p34 then
			return nil
		else
			return string.upper(v35)
		end
	else
		return nil
	end
end
function v_u_4.asks(p37) -- name: asks
	-- upvalues: (copy) v_u_5
	local v38 = v_u_5.mateAsks
	local v_u_39 = { string.upper(p37) }
	return string.gsub(v38, "{(%d+)}", function(p40)
		-- upvalues: (copy) v_u_39
		return v_u_39[tonumber(p40)] or ""
	end)
end
function v_u_4.reason(p41) -- name: reason
	-- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_6
	if p41 == "Alive" then
		return v_u_5.stillFighting
	else
		return v_u_3.reason(p41, v_u_6)
	end
end
function v_u_4.view(p42, p43) -- name: view
	-- upvalues: (copy) v_u_5, (copy) v_u_7, (copy) v_u_3, (copy) v_u_4, (copy) v_u_25
	local v44 = p43.now
	local v45 = p42.state
	local v46 = p43.pending == true
	local v47 = p43.party
	if v47 and #v47.members < 2 then
		v47 = nil
	end
	local v48 = {
		["primary"] = nil,
		["secondary"] = nil,
		["pill"] = nil,
		["tone"] = "Neutral",
		["holding"] = false,
		["asker"] = nil,
		["transfer"] = false,
		["toast"] = nil,
		["asked"] = false,
		["leaveParty"] = nil
	}
	local v49
	if p43.partnerFights then
		v49 = v_u_5.playAgainSolo
	else
		v49 = v_u_5.playAgain
	end
	v48.primary = {
		["label"] = nil,
		["action"] = "join",
		["style"] = "Primary",
		["enabled"] = nil,
		["pulse"] = false,
		["chosen"] = false,
		["label"] = v49,
		["enabled"] = not v46 ~= false
	}
	local v50
	if v47 then
		v50 = v_u_5.lobby
	else
		v50 = v_u_5.leave
	end
	v48.secondary = {
		["label"] = nil,
		["action"] = "leave",
		["style"] = "Default",
		["enabled"] = true,
		["pulse"] = false,
		["chosen"] = false,
		["label"] = v50
	}
	v48.leaveParty = v47 and {
		["label"] = nil,
		["action"] = "leaveParty",
		["style"] = "Default",
		["enabled"] = true,
		["pulse"] = false,
		["chosen"] = false,
		["label"] = v_u_5.leaveParty
	} or nil
	local v51 = p42.reason
	local v52
	if p42.state == "failed" and v51 ~= nil then
		v52 = v_u_7[v51] == true
	else
		v52 = false
	end
	if v52 then
		v48.primary = {
			["label"] = nil,
			["action"] = "cancel",
			["style"] = "Default",
			["enabled"] = true,
			["pulse"] = false,
			["chosen"] = false,
			["label"] = v_u_5.cancel
		}
		v48.pill = v_u_3.pill(p42, v44, v_u_7)
		v48.tone = "Hostile"
		v48.holding = true
		v48.asked = true
		return v48
	end
	if v45 == "idle" or v45 == "failed" then
		local v53 = v_u_4.asker(p42, v44)
		if v53 then
			local v54 = v_u_5.goAgainWith
			local v_u_55 = { v53 }
			v48.primary = {
				["label"] = nil,
				["action"] = "join",
				["style"] = "Primary",
				["enabled"] = nil,
				["pulse"] = true,
				["chosen"] = false,
				["label"] = string.gsub(v54, "{(%d+)}", function(p56)
					-- upvalues: (copy) v_u_55
					return v_u_55[tonumber(p56)] or ""
				end),
				["enabled"] = not v46 ~= false
			}
			v48.secondary = {
				["label"] = nil,
				["action"] = "cancel",
				["style"] = "Default",
				["enabled"] = true,
				["pulse"] = false,
				["chosen"] = false,
				["label"] = v_u_5.cancel
			}
			v48.pill = ("%* \194\183 %*"):format(v_u_4.asks(v53), (v_u_4.countdown(p42.pairUntil, v44)))
			v48.tone = "Scan"
			v48.asker = v53
		elseif v47 then
			local v57 = v47.members[1].vote
			if v57 == "again" then
				local v58 = v48.primary
				local v59 = v48.primary
				v58.action = "cancel"
				v59.chosen = true
			elseif v57 == "lobby" then
				v48.primary.style = "Default"
				local v60 = v48.secondary
				local v61 = v48.secondary
				v60.action = "cancel"
				v61.chosen = true
			end
			local v62, v63 = v_u_25(v47, v44)
			v48.pill = v62
			v48.tone = v63
			local v64
			if v48.pill == nil then
				v64 = false
			else
				v64 = v47.leading == "again"
			end
			v48.holding = v64
			v48.asked = v57 ~= nil
		end
		if v45 == "failed" then
			v48.toast = p42.reason or "TRANSFER FAILED"
		end
		return v48
	end
	v48.holding = true
	v48.asked = true
	if v45 == "joining" then
		v48.primary = {
			["label"] = nil,
			["action"] = "cancel",
			["style"] = "Default",
			["enabled"] = true,
			["pulse"] = false,
			["chosen"] = false,
			["label"] = v_u_5.cancel
		}
		v48.pill = v_u_5.joining
		v48.tone = "Scan"
		return v48
	end
	if v45 ~= "pairing" then
		if v45 == "queued" then
			v48.primary = {
				["label"] = nil,
				["action"] = "cancel",
				["style"] = "Default",
				["enabled"] = true,
				["pulse"] = false,
				["chosen"] = false,
				["label"] = v_u_5.cancel
			}
			v48.pill = v_u_3.pill(p42, v44)
			v48.tone = "Scan"
			return v48
		end
		if v45 ~= "offline" then
			if v45 == "matched" or v45 == "teleporting" then
				v48.primary = {
					["label"] = nil,
					["action"] = "none",
					["style"] = "Default",
					["enabled"] = false,
					["pulse"] = false,
					["chosen"] = false,
					["label"] = v_u_5.entering
				}
				local v65
				if v47 then
					v65 = v_u_5.lobby
				else
					v65 = v_u_5.leave
				end
				v48.secondary = {
					["label"] = nil,
					["action"] = "leave",
					["style"] = "Default",
					["enabled"] = false,
					["pulse"] = false,
					["chosen"] = false,
					["label"] = v65
				}
				if v48.leaveParty then
					v48.leaveParty.enabled = false
				end
				v48.pill = v_u_3.pill(p42, v44)
				v48.tone = "Scan"
				v48.transfer = true
			end
			return v48
		end
		v48.primary = {
			["label"] = nil,
			["action"] = "cancel",
			["style"] = "Default",
			["enabled"] = true,
			["pulse"] = false,
			["chosen"] = false,
			["label"] = v_u_5.cancel
		}
		v48.pill = v_u_3.pill(p42, v44)
		v48.tone = "Hazard"
		return v48
	end
	local v66 = string.upper(p42.partnerName or "")
	local v67 = p42.pairUntil
	local v68 = v_u_5.waitingFor
	local v_u_69 = { v66, not v67 and "" or v_u_4.countdown(v67, v44) }
	local v71 = string.gsub(v68, "{(%d+)}", function(p70)
		-- upvalues: (copy) v_u_69
		return v_u_69[tonumber(p70)] or ""
	end)
	v48.primary = {
		["label"] = nil,
		["action"] = "cancel",
		["style"] = "Default",
		["enabled"] = true,
		["pulse"] = false,
		["chosen"] = false,
		["label"] = string.gsub(v71, "%s*\194\183%s*$", "")
	}
	return v48
end
return v_u_4