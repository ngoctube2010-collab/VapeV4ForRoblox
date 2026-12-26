local v_u_8 = {
	["mul32"] = function(p1, p2) -- name: mul32
		local v3 = p1 % 65536
		local v4 = (p1 - v3) / 65536
		local v5 = p2 % 65536
		local v6 = (p2 - v5) / 65536
		local v7 = (v4 * v5 + v3 * v6) % 65536
		return (v3 * v5 + v7 * 65536) % 4294967296
	end
}
local v_u_9 = v_u_8.mul32
function v_u_8.step(p10, p11) -- name: step
	-- upvalues: (copy) v_u_9
	local v12 = v_u_9(p11 % 4294967296, 3432918353)
	local v13 = v_u_9(bit32.lrotate(v12, 15), 461845907)
	local v14 = bit32.bxor(p10, v13)
	return (v_u_9(bit32.lrotate(v14, 13), 5) + 3864292196) % 4294967296
end
local v_u_15 = v_u_8.step
function v_u_8.fmix(p16) -- name: fmix
	-- upvalues: (copy) v_u_9
	local v17 = bit32.rshift(p16, 16)
	local v18 = v_u_9(bit32.bxor(p16, v17), 2246822507)
	local v19 = bit32.rshift(v18, 13)
	local v20 = v_u_9(bit32.bxor(v18, v19), 3266489909)
	local v21 = bit32.rshift(v20, 16)
	return bit32.bxor(v20, v21)
