local v_u_1 = require("./Damage")
require("./RangeLayout")
local v_u_10 = {
	["take"] = function(p2, p3) -- name: take
		return (p2 == nil or p2 == "") and "take" or (p2 == p3 and "back" or "swap")
	end,
	["zoneOf"] = function(p4) -- name: zoneOf
		-- upvalues: (copy) v_u_1
		return p4 == "Bull" and "head" or (v_u_1.zoneOf(p4) or "body")
	end,
	["damage"] = function(p5, p6, p7, p8) -- name: damage
		-- upvalues: (copy) v_u_1
		local v9 = 0
		if p6 == "melee" then
			v9 = v_u_1.melee(p5, p7)
		elseif p6 == "arrow" then
			v9 = v_u_1.bow(p5, "arrow", p8 or 1, p7)
		elseif p6 == "dart" then
			v9 = v_u_1.dart("dart", p7, p5)
		elseif p6 == "spear" then
			v9 = v_u_1.thrown(p5, p7)
		end
		return v_u_1.taken(v9, p6)
	end
}
local function v_u_22(p11, p12, p13) -- name: nearestHeight
	local v14 = p13.x - p11.x
	local v15 = p13.z - p11.z
	local v16 = p12.x * p12.x + p12.z * p12.z
	local v17 = math.sqrt(v16)
	local v18
	if v17 < 0.0001 then
		v18 = p11.y
	else
		local v19 = (v14 * p12.x + v15 * p12.z) / (v17 * v17)
		v18 = p11.y + p12.y * math.max(v19, 0)
	end
	local v20 = p13.y0
	local v21 = p13.y1
	return math.clamp(v18, v20, v21)
end
function v_u_10.meleePick(p23, p24, p25, p26, p27) -- name: meleePick
	-- upvalues: (copy) v_u_22
	local v28 = (1 / 0)
	local v29 = nil
	local v30 = nil
	local v31 = nil
	for v32, v33 in p26 do
		local v34 = v33.x - p23.x
		local v35 = v33.z - p23.z
		local v36 = v34 * v34 + v35 * v35
		local v37 = math.sqrt(v36)
		local v38 = v37 - v33.radius
		local v39 = math.max(v38, 0)
		if p25.reach + p25.radius + p27.extra < v39 then
			continue
		end
		local v40 = p24.x
		local v41 = p24.z
		local v42 = v40 * v40 + v41 * v41
		local v43 = math.sqrt(v42)
		local v44 = v34 * v34 + v35 * v35
		local v45 = math.sqrt(v44)
		local v46
		if v45 < 0.0001 then
			v46 = 0
		elseif v43 < 0.0001 then
			v46 = nil
		else
			local v47 = (v40 * v34 + v41 * v35) / (v43 * v45)
			local v48 = math.clamp(v47, -1, 1)
			local v49 = math.acos(v48)
			v46 = math.deg(v49)
		end
		if v46 == nil or p27.cone < v46 then
			continue
		end
		local v50 = v_u_22(p23, p24, v33)
		if p23.y + p27.up < v50 or v50 < p23.y - p27.down then
			continue
		end
		local v51 = p27.cone
		local v52 = v39 * (1 + v46 / math.max(v51, 1))
		if v52 >= v28 then
			continue
		end
		local v53 = v37 <= 0.0001 and 0 or v33.radius / v37
		v30 = {
			["x"] = v33.x - v34 * v53,
			["y"] = v50,
			["z"] = v33.z - v35 * v53
		}
		if v33.headY0 <= v50 then
			v29 = v32
			v28 = v52
			v31 = "head"
		elseif v50 <= v33.legY1 then
			v29 = v32
			v28 = v52
			v31 = "limb"
		else
			v29 = v32
			v28 = v52
			v31 = "body"
		end
	end
	return v29, v30, v31
end
function v_u_10.newMark(p54) -- name: newMark
	return {
		["max"] = nil,
		["health"] = nil,
		["hits"] = nil,
		["downUntil"] = 0,
		["lastAt"] = (-1 / 0),
		["max"] = p54,
		["health"] = p54 or 0,
		["hits"] = {}
	}
end
function v_u_10.down(p55, p56) -- name: down
	local v57
	if p55.downUntil > 0 then
		v57 = p56 < p55.downUntil
	else
		v57 = false
	end
	return v57
end
function v_u_10.strike(p58, p59, p60, p61) -- name: strike
	-- upvalues: (copy) v_u_10
	if p59 ~= p59 or (p59 <= 0 or v_u_10.down(p58, p60)) then
		return 0, false
	end
	local v62 = p58.hits
	table.insert(v62, p60)
	local v63 = p58.hits
	table.insert(v63, p59)
	p58.lastAt = p60
	if p58.max == nil then
		return p59, false
	end
	local v64 = p58.health - p59
	p58.health = math.max(v64, 0)
	if p58.health > 0 then
		return p59, false
	end
	p58.downUntil = p60 + p61.downS
	return p59, true
end
function v_u_10.recent(p65, p66, p67) -- name: recent
	local v68 = p65.hits
	local v69 = 0
	for v70 = 1, #v68, 2 do
		if p66 - v68[v70] > p67 then
			continue
		end
		v69 = v69 + v68[v70 + 1]
	end
	return v69
end
function v_u_10.tick(p71, p72, p73) -- name: tick
	local v74 = p71.hits
	local v75 = 1
	local v76 = false
	while v75 <= #v74 and p72 - v74[v75] > p73.windowS do
		v75 = v75 + 2
	end
	if v75 > 1 then
		local v77 = {}
		for v78 = v75, #v74 do
			local v79 = v74[v78]
			table.insert(v77, v79)
		end
		p71.hits = v77
		v76 = true
	end
	local v80 = p71.max
	if v80 ~= nil then
		if p71.downUntil > 0 and p71.downUntil <= p72 then
			p71.downUntil = 0
			p71.health = v80
			return true
		end
		if p71.downUntil == 0 and (p71.health < v80 and p72 - p71.lastAt >= p73.resetS) then
			p71.health = v80
			v76 = true
		end
	end
	return v76
end
return v_u_10