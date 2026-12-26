local v1 = require("../Config/BotLooks")
local v_u_2 = require("./Rng")
local v_u_3 = {}
local v_u_4 = v1.names
function v_u_3.key(p5) -- name: key
	return string.upper(p5)
end
function v_u_3.valid(p6) -- name: valid
	local v7 = #p6
	if v7 < 3 or (v7 > 20 or string.find(p6, "^[%w_]+$") == nil) then
		return false
	else
		local _, v8 = string.gsub(p6, "_", "")
		if v8 > 1 or (string.sub(p6, 1, 1) == "_" or string.sub(p6, v7, v7) == "_") then
			return false
		else
			return string.find(p6, "%a") ~= nil
		end
	end
end
function v_u_3.clean(p9) -- name: clean
	-- upvalues: (copy) v_u_4
	local v10 = string.lower(p9)
	for _, v11 in v_u_4.blocked do
		if not string.find(v10, v11, 1, true) then
			continue
		end
		return false
	end
	return true
end
local function v_u_14(p12) -- name: number
	local v13 = p12:next()
	if v13 < 0.32 then
		return tostring(p12:int(1, 99))
	elseif v13 < 0.62 then
		return tostring(p12:int(100, 9999))
	elseif v13 < 0.82 then
		return tostring(p12:int(2006, 2016))
	else
		return string.format("%02d", p12:int(0, 99))
	end
end
local v_u_15 = {}
local v_u_16 = {}
local function v_u_23(p17, p18, p19) -- name: weighted
	local v20 = {}
	for _, v21 in p19 do
		local v22 = p18[v21]
		table.insert(v20, v22)
	end
	return p19[p17:weighted(v20)]
end
local function v_u_42(p24, p25) -- name: shape
	-- upvalues: (copy) v_u_4, (copy) v_u_14
	local v26 = p24:pick(v_u_4.adjectives)
	local v27 = p24:pick(v_u_4.nouns)
	local v28 = p24:pick(v_u_4.first)
	if p25 == "phrase" then
		local v29 = p24:pick(v_u_4.phrases)
		if p24:next() < 0.4 then
			return v29, v_u_14(p24)
		else
			return v29, ""
		end
	elseif p25 == "adjNoun" then
		local v30
		if p24:next() < 0.12 then
			v30 = ("%*_%*"):format(v26, v27)
		else
			v30 = v26 .. v27
		end
		return v30, ""
	elseif p25 == "adjNounNumber" then
		return v26 .. v27, v_u_14(p24)
	elseif p25 == "nounNumber" then
		if p24:next() >= 0.5 then
			v27 = v26 .. v27
		end
		return v27, tostring(p24:int(10, 99999))
	elseif p25 == "nameNumber" then
		local v31 = v_u_14(p24)
		if p24:next() < 0.3 then
			return ("%*_%*"):format(v28, v31), ""
		else
			return v28, v31
		end
	elseif p25 == "nameNoun" then
		local v32
		if p24:next() < 0.25 then
			v32 = ("%*_%*"):format(v28, v27)
		else
			v32 = v28 .. v27
		end
		if p24:next() < 0.35 then
			return v32, v_u_14(p24)
		else
			return v32, ""
		end
	elseif p25 == "nounNoun" then
		local v33 = p24:pick(v_u_4.nouns)
		local v34
		if p24:next() < 0.5 then
			v34 = ("%*_%*"):format(v27, v33)
		else
			v34 = v27 .. v33
		end
		if p24:next() < 0.25 then
			return v34, v_u_14(p24)
		else
			return v34, ""
		end
	elseif p25 == "its" then
		local v35 = p24:next() < 0.6 and "its" or "Im"
		if p24:next() >= 0.6 then
			v28 = v27
		end
		local v36 = v35 .. v28
		if p24:next() < 0.3 then
			return v36, tostring(p24:int(1, 999))
		else
			return v36, ""
		end
	elseif p25 == "theNoun" then
		return (p24:next() < 0.5 and "TheReal" or v28 .. "The") .. v27, ""
	elseif p25 == "xx" then
		return ("xX%*%*Xx"):format(v26, v27), ""
	else
		local v37 = p24:pick(v_u_4.handles)
		local v38 = p24:next()
		if v38 < 0.14 then
			return v37, ""
		elseif v38 < 0.38 then
			return v37, v_u_14(p24)
		elseif v38 < 0.5 then
			return ("%*_%*"):format(v37, (v_u_14(p24))), ""
		elseif v38 < 0.64 then
			local v39 = p24:pick(v_u_4.prefixes) .. v37
			if p24:next() < 0.25 then
				return v39, v_u_14(p24)
			else
				return v39, ""
			end
		elseif v38 < 0.77 then
			return v37 .. p24:pick(v_u_4.suffixes), ""
		elseif v38 < 0.88 then
			local v40 = v37 .. string.rep(string.sub(v37, -1), p24:int(1, 2))
			if p24:next() < 0.2 then
				return v40, v_u_14(p24)
			else
				return v40, ""
			end
		else
			if p24:next() < 0.5 then
				v28 = p24:pick(v_u_4.handles)
			end
			local v41
			if p24:next() < 0.3 then
				v41 = ("%*_%*"):format(v37, v28)
			else
				v41 = v37 .. v28
			end
			return v41, ""
		end
	end
