local v_u_1 = require("../Config/ClanRules")
local v_u_60 = {
	["key"] = function(p2, p3) -- name: key
		if type(p2) ~= "number" or (p2 <= 0 or (p2 % 1 ~= 0 or p2 >= 9007199254740992)) then
			p2 = nil
		end
		if type(p3) ~= "number" or (p3 <= 0 or (p3 % 1 ~= 0 or p3 >= 9007199254740992)) then
			p3 = nil
		end
		if p2 == nil or (p3 == nil or p2 == p3) then
			return nil
		end
		local v4 = math.min(p2, p3)
		local v5 = math.max(p2, p3)
		return string.format("%d:%d", v4, v5)
	end,
	["ids"] = function(p6) -- name: ids
		-- upvalues: (copy) v_u_60
		if type(p6) == "string" and #p6 <= 40 then
			local v7, v8 = string.match(p6, "^(%d+):(%d+)$")
			if v7 == nil or v8 == nil then
				return nil, nil
			else
				local v9 = tonumber(v7)
				if type(v9) ~= "number" or (v9 <= 0 or (v9 % 1 ~= 0 or v9 >= 9007199254740992)) then
					v9 = nil
				end
				local v10 = tonumber(v8)
				if type(v10) ~= "number" or (v10 <= 0 or (v10 % 1 ~= 0 or v10 >= 9007199254740992)) then
					v10 = nil
				end
				if v9 == nil or (v10 == nil or (v10 <= v9 or v_u_60.key(v9, v10) ~= p6)) then
					return nil, nil
				else
					return v9, v10
				end
			end
		else
			return nil, nil
		end
	end,
	["verdict"] = function(p11, p12, p13, p14) -- name: verdict
		if p11 == nil or p13 == nil then
			return nil
		else
			local v15 = {}
			for _, v16 in p11 do
				v15[v16] = true
			end
			for _, v17 in p13 do
				if not v15[v17] then
					continue
				end
				v18 = true
			end
			local v18 = false
			if v18 then
				return true
			elseif p12 or p14 then
				return nil
			else
				return false
			end
		end
	end,
	["batch"] = function() -- name: batch
		return {
			["marks"] = {},
			["gone"] = {}
		}
	end,
	["note"] = function(p19, p20, p21, p22, p23) -- name: note
		-- upvalues: (copy) v_u_60
		local v24 = v_u_60.key(p20, p21)
		if v24 ~= nil and (type(p22) == "number" and p22 == p22) then
			local v25 = p19.marks[v24]
			if v25 == nil or (v25.at < p22 or p22 == v25.at and (v25.safe and not p23)) then
				p19.marks[v24] = {
					["at"] = math.floor(p22),
					["safe"] = p23
				}
			end
		end
	end,
	["check"] = function(p26, p27, p28, p29, p30) -- name: check
		-- upvalues: (copy) v_u_60
		local v31 = p29 or {}
		for v32, v33 in p27 do
			for v34, v35 in p27 do
				if v32 >= v34 then
					continue
				end
				local v36 = v_u_60.verdict(v33, false, v35, false)
				if v36 == nil then
					continue
				end
				v_u_60.note(p26, v32, v34, p30, v36)
			end
			for v37, v38 in p28 do
				if v37 == v32 or p27[v37] ~= nil then
					continue
				end
				local v39 = v_u_60.verdict(v33, false, v38, v31[v37])
				if v39 == nil then
					continue
				end
				v_u_60.note(p26, v32, v37, p30, v39)
			end
		end
	end,
	["gone"] = function(p40, p41, p42) -- name: gone
		if type(p41) ~= "number" or (p41 <= 0 or (p41 % 1 ~= 0 or p41 >= 9007199254740992)) then
			p41 = nil
		end
		if p41 ~= nil then
			local v43 = p40.gone
			local v44 = p40.gone[p41] or (-1 / 0)
			local v45 = math.floor(p42)
			v43[p41] = math.max(v44, v45)
		end
	end,
	["join"] = function(p46, p47) -- name: join
		-- upvalues: (copy) v_u_60
		for v48, v49 in p47.marks do
			local v50, v51 = v_u_60.ids(v48)
			if not (v50 and v51) then
				continue
			end
			v_u_60.note(p46, v50, v51, v49.at, v49.safe)
		end
		for v52, v53 in p47.gone do
			v_u_60.gone(p46, v52, v53)
		end
	end,
	["empty"] = function(p54) -- name: empty
		local v55
		if next(p54.marks) == nil then
			v55 = next(p54.gone) == nil
		else
			v55 = false
		end
		return v55
	end,
	["asPairs"] = function(p56) -- name: asPairs
		-- upvalues: (copy) v_u_60
		local v57 = {}
		if type(p56) ~= "table" then
			return v57
		end
		for v58, v59 in p56 do
			if type(v58) ~= "string" or (type(v59) ~= "number" or (v59 ~= v59 or (v59 <= 0 or (v59 >= 1099511627776 or v_u_60.ids(v58) == nil)))) then
				continue
			end
			v57[v58] = math.floor(v59)
		end
		return v57
	end
}
local function v_u_69(p_u_61) -- name: capped
	-- upvalues: (copy) v_u_1
	local v62 = {}
	for v63 in p_u_61 do
		table.insert(v62, v63)
	end
	local v64 = v_u_1.chat.safe.most
	if #v62 <= v64 then
		return p_u_61, false
	end
	table.sort(v62, function(p65, p66)
		-- upvalues: (copy) p_u_61
		if p_u_61[p65] == p_u_61[p66] then
			return p65 < p66
		else
			return p_u_61[p65] > p_u_61[p66]
		end
	end)
	local v67 = {}
	for v68 = 1, v64 do
		v67[v62[v68]] = p_u_61[v62[v68]]
	end
	return v67, true
