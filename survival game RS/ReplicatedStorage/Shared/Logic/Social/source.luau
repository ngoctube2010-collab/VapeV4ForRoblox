local v_u_1 = require("../Config/Social")
local v_u_2 = {}
local v_u_3 = v_u_1.mark
local v_u_4 = "^" .. v_u_3 .. "%.([aflc]+)$"
local v_u_5 = v_u_1.display
local v_u_6 = v_u_1.menu
v_u_2.FLAGS_NONE = table.freeze({
	["asked"] = false,
	["fav"] = false,
	["liked"] = false,
	["claimed"] = false
})
local function v_u_9(p7) -- name: parse
	-- upvalues: (copy) v_u_4
	if type(p7) ~= "string" then
		return nil
	end
	local v8 = string.match(p7, v_u_4)
	return v8 ~= nil and {
		["asked"] = string.find(v8, "a", 1, true) ~= nil,
		["fav"] = string.find(v8, "f", 1, true) ~= nil,
		["liked"] = string.find(v8, "l", 1, true) ~= nil,
		["claimed"] = string.find(v8, "c", 1, true) ~= nil
	} or nil
end
function v_u_2.union(p10, p11) -- name: union
	return {
		["asked"] = p10.asked or p11.asked,
		["fav"] = p10.fav or p11.fav,
		["liked"] = p10.liked or p11.liked,
		["claimed"] = p10.claimed or p11.claimed
	}
end
function v_u_2.decode(p12) -- name: decode
	-- upvalues: (copy) v_u_2, (copy) v_u_9
	local v13 = table.clone(v_u_2.FLAGS_NONE)
	for _, v14 in p12 or {} do
		local v15 = v_u_9(v14)
		if not v15 then
			continue
		end
		v13 = v_u_2.union(v13, v15)
	end
	return v13
end
function v_u_2.encode(p16) -- name: encode
	-- upvalues: (copy) v_u_3
	return v_u_3 .. "." .. (p16.asked and "a" or "") .. (p16.fav and "f" or "") .. (p16.liked and "l" or "") .. (p16.claimed and "c" or "")
end
function v_u_2.writeMark(p17, p18) -- name: writeMark
	-- upvalues: (copy) v_u_2, (copy) v_u_9
	local v19 = v_u_2.union(v_u_2.decode(p17), p18)
	for v20 = #p17, 1, -1 do
		if v_u_9(p17[v20]) == nil then
			continue
		end
		table.remove(p17, v20)
	end
	if v19.asked or v19.fav or (v19.liked or v19.claimed) then
		local v21 = v_u_2.encode
		table.insert(p17, v21(v19))
	end
end
function v_u_2.markChange(p22) -- name: markChange
	-- upvalues: (copy) v_u_2
	local v_u_23 = table.clone(p22)
	return function(p24)
		-- upvalues: (ref) v_u_2, (copy) v_u_23
		v_u_2.writeMark(p24.marks, v_u_23)
	end
end
function v_u_2.joinKind(p25, p26) -- name: joinKind
	if type(p25) ~= "table" then
		return "unknown"
	end
	local v27 = p25.SourcePlaceId
	if type(v27) ~= "number" or (v27 ~= v27 or v27 == 0) then
		v27 = nil
	end
	local v28 = p25.SourceGameId
	if type(v28) ~= "number" or (v28 ~= v28 or v28 == 0) then
		v28 = nil
	end
	return (v27 == nil or v27 ~= p26.lobby and v27 ~= p26.arena) and ((v28 == nil or v28 ~= p26.universe) and (v27 == nil and p25.TeleportData ~= nil and "teleport" or "fresh") or "teleport") or "teleport"
end
function v_u_2.likeEarned(p29, p30) -- name: likeEarned
	if p29 == nil or p30 ~= "fresh" then
		return false
	end
	local v31 = p29.asked
	if v31 then
		v31 = not p29.liked
	end
	return v31
end
function v_u_2.visible(p32, p33) -- name: visible
	-- upvalues: (copy) v_u_1
	local v34
	if type(p32) == "number" and v_u_1.fromGames <= p32 then
		v34 = not p33
	else
		v34 = false
	end
	return v34
end
function v_u_2.state(p35, p36, p37) -- name: state
	-- upvalues: (copy) v_u_2
	local v38 = p37 or p36.claimed
	return {
		["games"] = p35,
		["flags"] = table.clone(p36),
		["claimed"] = v38,
		["show"] = v_u_2.visible(p35, v38)
	}
end
function v_u_2.refusal(p39) -- name: refusal
	return p39.claimed and "Claimed" or (not p39.show and "Hidden" or (not (p39.flags.fav and p39.flags.liked) and "NotDone" or nil))
end
function v_u_2.wire(p40, p41) -- name: wire
	local v42 = p40.flags
	return {
		["s"] = p40.show,
		["f"] = v42.fav,
		["l"] = v42.liked,
		["a"] = v42.asked,
		["v"] = p41
	}