end
for _, v43 in v_u_4.shapes do
	local v44 = v43.kind
	table.insert(v_u_15, v44)
	local v45 = v43.weight
	table.insert(v_u_16, v45)
end
local v_u_46 = { "camel", "lower", "first" }
local v_u_47 = {
	"same",
	"word",
	"bare",
	"lowerWord"
}
local function v_u_51(p48, p49) -- name: cased
	-- upvalues: (copy) v_u_23, (copy) v_u_4, (copy) v_u_46
	local v50 = v_u_23(p48, v_u_4.cases, v_u_46)
	if v50 == "lower" then
		return string.lower(p49)
	elseif v50 == "first" then
		return string.upper((string.sub(p49, 1, 1))) .. string.lower((string.sub(p49, 2)))
	else
		return p49
	end
end
local function v_u_60(p52) -- name: draw
	-- upvalues: (copy) v_u_15, (copy) v_u_16, (copy) v_u_42, (copy) v_u_4, (copy) v_u_51, (copy) v_u_23, (copy) v_u_47
	local v53 = v_u_15[p52:weighted(v_u_16)]
	local v54, v55 = v_u_42(p52, v53)
	local v56
	if v53 == "xx" then
		v56 = v54 .. v55
	elseif v53 == "handle" or v53 == "phrase" then
		local v57 = string.lower(v54)
		if p52:next() >= v_u_4.handleLower then
			v57 = string.upper((string.sub(v57, 1, 1))) .. string.sub(v57, 2)
		end
		v56 = v57 .. v55
	else
		v56 = v_u_51(p52, v54) .. v55
	end
	if v53 == "its" and string.sub(v56, 1, 3) == "Its" then
		v56 = string.lower((string.sub(v56, 1, 1))) .. string.sub(v56, 2)
	end
	local v58 = v_u_23(p52, v_u_4.display, v_u_47)
	local v59
	if v58 == "word" or v58 == "lowerWord" then
		if p52:next() < 0.75 then
			v59 = p52:pick(v_u_4.first)
		else
			v59 = p52:pick(v_u_4.nouns)
		end
		if v58 == "lowerWord" then
			v59 = string.lower(v59)
		end
	elseif v58 == "bare" then
		v59 = string.gsub(string.gsub(v54, "^xX", ""), "Xx$", "")
		if #v59 < 3 then
			v59 = v56
		end
	else
		v59 = v56
	end
	return {
		["display"] = v59,
		["user"] = v56
	}
end
local function v_u_64(p61, p62) -- name: fits
	-- upvalues: (copy) v_u_3
	local v63 = v_u_3.valid(p61.user) and (v_u_3.valid(p61.display) and v_u_3.clean(p61.user) and (v_u_3.clean(p61.display) and not p62[v_u_3.key(p61.user)]))
	if v63 then
		v63 = not p62[v_u_3.key(p61.display)]
	end
	return v63
end
function v_u_3.make(p65, p66) -- name: make
	-- upvalues: (copy) v_u_2, (copy) v_u_60, (copy) v_u_64, (copy) v_u_4, (copy) v_u_3
	local v67 = v_u_2.new(p65)
	local v68 = p66 or {}
	local v69 = nil
	for _ = 1, 40 do
		local v70 = v_u_60(v67)
		if not v_u_64(v70, v68) then
			continue
		end
		v69 = v70
	end
	if v69 == nil then
		local v71 = v67:pick(v_u_4.nouns)
		local v72 = 3
		while true do
			local v73 = 10 ^ (v72 - 1)
			local v74 = 10 ^ v72 - 1
			local v75 = v71 .. tostring(v67:int(v73, v74))
			v69 = {
				["display"] = v75,
				["user"] = v75
			}
			if v_u_64(v69, v68) then
				break
			end
			local v76 = v72 + 1
			v72 = math.min(v76, 9)
		end
	end
	v68[v_u_3.key(v69.user)] = true
	v68[v_u_3.key(v69.display)] = true
	return v69
end
return v_u_3