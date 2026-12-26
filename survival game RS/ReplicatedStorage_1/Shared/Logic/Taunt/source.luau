local v_u_1 = require("../Config/Taunt")
local v_u_2 = {}
local v_u_3 = {
	["impact"] = true,
	["confirm"] = true
}
function v_u_2.request(p4) -- name: request
	if type(p4) == "boolean" then
		return p4
	else
		return nil
	end
end
function v_u_2.left(p5, p6, p7) -- name: left
	-- upvalues: (copy) v_u_1
	if type(p5) ~= "number" then
		return 0
	end
	local v8 = v_u_1.windowS + (p7 or 0)
	local v9 = p6 - p5
	if v9 < -0.5 or v8 < v9 then
		return 0
	end
	local v10 = v8 - v9
	return math.clamp(v10, 0, v8)
end
function v_u_2.offered(p11, p12, p13) -- name: offered
	-- upvalues: (copy) v_u_2
	return v_u_2.left(p11, p12, p13) > 0
end
function v_u_2.canStart(p14, p15) -- name: canStart
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	if p14.alive then
		if p14.frozen then
			return false, "Frozen"
		elseif p14.phase == nil or v_u_1.phases[p14.phase] ~= true then
			return false, "Phase"
		elseif p14.used == true or not v_u_2.offered(p14.killAt, p14.now, p15) then
			return false, "NoKill"
		elseif p14.prone or (p14.zip or (p14.climb or (p14.handsUp or (p14.sliding or (p14.looting or (p14.menu or p14.airborne)))))) then
			return false, "Busy"
		elseif p14.contestant then
			return true, nil
		else
			return false, "NotFound"
		end
	else
		return false, "Dead"
	end
end
function v_u_2.endOf(p16) -- name: endOf
	-- upvalues: (copy) v_u_1
	return not p16.alive and "died" or (p16.frozen and "frozen" or ((p16.phase == nil or v_u_1.phases[p16.phase] ~= true) and "phase" or (p16.moving > v_u_1.moveAbove and "move" or (p16.jumping and "jump" or (p16.prone and "prone" or (p16.zip and "zip" or (p16.climb and "climb" or (p16.handsUp and "truce" or (p16.sliding and "slide" or (p16.looting and "chest" or (p16.menu and "menu" or nil)))))))))))
end
function v_u_2.actionEnds(p17) -- name: actionEnds
	-- upvalues: (copy) v_u_3
	return v_u_3[p17] ~= true
end
function v_u_2.strayed(p18, p19, p20) -- name: strayed
	-- upvalues: (copy) v_u_1
	local v21 = p20 or v_u_1.strayStuds
	return p18 * p18 + p19 * p19 > v21 * v21
end
function v_u_2.key(p22, p23, p24, p25) -- name: key
	-- upvalues: (copy) v_u_1
	if p22 then
		local v26 = not p23.frozen
		if not v26 then
			p25 = v26
		end
	else
		p25 = p22
	end
	local v27
	if p25 then
		if p24.gamepad then
			v27 = v_u_1.caps.gamepad
		elseif p24.keyboard then
			v27 = v_u_1.caps.keyboard
		else
			v27 = nil
		end
	else
		v27 = nil
	end
	return {
		["shown"] = p25,
		["cap"] = v27
	}
end
return v_u_2