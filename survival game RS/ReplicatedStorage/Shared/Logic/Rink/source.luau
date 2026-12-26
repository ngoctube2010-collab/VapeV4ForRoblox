local v_u_81 = {
	["reach"] = function(p1, p2, p3, p4, p5) -- name: reach
		local v6 = 0
		for _, v7 in p1 do
			local v8 = (v7.x - p2) * p4 + (v7.z - p3) * p5
			if v6 >= v8 then
				continue
			end
			v6 = v8
		end
		return v6
	end,
	["push"] = function(p9, p10, p11, p12) -- name: push
		-- upvalues: (copy) v_u_81
		local v13 = p9.vx
		local v14 = p9.vz
		local v15 = nil
		for v16, v17 in p10 do
			local v18 = p9.x - v17.x
			local v19 = p9.z - v17.z
			local v20 = v18 * v18 + v19 * v19
			local v21 = math.sqrt(v20)
			if v21 < 1e-6 then
				continue
			end
			local v22 = v18 / v21
			local v23 = v19 / v21
			local v24 = v17.mx
			local v25 = v17.mz
			local v26 = v24 * v24 + v25 * v25
			local v27 = math.sqrt(v26)
			if v27 < 0.1 then
				local v28 = v17.vx * v17.vx + v17.vz * v17.vz
				v27 = math.sqrt(v28)
				if v27 < p11.walk then
					continue
				end
				v24 = v17.vx
				v25 = v17.vz
			end
			local v29 = v24 / v27
			local v30 = v25 / v27
			if v29 * v22 + v30 * v23 < p11.cone or v21 - v_u_81.reach(p9.outline, p9.x, p9.z, -v22, -v23) - p11.half > p11.reach then
				continue
			end
			local v31 = v29 * (1 - p11.radial) + v22 * p11.radial
			local v32 = v30 * (1 - p11.radial) + v23 * p11.radial
			local v33 = v31 * v31 + v32 * v32
			local v34 = math.sqrt(v33)
			if v34 < 1e-6 then
				continue
			end
			local v35 = v31 / v34
			local v36 = v32 / v34
			local v37 = v13 * v35 + v14 * v36
			local v38 = p11.steer * p12
			local v39 = 1 - math.min(1, v38)
			v13 = v35 * v37 + (v13 - v35 * v37) * v39
			v14 = v36 * v37 + (v14 - v36 * v37) * v39
			if v37 < p11.speed then
				local v40 = p11.speed - v37
				local v41 = p11.accel * p12
				local v42 = math.min(v40, v41)
				v13 = v13 + v35 * v42
				v14 = v14 + v36 * v42
			end
			v15 = v16
		end
		local v43 = v13 * v13 + v14 * v14
		local v44 = math.sqrt(v43)
		if p11.max < v44 then
			v13 = v13 / v44 * p11.max
			v14 = v14 / v44 * p11.max
		end
		return v13, v14, v15
	end,
	["judge"] = function(p45, p46, p47, p48) -- name: judge
		local v49 = p48.off
		local v50 = p45.x
		if math.abs(v50) <= p48.ice.hx + v49.margin then
			local v51 = p45.z
			if math.abs(v51) <= p48.ice.hz + v49.margin and (p45.y >= p48.ice.top - v49.below and p45.y <= p48.ice.top + v49.above) then
				local v52 = nil
				for v53, v54 in p47 do
					local v55 = p45.x - v54.x
					local v56 = p45.z - v54.z
					local v57 = v55 * v55 + v56 * v56
					local v58 = math.sqrt(v57)
					if v53 == p46 then
						if v58 > p48.seat.radius or p45.speed > p48.seat.speed then
							continue
						end
						return "seat", v53
					end
					if v58 > p48.wrong.radius or p45.speed > p48.wrong.speed then
						continue
					end
					v52 = v53
				end
				if v52 then
					return "wrong", v52
				else
					return nil, nil
				end
			end
		end
		return "off", nil
	end,
	["nudge"] = function(p59, p60, p61, p62) -- name: nudge
		local v63 = p62[1]
		local v64 = p62[2]
		local v65 = (p59.x - p60.x) * -v64 + (p59.z - p60.z) * v63
		local v66 = math.clamp(v65, -1, 1) * 0.5
		local v67 = v63 - v64 * v66
		local v68 = v64 + v63 * v66
		local v69 = v67 * v67 + v68 * v68
		local v70 = math.sqrt(v69)
		return v67 / v70 * p61, v68 / v70 * p61
	end,
	["bumped"] = function(p71, p72, p73, p74, p75) -- name: bumped
		local v76 = p73 - p71
		local v77 = p74 - p72
		return v76 * v76 + v77 * v77 > p75 * p75
	end,
	["solved"] = function(p78, p79) -- name: solved
		if #p79 == 0 then
			return false
		end
		for _, v80 in p79 do
			if p78[v80] == true then
				continue
			end
			return false
		end
		return true
	end
}
return v_u_81