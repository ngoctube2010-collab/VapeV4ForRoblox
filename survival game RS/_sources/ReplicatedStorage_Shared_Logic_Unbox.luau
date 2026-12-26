local v_u_1 = require("../Config/Cards")
local v_u_2 = require("./Cards")
local v_u_3 = require("./RolesText")
local v_u_4 = {
	["NAME_MAX"] = 32
}
local v_u_5 = v_u_1.unbox
function v_u_4.firsts(p6) -- name: firsts
	-- upvalues: (copy) v_u_2
	local v7 = {}
	if type(p6) ~= "table" then
		return v7
	end
	local v8 = p6.unlocked
	if type(v8) ~= "table" then
		return v7
	end
	for _, v9 in v8 do
		if not v_u_2.isLimited(v9) or table.find(v7, v9) then
			continue
		end
		table.insert(v7, v9)
	end
	return v7
end
function v_u_4.escape(p10) -- name: escape
	-- upvalues: (copy) v_u_4
	if type(p10) ~= "string" then
		return ""
	end
	local v11 = string.gsub(p10, "[%c]", "")
	if utf8.len(v11) == nil then
		v11 = string.gsub(v11, "[\128-\255]", "")
	end
	if utf8.len(v11) > v_u_4.NAME_MAX then
		local v12 = utf8.offset(v11, v_u_4.NAME_MAX + 1) - 1
		v11 = string.sub(v11, 1, v12)
	end
	local v13 = string.gsub(v11, "&", "&amp;")
	local v14 = string.gsub(v13, "<", "&lt;")
	local v15 = string.gsub(v14, ">", "&gt;")
	local v16 = string.gsub(v15, "\"", "&quot;")
	return string.gsub(v16, "\'", "&apos;")
end
local function v_u_19(p17) -- name: plainName
	-- upvalues: (copy) v_u_4
	if type(p17) == "string" then
		local v18 = string.gsub(p17, "[%c]", "")
		if #v18 == 0 or (#v18 > v_u_4.NAME_MAX * 4 or utf8.len(v18) == nil) then
			return nil
		else
			return v18
		end
	else
		return nil
	end
end
function v_u_4.packet(p20, p21, p22, p23, p24) -- name: packet
	-- upvalues: (copy) v_u_4
	local v25 = {
		["k"] = "unbox",
		["u"] = nil,
		["n"] = nil,
		["r"] = nil,
		["j"] = nil,
		["t"] = nil
	}
	local v26
	if type(p20) == "number" and (p20 == p20 and p20 ~= (1 / 0)) then
		v26 = p20 ~= (-1 / 0)
	else
		v26 = false
	end
	v25.u = not v26 and 0 or math.floor(p20)
	local v27 = v_u_4.NAME_MAX * 4
	v25.n = string.sub(p21, 1, v27)
	v25.r = p22
	v25.j = string.sub(p23, 1, 64)
	local v28
	if type(p24) == "number" and (p24 == p24 and p24 ~= (1 / 0)) then
		v28 = p24 ~= (-1 / 0)
	else
		v28 = false
	end
	v25.t = not v28 and 0 or math.floor(p24)
	return v25
end
function v_u_4.read(p29) -- name: read
	-- upvalues: (copy) v_u_19, (copy) v_u_2
	if type(p29) ~= "table" then
		return nil
	end
	local v30 = v_u_19(p29.n)
	if p29.k == "unbox" then
		local v31 = p29.u
		local v32
		if type(v31) == "number" and (v31 == v31 and v31 ~= (1 / 0)) then
			v32 = v31 ~= (-1 / 0)
		else
			v32 = false
		end
		if v32 and (p29.u > 0 and (p29.u % 1 == 0 and (v30 ~= nil and v_u_2.isLimited(p29.r)))) then
			local v33 = p29.j
			if type(v33) == "string" and #p29.j <= 64 then
				local v34 = p29.t
				local v35
				if type(v34) == "number" and (v34 == v34 and v34 ~= (1 / 0)) then
					v35 = v34 ~= (-1 / 0)
				else
					v35 = false
				end
				if v35 then
					return {
						["k"] = "unbox",
						["u"] = nil,
						["n"] = nil,
						["r"] = nil,
						["j"] = nil,
						["t"] = nil,
						["u"] = p29.u,
						["n"] = v30,
						["r"] = p29.r,
						["j"] = p29.j,
						["t"] = p29.t
					}
				end
			end
		end
	end
	return nil
