local v_u_1 = require("../Config/Revenge")
local v_u_2 = require("./RevengeData")
require("../Types/Revenge")
local v35 = {
	["offers"] = function(p3, p4, p5, p6) -- name: offers
		if p3 <= 0 then
			return false, "Bot"
		elseif p4 == nil or (p4 == 0 or p4 == p3) then
			return false, "NoKiller"
		elseif p4 < 0 and p6 ~= true then
			return false, "BotKiller"
		elseif p5.over then
			return false, "MatchOver"
		elseif p5.killerAlive then
			if p5.killerHere then
				if p5.victimHere then
					return true, nil
				else
					return false, "Gone"
				end
			else
				return false, "KillerLeft"
			end
		else
			return false, "KillerDead"
		end
	end,
	["price"] = function(p7) -- name: price
		-- upvalues: (copy) v_u_2, (copy) v_u_1
		local v8 = v_u_2.kind(p7)
		local v9 = v_u_1.products[v8]
		local v10 = {
			["kind"] = v8,
			["robux"] = v9.robux,
			["productId"] = v9.productId
		}
		local v11
		if p7 == nil then
			v11 = false
		else
			v11 = v_u_2.credits(p7) > 0
		end
		v10.credit = v11
		return v10
	end,
	["endsAt"] = function(p12) -- name: endsAt
		-- upvalues: (copy) v_u_1
		return p12 + v_u_1.windowS
	end,
	["buyable"] = function(p13, p14, p15) -- name: buyable
		local v16, v17
		if p14.over then
			v16 = "MatchOver"
			v17 = false
		elseif p14.killerAlive then
			if p14.killerHere then
				if p14.victimHere and p14.victimDead then
					v16 = nil
					v17 = false
				else
					v16 = nil
					v17 = true
				end
			else
				v16 = "KillerLeft"
				v17 = false
			end
		else
			v16 = "KillerDead"
			v17 = false
		end
		if v16 == nil and not v17 then
			if p13 < p15 then
				return false, "Window"
			else
				return true, nil
			end
		else
			return false, v16
		end
	end,
	["strikes"] = function(p18, p19, p20, p21) -- name: strikes
		-- upvalues: (copy) v_u_1
		local v22, v23
		if p20.over then
			v22 = "MatchOver"
			v23 = false
		elseif p20.killerAlive then
			if p20.killerHere then
				if p20.victimHere and p20.victimDead then
					v22 = nil
					v23 = false
				else
					v22 = nil
					v23 = true
				end
			else
				v22 = "KillerLeft"
				v23 = false
			end
		else
			v22 = "KillerDead"
			v23 = false
		end
		if v22 == nil and not v23 then
			if p19 == nil then
				if p18 < p21 then
					return false, "Window"
				else
					return true, nil
				end
			elseif p18 < p19 or p19 + v_u_1.graceS < p21 then
				return false, "Window"
			else
				return true, nil
			end
		else
			return false, v22
		end
	end,
	["unplace"] = function(p24, p25) -- name: unplace
		local v26 = {}
		local v27 = nil
		for _, v28 in p25 do
			v26[v28] = true
			local v29 = p24[v28]
			if v29 == nil then
				continue
			end
			if v27 == nil then
				v27 = v29
			else
				v27 = math.min(v27, v29)
			end
		end
		local v30 = {}
		for v31, v33 in p24 do
			if v26[v31] then
				continue
			end
			if v27 ~= nil and v33 < v27 then
				local v33 = v33 + 1
			end
			v30[v31] = v33
		end
		return v30
	end,
	["skip"] = function(p34) -- name: skip
		if p34 == "open" then
			return true, nil
		elseif p34 == "pending" or p34 == "closed" then
			return true, "Closed"
		elseif p34 == "prompting" then
			return false, "Busy"
		else
			return false, "Gone"
		end
	end
}
local v_u_36 = {
	["live"] = "live",
	["countdown"] = "countdown",
	["deathmatch"] = "deathmatch"
}
function v35.phase(p37) -- name: phase
	-- upvalues: (copy) v_u_36
	return (p37 == nil or not v_u_36[p37]) and "other" or v_u_36[p37]
end
return v35