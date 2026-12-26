local v1 = {}
local function v_u_10(p2, p3, p4) -- name: near
	if p3 == nil then
		return false
	end
	local v5 = p4 * p4
	for _, v6 in p3 do
		local v7 = v6.x - p2.x
		local v8 = v6.y - p2.y
		local v9 = v6.z - p2.z
		if v7 * v7 + v8 * v8 + v9 * v9 >= v5 then
			continue
		end
		return true
	end
	return false
end
function v1.placeVerdict(p11, p12) -- name: placeVerdict
	-- upvalues: (copy) v_u_10
	local v13 = p11.from
	local v14 = p11.point
	local v15
	if v13 == nil then
		v15 = false
	else
		local v16 = v13.x
		local v17 = v13.y
		local v18 = v13.z
		if v16 == v16 and (v17 == v17 and (v18 == v18 and (math.abs(v16) < (1 / 0) and math.abs(v17) < (1 / 0)))) then
			v15 = math.abs(v18) < (1 / 0)
		else
			v15 = false
		end
	end
	if v15 then
		local v19
		if v14 == nil then
			v19 = false
		else
			local v20 = v14.x
			local v21 = v14.y
			local v22 = v14.z
			if v20 == v20 and (v21 == v21 and (v22 == v22 and (math.abs(v20) < (1 / 0) and math.abs(v21) < (1 / 0)))) then
				v19 = math.abs(v22) < (1 / 0)
			else
				v19 = false
			end
		end
		if v19 then
			local v23 = v14.x - v13.x
			local v24 = v14.z - v13.z
			local v25 = v23 * v23 + v24 * v24
			if math.sqrt(v25) > p12.reach then
				return false, "TooFar"
			end
			local v26 = v14.y - v13.y
			if v26 < -p12.rise then
				return false, "TooLow"
			end
			if p12.rise < v26 then
				return false, "TooHigh"
			end
			local v27 = p11.ground
			if v27 == nil then
				return false, "NoGround"
			else
				local v28
				if v27 == nil then
					v28 = false
				else
					local v29 = v27.x
					local v30 = v27.y
					local v31 = v27.z
					if v29 == v29 and (v30 == v30 and (v31 == v31 and (math.abs(v29) < (1 / 0) and math.abs(v30) < (1 / 0)))) then
						v28 = math.abs(v31) < (1 / 0)
					else
						v28 = false
					end
				end
				if v28 then
					local v32 = p12.minNormalY
					if v32 == nil then
						if p11.water == true then
							return false, "Water"
						elseif v_u_10(v27, p11.same, p12.apart) or v_u_10(v27, p11.things, p12.clear) then
							return false, "Crowded"
						elseif p11.sight == false then
							return false, "Blocked"
						else
							return true, nil
						end
					else
						local v33 = p11.normal
						if v33 == nil then
							return false, "Steep"
						else
							local v34
							if v33 == nil then
								v34 = false
							else
								local v35 = v33.x
								local v36 = v33.y
								local v37 = v33.z
								if v35 == v35 and (v36 == v36 and (v37 == v37 and (math.abs(v35) < (1 / 0) and math.abs(v36) < (1 / 0)))) then
									v34 = math.abs(v37) < (1 / 0)
								else
									v34 = false
								end
							end
							if v34 and v33.y >= v32 then
								if p11.water == true then
									return false, "Water"
								elseif v_u_10(v27, p11.same, p12.apart) or v_u_10(v27, p11.things, p12.clear) then
									return false, "Crowded"
								elseif p11.sight == false then
									return false, "Blocked"
								else
									return true, nil
								end
							else
								return false, "Steep"
							end
						end
					end
				else
					return false, "NoGround"
				end
			end
		else
			return false, "TooFar"
		end
	else
		return false, "TooFar"
	end
end
function v1.crossed(p38, p39, p40, p41, p42, p43, p44, p45, p46, p47, p48, p49) -- name: crossed
	local v50 = p41 - p38
	local v51 = p43 - p40
	local v52 = v50 * v50 + v51 * v51
	if v52 ~= v52 then
		return false
	end
	local v53
	if v52 > 1e-9 then
		local v54 = ((p44 - p38) * v50 + (p46 - p40) * v51) / v52
		v53 = math.clamp(v54, 0, 1)
	else
		v53 = 0
	end
	local v55 = p38 + v50 * v53
	local v56 = p40 + v51 * v53
	local v57 = p44 - v55
	local v58 = p46 - v56
	local v59 = v57 * v57 + v58 * v58
	local v60 = math.sqrt(v59)
	if v60 ~= v60 or p47 < v60 then
		return false
	end
	local v61 = p39 + (p42 - p39) * v53 - p45
	local v62
	if v61 == v61 and p48 <= v61 then
		v62 = v61 <= p49
	else
		v62 = false
	end
	return v62
end
function v1.segmentDistance(p63, p64, p65, p66, p67, p68, p69, p70, p71) -- name: segmentDistance
	local v72 = p69 - p66
	local v73 = p70 - p67
	local v74 = p71 - p68
	local v75 = v72 * v72 + v73 * v73 + v74 * v74
	local v76
	if v75 > 1e-9 then
		local v77 = ((p63 - p66) * v72 + (p64 - p67) * v73 + (p65 - p68) * v74) / v75
		v76 = math.clamp(v77, 0, 1)
	else
		v76 = 0
	end
	local v78 = p66 + v72 * v76 - p63
	local v79 = p67 + v73 * v76 - p64
	local v80 = p68 + v74 * v76 - p65
	local v81 = v78 * v78 + v79 * v79 + v80 * v80
	return math.sqrt(v81)
end
function v1.legSpot(p82, p83, p84, p85, p86, p87) -- name: legSpot
	local v88 = p84 * p84 + p85 * p85
	local v89 = math.sqrt(v88)
	local v90, v91
	if v89 < 1e-6 or v89 ~= v89 then
		v90 = nil
		v91 = nil
	else
		v90 = p84 / v89
		v91 = p85 / v89
	end
	if v90 == nil or v91 == nil then
		return p82, p83
	else
		return p82 - v91 * p86 - v90 * p87, p83 + v90 * p86 - v91 * p87
	end
end
function v1.trapKill(p92, p93, p94) -- name: trapKill
	local v95 = p92.by
	if v95 == nil or (v95 ~= v95 or v95 == 0) then
		return false
	end
	if p92.kind == "trap" then
		return true
	end
	if p93 == nil or p93.owner ~= v95 then
		return false
	end
	local v96 = p92.at
	local v97 = p94 ~= p94 and 0 or math.max(0, p94)
	local v98
	if v96 == v96 and p93.from <= v96 then
		v98 = v96 <= p93.untilT + v97
	else
		v98 = false
	end
	return v98
end
function v1.heldRoot(p99, p100, p101, p102, p103, p104) -- name: heldRoot
	local v105 = p101 * p101 + p102 * p102
	local v106 = math.sqrt(v105)
	local v107, v108
	if v106 < 1e-6 or v106 ~= v106 then
		v107 = nil
		v108 = nil
	else
		v107 = p101 / v106
		v108 = p102 / v106
	end
	if v107 == nil or v108 == nil then
		return p99, p100
	else
		return p99 + v108 * p103 + v107 * p104, p100 - v107 * p103 + v108 * p104
	end
end
return table.freeze(v1)