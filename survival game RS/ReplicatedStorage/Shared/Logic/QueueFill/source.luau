local v_u_1 = require("../Config/Lobby")
local v_u_2 = require("./Hash")
local v_u_3 = require("./Rng")
local v_u_62 = {
	["seed"] = function(p4, p5) -- name: seed
		-- upvalues: (copy) v_u_2
		local v6
		if p4 == p4 and p4 ~= (1 / 0) then
			v6 = p4 ~= (-1 / 0)
		else
			v6 = false
		end
		local v7
		if v6 then
			local v8 = math.abs(p4) * 1000 + 0.5
			v7 = math.floor(v8) % 4294967296
		else
			v7 = 0
		end
		local v9
		if p5 == p5 and p5 ~= (1 / 0) then
			v9 = p5 ~= (-1 / 0)
		else
			v9 = false
		end
		local v10
		if v9 then
			local v11 = math.abs(p5) * 1000 + 0.5
			v10 = math.floor(v11) % 4294967296
		else
			v10 = 0
		end
		return v_u_2.fmix(v_u_2.step(v_u_2.step(5370138, v7), v10))
	end,
	["plan"] = function(p12, p13, p14, p15, p16, p17) -- name: plan
		-- upvalues: (copy) v_u_1, (copy) v_u_3
		local v18 = p16 or v_u_1.fill
		local v19 = v_u_3.new(p15)
		local v20
		if p12 == p12 and (p12 ~= (1 / 0) and p12 ~= (-1 / 0)) then
			local v21 = math.floor(p12)
			v20 = math.max(0, v21)
		else
			v20 = 0
		end
		local v22 = v19:int(v18.start[1], v18.start[2])
		local v23 = p17 or 0
		local v24
		if v23 == v23 and (v23 ~= (1 / 0) and v23 ~= (-1 / 0)) then
			local v25 = math.floor(v23)
			v24 = math.max(0, v25)
		else
			v24 = 0
		end
		local v26 = math.max(v22, v24)
		local v27 = math.min(v20, v26)
		local v28 = p14 - v19:range(v18.leadS[1], v18.leadS[2])
		local v29 = math.max(p13, v28)
		local v30 = v20 - v27
		local v31 = {}
		local v32 = 0
		while #v31 < v30 do
			local v33 = v30 - #v31
			local v34 = v18.burst
			for v35 = 1, math.min(v33, v19:weighted(v34)) do
				local v36
				if v35 == 1 then
					v36 = v19:range(v18.pause[1], v18.pause[2])
				else
					v36 = v19:range(v18.within[1], v18.within[2])
				end
				v32 = v32 + math.max(v36, 1e-6)
				table.insert(v31, v32)
			end
		end
		local v37 = v29 - p13
		local v38 = #v31
		local v39 = table.create(v38)
		for v40, v41 in v31 do
			local v42
			if v40 == #v31 then
				v42 = v29
			else
				v42 = p13 + v37 * (v41 / v32)
			end
			v39[v40] = v42
		end
		return {
			["start"] = v27,
			["times"] = v39
		}
	end,
	["shown"] = function(p43, p44, p45, p46, p47, p48, p49, p50) -- name: shown
		-- upvalues: (copy) v_u_62
		local v51
		if p44 == p44 and (p44 ~= (1 / 0) and p44 ~= (-1 / 0)) then
			local v52 = math.floor(p44)
			v51 = math.max(0, v52)
		else
			v51 = 0
		end
		local v53
		if p43 == p43 and (p43 ~= (1 / 0) and p43 ~= (-1 / 0)) then
			local v54 = math.floor(p43)
			v53 = math.max(0, v54)
		else
			v53 = 0
		end
		local v55
		if p45 == p45 and p45 ~= (1 / 0) then
			v55 = p45 ~= (-1 / 0)
		else
			v55 = false
		end
		if v55 then
			local v56
			if p46 == p46 and p46 ~= (1 / 0) then
				v56 = p46 ~= (-1 / 0)
			else
				v56 = false
			end
			if v56 then
				local v57
				if p47 == p47 and p47 ~= (1 / 0) then
					v57 = p47 ~= (-1 / 0)
				else
					v57 = false
				end
				if v57 then
					local v58 = v_u_62.plan(v51, p45, p46, p48, p49, p50)
					local v59 = v58.start
					for _, v60 in v58.times do
						if p47 < v60 then
							break
						end
						v59 = v59 + 1
					end
					local v61 = math.max(v53, v59)
					return math.min(v51, v61)
				end
			end
		end
		return math.min(v51, v53)
	end
}
return v_u_62