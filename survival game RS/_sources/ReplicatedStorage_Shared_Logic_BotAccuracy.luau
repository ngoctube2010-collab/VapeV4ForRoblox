local v1 = require("../Config/Bots")
require("./BotAim")
local v_u_2 = require("./BotSkill")
local v3 = {
	["config"] = v1.accuracy
}
local v_u_4 = {
	["spread"] = 1,
	["lead"] = 1,
	["lag"] = 1,
	["hit"] = 0
}
v3.none = v_u_4
local v_u_5 = {
	["react"] = 1,
	["gap"] = 1
}
v3.steady = v_u_5
function v3.row(p6, p7) -- name: row
	-- upvalues: (copy) v_u_4
	if p6 == "plain" then
		return v_u_4
	end
	local v8 = p7.archetypes[p6]
	return v8 == nil and {
		["spread"] = p7.spread,
		["lead"] = p7.lead,
		["lag"] = p7.lag,
		["hit"] = p7.hit
	} or {
		["spread"] = v8.spread or p7.spread,
		["lead"] = v8.lead or p7.lead,
		["lag"] = v8.lag or p7.lag,
		["hit"] = v8.hit or p7.hit
	}
end
function v3.traits(p9, p10) -- name: traits
	if p10.lag == 1 then
		return p9
	end
	local v11 = p10.lag
	local v12 = math.max(v11, 0)
	local v13 = {
		["slow"] = p9.slow
	}
	local v14 = p9.turn - 1
	v13.turn = math.max(v14, 0) * v12 + 1
	v13.lagS = p9.lagS * v12
	v13.weights = p9.weights
	return v13
end
function v3.share(p15, p16, p17) -- name: share
	if p16.hit < 0 then
		local v18 = p15 + p16.hit
		local v19 = math.max(0.1, v18)
		return math.min(p15, v19)
	end
	if p16.hit == 0 then
		return p15
	end
	local v20 = p16.max or p17.hitMax
	local v21 = p17.hitMax
	local v22 = math.max(v20, v21)
	local v23 = p15 + p16.hit
	local v24 = math.min(v23, v22)
	return math.max(p15, v24)
end
function v3.spread(p25, p26) -- name: spread
	local v27 = p26.spread
	return p25 * math.max(v27, 0)
end
function v3.lead(p28, p29, p30, p31) -- name: lead
	if p31.lead == 1 then
		local v32 = p28 + (p29 * 2 - 1) * p30
		return math.clamp(v32, 0, 1)
	end
	local v33 = p31.lead
	local v34 = math.max(v33, 0)
	local v35 = 1 - (1 - math.clamp(p28, 0, 1)) * v34 + (math.clamp(p29, 0, 1) * 2 - 1) * p30 * v34
	return math.clamp(v35, 0, 1)
end
function v3.edge(p36, p37) -- name: edge
	-- upvalues: (copy) v_u_4, (copy) v_u_2
	local v38 = p37.bySkill.rows
	local v39 = #v38
	if v39 == 0 then
		return v_u_4
	end
	local v40, v41, v42 = v_u_2.at(v39, p37.bySkill.from, p36)
	local v43 = v38[v40]
	local v44 = v38[v41]
	local v45 = v43.spread
	local v46 = v45 + (v44.spread - v45) * v42
	local v47 = v43.lead
	local v48 = v47 + (v44.lead - v47) * v42
	local v49 = v43.lag
	local v50 = v49 + (v44.lag - v49) * v42
	local v51 = v43.hit
	local v52 = v51 + (v44.hit - v51) * v42
	local v53
	if v43.max == nil and (v44.max == nil or v42 == 0) then
		v53 = nil
	else
		local v54 = v43.max or p37.hitMax
		v53 = v54 + ((v44.max or p37.hitMax) - v54) * v42
	end
	return (v46 ~= 1 or (v48 ~= 1 or (v50 ~= 1 or (v52 ~= 0 or v53 ~= nil)))) and {
		["spread"] = v46,
		["lead"] = v48,
		["lag"] = v50,
		["hit"] = v52,
		["max"] = v53
	} or v_u_4
end
function v3.pace(p55, p56) -- name: pace
	-- upvalues: (copy) v_u_5, (copy) v_u_2
	local v57 = p56.bySkill.rows
	local v58 = #v57
	if v58 == 0 then
		return v_u_5
	end
	local v59, v60, v61 = v_u_2.at(v58, p56.bySkill.from, p55)
	local v62 = v57[v59]
	local v63 = v57[v60]
	local v64 = v62.react + (v63.react - v62.react) * v61
	local v65 = v62.gap + (v63.gap - v62.gap) * v61
	return (v64 ~= 1 or v65 ~= 1) and {
		["react"] = v64,
		["gap"] = math.max(v65, 1)
	} or v_u_5
end
function v3.sharpen(p66, p67) -- name: sharpen
	-- upvalues: (copy) v_u_4
	if p67 == v_u_4 then
		return p66
	end
	local v68 = {}
	local v69 = p66.spread
	local v70 = math.max(v69, 0)
	local v71 = p67.spread
	v68.spread = v70 * math.max(v71, 0)
	local v72 = p66.lead
	local v73 = math.max(v72, 0)
	local v74 = p67.lead
	v68.lead = v73 * math.max(v74, 0)
	local v75 = p66.lag
	local v76 = math.max(v75, 0)
	local v77 = p67.lag
	v68.lag = v76 * math.max(v77, 0)
	local v78 = p66.hit
	v68.hit = math.max(v78, 0) + p67.hit
	v68.max = p67.max or p66.max
	return v68
end
return v3