end
function v_u_60.apply(p70, p71, p72) -- name: apply
	-- upvalues: (copy) v_u_1, (copy) v_u_60, (copy) v_u_69
	local v73 = p72 - v_u_1.chat.safeDays * 86400
	local v74 = {}
	local v75 = false
	for v76, v77 in p70 do
		if v73 <= v77 then
			v74[v76] = v77
		else
			v75 = true
		end
	end
	if p71 then
		for v78, v79 in p71.marks do
			local v80 = v74[v78]
			if v79.safe then
				if v73 > v79.at or v80 ~= nil and v80 >= v79.at then
					continue
				end
				v74[v78] = v79.at
				if v80 ~= nil and v79.at - v80 < v_u_1.chat.safe.confirmS then
					continue
				end
				v75 = true
			else
				if v80 == nil or v80 > v79.at then
					continue
				end
				v74[v78] = nil
				v75 = true
			end
		end
		if next(p71.gone) ~= nil then
			local v81 = {}
			for v82, v83 in v74 do
				local v84, v85 = v_u_60.ids(v82)
				local v86
				if v84 then
					v86 = p71.gone[v84]
				else
					v86 = nil
				end
				local v87
				if v85 then
					v87 = p71.gone[v85]
				else
					v87 = nil
				end
				if (v86 == nil or v83 > v86) and (v87 == nil or v83 > v87) then
					continue
				end
				table.insert(v81, v82)
			end
			for _, v88 in v81 do
				v74[v88] = nil
				v75 = true
			end
		end
	end
	local v89, v90 = v_u_69(v74)
	return v89, v75 or v90
end
function v_u_60.needed(p91, p92, p93) -- name: needed
	-- upvalues: (copy) v_u_60, (copy) v_u_1
	local v94 = v_u_60.batch()
	local v95 = p93 - v_u_1.chat.safeDays * 86400
	for v96, v97 in p92.marks do
		local v98 = p91[v96]
		local v99, v100 = v_u_60.ids(v96)
		if not (v99 and v100) then
			continue
		end
		if v97.safe then
			if v95 > v97.at or v98 ~= nil and (v98 >= v95 and v97.at - v98 < v_u_1.chat.safe.confirmS) then
				continue
			end
			v_u_60.note(v94, v99, v100, v97.at, true)
		else
			if v98 == nil or v98 > v97.at then
				continue
			end
			v_u_60.note(v94, v99, v100, v97.at, false)
		end
	end
	for v101, v102 in p92.gone do
		v_u_60.gone(v94, v101, v102)
	end
	return v94
end
function v_u_60.safe(p103, p104, p105, p106) -- name: safe
	-- upvalues: (copy) v_u_60, (copy) v_u_1
	local v107 = v_u_60.key(p104, p105)
	if v107 == nil then
		return false
	end
	local v108 = p103[v107]
	local v109
	if v108 == nil then
		v109 = false
	else
		v109 = p106 - v108 <= v_u_1.chat.safeDays * 86400
	end
	return v109
end
function v_u_60.partners(p110, p111, p112) -- name: partners
	-- upvalues: (copy) v_u_1, (copy) v_u_60
	local v113 = p112 - v_u_1.chat.safeDays * 86400
	local v114 = {}
	for v115, v116 in p110 do
		if v113 > v116 then
			continue
		end
		local v117, v118 = v_u_60.ids(v115)
		if v117 == p111 and v118 then
			table.insert(v114, v118)
		else
			if v118 ~= p111 or not v117 then
				continue
			end
			table.insert(v114, v117)
		end
	end
	table.sort(v114)
	return v114
end
function v_u_60.same(p119, p120, p121) -- name: same
	-- upvalues: (copy) v_u_1
	local v122 = p121 - v_u_1.chat.safeDays * 86400
	for v123, v124 in p119 do
		if v122 > v124 or p120[v123] ~= nil and v122 <= p120[v123] then
			continue
		end
		return false
	end
	for v125, v126 in p120 do
		if v122 > v126 or p119[v125] ~= nil and v122 <= p119[v125] then
			continue
		end
		return false
	end
	return true
end
function v_u_60.size(p127) -- name: size
	local v128 = 7
	for v129, v130 in p127 do
		v128 = v128 + (#v129 + 4 + #string.format("%d", v130))
	end
	return v128
end
return table.freeze(v_u_60)