local v_u_1 = require("../Config/Analytics")
local v_u_2 = require("./AnalyticsBuckets")
local v_u_3 = {
	["MAX"] = 96,
	["PATTERN"] = "^[%w_;%-]+$"
}
local v_u_4 = #v_u_1.onboarding
local v_u_5 = #v_u_1.firstTime.steps
v_u_3.FIRST_MAX = 16
v_u_3.FIRST_PATTERN = "^%d+_%d+$"
v_u_3.MAP_MAX = 48
v_u_3.MAP_PATTERN = "^[%w_;]+$"
function v_u_3.encode(p6) -- name: encode
	-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_3
	local v7 = p6.session
	if v7 ~= nil then
		local v8
		if #v7 >= 1 and #v7 <= 40 then
			v8 = string.match(v7, "^[%w%-]+$") ~= nil
		else
			v8 = false
		end
		if not v8 then
			v7 = nil
		end
	end
	local v9 = p6.outcome
	if v9 ~= nil and table.find(v_u_1.outcomes, v9) == nil then
		v9 = nil
	end
	local v10 = p6.matches
	local v11 = tonumber(v10) or 0
	local v12 = math.floor(v11)
	local v13 = math.clamp(v12, 0, 999)
	local v14 = p6.since
	local v15 = tonumber(v14) or 0
	local v16 = math.floor(v15)
	if v16 < 1000000000 or v16 > 4000000000 then
		return nil
	else
		local v17 = p6.onboarding
		local v18
		if v17 == nil then
			v18 = ""
		else
			local v19 = math.floor(v17)
			local v20 = v_u_4
			local v21 = math.clamp(v19, 0, v20)
			v18 = tostring(v21)
		end
		local v22 = table.concat({
			"1",
			v7 or "",
			tostring(v13),
			tostring(v16),
			v18,
			v9 or "",
			p6.requeued and "1" or "0"
		}, ";")
		if #v22 > v_u_3.MAX or string.match(v22, v_u_3.PATTERN) == nil then
			return nil
		else
			return v22
		end
	end
end
function v_u_3.decode(p23) -- name: decode
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_1
	if type(p23) ~= "string" or (#p23 > v_u_3.MAX or string.match(p23, v_u_3.PATTERN) == nil) then
		return nil
	end
	local v24 = string.split(p23, ";")
	if #v24 ~= 7 or v24[1] ~= "1" then
		return nil
	end
	local v25
	if v24[2] == "" then
		v25 = nil
	else
		local v26 = v24[2]
		local v27
		if #v26 >= 1 and #v26 <= 40 then
			v27 = string.match(v26, "^[%w%-]+$") ~= nil
		else
			v27 = false
		end
		if not v27 then
			return nil
		end
		v25 = v24[2]
	end
	local v28 = v24[3]
	local v29
	if string.match(v28, "^%d+$") == nil or #v28 > 10 then
		v29 = nil
	else
		v29 = tonumber(v28)
		if v29 == nil or (v29 < 0 or v29 > 999) then
			v29 = nil
		end
	end
	local v30 = v24[4]
	local v31
	if string.match(v30, "^%d+$") == nil or #v30 > 10 then
		v31 = nil
	else
		v31 = tonumber(v30)
		if v31 == nil or (v31 < 1000000000 or v31 > 4000000000) then
			v31 = nil
		end
	end
	if v29 == nil or v31 == nil then
		return nil
	end
	local v32
	if v24[5] == "" then
		v32 = nil
	else
		local v33 = v24[5]
		local v34 = v_u_4
		if string.match(v33, "^%d+$") == nil or #v33 > 10 then
			v32 = nil
		else
			v32 = tonumber(v33)
			if v32 == nil or (v32 < 0 or v34 < v32) then
				v32 = nil
			end
		end
		if v32 == nil then
			return nil
		end
	end
	local v35
	if v24[6] == "" then
		v35 = nil
	else
		if table.find(v_u_1.outcomes, v24[6]) == nil then
			return nil
		end
		v35 = v24[6]
	end
	return (v24[7] == "0" or v24[7] == "1") and {
		["session"] = v25,
		["matches"] = v29,
		["since"] = v31,
		["onboarding"] = v32,
		["outcome"] = v35,
		["requeued"] = v24[7] == "1"
	} or nil
end
function v_u_3.encodeFirst(p36) -- name: encodeFirst
	-- upvalues: (copy) v_u_5
	local v37 = p36.rise
	local v38 = tonumber(v37) or 0
	local v39 = math.floor(v38)
	local v40 = p36.step
	local v41 = tonumber(v40) or 0
	local v42 = math.floor(v41)
	if v39 < 1000000000 or (v39 > 4000000000 or (v42 < 2 or v_u_5 <= v42)) then
		return nil
	else
		return ("%*_%*"):format(v39, v42)
	end
end
function v_u_3.decodeFirst(p43) -- name: decodeFirst
	-- upvalues: (copy) v_u_3, (copy) v_u_5
	if type(p43) ~= "string" or (#p43 > v_u_3.FIRST_MAX or string.match(p43, v_u_3.FIRST_PATTERN) == nil) then
		return nil
	end
	local v44 = string.split(p43, "_")
	local v45 = v44[1]
	local v46
	if string.match(v45, "^%d+$") == nil or #v45 > 10 then
		v46 = nil
	else
		v46 = tonumber(v45)
		if v46 == nil or (v46 < 1000000000 or v46 > 4000000000) then
			v46 = nil
		end
	end
	local v47 = v44[2]
	local v48 = v_u_5 - 1
	local v49
	if string.match(v47, "^%d+$") == nil or #v47 > 10 then
		v49 = nil
	else
		v49 = tonumber(v47)
		if v49 == nil or (v49 < 2 or v48 < v49) then
			v49 = nil
		end
	end
	return v46 ~= nil and v49 ~= nil and {
		["rise"] = v46,
		["step"] = v49
	} or nil
end
function v_u_3.encodeMap(p50) -- name: encodeMap
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_3
	local v51 = v_u_2.word("map", p50.map)
	if v51 == nil or table.find(v_u_1.mapKinds, p50.kind) == nil then
		return nil
	else
		local v52 = ("1;%*;%*"):format(v51, p50.kind)
		if #v52 > v_u_3.MAP_MAX or string.match(v52, v_u_3.MAP_PATTERN) == nil then
			return nil
		else
			return v52
		end
	end
end
function v_u_3.decodeMap(p53) -- name: decodeMap
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_1
	if type(p53) ~= "string" or (#p53 > v_u_3.MAP_MAX or string.match(p53, v_u_3.MAP_PATTERN) == nil) then
		return nil
	end
	local v54 = string.split(p53, ";")
	if #v54 ~= 3 or v54[1] ~= "1" then
		return nil
	end
	local v55 = v_u_2.word("map", v54[2])
	return v55 ~= nil and table.find(v_u_1.mapKinds, v54[3]) ~= nil and {
		["map"] = v55,
		["kind"] = v54[3]
	} or nil
end
return v_u_3