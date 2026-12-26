local v_u_99 = {
	["new"] = function(p1) -- name: new
		local v2 = p1 > 0
		assert(v2, "a grid\'s cells need a size")
		return {
			["size"] = nil,
			["cells"] = nil,
			["at"] = nil,
			["n"] = 0,
			["loX"] = (1 / 0),
			["hiX"] = (-1 / 0),
			["loZ"] = (1 / 0),
			["hiZ"] = (-1 / 0),
			["size"] = p1,
			["cells"] = {},
			["at"] = {}
		}
	end,
	["put"] = function(p3, p4, p5, p6) -- name: put
		-- upvalues: (copy) v_u_99
		if p5 == p5 and (p6 == p6 and (math.abs(p5) < (1 / 0) and math.abs(p6) < (1 / 0))) then
			local v7 = p5 / p3.size
			local v8 = math.floor(v7)
			local v9 = p6 / p3.size
			local v10 = math.floor(v9)
			local v11 = (v8 + 1048576) * 2097152 + (v10 + 1048576)
			local v12 = p3.at[p4]
			if v12 ~= v11 then
				if v12 then
					local v13 = p3.cells[v12]
					if v13 then
						v13[p4] = nil
						if next(v13) == nil then
							p3.cells[v12] = nil
						end
					end
				else
					p3.n = p3.n + 1
				end
				local v14 = p3.cells[v11]
				if v14 == nil then
					v14 = {}
					p3.cells[v11] = v14
				end
				v14[p4] = true
				p3.at[p4] = v11
				if v8 < p3.loX then
					p3.loX = v8
				end
				if p3.hiX < v8 then
					p3.hiX = v8
				end
				if v10 < p3.loZ then
					p3.loZ = v10
				end
				if p3.hiZ < v10 then
					p3.hiZ = v10
				end
			end
		else
			v_u_99.remove(p3, p4)
			return
		end
	end,
	["remove"] = function(p15, p16) -- name: remove
		local v17 = p15.at[p16]
		if v17 ~= nil then
			p15.at[p16] = nil
			p15.n = p15.n - 1
			local v18 = p15.cells[v17]
			if v18 then
				v18[p16] = nil
				if next(v18) == nil then
					p15.cells[v17] = nil
				end
			end
		end
	end,
	["has"] = function(p19, p20) -- name: has
		return p19.at[p20] ~= nil
	end,
	["count"] = function(p21) -- name: count
		return p21.n
	end,
	["clear"] = function(p22) -- name: clear
		local v23 = p22.cells
		table.clear(v23)
		local v24 = p22.at
		table.clear(v24)
		p22.n = 0
		p22.loX = (1 / 0)
		p22.hiX = (-1 / 0)
		p22.loZ = (1 / 0)
		p22.hiZ = (-1 / 0)
	end,
	["each"] = function(p25, p26, p27, p28, p29) -- name: each
		local v30 = p25.size
		local v31 = (p26 - p28) / v30
		local v32 = math.floor(v31)
		local v33 = p25.loX
		local v34 = math.max(v32, v33)
		local v35 = (p26 + p28) / v30
		local v36 = math.floor(v35)
		local v37 = p25.hiX
		local v38 = math.min(v36, v37)
		local v39 = (p27 - p28) / v30
		local v40 = math.floor(v39)
		local v41 = p25.loZ
		local v42 = math.max(v40, v41)
		local v43 = (p27 + p28) / v30
		local v44 = math.floor(v43)
		local v45 = p25.hiZ
		local v46 = math.min(v44, v45)
		local v47 = p25.cells
		for v48 = v34, v38 do
			for v49 = v42, v46 do
				local v50 = v47[(v48 + 1048576) * 2097152 + (v49 + 1048576)]
				if not v50 then
					continue
				end
				for v51 in v50 do
					p29(v51)
				end
			end
		end
	end,
	["nearest"] = function(p52, p53, p54, p_u_55, p56) -- name: nearest
		local v_u_57 = nil
		local v_u_58 = p56 or (1 / 0)
		if p52.n == 0 then
			return nil, v_u_58
		end
		local v59 = p52.size
		local v60 = p53 / v59
		local v61 = math.floor(v60)
		local v62 = p54 / v59
		local v63 = math.floor(v62)
		local v64 = v61 - p52.loX
		local v65 = p52.hiX - v61
		local v66 = v63 - p52.loZ
		local v67 = p52.hiZ - v63
		local v68 = math.max(v64, v65, v66, v67, 0)
		local v_u_69 = p52.cells
		local v70 = p52.loX
		local v71 = p52.hiX
		local v72 = p52.loZ
		local v73 = p52.hiZ
		local function v79(p74, p75) -- name: visit
			-- upvalues: (copy) v_u_69, (copy) p_u_55, (ref) v_u_58, (ref) v_u_57
			local v76 = v_u_69[(p74 + 1048576) * 2097152 + (p75 + 1048576)]
			if v76 ~= nil then
				for v77 in v76 do
					local v78 = p_u_55(v77)
					if not v78 or v78 >= v_u_58 then
						continue
					end
					v_u_57 = v77
					v_u_58 = v78
				end
			end
		end
		for v80 = 0, v68 do
			local v81
			if v80 <= 0 then
				v81 = 0
			else
				local v82 = v80 - 1
				local v83 = p53 - (v61 - v82) * v59
				local v84 = (v61 + v82 + 1) * v59 - p53
				local v85 = p54 - (v63 - v82) * v59
				local v86 = (v63 + v82 + 1) * v59 - p54
				v81 = math.min(v83, v84, v85, v86)
			end
			if v_u_58 <= v81 then
				break
			end
			if v80 == 0 then
				v79(v61, v63)
			else
				local v87 = v61 - v80
				local v88 = math.max(v87, v70)
				local v89 = v61 + v80
				local v90 = math.min(v89, v71)
				for _, v91 in { v63 - v80, v63 + v80 } do
					if v72 > v91 or v91 > v73 then
						continue
					end
					for v92 = v88, v90 do
						v79(v92, v91)
					end
				end
				local v93 = v63 - v80 + 1
				local v94 = math.max(v93, v72)
				local v95 = v63 + v80 - 1
				local v96 = math.min(v95, v73)
				for _, v97 in { v61 - v80, v61 + v80 } do
					if v70 > v97 or v97 > v71 then
						continue
					end
					for v98 = v94, v96 do
						v79(v97, v98)
					end
				end
			end
		end
		return v_u_57, v_u_58
	end
}
return v_u_99