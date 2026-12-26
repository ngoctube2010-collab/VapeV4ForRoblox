local v_u_1 = require("../Config/SoundNear")
local v_u_2 = require("../Config/Sounds")
local v_u_3 = {}
local v_u_4 = {
	"blow",
	"arrow",
	"dart",
	"thrown"
}
local v_u_5 = {
	"hands",
	"sword",
	"spear",
	"dagger",
	"bow",
	"blowgun"
}
v_u_3.SIZE = 13
v_u_3.MAX = 32
v_u_3.KINDS = table.freeze(table.clone(v_u_4))
v_u_3.CLASSES = table.freeze(table.clone(v_u_5))
function v_u_3.kindOf(p6, p7, p8) -- name: kindOf
	if p8 == true then
		return nil
	else
		return p6 == "melee" and "blow" or (p6 == "spear" and (p7 and "thrown" or "blow") or (p6 == "arrow" and "arrow" or (p6 == "dart" and "dart" or nil)))
	end
end
function v_u_3.hit(p9, p10, p11, p12, p13, p14) -- name: hit
	-- upvalues: (copy) v_u_5
	local v15 = {
		["x"] = p9,
		["y"] = p10,
		["z"] = p11,
		["kind"] = p12
	}
	if p13 == nil then
		p13 = "hands"
		v15.class = p13
		v15.head = p14 == true
		return v15
	end
	for v16, v17 in v_u_5 do
		if v17 ~= p13 then
			continue
		end
		v18 = v16 - 1
	end
	local v18 = nil
	if v18 ~= nil then
		v15.class = p13
		v15.head = p14 == true
		return v15
	end
	p13 = "hands"
	v15.class = p13
	v15.head = p14 == true
	return v15
end
function v_u_3.pack(p19) -- name: pack
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_4
	local v20 = #p19
	local v21 = v_u_3.MAX
	local v22 = math.min(v20, v21)
	local v23 = buffer.create(v22 * v_u_3.SIZE)
	for v24 = 1, v22 do
		local v25 = p19[v24]
		local v26 = (v24 - 1) * v_u_3.SIZE
		local v27 = v25.x
		buffer.writef32(v23, v26, v27)
		local v28 = v26 + 4
		local v29 = v25.y
		buffer.writef32(v23, v28, v29)
		local v30 = v26 + 8
		local v31 = v25.z
		buffer.writef32(v23, v30, v31)
		local v32 = v25.class
		for v33, v34 in v_u_5 do
			if v34 ~= v32 then
				continue
			end
			v35 = v33 - 1
		end
		local v35 = nil
		local v36 = v26 + 12
		local v37 = v25.kind
		local v38 = v35 or 0
		for v39, v40 in v_u_4 do
			if v40 ~= v37 then
				continue
			end
			v41 = v39 - 1
		end
		local v41 = 0
		local v42 = v41 + v38 * 4 + (v25.head and 32 or 0)
		buffer.writeu8(v23, v36, v42)
	end
	return v23
