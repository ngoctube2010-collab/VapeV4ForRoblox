local v_u_1 = require("../Config/Requeue")
local v_u_11 = {
	["lane"] = function(p2, p3, p4, p5) -- name: lane
		return p2 == "duo" and "duo" or (p5 == true and "t0" or (p3 == true and "t1" or (p4 == true and "t2" or "t3")))
	end,
	["bucket"] = function(p6, _, p7) -- name: bucket
		-- upvalues: (copy) v_u_1
		if p7 == true then
			return v_u_1.quit
		end
		local v8
		if type(p6) == "number" and p6 == p6 then
			local v9 = math.floor(p6)
			v8 = math.max(1, v9)
		else
			v8 = (1 / 0)
		end
		for _, v10 in v_u_1.buckets do
			if v8 > v10.to then
				continue
			end
			return v10.id
		end
		return v_u_1.buckets[#v_u_1.buckets].id
	end
}
local function v_u_22(p12) -- name: civil
	local v13 = p12 + 719468
	local v14 = v13 // 146097
	local v15 = v13 - v14 * 146097
	local v16 = (v15 - v15 // 1460 + v15 // 36524 - v15 // 146096) // 365
	local v17 = v16 + v14 * 400
	local v18 = v15 - (v16 * 365 + v16 // 4 - v16 // 100)
	local v19 = (v18 * 5 + 2) // 153
	local v20 = v18 - (v19 * 153 + 2) // 5 + 1
	local v21
	if v19 < 10 then
		v21 = v19 + 3
	else
		v21 = v19 - 9
	end
	if v21 <= 2 then
		v17 = v17 + 1
	end
	return v17, v21, v20
end
function v_u_11.dayKey(p23) -- name: dayKey
	-- upvalues: (copy) v_u_22
	local v24, v25, v26 = v_u_22(math.floor(p23) // 86400)
	return ("%*%*%*"):format(string.format(("%%0%*d"):format(4), v24), string.format(("%%0%*d"):format(2), v25), (string.format(("%%0%*d"):format(2), v26)))
end
function v_u_11.hourKey(p27) -- name: hourKey
	-- upvalues: (copy) v_u_11
	local v28 = math.floor(p27)
	local v29 = v_u_11.dayKey(v28)
	local v30 = v28 % 86400 // 3600
	return ("%*%*"):format(v29, (string.format(("%%0%*d"):format(2), v30)))
end
function v_u_11.cellKeys(p31, p32, p33) -- name: cellKeys
	-- upvalues: (copy) v_u_11
	return ("h:%*:%*:%*"):format(v_u_11.hourKey(p31), p32, p33), ("d:%*:%*:%*"):format(v_u_11.dayKey(p31), p32, p33)
end
function v_u_11.consumable(p34, p35, p36) -- name: consumable
	if type(p34) ~= "table" then
		return false
	end
	local v37 = p34.at
	if p34.c ~= 1 and type(v37) == "number" then
		local v38 = p34.l
		if type(v38) == "string" then
			local v39 = p34.b
			if type(v39) == "string" then
				return p35 - v37 <= p36
			end
		end
	end
	return false
end
function v_u_11.range(p40, p41, p42) -- name: range
	-- upvalues: (copy) v_u_11
	local v43 = p41 - p42
	local v44 = math.floor(v43)
	if p40 == "7d" then
		local v45 = v44 // 86400
		local v46 = v45 - 7
		return ("d:%*"):format((v_u_11.dayKey(v46 * 86400))), ("d:%*"):format((v_u_11.dayKey(v45 * 86400))), v46 * 86400, v45 * 86400
	else
		local v47 = v44 // 3600
		local v48 = v47 - 24
		return ("h:%*"):format((v_u_11.hourKey(v48 * 3600))), ("h:%*"):format((v_u_11.hourKey(v47 * 3600))), v48 * 3600, v47 * 3600
	end
end
function v_u_11.sum(p49) -- name: sum
	local v50 = {}
	for _, v51 in p49 do
		local _, _, v52, v53 = string.match(v51.key, "^(%a):(%d+):([^:]+):([^:]+)$")
		local v54 = v51.value
		if not v52 or (not v53 or type(v54) ~= "table") then
			continue
		end
		local v55 = v50[v52]
		if v55 == nil then
			v55 = {}
			v50[v52] = v55
		end
		local v56 = v55[v53]
		if v56 == nil then
			v56 = {
				["f"] = 0,
				["r"] = 0
			}
			v55[v53] = v56
		end
		local v57 = v56.f
		local v58 = v54.f
		v56.f = v57 + ((type(v58) ~= "number" or (v58 ~= v58 or (v58 < 0 or v58 == (1 / 0)))) and 0 or math.floor(v58))
		local v59 = v56.r
		local v60 = v54.r
		v56.r = v59 + ((type(v60) ~= "number" or (v60 ~= v60 or (v60 < 0 or v60 == (1 / 0)))) and 0 or math.floor(v60))
	end
	return v50
end
function v_u_11.totals(p61) -- name: totals
	local v62 = {
		["all"] = {}
	}
	local v63 = v62.all
	local v64 = {
		["f"] = 0,
		["r"] = 0
	}
	for v65, v66 in p61 do
		if v65 == "all" then
			continue
		end
		local v67 = {}
		local v68 = {
			["f"] = 0,
			["r"] = 0
		}
		for v69, v70 in v66 do
			if v69 == "all" then
				continue
			end
			v67[v69] = {
				["f"] = v70.f,
				["r"] = v70.r
			}
			v68.f = v68.f + v70.f
			v68.r = v68.r + v70.r
			local v71 = v63[v69] or {
				["f"] = 0,
				["r"] = 0
			}
			v71.f = v71.f + v70.f
			v71.r = v71.r + v70.r
			v63[v69] = v71
		end
		v67.all = v68
		v62[v65] = v67
		v64.f = v64.f + v68.f
		v64.r = v64.r + v68.r
	end
	v63.all = v64
	return v62
end
local function v_u_76(p72) -- name: thousands
	local v73 = math.floor(p72)
	local v74 = tostring(v73)
	repeat
		local v75
		v74, v75 = string.gsub(v74, "^(-?%d+)(%d%d%d)", "%1,%2")
	until v75 == 0
	return v74
end
function v_u_11.rateText(p77, p78) -- name: rateText
	-- upvalues: (copy) v_u_76
	if p77 == nil or p77.f <= 0 then
		return p78.none, ""
	end
	local v79 = 100 * p77.r / p77.f + 0.5
	local v80 = math.floor(v79)
	return string.gsub(p78.rate, "{P}", (tostring(v80))), string.gsub(string.gsub(p78.count, "{R}", (v_u_76(p77.r))), "{F}", (v_u_76(p77.f)))
end
function v_u_11.dateText(p81, p82, p83) -- name: dateText
	-- upvalues: (copy) v_u_22
	local v84 = math.floor(p81)
	local _, v85, v86 = v_u_22(v84 // 86400)
	local v87 = ("%* %*"):format(p82[v85] or tostring(v85), v86)
	if p83 then
		local v88 = v84 % 86400 // 3600
		v87 = v87 .. (" %*:00"):format((string.format(("%%0%*d"):format(2), v88)))
	end
	return v87
end
return v_u_11