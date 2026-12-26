local v1 = require("../Config/Address")
local v2 = require("../Config/Cards")
local v_u_3 = require("../Config/Hud")
local v_u_4 = require("../Config/Items")
require("../Types/Match")
local v_u_5 = require("./Placement")
local v_u_6 = {}
local v_u_7 = v1.labels
local v_u_8 = v2.ui.chest.tile.words
local function v_u_15(p9, p_u_10) -- name: fill
	local v12 = string.gsub(p9, "{(%d+)}", function(p11)
		-- upvalues: (copy) p_u_10
		return p_u_10[tonumber(p11)] or ""
	end)
	local v13 = string.upper(v12)
	local v14 = string.gsub(v13, "%s+", " ")
	return string.gsub(v14, "^%s*(.-)%s*$", "%1")
end
function v_u_6.placement(p16) -- name: placement
	-- upvalues: (copy) v_u_5, (copy) v_u_7
	local v17 = v_u_5.ordinalLower(p16 ~= p16 and 0 or p16)
	return string.gsub(v_u_7.trophy, "{1}", v17)
end
function v_u_6.isPlacement(p18) -- name: isPlacement
	-- upvalues: (copy) v_u_7
	local v19 = string.split(v_u_7.trophy, "{1}")[1]
	local v20
	if v19 == "" then
		v20 = false
	else
		local v21 = #v19
		v20 = string.sub(p18, 1, v21) == v19
	end
	return v20
end
function v_u_6.whoSize(p22, p23, p24, p25, p26) -- name: whoSize
	local v27 = utf8.len(p22) or #p22
	local v28 = p23 / (math.max(1, v27) * p26)
	local v29 = math.floor(v28)
	return math.clamp(v29, p25, p24)
end
function v_u_6.lines(p30, p31, p32, p33) -- name: lines
	-- upvalues: (copy) v_u_7, (copy) v_u_6, (copy) v_u_15, (copy) v_u_4, (copy) v_u_3
	local v34
	if p30.kills == p30.kills then
		local v35 = p30.kills
		local v36 = math.floor(v35)
		v34 = math.max(0, v36)
	else
		v34 = 0
	end
	local v37
	if p30.pending then
		v37 = v_u_7.partnerFights
	else
		v37 = v_u_6.placement(p30.place)
	end
	local v38
	if v34 <= 0 then
		v38 = ""
	elseif v34 == 1 then
		v38 = v_u_7.resultKill
	else
		v38 = v_u_15(v_u_7.resultKills, { (tostring(v34)) })
	end
	local v39
	if p30.killer then
		local v40 = p30.clanTag
		local v41 = (type(v40) ~= "string" or p30.clanTag == "") and "" or ("[%*] "):format(p30.clanTag)
		local v42 = ("%* %*%*"):format(v_u_7.killedBy, v41, p30.killer)
		local v43
		if p30.item then
			v43 = v_u_4.def(p30.item)
		else
			v43 = nil
		end
		local v44
		if v43 == nil and p30.how then
			v44 = v_u_3.killBanner.words.kinds[p30.how]
		else
			v44 = nil
		end
		local v45
		if p30.killerHealth and not p32 then
			local v46 = v_u_15
			local v47 = v_u_7.health
			local v48 = {}
			local v49 = p30.killerHealth
			__set_list(v48, 1, {(tostring(v49))})
			v45 = v46(v47, v48)
		else
			v45 = nil
		end
		local v50 = { v42 }
		if v43 then
			local v51 = v43.name
			table.insert(v50, v51)
		elseif v44 then
			table.insert(v50, v44)
		end
		if v45 then
			table.insert(v50, v45)
		end
		v39 = table.concat(v50, " \194\183 ")
		if p33 and (v43 or v44) then
			local v52 = utf8.len(v39) or #v39
			if math.max(1, v52) * p33.em * p33.min > p33.width then
				if v45 then
					v39 = ("%* \194\183 %*"):format(v42, v45)
				else
					v39 = v42
				end
			end
		end
		if p33 and (v45 and v39 ~= v42) then
			local v53 = utf8.len(v39) or #v39
			if math.max(1, v53) * p33.em * p33.min > p33.width then
				v39 = v42
			end
		end
	elseif p31 == "pit" then
		v39 = v_u_7.pit
	elseif p31 == "fall" then
		v39 = v_u_7.fall
	else
		v39 = v_u_7.world
	end
	return v37, v39, v38
end
function v_u_6.finished(p54) -- name: finished
	-- upvalues: (copy) v_u_6
	return v_u_6.placement(p54.place)
end
function v_u_6.teamLine(p55) -- name: teamLine
	-- upvalues: (copy) v_u_15, (copy) v_u_7, (copy) v_u_5
	local v56 = v_u_15
	local v57 = v_u_7.teamFinished
	local v58 = {}
	local v59 = v_u_5.ordinal(p55.place)
	local v60 = p55.of
	__set_list(v58, 1, {v59, (tostring(v60))})
	return v56(v57, v58)
end
function v_u_6.tile(p61, p62) -- name: tile
	-- upvalues: (copy) v_u_8
	if p61 == "ready" then
		if p62 == "key" then
			return v_u_8.key
		else
			return v_u_8.open
		end
	elseif p61 == "pending" then
		return v_u_8.team
	elseif p61 == "opened" then
		return v_u_8.opened
	elseif p61 == "kept" then
		return v_u_8.kept
	elseif p61 == "late" then
		return v_u_8.late
	else
		return v_u_8.wait
	end
end
return v_u_6