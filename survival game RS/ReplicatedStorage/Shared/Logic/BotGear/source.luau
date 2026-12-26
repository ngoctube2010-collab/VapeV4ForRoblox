local v_u_1 = require("../Config/Items")
local v_u_2 = require("../Config/Weapons")
local v3 = require("../Config/Bots")
local v_u_4 = require("./BotSkill")
local v_u_42 = {
	["config"] = v3.gear,
	["stanceConfig"] = v3.stance,
	["weapon"] = function(p5, p6) -- name: weapon
		-- upvalues: (copy) v_u_2, (copy) v_u_1
		if p5 == nil or p5 == "" then
			return 0
		end
		local v7 = v_u_2.rows[p5]
		local v8 = v_u_1.def(p5)
		if v7 == nil or v8 == nil then
			return 0
		end
		local v9 = p6.class[v7.class]
		return v9 == nil and 0 or (1 + v_u_1.tierIndex(v8.tier)) * v9
	end,
	["armour"] = function(p10, p11, p12) -- name: armour
		-- upvalues: (copy) v_u_1, (copy) v_u_2
		local v13 = p12.armourPer
		local v14
		if p10 == nil or p10 == "" then
			v14 = 0
		else
			local v15 = v_u_1.def(p10)
			if v15 then
				v15 = v15.armour
			end
			if v15 then
				local v16 = v15.reduce
				v14 = math.max(v16, 0)
			else
				v14 = 0
			end
		end
		local v17
		if p11 == nil or p11 == "" then
			v17 = 0
		else
			local v18 = v_u_1.def(p11)
			if v18 then
				v18 = v18.armour
			end
			if v18 then
				local v19 = v18.reduce
				v17 = math.max(v19, 0)
			else
				v17 = 0
			end
		end
		local v20 = v14 + v17
		local v21 = v_u_2.armourCap
		return v13 * math.min(v20, v21)
	end,
	["score"] = function(p22, p23, p24, p25) -- name: score
		-- upvalues: (copy) v_u_42
		local v26 = 0
		for v27 = 1, 4 do
			local v28 = v_u_42.weapon
			local v29 = p22[v27]
			v26 = math.max(v26, v28(v29, p25))
		end
		return v26 + v_u_42.armour(p23, p24, p25)
	end,
	["chestsMore"] = function(p30, p31, p32) -- name: chestsMore
		local v33 = (p32 or p31.decent) - (p30 ~= p30 and 0 or p30)
		if v33 <= 0 or p31.perChest <= 0 then
			return 0
		end
		local v34 = v33 / p31.perChest - 1e-9
		local v35 = math.ceil(v34)
		local v36 = p31.most
		return math.min(v35, v36)
	end,
	["more"] = function(p37, p38) -- name: more
		-- upvalues: (copy) v_u_4
		return v_u_4.lerp(p38.rolls, p38.from, p37), v_u_4.lerp(p38.luck, p38.from, p37)
	end,
	["stance"] = function(p39, p40) -- name: stance
		local v41 = p39.shy >= p40.timidFrom
		return (p39.badly or not p39.armed and v41) and "hide" or (p39.armed and (v41 and ((p39.low or p39.mine < p39.theirs + p40.timidMargin) and "hide" or "loot") or (p39.low and "hide" or "instigate")) or "loot")
	end
}
return v_u_42