end
function v_u_2.parse(p43) -- name: parse
	if type(p43) ~= "table" then
		return nil
	end
	local v44 = p43.s
	if type(v44) == "boolean" then
		local v45 = p43.f
		if type(v45) == "boolean" then
			local v46 = p43.l
			if type(v46) == "boolean" then
				local v47 = p43.a
				if type(v47) == "boolean" then
					return (p43.v == "cards" or p43.v == "coins") and {
						["show"] = p43.s,
						["fav"] = p43.f,
						["liked"] = p43.l,
						["asked"] = p43.a,
						["variant"] = p43.v
					} or nil
				end
			end
		end
	end
	return nil
end
function v_u_2.near(p48, p49, p50) -- name: near
	-- upvalues: (copy) v_u_5, (copy) v_u_1
	local v51 = p48 - v_u_5.at.x
	local v52 = p49 - v_u_5.at.z
	local v53 = p50 or v_u_1.reach
	return v51 * v51 + v52 * v52 <= v53 * v53
end
function v_u_2.frame() -- name: frame
	-- upvalues: (copy) v_u_5
	local v54 = v_u_5.faces.x - v_u_5.at.x
	local v55 = v_u_5.faces.z - v_u_5.at.z
	local v56 = v54 * v54 + v55 * v55
	local v57 = math.sqrt(v56)
	local v58 = v57 > 1e-6 and {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = v54 / v57,
		["z"] = v55 / v57
	} or {
		["x"] = 0,
		["y"] = 0,
		["z"] = -1
	}
	local v59 = {
		["at"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v_u_5.at.x,
			["z"] = v_u_5.at.z
		},
		["look"] = v58
	}
	local v60 = -v58.x
	local v61 = -v58.z
	v59.yaw = math.atan2(v60, v61)
	return v59
end
function v_u_2.top() -- name: top
	-- upvalues: (copy) v_u_5
	local v62 = v_u_5.pedestal
	return v62.base + v62.line + v62.cap
end
function v_u_2.display() -- name: display
	-- upvalues: (copy) v_u_5, (copy) v_u_2
	local v63 = v_u_5.pedestal
	local v_u_64 = v_u_2.frame()
	local v_u_65 = v_u_64.at.x
	local v_u_66 = v_u_64.at.z
	local function v74(p67, p68, p69, p70, p71, p72) -- name: disc
		-- upvalues: (copy) v_u_65, (copy) v_u_66, (copy) v_u_64
		local v73 = {
			["name"] = nil,
			["shape"] = "Disc",
			["at"] = nil,
			["size"] = nil,
			["yaw"] = nil,
			["color"] = nil,
			["material"] = nil,
			["name"] = p67,
			["at"] = {
				["x"] = v_u_65,
				["y"] = p68 + p70 / 2,
				["z"] = v_u_66
			},
			["size"] = {
				["x"] = p69,
				["y"] = p70,
				["z"] = p69
			},
			["yaw"] = v_u_64.yaw,
			["color"] = p71,
			["material"] = p72
		}
		return v73
	end
	return { v74("Pedestal", 0, v63.size, v63.base, v63.color, "Concrete"), v74("Line", v63.base, v63.size + 2 * v63.lineOut, v63.line, v63.lineColor, "SmoothPlastic"), (v74("Cap", v63.base + v63.line, v63.capSize, v63.cap, v63.capColor, "SmoothPlastic")) }
end
function v_u_2.crate(p75, p76, p77) -- name: crate
	-- upvalues: (copy) v_u_2, (copy) v_u_5
	local v78 = v_u_2.frame()
	local v79 = {
		["name"] = "Pick",
		["shape"] = "Box",
		["at"] = nil,
		["size"] = nil,
		["yaw"] = nil,
		["color"] = nil,
		["material"] = "SmoothPlastic",
		["at"] = {
			["x"] = v78.at.x,
			["y"] = v_u_2.top() + p77 / 2,
			["z"] = v78.at.z
		},
		["size"] = {
			["x"] = p75,
			["y"] = p77,
			["z"] = p76
		},
		["yaw"] = v78.yaw,
		["color"] = v_u_5.pedestal.color
	}
	return v79
end
function v_u_2.corners(p80) -- name: corners
	local v81 = p80.shape == "Disc" and 0 or p80.yaw
	local v82 = math.cos(v81)
	local v83 = math.sin(v81)
	local v84 = {}
	for _, v85 in { -1, 1 } do
		for _, v86 in { -1, 1 } do
			for _, v87 in { -1, 1 } do
				local v88 = v85 * p80.size.x / 2
				local v89 = v86 * p80.size.y / 2
				local v90 = v87 * p80.size.z / 2
				local v91 = {
					["x"] = p80.at.x + v88 * v82 + v90 * v83,
					["y"] = p80.at.y + v89,
					["z"] = p80.at.z - v88 * v83 + v90 * v82
				}
				table.insert(v84, v91)
			end
		end
	end
	return v84
