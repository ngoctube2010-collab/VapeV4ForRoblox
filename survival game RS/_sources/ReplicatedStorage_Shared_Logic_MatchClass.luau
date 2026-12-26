local v1 = require("../Config/Address")
local v_u_2 = require("./AfterText")
local v3 = require("../Config/Economy")
local v_u_4 = require("../Config/Roles")
local v_u_5 = require("./RolesText")
local v_u_6 = require("../Config/RolesUi")
local v_u_7 = {}
local v_u_8 = v1.labels
local v_u_9 = v_u_6.payout
local v_u_10 = v3.level.max
function v_u_7.class(p11, p12, p13) -- name: class
	-- upvalues: (copy) v_u_4, (copy) v_u_10, (copy) v_u_5, (copy) v_u_8
	if type(p11) ~= "string" or (p11 == "" or not v_u_4.valid(p11)) then
		return nil
	end
	if type(p12) ~= "number" or p12 ~= p12 then
		return nil
	end
	local v14 = math.floor(p12)
	local v15 = v_u_10
	local v16 = math.clamp(v14, 1, v15)
	local v17 = v_u_5.name(p11)
	if p13 == "plate" then
		return ("%* %*"):format(v17, v16)
	end
	local v18 = v_u_8.killerClass
	local v_u_19 = { v17, (tostring(v16)) }
	return string.gsub(v18, "{(%d+)}", function(p20)
		-- upvalues: (copy) v_u_19
		return v_u_19[tonumber(p20)] or ""
	end)
end
function v_u_7.plate(p21, p22) -- name: plate
	-- upvalues: (copy) v_u_8
	if p22 == nil or p22 == "" then
		return p21
	end
	local v23 = v_u_8.watchedClass
	local v_u_24 = { p21, p22 }
	return string.gsub(v23, "{(%d+)}", function(p25)
		-- upvalues: (copy) v_u_24
		return v_u_24[tonumber(p25)] or ""
	end)
end
function v_u_7.coins(p26) -- name: coins
	-- upvalues: (copy) v_u_5, (copy) v_u_6
	local v27
	if p26 == p26 then
		local v28 = math.floor(p26)
		v27 = math.max(0, v28)
	else
		v27 = 0
	end
	return v_u_5.fill(v_u_6.text.payout.total, {
		["N"] = v_u_5.number(v27)
	})
end
function v_u_7.withCoins(p29, p30) -- name: withCoins
	-- upvalues: (copy) v_u_7, (copy) v_u_8
	if p30 == nil or p30 ~= p30 then
		return p29
	end
	local v31 = v_u_7.coins(p30)
	if p29 == "" then
		return v31
	end
	local v32 = v_u_8.withCoins
	local v_u_33 = { p29, v31 }
	return string.gsub(v32, "{(%d+)}", function(p34)
		-- upvalues: (copy) v_u_33
		return v_u_33[tonumber(p34)] or ""
	end)
end
function v_u_7.finishLine(p35) -- name: finishLine
	-- upvalues: (copy) v_u_2
	return v_u_2.placement(p35)
end
function v_u_7.victorStats(p36, p37, p38) -- name: victorStats
	-- upvalues: (copy) v_u_8
	local v39 = {}
	local v40
	if p36 == p36 then
		local v41 = math.floor(p36)
		v40 = math.max(0, v41)
	else
		v40 = 0
	end
	local v42
	if p37 == p37 then
		local v43 = math.floor(p37)
		v42 = math.max(0, v43)
	else
		v42 = 0
	end
	if v40 == 1 then
		local v44 = v_u_8.statKill
		table.insert(v39, v44)
	elseif v40 > 1 then
		local v45 = v_u_8.statKills
		local v_u_46 = { (tostring(v40)) }
		local v48 = string.gsub(v45, "{(%d+)}", function(p47)
			-- upvalues: (copy) v_u_46
			return v_u_46[tonumber(p47)] or ""
		end)
		table.insert(v39, v48)
	end
	if v42 > 0 then
		local v49 = v_u_8.statDamage
		local v_u_50 = { (tostring(v42)) }
		local v52 = string.gsub(v49, "{(%d+)}", function(p51)
			-- upvalues: (copy) v_u_50
			return v_u_50[tonumber(p51)] or ""
		end)
		table.insert(v39, v52)
	end
	local v53 = p38 ~= p38 and 0 or math.max(0, p38)
	local v54 = string.format
	local v55 = v53 // 60
	local v56 = v53 % 60
	local v57 = v54("%d:%02d", v55, (math.floor(v56)))
	if #v39 ~= 0 then
		table.insert(v39, v57)
		return table.concat(v39, " \194\183 ")
	end
	local v58 = v_u_8.statTime
	local v_u_59 = { v57 }
	return string.gsub(v58, "{(%d+)}", function(p60)
		-- upvalues: (copy) v_u_59
		return v_u_59[tonumber(p60)] or ""
	end)
