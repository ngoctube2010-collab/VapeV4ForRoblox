local v1 = require("../Config/Moderation")
require("../Types/Moderation")
local v_u_2 = v1.ban
local v_u_3 = v1.words
local v_u_4 = {
	[string.lower(v1.commands.ban)] = "ban",
	[string.lower(v1.commands.unban)] = "unban",
	[string.lower(v1.commands.mod)] = "mod",
	[string.lower(v1.commands.reports)] = "reports",
	[string.lower(v1.commands.appeals)] = "appeals",
	[string.lower(v1.commands.player)] = "player",
	[string.lower(v1.commands.stats)] = "stats"
}
local v_u_5 = {}
local v_u_6 = {}
for _, v7 in v1.report.reasons do
	v_u_5[string.lower(v7)] = v7
	local v8 = v_u_3.reasons[v7]
	if v8 then
		v_u_5[string.lower(v8)] = v7
	end
	local v9 = v_u_3.banReasons[v7]
	if not v9 then
		continue
	end
	v_u_5[string.lower(v9)] = v7
end
function v_u_6.fill(p10, p11) -- name: fill
	for v12, v13 in p11 do
		local v14 = string.gsub(tostring(v13), "%%", "%%%%")
		p10 = string.gsub(p10, ("{%*}"):format(v12), v14)
	end
	return p10
end
function v_u_6.duration(p15) -- name: duration
	-- upvalues: (copy) v_u_2
	if string.lower(p15) == v_u_2.permWord then
		return 0
	else
		local v16, v17 = string.match(string.lower(p15), "^(%d+)(%a)$")
		local v18
		if v16 == nil or v17 == nil then
			v18 = nil
		else
			local v19 = v_u_2.units[v17]
			local v20 = tonumber(v16)
			if v19 == nil or v20 == nil then
				v18 = nil
			else
				v18 = v20 * v19
			end
		end
		if v18 == nil or v18 <= 0 then
			return nil
		else
			return v18
		end
	end
end
function v_u_6.parse(p21) -- name: parse
	-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_5
	if type(p21) ~= "string" then
		return nil, "Unknown"
	end
	local v22 = {}
	for v23 in string.gmatch(p21, "%S+") do
		table.insert(v22, v23)
	end
	local v24
	if #v22 > 0 then
		v24 = v_u_4[string.lower(v22[1])]
	else
		v24 = nil
	end
	if v24 == nil then
		return nil, "Unknown"
	end
	if v24 == "mod" or (v24 == "reports" or (v24 == "appeals" or (v24 == "player" or v24 == "stats"))) then
		return {
			["cmd"] = nil,
			["who"] = nil,
			["seconds"] = nil,
			["reason"] = nil,
			["cmd"] = v24
		}, nil
	end
	local v25 = v22[2]
	if v25 == nil or (v25 == "@" or v25 == "#") then
		return nil, "Usage"
	end
	if v24 == "unban" then
		return {
			["cmd"] = "unban",
			["who"] = nil,
			["seconds"] = nil,
			["reason"] = nil,
			["who"] = v25
		}, nil
	end
	local v26 = v_u_2.commandDefault
	local v27 = 3
	local v28 = v22[3]
	local v29
	if v28 then
		if string.lower(v28) == v_u_2.permWord then
			v27 = 4
			v29 = 0
		else
			local v30, v31 = string.match(string.lower(v28), "^(%d+)(%a)$")
			if v30 == nil or v31 == nil then
				v29 = nil
			else
				local v32 = v_u_2.units[v31]
				local v33 = tonumber(v30)
				if v32 == nil or v33 == nil then
					v29 = nil
				else
					v29 = v33 * v32
				end
			end
			if v29 == nil then
				v29 = v26
			else
				if v29 < v_u_2.minS or v_u_2.maxS < v29 then
					return nil, "BadLength"
				end
				v27 = 4
			end
		end
	else
		v29 = v26
	end
	local v34
	if v27 <= #v22 then
		local v35 = table.concat(v22, " ", v27)
		v34 = v_u_5[string.lower(v35)] or v35
	else
		v34 = nil
	end
	return {
		["cmd"] = "ban",
		["who"] = nil,
		["seconds"] = nil,
		["reason"] = nil,
		["who"] = v25,
		["seconds"] = v29,
		["reason"] = v34
	}, nil
end
function v_u_6.describe(p36) -- name: describe
	-- upvalues: (copy) v_u_3, (copy) v_u_6
	local v37 = v_u_3.lengths
	if p36 <= 0 then
		return v37.perm
	end
	local function v42(p38, p39, p40) -- name: say
		-- upvalues: (ref) v_u_6
		local v41 = v_u_6.fill
		if p38 ~= 1 then
			p39 = p40
		end
		return v41(p39, {
			["N"] = p38
		})
	end
	if p36 % 86400 == 0 then
		return v42(p36 // 86400, v37.day, v37.days)
	end
	if p36 % 3600 == 0 then
		return v42(p36 // 3600, v37.hour, v37.hours)
	end
	local v43 = p36 // 60
	return v42(math.max(1, v43), v37.minute, v37.minutes)
end
function v_u_6.left(p44) -- name: left
	-- upvalues: (copy) v_u_3, (copy) v_u_6
	local v45 = v_u_3.left
	if p44 < 3600 then
		local v46
		if p44 > 0 then
			local v47 = p44 / 60
			local v48 = math.ceil(v47)
			v46 = math.max(1, v48)
		else
			v46 = 0
		end
		return v_u_6.fill(v45.minutes, {
			["M"] = v46
		})
	else
		local v49 = p44 / 60
		local v50 = math.floor(v49)
		local v51 = v50 // 1440
		local v52 = v50 % 1440 // 60
		if v51 >= 1 then
			return v_u_6.fill(v45.days, {
				["D"] = v51,
				["H"] = v52
			})
		else
			return v_u_6.fill(v45.hours, {
				["H"] = v52,
				["M"] = v50 % 60
			})
		end
	end
end
function v_u_6.ago(p53) -- name: ago
	-- upvalues: (copy) v_u_3, (copy) v_u_6
	local v54 = v_u_3.ago
	local v55 = math.max(0, p53)
	if v55 < 60 then
		return v54.now
	end
	local v56
	if v55 >= 86400 then
		v56 = v_u_6.fill(v54.days, {
			["N"] = v55 // 86400
		})
	elseif v55 >= 3600 then
		v56 = v_u_6.fill(v54.hours, {
			["N"] = v55 // 3600
		})
	else
		v56 = v_u_6.fill(v54.minutes, {
			["N"] = v55 // 60
		})
	end
	return v_u_6.fill(v54.last, {
		["AGO"] = v56
	})
end
function v_u_6.reasonText(p57) -- name: reasonText
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v58 = v_u_3.banReasons[p57]
	if v58 then
		return v58
	end
	local v59 = string.upper(p57)
	if utf8.len(v59) == nil or utf8.len(v59) <= v_u_2.reasonShownMax then
		if #v59 > v_u_2.reasonShownMax and utf8.len(v59) == nil then
			local v60 = v_u_2.reasonShownMax
			v59 = string.sub(v59, 1, v60)
		end
	else
		local v61 = utf8.offset(v59, v_u_2.reasonShownMax + 1)
		if v61 then
			local v62 = v61 - 1
			return string.sub(v59, 1, v62)
		end
	end
	return v59
end
return v_u_6