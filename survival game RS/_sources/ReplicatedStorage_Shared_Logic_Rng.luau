local v_u_1 = {}
v_u_1.__index = v_u_1
function v_u_1.new(p2) -- name: new
	-- upvalues: (copy) v_u_1
	local v3 = (p2 ~= p2 or math.abs(p2) >= 9007199254740992) and 0 or p2
	local v4 = math.abs(v3)
	local v5 = math.floor(v4)
	local v6 = {}
	local v7 = (v4 - v5) * 4294967296
	v6.a = math.floor(v7)
	v6.b = v5 % 4294967296
	v6.c = v5 // 4294967296
	v6.d = v3 < 0 and 2 or 1
	local v8 = v_u_1
	local v9 = setmetatable(v6, v8)
	for _ = 1, 15 do
		local v10 = v9.a
		local v11 = v9.b
		local v12 = v9.c
		local v13 = v9.d
		local v14 = (v10 + v11 + v13) % 4294967296
		local v15 = bit32.rshift(v11, 9)
		v9.a = bit32.bxor(v11, v15)
		v9.b = (v12 + bit32.lshift(v12, 3)) % 4294967296
		v9.c = (bit32.lrotate(v12, 21) + v14) % 4294967296
		v9.d = (v13 + 1) % 4294967296
	end
	return v9
end
function v_u_1.next(p16) -- name: next
	local v17 = p16.a
	local v18 = p16.b
	local v19 = p16.c
	local v20 = p16.d
	local v21 = (v17 + v18 + v20) % 4294967296
	local v22 = bit32.rshift(v18, 9)
	p16.a = bit32.bxor(v18, v22)
	p16.b = (v19 + bit32.lshift(v19, 3)) % 4294967296
	p16.c = (bit32.lrotate(v19, 21) + v21) % 4294967296
	p16.d = (v20 + 1) % 4294967296
	return v21 / 4294967296
end
function v_u_1.range(p23, p24, p25) -- name: range
	local v26 = p25 - p24
	local v27 = p23.a
	local v28 = p23.b
	local v29 = p23.c
	local v30 = p23.d
	local v31 = (v27 + v28 + v30) % 4294967296
	local v32 = bit32.rshift(v28, 9)
	p23.a = bit32.bxor(v28, v32)
	p23.b = (v29 + bit32.lshift(v29, 3)) % 4294967296
	p23.c = (bit32.lrotate(v29, 21) + v31) % 4294967296
	p23.d = (v30 + 1) % 4294967296
	return p24 + v26 * (v31 / 4294967296)
end
function v_u_1.int(p33, p34, p35) -- name: int
	local v36 = math.ceil(p34)
	local v37 = math.floor(p35)
	if v37 <= v36 then
		return v36
	end
	local v38 = v37 - v36 + 1
	local v39 = p33.a
	local v40 = p33.b
	local v41 = p33.c
	local v42 = p33.d
	local v43 = (v39 + v40 + v42) % 4294967296
	local v44 = bit32.rshift(v40, 9)
	p33.a = bit32.bxor(v40, v44)
	p33.b = (v41 + bit32.lshift(v41, 3)) % 4294967296
	p33.c = (bit32.lrotate(v41, 21) + v43) % 4294967296
	p33.d = (v42 + 1) % 4294967296
	local v45 = v38 * (v43 / 4294967296)
	return v36 + math.floor(v45)
end
function v_u_1.pick(p46, p47) -- name: pick
	local v48 = #p47
	local v49 = v48 > 0
	assert(v49, "Rng.pick: the list is empty")
	local v50 = p46.a
	local v51 = p46.b
	local v52 = p46.c
	local v53 = p46.d
	local v54 = (v50 + v51 + v53) % 4294967296
	local v55 = bit32.rshift(v51, 9)
	p46.a = bit32.bxor(v51, v55)
	p46.b = (v52 + bit32.lshift(v52, 3)) % 4294967296
	p46.c = (bit32.lrotate(v52, 21) + v54) % 4294967296
	p46.d = (v53 + 1) % 4294967296
	local v56 = v48 * (v54 / 4294967296)
	return p47[math.floor(v56) + 1]
end
function v_u_1.weighted(p57, p58) -- name: weighted
	local v59 = 0
	for _, v60 in p58 do
		if v60 <= 0 then
			continue
		end
		v59 = v59 + v60
	end
	local v61 = v59 > 0
	assert(v61, "Rng.weighted: no weight is above 0")
	local v62 = p57.a
	local v63 = p57.b
	local v64 = p57.c
	local v65 = p57.d
	local v66 = (v62 + v63 + v65) % 4294967296
	local v67 = bit32.rshift(v63, 9)
	p57.a = bit32.bxor(v63, v67)
	p57.b = (v64 + bit32.lshift(v64, 3)) % 4294967296
	p57.c = (bit32.lrotate(v64, 21) + v66) % 4294967296
	p57.d = (v65 + 1) % 4294967296
	local v68 = v59 * (v66 / 4294967296)
	local v69 = 1
	for v70, v71 in p58 do
		if v71 <= 0 then
			continue
		end
		if v68 < v71 then
			return v70
		end
		v68 = v68 - v71
		v69 = v70
	end
	return v69
end
return v_u_1