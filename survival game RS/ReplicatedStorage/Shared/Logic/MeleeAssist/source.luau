local v_u_1 = require("./HitCheck")
local v_u_72 = {
	["pick"] = function(p2, p3, p4, p5, p6, p7, p8, p9) -- name: pick
		local v10 = p4 + p5 + p7.extra
		local v11 = (1 / 0)
		local v12 = nil
		for v13, v14 in p6 do
			local v15
			if p9 == nil then
				v15 = false
			else
				v15 = v13 == p8
			end
			local v16
			if v15 then
				v16 = v10 + p9.extra
			else
				v16 = v10
			end
			local v17
			if v15 then
				v17 = p7.cone + p9.cone
			else
				v17 = p7.cone
			end
			local v18 = v14.x - p2.x
			local v19 = v14.y - p2.y
			local v20 = v14.z - p2.z
			local v21 = v18 * v18 + v19 * v19 + v20 * v20
			local v22 = math.sqrt(v21)
			if v22 ~= v22 or (v16 < v22 or (p7.up < v19 or v19 < -p7.down)) then
				continue
			end
			local v23 = p3.x
			local v24 = p3.z
			local v25 = v23 * v23 + v24 * v24
			local v26 = math.sqrt(v25)
			local v27 = v18 * v18 + v20 * v20
			local v28 = math.sqrt(v27)
			local v29
			if v28 < 0.0001 then
				v29 = 0
			elseif v26 < 0.0001 then
				v29 = nil
			else
				local v30 = (v23 * v18 + v24 * v20) / (v26 * v28)
				local v31 = math.clamp(v30, -1, 1)
				local v32 = math.acos(v31)
				v29 = math.deg(v32)
			end
			if v29 == nil or v17 < v29 then
				continue
			end
			local v33 = p7.cone
			local v34 = v22 * (1 + v29 / math.max(v33, 1))
			if v15 then
				local v35 = p9.stick
				v34 = v34 * math.clamp(v35, 0, 1)
			end
			if v34 >= v11 then
				continue
			end
			v12 = v13
			v11 = v34
		end
		return v12, v11
	end,
	["yields"] = function(p36, p37) -- name: yields
		if p36 == nil then
			return true
		elseif p36.body then
			return false
		else
			return not p36.works or p37 < p36.distance
		end
	end,
	["widest"] = function(p38, p39) -- name: widest
		local v40 = {}
		local v41 = p38.cone
		local v42 = p39.cone
		v40.cone = math.max(v41, v42)
		local v43 = p38.extra
		local v44 = p39.extra
		v40.extra = math.max(v43, v44)
		local v45 = p38.up
		local v46 = p39.up
		v40.up = math.max(v45, v46)
		local v47 = p38.down
		local v48 = p39.down
		v40.down = math.max(v47, v48)
		return v40
	end,
	["grace"] = function(p49, p50, p51, p52) -- name: grace
		local v53 = (p50 ~= p50 or p50 <= 0) and 0 or p50
		local v54 = p51 - p52 - v53
		local v55 = math.max(p49, 0)
		return math.clamp(v54, 0, v55)
	end,
	["along"] = function(p56, p57, p58) -- name: along
		local v59 = p57.x - p56.x
		local v60 = p57.y - p56.y
		local v61 = p57.z - p56.z
		local v62 = v59 * v59 + v60 * v60 + v61 * v61
		local v63 = math.sqrt(v62)
		return v63 >= 0.0001 and v63 == v63 and {
			["x"] = v59 / v63,
			["y"] = v60 / v63,
			["z"] = v61 / v63
		} or p58
	end,
	["claimLook"] = function(p_u_64, p65, p_u_66, p_u_67, p_u_68) -- name: claimLook
		-- upvalues: (copy) v_u_1, (copy) v_u_72
		local function v70(p69) -- name: takes
			-- upvalues: (ref) v_u_1, (copy) p_u_64, (copy) p_u_66, (copy) p_u_67, (copy) p_u_68
			return v_u_1.reach({
				["ox"] = nil,
				["oy"] = nil,
				["oz"] = nil,
				["lx"] = nil,
				["ly"] = nil,
				["lz"] = nil,
				["px"] = nil,
				["py"] = nil,
				["pz"] = nil,
				["reach"] = nil,
				["radius"] = nil,
				["slack"] = nil,
				["arc"] = nil,
				["aimDown"] = 0,
				["arcSlack"] = nil,
				["ox"] = p_u_64.x,
				["oy"] = p_u_64.y,
				["oz"] = p_u_64.z,
				["lx"] = p69.x,
				["ly"] = p69.y,
				["lz"] = p69.z,
				["px"] = p_u_66.x,
				["py"] = p_u_66.y,
				["pz"] = p_u_66.z,
				["reach"] = p_u_67.reach,
				["radius"] = p_u_67.radius,
				["slack"] = p_u_68.reachSlack,
				["arc"] = p_u_67.arc,
				["arcSlack"] = p_u_68.arcSlack
			})
		end
		if v70(p65) then
			return p65
		else
			local v71 = v_u_72.along(p_u_64, p_u_66, p65)
			if v70(v71) then
				return v71
			else
				return p65
			end
		end
	end
}
return v_u_72