end
function v_u_7.rowShown(p61) -- name: rowShown
	if not p61.view or (p61.out or p61.phase == "ended") then
		return false
	end
	if not p61.locked then
		return (p61.phase == "waiting" or (p61.phase == "arrival" or p61.phase == "launch")) and true or not p61.body
	end
	local v62 = p61.lockedUp
	if v62 then
		v62 = p61.lockedFor < p61.lockedS
	end
	return v62
end
function v_u_7.reads(p63, p64) -- name: reads
	-- upvalues: (copy) v_u_9, (copy) v_u_6
	return v_u_9.rowSize * p63 * p64 >= v_u_6.picker.minPx - 1e-6
end
function v_u_7.choose(p65, p66, p67) -- name: choose
	-- upvalues: (copy) v_u_7
	local v68 = #p67 > 0
	assert(v68, "MatchClass.choose needs a layout")
	for _, v69 in p67 do
		if not v69.rows then
			return v69.key
		end
		local v70
		if v69.height <= p65 then
			v70 = 1
		else
			local v71 = math.max(p65, 0)
			local v72 = v69.height
			v70 = v71 / math.max(v72, 1)
		end
		if not v_u_7.reads(v70, p66) then
			continue
		end
		return v69.key
	end
	return p67[#p67].key
end
function v_u_7.victorLayouts(p73) -- name: victorLayouts
	return {
		{
			["key"] = "block",
			["height"] = nil,
			["rows"] = false,
			["height"] = p73.height
		}
	}
end
function v_u_7.pitchBoxes(p74, p75, p76) -- name: pitchBoxes
	-- upvalues: (copy) v_u_6
	local v77 = v_u_6.pitch
	local v78 = v77.keys
	local v79 = v77.height
	local v80 = {
		["x"] = 0,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil,
		["w"] = v77.art,
		["h"] = v77.art
	}
	local v81 = nil
	local v82 = nil
	local v83
	if p75 then
		local v84 = p75.label
		local v85 = v78.textSize
		local v86 = (utf8.len(v84) or #v84) * v_u_6.pitch.keys.em * v85
		local v87 = p75.caption
		if v87 then
			local v88 = v78.captionSize
			local v89 = (utf8.len(v87) or #v87) * v_u_6.pitch.keys.em * v88
			v86 = math.max(v86, v89)
		end
		local v90 = v86 + 2 * v78.padX
		local v91 = math.ceil(v90)
		local v92 = v78.min
		local v93 = v78.max
		local v94 = math.clamp(v91, v92, v93)
		v81 = {
			["x"] = nil,
			["y"] = 0,
			["w"] = nil,
			["h"] = nil,
			["x"] = p74 - v94,
			["w"] = v94,
			["h"] = v78.height
		}
		v83 = p74 - v94 - v77.gap
	elseif p76 then
		local v95 = v77.chip
		local v96 = v95.textSize
		local v97 = (utf8.len(p76) or #p76) * v_u_6.pitch.keys.em * v96 + 2 * v95.padX
		local v98 = math.ceil(v97)
		v82 = {
			["x"] = p74 - v77.gap - v98
		}
		local v99 = (v79 - v95.height) / 2
		v82.y = math.floor(v99)
		v82.w = v98
		v82.h = v95.height
		v83 = p74 - 2 * v77.gap - v98
	else
		v83 = p74 - v77.gap
	end
	local v100 = v80.w + v77.gap
	local v101 = v83 - v100
	local v102 = math.max(0, v101)
	local v103 = (v79 - v77.titleHeight - v77.lineHeight) / 2
	local v104 = math.floor(v103)
	return {
		["art"] = v80,
		["title"] = {
			["x"] = v100,
			["y"] = v104,
			["w"] = v102,
			["h"] = v77.titleHeight
		},
		["line"] = {
			["x"] = v100,
			["y"] = v104 + v77.titleHeight,
			["w"] = v102,
			["h"] = v77.lineHeight
		},
		["key"] = v81,
		["chip"] = v82
	}
end
function v_u_7.pitchLine(p105, p106) -- name: pitchLine
	-- upvalues: (copy) v_u_6
	local v107 = v_u_6.pitch.lineMin
	local v108 = (1 / 0)
	local v109 = 1
	for v110, v111 in p105 do
		local v112 = (utf8.len(v111) or #v111) * v_u_6.pitch.keys.em * v107
		if v112 <= p106 + 1e-6 then
			return v110
		end
		if v112 >= v108 then
			continue
		end
		v109 = v110
		v108 = v112
	end
	return v109
end
function v_u_7.heightOf(p113, p114) -- name: heightOf
	for _, v115 in p113 do
		if v115.key ~= p114 then
			continue
		end
		return v115.height
	end
	return 0
end
return v_u_7