end
local v_u_92 = v_u_6.row
local function v_u_111(p93, p94, p95, p96) -- name: row
	-- upvalues: (copy) v_u_92
	local v97 = v_u_92.h
	local v98 = {
		["x"] = 12,
		["y"] = nil,
		["w"] = nil,
		["h"] = nil
	}
	local v99 = (v97 - v_u_92.mark) / 2
	v98.y = math.floor(v99)
	v98.w = v_u_92.mark
	v98.h = v_u_92.mark
	local v100 = v98.x + v98.w + 12
	local v101 = p95 - v100 - 12
	local v102
	if p96 then
		v102 = {
			["x"] = p95 - v_u_92.key.w - 12
		}
		local v103 = (v97 - v_u_92.key.h) / 2
		v102.y = math.floor(v103)
		v102.w = v_u_92.key.w
		v102.h = v_u_92.key.h
		v101 = v102.x - v100 - 8
	else
		v102 = nil
	end
	local v104 = v_u_92.titleSize * 1.25
	local v105 = math.ceil(v104)
	local v106 = v_u_92.subSize * 1.3
	local v107 = math.ceil(v106)
	local v108 = (v97 - v105 - v107 - 2) / 2
	local v109 = math.floor(v108)
	local v110 = {
		["rect"] = {
			["x"] = p93,
			["y"] = p94,
			["w"] = p95,
			["h"] = v97
		},
		["mark"] = v98,
		["title"] = {
			["x"] = v100,
			["y"] = v109,
			["w"] = v101,
			["h"] = v105
		},
		["sub"] = {
			["x"] = v100,
			["y"] = v109 + v105 + 2,
			["w"] = v101,
			["h"] = v107
		},
		["key"] = v102
	}
	return v110
end
function v_u_2.layout(p112) -- name: layout
	-- upvalues: (copy) v_u_6, (copy) v_u_92, (copy) v_u_111
	local v113 = p112.scale
	local v114 = math.max(v113, 0.01)
	local v115 = p112.safeW - 2 * v_u_6.gutter
	local v116 = math.max(1, v115)
	local v117 = p112.safeH - v_u_6.vgutter
	local v118 = math.max(1, v117)
	local v119 = v_u_6.padding
	local v120 = v_u_6.gap
	local v121 = v_u_6.width
	local v122 = v_u_6.nameSize * 1.35
	local v123 = math.ceil(v122)
	local v124 = v_u_6.art + 4 + v123
	local v125 = 2 * v_u_92.h + v120
	local v126 = math.max(v124, v125)
	local v127 = v_u_6.titleBand + 2
	local v128 = v127 + v126 + v120 + v_u_6.claim.h + v119
	local v129 = v116 / v121
	local v130 = v118 / v128
	local v131 = math.min(1, v129, v130)
	local v132 = {
		["x"] = v119
	}
	local v133 = (v126 - v124) / 2
	v132.y = v127 + math.floor(v133)
	v132.w = v_u_6.art
	v132.h = v_u_6.art
	local v134 = {
		["x"] = v119 - 4,
		["y"] = v132.y + v132.h + 4,
		["w"] = v_u_6.art + 8,
		["h"] = v123
	}
	local v135 = v119 + v_u_6.art + v120
	local v136 = v121 - v135 - v119
	local v137 = (v126 - v125) / 2
	local v138 = v127 + math.floor(v137)
	local v139 = v_u_92.subSize
	local v140 = v_u_6.nameSize
	local v141 = v_u_92.titleSize
	local v142 = math.min(v139, v140, v141)
	local v143 = v121 * v131
	local v144 = v128 * v131
	local v145 = v118 - v144
	local v146 = v_u_6.addressClear
	local v147 = math.clamp(v145, 0, v146)
	local v148 = {
		["k"] = v131,
		["px"] = v131 * v114,
		["width"] = v121,
		["height"] = v128
	}
	local v149 = (p112.safeW - v143) / 2
	v148.x = math.floor(v149)
	local v150 = v_u_6.vgutter / 2
	local v151 = (p112.safeH - v144 + v147) / 2
	local v152 = math.max(v150, v151)
	v148.y = math.floor(v152)
	v148.title = {
		["x"] = nil,
		["y"] = 0,
		["w"] = nil,
		["h"] = nil,
		["x"] = v119,
		["w"] = v121 - 2 * v119 - 56,
		["h"] = v_u_6.titleBand
	}
	v148.close = {
		["x"] = nil,
		["y"] = nil,
		["w"] = 56,
		["h"] = 56,
		["x"] = v121 - 56 - 4,
		["y"] = (v_u_6.titleBand - 56) / 2
	}
	v148.art = v132
	v148.name = v134
	v148.like = v_u_111(v135, v138, v136, false)
	v148.favorite = v_u_111(v135, v138 + v_u_92.h + v120, v136, true)
	v148.claim = {
		["x"] = v119,
		["y"] = v127 + v126 + v120,
		["w"] = v121 - 2 * v119,
		["h"] = v_u_6.claim.h
	}
	local v153 = v_u_6.minText
	v148.minText = math.max(v142, v153) * v131 * v114
	return v148
end
return v_u_2