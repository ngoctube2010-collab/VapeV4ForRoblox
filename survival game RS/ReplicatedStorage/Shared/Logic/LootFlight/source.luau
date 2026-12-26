local v_u_1 = require("./Inventory")
local v_u_2 = require("../Config/Items")
require("../Types/Items")
local v_u_3 = {
	["config"] = require("../Config/LootFlight")
}
local v_u_4 = {}
for _, v5 in v_u_2.tiers do
	v_u_4[v5] = true
end
function v_u_3.read(p6, p7, p8) -- name: read
	-- upvalues: (copy) v_u_4
	if type(p6) == "table" then
		local v9 = p6.i
		local v10 = p6.t
		local v11 = p6.s
		local v12 = p6.u
		if type(v9) == "string" and (v9 ~= "" and #v9 <= 64) then
			local v13
			if type(v11) == "number" and (v11 == v11 and v11 ~= (1 / 0)) then
				v13 = v11 ~= (-1 / 0)
			else
				v13 = false
			end
			if v13 and (v11 > 0 and v11 < 20) then
				local v14
				if type(v12) == "number" and (v12 == v12 and v12 ~= (1 / 0)) then
					v14 = v12 ~= (-1 / 0)
				else
					v14 = false
				end
				if v14 and v12 % 1 == 0 then
					return p7(p6.c) and (p8(p6.o) and p8(p6.p)) and {
						["item"] = v9,
						["tier"] = (type(v10) ~= "string" or not v_u_4[v10]) and "COMMON" or v10,
						["pivot"] = p6.c,
						["scale"] = v11,
						["from"] = p6.o,
						["taker"] = v12,
						["at"] = p6.p,
						["hidden"] = p6.h == true
					} or nil
				else
					return nil
				end
			else
				return nil
			end
		else
			return nil
		end
	else
		return nil
	end
end
function v_u_3.tier(p15, p16) -- name: tier
	local v17 = p15.tiers
	if type(p16) == "string" and v17[p16] then
		return p16, v17[p16]
	else
		return "COMMON", v17.COMMON
	end
end
function v_u_3.ratio(p18) -- name: ratio
	return 2 ^ (p18 / 12)
end
function v_u_3.pitch(p19, p20, p21) -- name: pitch
	-- upvalues: (copy) v_u_3
	local _, v22 = v_u_3.tier(p19, p20)
	local v23 = math.floor(p21)
	local v24 = p19.pop.climbMax
	local v25 = math.clamp(v23, 0, v24) * p19.pop.climb
	return v_u_3.ratio(v22.semis + v25)
end
function v_u_3.shine(p26, p27) -- name: shine
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v28, v29 = v_u_3.tier(p26, p27)
	if v_u_2.tierIndex(v28) < v_u_2.tierIndex(p26.pop.shineFrom) then
		return nil
	else
		return v_u_3.ratio(v29.shine)
	end
end
function v_u_3.newRun() -- name: newRun
	return {
		["lastPop"] = (-1 / 0),
		["step"] = -1
	}
end
function v_u_3.schedule(p30, p31, p32) -- name: schedule
	local v33 = p32.pop
	local v34 = p30.lastPop + v33.spaceS
	local v35 = math.max(p31, v34)
	if p30.step >= 0 and p31 - p30.lastPop <= v33.runGapS then
		p30.step = p30.step + 1
	else
		p30.step = 0
	end
	p30.lastPop = v35
	return v35, p30.step
end
function v_u_3.hearing(p36, p37, p38) -- name: hearing
	if p37 then
		return true, 1, nil
	elseif p38 then
		return false, 0, nil
	else
		return true, p36.pop.others.volume, p36.pop.others.range
	end
end
function v_u_3.at(p39, p40, p41, p42, p43, p44, p45, p46) -- name: at
	local v47 = math.clamp(p40, 0, 1)
	local v48 = p39.ease
	local v49 = v47 ^ math.max(v48, 0.1)
	local v50 = p41 + (p44 - p41) * v49
	local v51 = p39.peak
	local v52 = p45 - p42
	local v53 = math.max(p42, p45) + math.max(v51, 0) - p42
	local v54
	if v53 <= 0 then
		v54 = p42 + v52 * v47
	else
		local v55 = v53 * 2
		local v56 = v53 * v53 - v53 * v52
		local v57 = math.max(v56, 0)
		local v58 = v55 + math.sqrt(v57) * 2
		local v59 = v52 - v58
		v54 = p42 + v58 * v47 + v59 * v47 * v47
	end
	return v50, v54, p43 + (p46 - p43) * v49
end
function v_u_3.size(p60, p61) -- name: size
	local v62 = math.clamp(p61, 0, 1)
	local v63 = p60.swell
	local v64 = p60.shrink
	if v62 < v63.at and v63.at > 0 then
		local v65 = 1.5707963267948966 * v62 / v63.at
		local v66 = math.sin(v65)
		return 1 + (v63.to - 1) * v66
	elseif v62 < v64.from then
		local v67 = v64.from - v63.at
		local v68 = v67 <= 0 and 1 or (v62 - v63.at) / v67
		return v63.to + (1 - v63.to) * v68
	else
		local v69 = 1 - v64.from
		local v70 = v69 <= 0 and 1 or (v62 - v64.from) / v69
		return 1 + (v64.to - 1) * v70 * v70
	end
end
function v_u_3.first(p71, p72) -- name: first
	local v73
	if type(p72) == "number" and (p72 == p72 and p72 ~= (1 / 0)) then
		v73 = p72 ~= (-1 / 0)
	else
		v73 = false
	end
	local v74 = not v73 and 70 or math.clamp(p72, 1, 120)
	local v75 = p71.first.ahead
	local v76 = math.rad(v74) / 2
	return -(v75 * math.tan(v76)) * p71.first.down, -v75
end
function v_u_3.burst(p77, p78, p79, p80) -- name: burst
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v81, v82 = v_u_3.tier(p77, p78)
	if p79 == "Potato" or p80 then
		return {
			["glow"] = nil,
			["ring"] = false,
			["motes"] = 0,
			["glow"] = v82.glow
		}
	end
	local v83 = p79 == "Low"
	local v84 = {
		["glow"] = v82.glow
	}
	local v85 = not v83
	if v85 then
		v85 = v_u_2.tierIndex(v81) >= v_u_2.tierIndex(p77.glow.ringFrom)
	end
	v84.ring = v85
	local v86
	if v83 then
		local v87 = v82.motes * p77.lowShare
		local v88 = math.floor(v87)
		v86 = math.max(1, v88)
	else
		v86 = v82.motes
	end
	v84.motes = v86
	return v84
end
function v_u_3.cap(p89, p90) -- name: cap
	if not p90 then
		return p89.max
	end
	local v91 = p89.max * p89.lowShare
	local v92 = math.floor(v91)
	return math.max(1, v92)
end
function v_u_3.landings(p93, p94, p95) -- name: landings
	-- upvalues: (copy) v_u_1
	local v96, v97 = v_u_1.gained(p93, p94)
	local v98 = {}
	for _, v99 in p95 do
		local v100 = {}
		for v101, v102 in v97 do
			if v102 ~= v99.item then
				continue
			end
			local v103 = v96[v101]
			table.insert(v100, v103)
		end
		if #v100 <= 0 then
			break
		end
		local v104 = {
			["index"] = v99.index,
			["item"] = v99.item,
			["slots"] = v100
		}
		local v105 = v100[1]
		local v106
		if string.sub(v105, 1, 6) == "pouch:" then
			v106 = false
		else
			local v107 = v100[1]
			local v108
			if v107 == "head" then
				v108 = p93.head
			elseif v107 == "body" then
				v108 = p93.body
			else
				local v109 = string.match
				local v110 = tonumber(v109(v107, "^hotbar(%d+)$"))
				local v111
				if v110 then
					v111 = p93.hotbar[v110]
				else
					v111 = nil
				end
				if type(v111) == "table" then
					v108 = v111.item
				else
					v108 = nil
				end
			end
			v106 = v108 ~= v99.item
		end
		v104.fresh = v106
		table.insert(v98, v104)
	end
	return v98
end
function v_u_3.takeSeconds(p112, p113) -- name: takeSeconds
	local v114 = p112.take
	local v115
	if type(p113) == "number" and (p113 == p113 and p113 ~= (1 / 0)) then
		v115 = p113 ~= (-1 / 0)
	else
		v115 = false
	end
	local v116
	if v115 then
		local v117 = p113 / v114.fullDistance
		v116 = math.clamp(v117, 0, 1)
	else
		v116 = 1
	end
	return v114.minS + (v114.seconds - v114.minS) * math.sqrt(v116)
end
function v_u_3.takeAt(p118, p119, p120, p121, p122, p123, p124, p125) -- name: takeAt
	local v126 = p118.take
	local v127 = math.clamp(p119, 0, 1)
	local v128 = v127 ^ v126.ease
	local v129 = (p123 - p120) ^ 2 + (p124 - p121) ^ 2
	local v130 = math.sqrt(v129) / v126.fullDistance
	local v131 = math.min(v130, 1)
	local v132 = v127 * 4 * (1 - v127) * v126.arc * v131
	local v133 = v126.swell
	local v134
	if v127 < v133.at then
		local v135 = v133.to - 1
		local v136 = 1.5707963267948966 * v127 / v133.at
		v134 = p122 * (1 + v135 * math.sin(v136))
	else
		local v137 = (v127 - v133.at) / (1 - v133.at)
		v134 = p122 * v133.to + (p125 - p122 * v133.to) * v137 * v137
	end
	return p120 + (p123 - p120) * v128, p121 + (p124 - p121) * v128 - v132, v134
end
return v_u_3