end
function v_u_3.unpack(p43) -- name: unpack
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_5
	if type(p43) ~= "buffer" then
		return nil
	end
	local v44 = buffer.len(p43)
	local v45 = v44 // v_u_3.SIZE
	if v44 % v_u_3.SIZE ~= 0 or (v45 < 1 or v_u_3.MAX < v45) then
		return nil
	end
	local v46 = {}
	for v47 = 1, v45 do
		local v48 = (v47 - 1) * v_u_3.SIZE
		local v49 = buffer.readf32(p43, v48)
		local v50 = v48 + 4
		local v51 = buffer.readf32(p43, v50)
		local v52 = v48 + 8
		local v53 = buffer.readf32(p43, v52)
		local v54 = v48 + 12
		local v55 = buffer.readu8(p43, v54)
		local v56 = v_u_4[v55 % 4 + 1]
		local v57
		if v49 == v49 and v49 ~= (1 / 0) then
			v57 = v49 ~= (-1 / 0)
		else
			v57 = false
		end
		if not v57 then
			return nil
		end
		local v58
		if v51 == v51 and v51 ~= (1 / 0) then
			v58 = v51 ~= (-1 / 0)
		else
			v58 = false
		end
		if not v58 then
			return nil
		end
		local v59
		if v53 == v53 and v53 ~= (1 / 0) then
			v59 = v53 ~= (-1 / 0)
		else
			v59 = false
		end
		if not v59 or v56 == nil then
			return nil
		end
		local v60 = {
			["x"] = v49,
			["y"] = v51,
			["z"] = v53,
			["kind"] = v56,
			["class"] = v_u_5[v55 // 4 % 8 + 1] or "hands",
			["head"] = v55 // 32 % 2 == 1
		}
		table.insert(v46, v60)
	end
	return v46
end
function v_u_3.nearest(p61, p62, p63, p64, p65, p66) -- name: nearest
	local v67 = {}
	for v68, v69 in p61 do
		local v70 = v69.x - p62
		local v71 = v69.y - p63
		local v72 = v69.z - p64
		local v73 = v70 * v70 + v71 * v71 + v72 * v72
		local v74 = math.sqrt(v73)
		if v74 > p65 then
			continue
		end
		table.insert(v67, {
			["hit"] = v69,
			["d"] = v74,
			["i"] = v68
		})
	end
	table.sort(v67, function(p75, p76)
		if p75.d == p76.d then
			return p75.i < p76.i
		else
			return p75.d < p76.d
		end
	end)
	local v77 = #v67
	local v78 = math.max(0, p66)
	local v79 = {}
	for v80 = 1, math.min(v77, v78) do
		local v81 = v67[v80].hit
		table.insert(v79, v81)
	end
	return v79
end
function v_u_3.newCap(p82, p83) -- name: newCap
	-- upvalues: (copy) v_u_1
	return {
		["tokens"] = (p83 or v_u_1.cap).burst,
		["at"] = p82
	}
end
function v_u_3.take(p84, p85, p86) -- name: take
	-- upvalues: (copy) v_u_1
	local v87 = p86 or v_u_1.cap
	local v88
	if p85 == p85 and p85 ~= (1 / 0) then
		v88 = p85 ~= (-1 / 0)
	else
		v88 = false
	end
	if v88 and p84.at < p85 then
		local v89 = v87.burst
		local v90 = p84.tokens + (p85 - p84.at) * v87.perS
		p84.tokens = math.min(v89, v90)
		p84.at = p85
	end
	if p84.tokens < 1 then
		return false
	end
	p84.tokens = p84.tokens - 1
	return true
end
function v_u_3.picks(p91, p92) -- name: picks
	-- upvalues: (copy) v_u_2
	local v93 = p92 or v_u_2.map
	local v94 = {}
	if p91.kind == "blow" then
		local v95 = v93.body[p91.class] or v93.body.hands
		if v95 then
			table.insert(v94, v95)
		end
		local v96 = v93.blow[p91.class]
		if v96 then
			table.insert(v94, v96)
			return v94
		end
	elseif p91.kind == "dart" then
		local v97 = v93.dart.flesh or v93.dart.default
		if v97 then
			table.insert(v94, v97)
			return v94
		end
	else
		local v98 = v93.arrow.flesh or v93.arrow.default
		if v98 then
			table.insert(v94, v98)
		end
	end
	return v94
end
function v_u_3.swingOf(p99, p100, p101) -- name: swingOf
	-- upvalues: (copy) v_u_2
	local v102 = (p101 or v_u_2.map).swing
	if p99 == "thrust" then
		return v102.spear
	elseif p99 == "swingA" or p99 == "swingB" then
		if p100 == nil then
			return v102.hands
		elseif p100 == "spear" or p100 == "dagger" then
			return v102[p100]
		else
			return v102.sword
		end
	else
		return nil
	end
end
return v_u_3