end
function v_u_4.news(p36) -- name: news
	return {
		["name"] = p36.n,
		["role"] = p36.r
	}
end
function v_u_4.readNews(p37) -- name: readNews
	-- upvalues: (copy) v_u_19, (copy) v_u_2
	if type(p37) ~= "table" then
		return nil
	end
	local v38 = v_u_19(p37.name)
	local v39 = p37.role
	return v38 ~= nil and v_u_2.isLimited(v39) and {
		["name"] = v38,
		["role"] = v39
	} or nil
end
local function v_u_45(p40) -- name: colorOf
	-- upvalues: (copy) v_u_1
	local v41 = v_u_1.ui.rarity.LIMITED
	local v42
	if type(v41) == "table" then
		v42 = v41.gradient
	else
		v42 = nil
	end
	if type(v42) == "table" then
		local v43 = v42[p40]
		if type(v43) == "string" then
			return v42[p40]
		end
	end
	if type(v41) == "table" then
		local v44 = v41.color
		if type(v44) == "string" then
			return v41.color
		end
	end
	return "#9FD8FF"
end
function v_u_4.line(p46) -- name: line
	-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_5, (copy) v_u_3, (copy) v_u_45
	if not v_u_2.isLimited(p46.role) then
		return nil
	end
	local v_u_47 = v_u_4.escape(p46.name)
	if v_u_47 == "" then
		return nil
	end
	local v48 = string.gsub(v_u_5.words.lead, "{NAME}", function()
		-- upvalues: (copy) v_u_47
		return ("<b>%*</b>"):format(v_u_47)
	end)
	local v49 = v_u_4.escape(v_u_3.name(p46.role))
	return ("<font color=\"%*\">%* </font><font color=\"%*\"><b>%*</b>%*</font>"):format(v_u_45(1), v48, v_u_45(2), v49, v_u_5.words.tail)
end
function v_u_4.gate(p50, p51, p52) -- name: gate
	-- upvalues: (copy) v_u_5
	local v53 = {
		["gapS"] = nil,
		["max"] = nil,
		["seenS"] = nil,
		["last"] = nil,
		["queue"] = nil,
		["seen"] = nil
	}
	local v54
	if type(p50) == "number" and (p50 == p50 and p50 ~= (1 / 0)) then
		v54 = p50 ~= (-1 / 0)
	else
		v54 = false
	end
	local v55
	if v54 then
		v55 = math.max(0, p50)
	else
		v55 = v_u_5.gapS
	end
	v53.gapS = v55
	local v56
	if type(p51) == "number" and (p51 == p51 and p51 ~= (1 / 0)) then
		v56 = p51 ~= (-1 / 0)
	else
		v56 = false
	end
	local v57
	if v56 then
		local v58 = math.floor(p51)
		v57 = math.max(0, v58)
	else
		v57 = v_u_5.queue
	end
	v53.max = v57
	local v59
	if type(p52) == "number" and (p52 == p52 and p52 ~= (1 / 0)) then
		v59 = p52 ~= (-1 / 0)
	else
		v59 = false
	end
	local v60
	if v59 then
		v60 = math.max(0, p52)
	else
		v60 = v_u_5.seenS
	end
	v53.seenS = v60
	v53.queue = {}
	v53.seen = {}
	return v53
end
function v_u_4.offer(p61, p62, p63) -- name: offer
	for v64, v65 in p61.seen do
		if p63 - v65 < p61.seenS then
			continue
		end
		p61.seen[v64] = nil
	end
	local v66 = ("%*:%*"):format(p62.u, p62.r)
	if p61.seen[v66] ~= nil then
		return "seen"
	end
	local v67 = p61.last
	if #p61.queue == 0 and (v67 == nil or p63 - v67 >= p61.gapS) then
		p61.seen[v66] = p63
		p61.last = p63
		return "show"
	end
	if #p61.queue >= p61.max then
		return "dropped"
	end
	p61.seen[v66] = p63
	local v68 = p61.queue
	table.insert(v68, p62)
	return "queued"
end
function v_u_4.take(p69, p70) -- name: take
	local v71 = p69.queue[1]
	if v71 == nil then
		return nil, nil
	end
	local v72 = p69.last
	local v73 = v72 == nil and 0 or p69.gapS - (p70 - v72)
	if v73 > 0 then
		return nil, v73
	end
	table.remove(p69.queue, 1)
	p69.last = p70
	return v71, nil
end
v_u_4.config = v_u_5
return v_u_4