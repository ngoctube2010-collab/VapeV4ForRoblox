local v_u_1 = require("./BotSkill")
local v_u_37 = {
	["config"] = require("../Config/Bots").handicap,
	["fresh"] = function(p2, p3, p4) -- name: fresh
		return p2 == nil and true or p3 - p2 >= p4.freshS
	end,
	["strength"] = function(p5, p6) -- name: strength
		-- upvalues: (copy) v_u_1
		local v7 = v_u_1.lerp(p6.bySkill.rows, p6.bySkill.from, p5)
		return math.max(v7, 0)
	end,
	["level"] = function(p8, p9, p10) -- name: level
		-- upvalues: (copy) v_u_37
		local v11 = v_u_37.strength(p8, p10)
		local v12 = p10.luck
		local v13 = v11 * (v12[1] + (v12[2] - v12[1]) * math.clamp(p9, 0, 1))
		return math.clamp(v13, 0, 1)
	end,
	["hitShare"] = function(p14, p15, p16) -- name: hitShare
		return p14 * (1 - p16.melee * math.clamp(p15, 0, 1))
	end,
	["spread"] = function(p17, p18, p19) -- name: spread
		return p17 * (1 + p19.spread * math.clamp(p18, 0, 1))
	end,
	["wide"] = function(p20, p21) -- name: wide
		return p21.wide * math.clamp(p20, 0, 1)
	end,
	["damage"] = function(p22, p23) -- name: damage
		return 1 - p23.damage * math.clamp(p22, 0, 1)
	end,
	["nearMiss"] = function(p24, p25) -- name: nearMiss
		local v26 = p25.nearMissStuds
		local v27 = math.max(p24, 1)
		local v28 = math.atan2(v26, v27)
		return math.deg(v28)
	end,
	["across"] = function(p29, p30, p31, p32) -- name: across
		-- upvalues: (copy) v_u_37
		local v33 = ((p29 < 0 or p29 == 0 and p30 < 0) and -1 or 1) * v_u_37.nearMiss(p31, p32)
		local v34 = math.abs(p30)
		return v33 * (math.min(v34, 1.75) * 0.4 + 1)
	end,
	["cap"] = function(p35, p36) -- name: cap
		return p35 < p36.packFrom
	end
}
local v_u_38 = {
	["arrow"] = true,
	["dart"] = true,
	["fire"] = true,
	["venom"] = true
}
function v_u_37.guards(p39, p40, p41) -- name: guards
	-- upvalues: (copy) v_u_38
	local v42
	if p40 == nil or (p40 >= 0 or (p41 == nil or p41 <= 0)) then
		v42 = false
	else
		v42 = v_u_38[p39] == true
	end
	return v42
end
function v_u_37.kills(p43, p44, p45) -- name: kills
	return (p45 == nil or p43 <= 0) and (p44 or 0) or p45
end
return v_u_37