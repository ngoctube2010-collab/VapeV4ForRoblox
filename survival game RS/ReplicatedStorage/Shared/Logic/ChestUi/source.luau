local v_u_1 = require("../Config/Cards")
local v_u_2 = require("./Cards")
require("../Types/Cards")
local v_u_3 = require("./Grants")
require("./HudLayout")
local v_u_4 = require("../Config/Roles")
local v_u_5 = {}
local v_u_6 = v_u_1.ui.chest
local v_u_7 = v_u_6.order
local v_u_8 = {
	["COMMON"] = 1,
	["RARE"] = 2,
	["EPIC"] = 3,
	["LEGENDARY"] = 4
}
local function v_u_14(p9) -- name: number
	local v10 = math.floor(p9)
	local v11 = tostring(v10)
	local v12
	if string.sub(v11, 1, 1) == "-" then
		v11 = string.sub(v11, 2)
		v12 = "-"
	else
		v12 = ""
	end
	repeat
		local v13
		v11, v13 = string.gsub(v11, "^(%d+)(%d%d%d)", "%1,%2")
	until v13 == 0
	return v12 .. v11
end
function v_u_5.rank(p15) -- name: rank
	-- upvalues: (copy) v_u_7
	return type(p15) == "string" and (table.find(v_u_7, p15) or 0) or 0
end
function v_u_5.look(p16, p17) -- name: look
	-- upvalues: (copy) v_u_6, (copy) v_u_7, (copy) v_u_5
	local v18 = p17 == "crate"
	local v19
	if v18 then
		v19 = v_u_6.crate
	else
		v19 = v_u_6.tiers[type(p16) ~= "string" and "" or p16] or v_u_6.tiers.worn
	end
	local v20 = {
		["name"] = v19.name,
		["short"] = v19.short or v19.name,
		["color"] = v19.color,
		["body"] = v19.body,
		["dark"] = v19.dark,
		["band"] = v19.band,
		["trim"] = v19.trim,
		["lock"] = v19.lock,
		["gem"] = v19.gem,
		["cards"] = v19.cards,
		["crate"] = v18
	}
	local v21
	if v18 then
		v21 = #v_u_7 + 1
	else
		local v22 = v_u_5.rank
		v21 = math.max(1, v22(p16))
	end
	v20.rank = v21
	return v20
end
function v_u_5.textWidth(p23, p24) -- name: textWidth
	-- upvalues: (copy) v_u_6
	return (utf8.len(p23) or #p23) * p24 * v_u_6.em
end
function v_u_5.pick(p25, p26) -- name: pick
	if p25 == nil then
		return nil
	end
	local v27 = nil
	for _, v28 in p25.pending do
		if v28.source ~= "match" or p26 ~= nil and v28.tier ~= p26 or v27 ~= nil and v28.at < v27.at then
			continue
		end
		v27 = v28
	end
	return v27
end
function v_u_5.first(p29, p30, p31) -- name: first
	if p30 ~= "match" or (p29 == nil or p29.opened ~= 0) then
		return false
	end
	if p31 == nil then
		return true
	end
	local v32 = nil
	for _, v33 in p29.pending do
		if v33.source ~= "match" or v32 ~= nil and v33.at >= v32.at then
			continue
		end
		v32 = v33
	end
	return v32 == nil and true or v32.id == p31
end
function v_u_5.firstOf(p34, p35) -- name: firstOf
	-- upvalues: (copy) v_u_3, (copy) v_u_5
	if p34 == nil or p34.source ~= "match" then
		return false
	elseif p34.first == nil then
		if v_u_3.sourceOf(p34.id) == nil then
			return v_u_5.first(p35, p34.source, p34.id)
		else
			return false
		end
	else
		return p34.first == true
	end
end
function v_u_5.firstOpening(p36, p37, p38) -- name: firstOpening
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_1, (copy) v_u_2, (copy) v_u_4
	if p36.source ~= "match" then
		return false
	end
	if p38 and (p38.id == p36.id and p38.first ~= nil) then
		return p38.first == true
	end
	if v_u_3.sourceOf(p36.id) ~= nil then
		return false
	end
	if v_u_5.first(p37, p36.source, p36.id) then
		return true
	end
	local v39 = v_u_1.firstChest
	if v39 == nil or (#p36.cards ~= 2 or not table.find(p36.unlocked, v39.role)) then
		return false
	end
	local v40 = 0
	local v41 = 0
	for _, v42 in p36.cards do
		if v42.role == v39.role then
			v40 = v40 + v42.count
		else
			v41 = v41 + v42.count
		end
	end
	local v43 = false
	local v44 = v39.role
	local v45 = v_u_2.toLevel(v44, v_u_4.startLevel)
	if v45 <= 0 then
		v45 = nil
	end
	if v40 == v45 then
		v43 = v41 == (v39.extra or 1)
	end
	return v43
end
function v_u_5.barText(p46, p47, _, p48) -- name: barText
	-- upvalues: (copy) v_u_6, (copy) v_u_14
	local v49 = v_u_6.words
	if p47 <= 0 and not p48 then
		return v49.top
	end
	local v50
	if p48 then
		v50 = v49.toUnlock
	else
		v50 = v49.toLevel
	end
	local v_u_51 = {
		["H"] = v_u_14(p46),
		["N"] = v_u_14((math.max(0, p47)))
	}
	return string.gsub(v50, "{(%w+)}", function(p52)
		-- upvalues: (copy) v_u_51
		return v_u_51[p52] or ("{%*}"):format(p52)
	end)
end
function v_u_5.targetHeight(p53, p54) -- name: targetHeight
	-- upvalues: (copy) v_u_6
	local v55 = v_u_6.tile
	if p53 <= 0 or p54 <= 0 then
		return v55.target
	end
	local v56 = v55.targetPt / (p53 / p54)
	local v57 = math.ceil(v56)
	local v58 = v55.target
	local v59 = v55.target
	local v60 = v55.targetMax
	local v61 = math.max(v59, v60)
	return math.clamp(v57, v58, v61)
end
function v_u_5.chatCovers(p62, p63) -- name: chatCovers
	-- upvalues: (copy) v_u_6
	if p62 == nil then
		return false
	end
	if p62 == false then
		return true
	end
	if p62.w <= 0 or (p62.h <= 0 or (p63.w <= 0 or p63.h <= 0)) then
		return false
	end
	local v64 = v_u_6.tile.chatPad
	local v65
	if p62.x - v64 < p63.x + p63.w and (p63.x < p62.x + p62.w + v64 and p62.y - v64 < p63.y + p63.h) then
		v65 = p63.y < p62.y + p62.h + v64
	else
		v65 = false
	end
	return v65
end
function v_u_5.countText(p66) -- name: countText
	-- upvalues: (copy) v_u_6, (copy) v_u_14
	local v67 = v_u_6.words.count
	local v_u_68 = {
		["N"] = v_u_14(p66)
	}
	return string.gsub(v67, "{(%w+)}", function(p69)
		-- upvalues: (copy) v_u_68
		return v_u_68[p69] or ("{%*}"):format(p69)
	end)
end
function v_u_5.rarityRank(p70) -- name: rarityRank
	-- upvalues: (copy) v_u_8
	return v_u_8[p70] or 0
end
function v_u_5.fill(p71, p_u_72) -- name: fill
	return string.gsub(p71, "{(%w+)}", function(p73)
		-- upvalues: (copy) p_u_72
		return p_u_72[p73] or ("{%*}"):format(p73)
	end)
end
v_u_5.number = v_u_14
return v_u_5