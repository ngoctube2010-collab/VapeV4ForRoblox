local v1 = require("../Config/ClanUi")
require("../Types/Clan")
local v_u_2 = v1.words
local v_u_69 = {
	["day"] = function(p3) -- name: day
		local v4 = p3 / 86400
		return math.floor(v4)
	end,
	["before"] = function(p5, p6) -- name: before
		local v7 = p5.played or p5.inGame
		if v7 == (p6.played or p6.inGame) then
			if v7 then
				if p5.inGame ~= p6.inGame then
					return p5.inGame
				end
				if p5.online ~= p6.online then
					return p5.online
				end
				local v8 = p5.lastDay or -1
				local v9 = p6.lastDay or -1
				if v8 ~= v9 then
					return v9 < v8
				end
			elseif p5.online ~= p6.online then
				return p5.online
			end
			local v10 = string.lower(p5.name)
			local v11 = string.lower(p6.name)
			if v10 == v11 then
				return p5.userId < p6.userId
			else
				return v10 < v11
			end
		else
			return v7
		end
	end,
	["order"] = function(p12) -- name: order
		-- upvalues: (copy) v_u_69
		table.sort(p12, v_u_69.before)
		return p12
	end,
	["ago"] = function(p13) -- name: ago
		-- upvalues: (copy) v_u_2
		local v14 = math.floor(p13)
		local v15 = math.max(0, v14)
		if v15 == 0 then
			return v_u_2.today
		end
		if v15 < 7 then
			return string.gsub(v_u_2.daysAgo, "{N}", (tostring(v15)))
		end
		local v16 = string.gsub
		local v17 = v_u_2.weeksAgo
		local v18 = v15 / 7
		local v19 = math.floor(v18)
		return v16(v17, "{N}", (tostring(v19)))
	end,
	["sub"] = function(p20, p21) -- name: sub
		-- upvalues: (copy) v_u_2, (copy) v_u_69
		if p20.inGame then
			return v_u_2.playingSg, "good"
		elseif p20.online then
			return v_u_2.online, "good"
		elseif p20.played then
			local v22 = p20.lastDay
			if v22 == nil then
				return v_u_2.playedSg, "dim"
			else
				return string.gsub(v_u_2.playedAgo, "{AGO}", v_u_69.ago(p21 - v22)), "dim"
			end
		else
			return v_u_2.offline, "dim"
		end
	end,
	["places"] = function(p23) -- name: places
		local v24 = {}
		local v25 = p23.lobbyPlaceId
		if type(v25) == "number" and v25 > 0 then
			v24[v25] = true
		end
		local v26 = p23.arenaPlaceId
		if type(v26) == "number" and v26 > 0 then
			v24[v26] = true
		end
		local v27 = p23.sandboxes
		if v27 then
			for _, v28 in v27 do
				local v29 = v28.lobbyPlaceId
				if type(v29) == "number" and v29 > 0 then
					v24[v29] = true
				end
				local v30 = v28.arenaPlaceId
				if type(v30) ~= "number" or v30 <= 0 then
					continue
				end
				v24[v30] = true
			end
		end
		return v24
	end,
	["hints"] = function(p31, p32, p33) -- name: hints
		local v34 = {}
		local v35 = {}
		if type(p31) ~= "table" then
			return v34, v35
		end
		local v36 = {}
		for _, v37 in p31 do
			if p33 <= #v34 then
				break
			end
			if type(v37) ~= "table" then
				continue
			end
			local v38 = v37.VisitorId
			if type(v38) ~= "number" or (v38 <= 0 or (v38 % 1 ~= 0 or v38 >= 9007199254740992)) then
				v38 = nil
			end
			if not v38 then
				v38 = v37.UserId
				if type(v38) ~= "number" or (v38 <= 0 or (v38 % 1 ~= 0 or v38 >= 9007199254740992)) then
					v38 = nil
				end
				if not v38 then
					v38 = v37.Id
					if type(v38) ~= "number" or (v38 <= 0 or (v38 % 1 ~= 0 or v38 >= 9007199254740992)) then
						v38 = nil
					end
				end
			end
			if not v38 or (v36[v38] or v37.IsOnline == false) then
				continue
			end
			v36[v38] = true
			table.insert(v34, v38)
			local v39 = v37.PlaceId
			if type(v39) ~= "number" or (v39 <= 0 or (v39 % 1 ~= 0 or v39 >= 9007199254740992)) then
				v39 = nil
			end
			if not (v39 and p32[v39]) then
				continue
			end
			table.insert(v35, v38)
		end
		return v34, v35
	end,
	["idSet"] = function(p40, p41) -- name: idSet
		if p40 == nil then
			return {}
		end
		if type(p40) ~= "table" then
			return nil
		end
		local v42 = 0
		local v43 = {}
		for v44, v46 in p40 do
			v42 = v42 + 1
			if type(v44) ~= "number" or p41 < v42 then
				return nil
			end
			if type(v46) ~= "number" or (v46 <= 0 or (v46 % 1 ~= 0 or v46 >= 9007199254740992)) then
				local v46 = nil
			end
			if v46 == nil then
				return nil
			end
			v43[v46] = true
		end
		return v43
	end,
	["status"] = function(p47, p48, p49) -- name: status
		return (p47 == nil or p47 ~= p48) and (p47 == nil and (p49 and "invited" or "open") or "clan") or "member"
	end,
	["lobbyOrder"] = function(p50, p_u_51) -- name: lobbyOrder
		table.sort(p50, function(p52, p53)
			-- upvalues: (copy) p_u_51
			local v54 = p_u_51[p52.userId] == true
			if v54 == (p_u_51[p53.userId] == true) then
				local v55 = p52.status == "open"
				if v55 == (p53.status == "open") then
					local v56 = string.lower(p52.name)
					local v57 = string.lower(p53.name)
					if v56 == v57 then
						return p52.userId < p53.userId
					else
						return v56 < v57
					end
				else
					return v55
				end
			else
				return v54
			end
		end)
		return p50
	end,
	["chunks"] = function(p58, p59) -- name: chunks
		local v60 = math.floor(p59)
		local v61 = math.max(1, v60)
		local v62 = {}
		for v63 = 1, #p58, v61 do
			local v64 = #p58
			local v65 = v63 + v61 - 1
			local v66 = {}
			for v67 = v63, math.min(v64, v65) do
				local v68 = p58[v67]
				table.insert(v66, v68)
			end
			table.insert(v62, v66)
		end
		return v62
	end
}
return table.freeze(v_u_69)