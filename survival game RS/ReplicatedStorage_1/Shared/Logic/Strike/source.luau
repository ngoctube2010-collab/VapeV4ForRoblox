local v1 = require("../Config/Combat")
local v_u_2 = require("./Damage")
local v_u_3 = require("../Config/Weapons")
local v_u_4 = {}
local v_u_5 = v1.hands
local v_u_6 = v1.bodyCast
local v_u_7 = v1.meleeVolume
function v_u_4.impactAt(p8, p9, p10) -- name: impactAt
	local v11 = math.max(p10, 0)
	local v12 = math.clamp(p8, 0, v11)
	return math.clamp(p9, 0, 1) * (p10 - v12) + v12
end
function v_u_4.phases(p13, p14, p15) -- name: phases
	-- upvalues: (copy) v_u_4
	local v16 = math.max(p15, 0)
	local v17 = math.clamp(p13, 0, v16)
	local v18 = v_u_4.impactAt(v17, p14, p15) - v17
	local v19 = p15 - v17 - v18
	return v18, v17, math.max(0, v19)
end
function v_u_4.profile(p20) -- name: profile
	-- upvalues: (copy) v_u_3, (copy) v_u_7, (copy) v_u_5, (copy) v_u_4
	if p20 == nil or p20 == "" then
		local v21 = v_u_3.hands
		return {
			["kind"] = "hands",
			["item"] = nil,
			["damage"] = nil,
			["interval"] = nil,
			["reach"] = nil,
			["radius"] = nil,
			["arc"] = nil,
			["tipReach"] = nil,
			["fan"] = nil,
			["strike"] = nil,
			["windupShare"] = nil,
			["impactAt"] = nil,
			["knockback"] = nil,
			["damage"] = v21.damage,
			["interval"] = v21.interval,
			["reach"] = v21.reach * v_u_7.reach,
			["radius"] = v21.radius * v_u_7.radius,
			["arc"] = v_u_5.arc * v_u_7.arc,
			["tipReach"] = v21.reach,
			["fan"] = v_u_5.fan,
			["strike"] = v_u_5.strike,
			["windupShare"] = v_u_5.windupShare,
			["impactAt"] = v_u_4.impactAt(v_u_5.strike, v_u_5.windupShare, v21.interval),
			["knockback"] = v_u_5.knockback
		}
	end
	local v22 = v_u_3.rows[p20]
	local v23
	if v22 then
		v23 = v22.melee
	else
		v23 = v22
	end
	return v22 ~= nil and v23 ~= nil and {
		["kind"] = v22.class == "spear" and "spear" or (v22.class == "dagger" and "dagger" or "sword"),
		["item"] = p20,
		["damage"] = v23.damage,
		["interval"] = v23.interval,
		["reach"] = v23.reach * v_u_7.reach,
		["radius"] = v23.radius * v_u_7.radius,
		["arc"] = v23.arc * v_u_7.arc,
		["tipReach"] = v23.reach,
		["fan"] = v23.fan,
		["strike"] = v23.strike,
		["windupShare"] = v23.windupShare,
		["impactAt"] = v_u_4.impactAt(v23.strike, v23.windupShare, v23.interval),
		["knockback"] = v23.knockback
	} or nil
end
function v_u_4.ready(p24, p25, p26, p27) -- name: ready
	return p24 == nil and true or p26 - p24 >= p25 - (p27 or 0)
end
function v_u_4.release(p28, p29) -- name: release
	return p29 <= p28 and "throw" or "thrust"
end
function v_u_4.raised(p30, p31) -- name: raised
	return p31 <= p30
end
function v_u_4.raiseVerdict(p32, p33, p34) -- name: raiseVerdict
	if p32 == p32 and p32 >= p33 - p34 then
		return true, nil
	else
		return false, "NotYet"
	end
end
function v_u_4.drawVerdict(p35, p36, p37, p38, p39) -- name: drawVerdict
	-- upvalues: (copy) v_u_2
	if p35 == p35 and (p35 >= p38 - 1e-6 and p35 <= 1) then
		if v_u_2.drawOf(math.max(0, p36) + p39, p37) + 1e-6 < p35 then
			return false, "NotYet"
		else
			return true, nil
		end
	else
		return false, "BadRequest"
	end