end
local v_u_22 = v_u_8.fmix
function v_u_8.root(p23, p24) -- name: root
	-- upvalues: (copy) v_u_22, (copy) v_u_15
	local v25, v26
	if #p23 == 16 and string.match(p23, "^%x+$") then
		local v27 = string.sub(p23, 1, 8)
		v25 = tonumber(v27, 16)
		local v28 = string.sub(p23, 9, 16)
		v26 = tonumber(v28, 16)
	else
		local v29 = v_u_22
		local v30 = v_u_15(2538058380, #p23)
		for v31 = 1, #p23 do
			v30 = v_u_15(v30, string.byte(p23, v31))
		end
		v25 = v29(v30)
		local v32 = v_u_22
		local v33 = v_u_15(795581469, #p23)
		for v34 = 1, #p23 do
			v33 = v_u_15(v33, string.byte(p23, v34))
		end
		v26 = v32(v33)
	end
	return {
		["hi"] = v25,
		["lo"] = v26,
		["version"] = p24
	}
end
function v_u_8.fork(p35, p36, p37) -- name: fork
	-- upvalues: (copy) v_u_15, (copy) v_u_22
	local v38 = p35.hi
	local v39 = v38 % 4294967296
	local v40 = (v38 - v39) / 4294967296 % 4294967296
	local v41 = v_u_15(v_u_15(2538058380, v39), v40)
	local v42 = p35.lo
	local v43 = v42 % 4294967296
	local v44 = (v42 - v43) / 4294967296 % 4294967296
	local v45 = v_u_15(v_u_15(v41, v43), v44)
	local v46 = p35.version
	local v47 = v46 % 4294967296
	local v48 = (v46 - v47) / 4294967296 % 4294967296
	local v49 = v_u_15(v_u_15(v45, v47), v48)
	local v50 = p35.lo
	local v51 = v50 % 4294967296
	local v52 = (v50 - v51) / 4294967296 % 4294967296
	local v53 = v_u_15(v_u_15(795581469, v51), v52)
	local v54 = p35.hi
	local v55 = v54 % 4294967296
	local v56 = (v54 - v55) / 4294967296 % 4294967296
	local v57 = v_u_15(v_u_15(v53, v55), v56)
	local v58 = p35.version
	local v59 = v58 % 4294967296
	local v60 = (v58 - v59) / 4294967296 % 4294967296
	local v61 = v_u_15(v_u_15(v57, v59), v60)
	local v62 = v_u_15(v49, #p36)
	for v63 = 1, #p36 do
		v62 = v_u_15(v62, string.byte(p36, v63))
	end
	local v64 = v_u_15(v61, #p36)
	for v65 = 1, #p36 do
		v64 = v_u_15(v64, string.byte(p36, v65))
	end
	if p37 then
		local v66 = p37 % 4294967296
		local v67 = (p37 - v66) / 4294967296 % 4294967296
		v62 = v_u_15(v_u_15(v62, v66), v67)
		local v68 = p37 % 4294967296
		local v69 = (p37 - v68) / 4294967296 % 4294967296
		v64 = v_u_15(v_u_15(v64, v68), v69)
	end
	local v70 = v_u_22(v62)
	local v71 = v_u_22(v64)
	return v70 % 2097152 * 4294967296 + v71
end
function v_u_8.digest() -- name: digest
	return {
		["a"] = 2538058380,
		["b"] = 795581469,
		["n"] = 0
	}
end
function v_u_8.int(p72, p73) -- name: int
	-- upvalues: (copy) v_u_15
	local v74 = p72.a
	local v75 = p73 % 4294967296
	local v76 = (p73 - v75) / 4294967296 % 4294967296
	p72.a = v_u_15(v_u_15(v74, v75), v76)
	local v77 = p72.b
	local v78 = p73 + 1540483477
	local v79 = v78 % 4294967296
	local v80 = (v78 - v79) / 4294967296 % 4294967296
	p72.b = v_u_15(v_u_15(v77, v79), v80)
	p72.n = p72.n + 2
end
function v_u_8.num(p81, p82) -- name: num
	-- upvalues: (copy) v_u_8
	local v83 = v_u_8.int
	local v84 = p82 * 1024 + 0.5
	v83(p81, (math.floor(v84)))
end
function v_u_8.str(p85, p86) -- name: str
	-- upvalues: (copy) v_u_15
	local v87 = v_u_15(p85.a, #p86)
	for v88 = 1, #p86 do
		v87 = v_u_15(v87, string.byte(p86, v88))
	end
	p85.a = v87
	local v89 = p85.b
	local v90 = p86 .. "#"
	local v91 = v_u_15(v89, #v90)
	for v92 = 1, #v90 do
		v91 = v_u_15(v91, string.byte(v90, v92))
	end
	p85.b = v91
	p85.n = p85.n + (#p86 + 1)
end
function v_u_8.bool(p93, p94) -- name: bool
	-- upvalues: (copy) v_u_8
	v_u_8.int(p93, p94 and 1 or 0)
end
function v_u_8.buf(p95, p96) -- name: buf
	-- upvalues: (copy) v_u_15
	local v97 = buffer.len(p96)
	local v98 = p95.a
	local v99 = p95.b
	local v100 = v_u_15(v98, v97)
	local v101 = v_u_15(v99, v97)
	local v102 = v97 // 4
	for v103 = 0, v102 - 1 do
		local v104 = v103 * 4
		local v105 = buffer.readu32(p96, v104)
		v100 = v_u_15(v100, v105)
		v101 = v_u_15(v101, (bit32.bxor(v105, 668265263)))
	end
	for v106 = v102 * 4, v97 - 1 do
		local v107 = buffer.readu8(p96, v106)
		v100 = v_u_15(v100, v107)
		v101 = v_u_15(v101, v107)
	end
	p95.a = v100
	p95.b = v101
	p95.n = p95.n + (v102 + (v97 - v102 * 4))
end
function v_u_8.hex(p108) -- name: hex
	-- upvalues: (copy) v_u_22
	local v109 = v_u_22
	local v110 = p108.a
	local v111 = p108.n % 4294967296
	local v112 = v109((bit32.bxor(v110, v111)))
	local v113 = v_u_22
	local v114 = p108.b
	local v115 = p108.n * 7 % 4294967296
	local v116 = v113((bit32.bxor(v114, v115)))
	return string.format("%08x%08x", v112, v116)
end
return v_u_8