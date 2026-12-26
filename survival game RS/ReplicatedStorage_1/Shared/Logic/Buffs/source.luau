require("../Types/Items")
local v_u_74 = {
	["KINDS"] = table.freeze({
		"haste",
		"regen",
		"guard",
		"shield",
		"cleanse"
	}),
	["CLEANSES"] = table.freeze({
		["burn"] = true,
		["poison"] = true,
		["bleed"] = true,
		["slow"] = true
	}),
	["of"] = function(p1) -- name: of
		local v_u_2 = {}
		if p1 == nil then
			return v_u_2
		end
		local function v9(p3, p4, p5) -- name: add
			-- upvalues: (copy) v_u_2
			local v6
			if p4 == p4 and p4 > (-1 / 0) then
				v6 = p4 < (1 / 0)
			else
				v6 = false
			end
			if v6 then
				local v7
				if p5 == p5 and p5 > (-1 / 0) then
					v7 = p5 < (1 / 0)
				else
					v7 = false
				end
				if v7 and (p4 > 0 and p5 > 0) then
					local v8 = v_u_2
					table.insert(v8, {
						["kind"] = p3,
						["strength"] = p4,
						["seconds"] = p5
					})
				end
			end
		end
		local v10 = p1.speed
		if v10 and v10.mult > 1 then
			v9("haste", v10.mult, v10.seconds)
		end
		local v11 = p1.regen
		if v11 then
			v9("regen", v11.perS, v11.seconds)
		end
		local v12 = p1.guard
		if v12 then
			local v13 = v12.reduce
			v9("guard", math.clamp(v13, 0, 0.9), v12.seconds)
		end
		local v14 = p1.shield
		if v14 then
			v9("shield", v14.amount, v14.seconds)
		end
		local v15 = p1.cleanse
		if v15 then
			local v16 = v15.seconds
			if true then
				local v17
				if v16 == v16 and v16 > (-1 / 0) then
					v17 = v16 < (1 / 0)
				else
					v17 = false
				end
				if v17 and v16 > 0 then
					table.insert(v_u_2, {
						["kind"] = "cleanse",
						["strength"] = 1,
						["seconds"] = nil,
						["seconds"] = v16
					})
				end
			end
		end
		return v_u_2
	end,
	["any"] = function(p18) -- name: any
		-- upvalues: (copy) v_u_74
		return #v_u_74.of(p18) > 0
	end,
	["chains"] = function(p19) -- name: chains
		-- upvalues: (copy) v_u_74
		for _, v20 in v_u_74.of(p19) do
			if v20.kind == "regen" then
				continue
			end
			return false
		end
		return true
	end,
	["live"] = function(p21, p22) -- name: live
		local v23
		if p21 == nil then
			v23 = false
		else
			v23 = p22 < p21.untilT
		end
		return v23
	end,
	["left"] = function(p24, p25) -- name: left
		if p24 == nil then
			return 0
		end
		local v26 = p24.untilT - p25
		return math.max(0, v26)
	end,
	["shieldLeft"] = function(p27, p28) -- name: shieldLeft
		if p27 == nil or p27.untilT <= p28 then
			return 0
		end
		local v29 = p27.untilT - p27.from
		if v29 <= 0 then
			return 0
		end
		local v30 = (p27.untilT - p28) / v29
		local v31 = math.clamp(v30, 0, 1)
		return p27.strength * v31
	end,
	["merge"] = function(p32, p33, p34) -- name: merge
		-- upvalues: (copy) v_u_74
		local v35 = p33.seconds
		local v36 = p34 + math.max(0, v35)
		if p32 == nil or p32.untilT <= p34 then
			return {
				["strength"] = p33.strength,
				["from"] = p34,
				["untilT"] = v36
			}
		elseif p33.kind == "shield" then
			local v37 = {}
			local v38 = v_u_74.shieldLeft(p32, p34)
			local v39 = p33.strength
			v37.strength = math.max(v38, v39)
			v37.from = p34
			local v40 = p32.untilT
			v37.untilT = math.max(v40, v36)
			return v37
		else
			local v41 = {}
			local v42 = p32.strength
			local v43 = p33.strength
			v41.strength = math.max(v42, v43)
			v41.from = p32.from
			local v44 = p32.untilT
			v41.untilT = math.max(v44, v36)
			return v41
		end
	end,
	["covers"] = function(p45) -- name: covers
		return p45 ~= "pit"
	end,
	["guardMult"] = function(p46, p47, p48) -- name: guardMult
		-- upvalues: (copy) v_u_74
		if not (v_u_74.live(p46, p47) and v_u_74.covers(p48)) then
			return 1
		end
		local v49 = p46.strength
		return 1 - math.clamp(v49, 0, 0.9)
	end,
	["absorb"] = function(p50, p51, p52) -- name: absorb
		-- upvalues: (copy) v_u_74
		local v53 = v_u_74.shieldLeft(p50, p52)
		if v53 > 0 then
			local v54
			if p51 == p51 and p51 > (-1 / 0) then
				v54 = p51 < (1 / 0)
			else
				v54 = false
			end
			if v54 and p51 > 0 then
				local v55 = math.min(v53, p51)
				local v56 = v53 - v55
				if v56 <= 1e-6 then
					return nil, v55
				else
					return {
						["strength"] = v56,
						["from"] = p52,
						["untilT"] = p50.untilT
					}, v55
				end
			end
		end
		if v53 <= 0 then
			p50 = nil
		end
		return p50, 0
	end,
	["fromShieldAttributes"] = function(p57, p58, p59) -- name: fromShieldAttributes
		if type(p57) ~= "number" or (type(p58) ~= "number" or type(p59) ~= "number") then
			return nil
		end
		local v60
		if p57 == p57 and p57 > (-1 / 0) then
			v60 = p57 < (1 / 0)
		else
			v60 = false
		end
		if v60 then
			local v61
			if p58 == p58 and p58 > (-1 / 0) then
				v61 = p58 < (1 / 0)
			else
				v61 = false
			end
			if v61 then
				local v62
				if p59 == p59 and p59 > (-1 / 0) then
					v62 = p59 < (1 / 0)
				else
					v62 = false
				end
				if v62 and (p57 > 0 and p59 > p58) then
					return {
						["strength"] = p57,
						["from"] = p58,
						["untilT"] = p59
					}
				end
			end
		end
		return nil
	end,
	["chipText"] = function(p63, p64) -- name: chipText
		local v65 = p63 - p64
		local v66
		if v65 == v65 and v65 > (-1 / 0) then
			v66 = v65 < (1 / 0)
		else
			v66 = false
		end
		if not v66 or v65 <= 0 then
			return ""
		end
		local v67 = v65 - 1e-6
		local v68 = math.ceil(v67)
		return tostring(v68)
	end,
	["share"] = function(p69, p70, p71) -- name: share
		if p70 > 0 then
			local v72
			if p69 == p69 and p69 > (-1 / 0) then
				v72 = p69 < (1 / 0)
			else
				v72 = false
			end
			if v72 then
				local v73 = (p69 - p71) / p70
				return math.clamp(v73, 0, 1)
			end
		end
		return 0
	end
}
return table.freeze(v_u_74)