end
function v_u_4.class(p40) -- name: class
	-- upvalues: (copy) v_u_3
	local v41
	if p40 then
		v41 = v_u_3.rows[p40]
	else
		v41 = nil
	end
	if v41 then
		return v41.class
	else
		return nil
	end
end
function v_u_4.shot(p42, p43) -- name: shot
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_6
	local v44 = v_u_3.rows[p42]
	if v44 == nil then
		return nil
	end
	if v44.bow then
		local v45 = v44.bow
		local v46 = math.clamp(p43, 0, 1)
		return {
			["kind"] = "arrow",
			["item"] = nil,
			["speed"] = nil,
			["gravity"] = nil,
			["maxFlight"] = nil,
			["cone"] = nil,
			["radius"] = 0,
			["bodyRadius"] = nil,
			["item"] = p42,
			["speed"] = v_u_2.bowSpeed(p42, v46),
			["gravity"] = v45.gravity,
			["maxFlight"] = v45.maxFlight,
			["cone"] = v45.spread + v45.drawSpread * (1 - v46),
			["bodyRadius"] = v_u_6.arrow
		}
	end
	if v44.blowgun then
		local v47 = v44.blowgun
		return {
			["kind"] = "dart",
			["item"] = nil,
			["speed"] = nil,
			["gravity"] = nil,
			["maxFlight"] = nil,
			["cone"] = nil,
			["radius"] = 0,
			["bodyRadius"] = nil,
			["item"] = p42,
			["speed"] = v47.speed,
			["gravity"] = v47.gravity,
			["maxFlight"] = v47.maxFlight,
			["cone"] = v47.spread,
			["bodyRadius"] = v_u_6.dart
		}
	end
	if v44.thrown then
		local v48 = v44.thrown
		return {
			["kind"] = "spear",
			["item"] = nil,
			["speed"] = nil,
			["gravity"] = nil,
			["maxFlight"] = nil,
			["cone"] = 0,
			["radius"] = nil,
			["bodyRadius"] = nil,
			["item"] = p42,
			["speed"] = v48.speed,
			["gravity"] = v48.gravity,
			["maxFlight"] = v48.maxFlight,
			["radius"] = v48.radius,
			["bodyRadius"] = v_u_6.spear
		}
	end
	if not v44.throw then
		return nil
	end
	local v49 = v44.throw
	return {
		["kind"] = "snowball",
		["item"] = nil,
		["speed"] = nil,
		["gravity"] = nil,
		["maxFlight"] = nil,
		["cone"] = 0,
		["radius"] = nil,
		["bodyRadius"] = nil,
		["item"] = p42,
		["speed"] = v49.speed,
		["gravity"] = v49.gravity,
		["maxFlight"] = v49.maxFlight,
		["radius"] = v49.radius,
		["bodyRadius"] = v_u_6.snowball
	}
end
function v_u_4.throwDamage(p50, p51) -- name: throwDamage
	-- upvalues: (copy) v_u_3
	local v52 = v_u_3.rows[p50]
	if v52 then
		v52 = v52.throw
	end
	if v52 == nil then
		return 0
	end
	local v53
	if p51 == "head" then
		v53 = v_u_3.headMult.snowball
	else
		v53 = p51 ~= "limb" and 1 or v_u_3.limbMult
	end
	return v52.damage * v53
end
function v_u_4.recover(p54) -- name: recover
	-- upvalues: (copy) v_u_3
	local v55 = v_u_3.rows[p54]
	if v55 and v55.bow then
		return v55.bow.nockS
	elseif v55 and v55.blowgun then
		return v55.blowgun.interval
	else
		return not (v55 and v55.throw) and 0 or v55.throw.interval
	end
end
function v_u_4.claimTime(p56, p57, p58, p59) -- name: claimTime
	if p56 ~= p56 then
		return p57
	end
	local v60 = p57 - p58
	local v61 = p57 + p59
	return math.clamp(p56, v60, v61)
end
return table.freeze(v_u_4)