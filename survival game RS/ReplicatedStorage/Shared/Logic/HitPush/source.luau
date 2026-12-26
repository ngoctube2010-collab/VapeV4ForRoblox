local v_u_1 = require("../Config/Combat")
local v_u_2 = require("../Config/Weapons")
local v_u_3 = {}
local v_u_4 = v_u_1.knockback
local v_u_5 = v_u_4.shot
local v_u_6 = v_u_4.cap
local v_u_7 = v_u_4.scale
local v_u_8 = v_u_1.movement.spur
local v_u_9 = v_u_1.movement.follow
local v_u_10 = v_u_4.relock
local v_u_11 = v_u_1.bonus.plunge.push
local v_u_12 = {
	["melee"] = true,
	["arrow"] = true,
	["dart"] = true,
	["spear"] = true,
	["snowball"] = true,
	["snowman"] = true
}
local v_u_13 = {
	["snowball"] = true,
	["snowman"] = true
}
function v_u_3.pushes(p14) -- name: pushes
	-- upvalues: (copy) v_u_12
	return v_u_12[p14] == true
end
function v_u_3.inHand(p15, p16) -- name: inHand
	local v17
	if p15 == "melee" then
		v17 = true
	elseif p15 == "spear" and p16 ~= nil then
		v17 = p16 < 0
	else
		v17 = false
	end
	return v17
end
function v_u_3.thrownPush(p18, p19) -- name: thrownPush
	-- upvalues: (copy) v_u_4, (copy) v_u_2
	if p18 == "snowman" then
		return v_u_4.snowman
	elseif p18 == "snowball" then
		local v20 = v_u_2.rows[p19 or "snowball"] or v_u_2.rows.snowball
		if v20 then
			v20 = v20.throw
		end
		if v20 then
			return v20.knockback
		else
			return nil
		end
	else
		return nil
	end
end
function v_u_3.speeds(p21) -- name: speeds
	-- upvalues: (copy) v_u_3, (copy) v_u_13, (copy) v_u_1, (copy) v_u_11, (copy) v_u_5, (copy) v_u_7, (copy) v_u_6
	local v22 = p21.amount
	if v_u_3.pushes(p21.kind) and (p21.noPush ~= true and type(v22) == "number") then
		local v23
		if v22 == v22 and v22 ~= (1 / 0) then
			v23 = v22 ~= (-1 / 0)
		else
			v23 = false
		end
		if v23 and v22 > 0 then
			local v24
			if v_u_13[p21.kind] then
				v24 = p21.push or v_u_3.thrownPush(p21.kind, p21.item)
			else
				v24 = nil
			end
			local v25, v26
			if v24 then
				v25 = v24.horizontal
				v26 = v24.up
			elseif v_u_3.inHand(p21.kind, p21.by) then
				local v27 = p21.push or v_u_1.hands.knockback
				local v28 = p21.bonus ~= "plunge" and 1 or v_u_11
				v25 = v27.horizontal * v28
				v26 = v27.up * v28
			else
				local v29 = v_u_5.base + v_u_5.perHp * v22
				local v30 = v_u_5.max
				v25 = math.min(v29, v30)
				v26 = v_u_5.up
			end
			local v31 = v25 * v_u_7.horizontal
			local v32 = v26 * v_u_7.up
			local v33 = p21.prone and 0 or v32
			local v34 = v_u_6.horizontal
			local v35 = math.clamp(v31, 0, v34)
			local v36 = v_u_6.up
			return v35, math.clamp(v33, 0, v36)
		end
	end
	return 0, 0
end
function v_u_3.direction(p37, p38, p39, p40) -- name: direction
	local v41
	if p37 == p37 and p37 ~= (1 / 0) then
		v41 = p37 ~= (-1 / 0)
	else
		v41 = false
	end
	local v42
	if v41 then
		local v43
		if p38 == p38 and p38 ~= (1 / 0) then
			v43 = p38 ~= (-1 / 0)
		else
			v43 = false
		end
		if v43 then
			local v44 = p37 * p37 + p38 * p38
			v42 = math.sqrt(v44)
		else
			v42 = 0
		end
	else
		v42 = 0
	end
	if v42 > 0.001 then
		return p37 / v42, p38 / v42
	else
		local v45
		if p39 == p39 and p39 ~= (1 / 0) then
			v45 = p39 ~= (-1 / 0)
		else
			v45 = false
		end
		local v46
		if v45 then
			local v47
			if p40 == p40 and p40 ~= (1 / 0) then
				v47 = p40 ~= (-1 / 0)
			else
				v47 = false
			end
			if v47 then
				local v48 = p39 * p39 + p40 * p40
				v46 = math.sqrt(v48)
			else
				v46 = 0
			end
		else
			v46 = 0
		end
		if v46 > 0.001 then
			return -p39 / v46, -p40 / v46
		else
			return 0, 1
		end
	end
end
function v_u_3.reach(p49) -- name: reach
	-- upvalues: (copy) v_u_4
	return math.max(p49, 0) * v_u_4.travelS + v_u_4.margin
end
function v_u_3.clear(p50, p51) -- name: clear
	-- upvalues: (copy) v_u_4
	if p50 <= 0 or p51 ~= p51 then
		return 0
	end
	local v52 = p51 - v_u_4.margin
	local v53 = math.max(v52, 0) / v_u_4.travelS
	return math.min(p50, v53)
end
function v_u_3.allowed(p54) -- name: allowed
	local v55 = p54.alive and not p54.frozen and not (p54.anchored or p54.rooted)
	if v55 then
		v55 = p54.riding ~= true
	end
	return v55
end
function v_u_3.spur(p56) -- name: spur
	-- upvalues: (copy) v_u_8
	return v_u_8.mult, p56 + v_u_8.seconds
end
function v_u_3.along(p57, p58) -- name: along
	-- upvalues: (copy) v_u_4, (copy) v_u_6
	local v59
	if p57 == p57 and p57 ~= (1 / 0) then
		v59 = p57 ~= (-1 / 0)
	else
		v59 = false
	end
	if not v59 or p57 <= 0 then
		return 0
	end
	local v60
	if p58 == p58 and p58 ~= (1 / 0) then
		v60 = p58 ~= (-1 / 0)
	else
		v60 = false
	end
	local v61 = p57 + (not v60 and 0 or math.max(0, p58)) * v_u_4.keep
	local v62 = v_u_6.horizontal
	local v63 = math.max(p57, v62)
	return math.min(v61, v63)
end
function v_u_3.hold(p64) -- name: hold
	-- upvalues: (copy) v_u_10, (copy) v_u_4
	if p64 == nil or (p64 ~= p64 or v_u_10.withinS <= p64) then
		return v_u_4.holdS
	else
		return v_u_10.holdS
	end
end
function v_u_3.follows(p65, p66, p67) -- name: follows
	-- upvalues: (copy) v_u_3
	local v68
	if p66 == nil or p67 == true then
		v68 = false
	else
		v68 = v_u_3.inHand(p65, p66)
	end
	return v68
end
function v_u_3.follow(p69) -- name: follow
	-- upvalues: (copy) v_u_9
	return v_u_9.mult, p69 + v_u_9.seconds
end
return v_u_3