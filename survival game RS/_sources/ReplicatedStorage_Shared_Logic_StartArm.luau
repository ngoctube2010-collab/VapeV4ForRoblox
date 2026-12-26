require("./Bracket")
require("./BracketDevice")
local v_u_80 = {
	["eligible"] = function(p1, p2, p3, p4, p5) -- name: eligible
		-- upvalues: (copy) v_u_80
		local v6
		if p1 == "computer" then
			v6 = v_u_80.fresh(p2, p3, p4, p5)
		else
			v6 = false
		end
		return v6
	end,
	["fresh"] = function(p7, p8, p9, p10) -- name: fresh
		if p7 == nil or (p7.start ~= nil or (p8 ~= true or p10 ~= true)) then
			return false
		end
		if type(p9) ~= "table" then
			return false
		end
		local v11 = p9.games
		local v12
		if type(v11) == "number" then
			v12 = v11 == 0
		else
			v12 = false
		end
		return v12
	end,
	["tier"] = function(p13, p14, p15) -- name: tier
		if p13 == true then
			return p14
		else
			return p15
		end
	end,
	["devValue"] = function(p16) -- name: devValue
		if type(p16) == "boolean" then
			return p16
		else
			return nil
		end
	end,
	["decide"] = function(p17, p18, p19, p20, p21) -- name: decide
		-- upvalues: (copy) v_u_80
		if p19 == nil then
			if p17 == "answered" then
				local v22 = v_u_80.tier(p18, p20, p21)
				if p18 == true then
					return v22, "variant"
				else
					return v22, "control"
				end
			elseif p17 == "failed" or p17 == "dropped" then
				return p21, "fallback"
			else
				return nil, nil
			end
		else
			return v_u_80.tier(p19, p20, p21), "studio"
		end
	end,
	["apply"] = function(p23, p24, p25) -- name: apply
		if p23.start ~= nil then
			return nil, false
		end
		if p23.tier ~= nil then
			p24 = p23.tier
		end
		if p24 == nil then
			return nil, false
		end
		local v26 = math.floor(p25)
		local v27 = math.clamp(v26, 1, 3)
		local v28 = math.max(p24, v27)
		local v29
		if p23.tier == nil then
			v29 = false
		else
			v29 = p23.tier < v28
		end
		if p23.tier == nil or v29 then
			p23.poor = 0
		end
		p23.tier = v28
		p23.start = "seeded"
		return "seeded", v29
	end,
	["arm"] = function(p30, p31, p32) -- name: arm
		if p32 == nil then
			if p30 == "answered" then
				return p31 == true
			elseif p30 == "failed" or p30 == "dropped" then
				return false
			else
				return nil
			end
		else
			return p32
		end
	end,
	["place"] = function(p33, p34, p35) -- name: place
		if p33.start ~= nil or p33.tier == nil and p34 == nil then
			return nil
		end
		p33.tier = p35
		p33.poor = 0
		p33.start = "seeded"
		return "seeded"
	end,
	["reads"] = function(p_u_36) -- name: reads
		local v_u_37 = {}
		local v_u_38 = {}
		local v_u_39 = {}
		local v_u_40 = {}
		local v_u_41 = p_u_36.label or "the rookie start"
		local function v_u_64(p42, p43) -- name: read
			-- upvalues: (copy) v_u_39, (copy) v_u_37, (copy) p_u_36, (copy) v_u_38, (copy) v_u_41
			for v44 = 1, 2 do
				local v45
				if v_u_39[p42] == p43 then
					v45 = v_u_37[p42] == "reading"
				else
					v45 = false
				end
				if not v45 then
					return
				end
				if not p_u_36.wanted(p42) then
					local v46
					if v_u_39[p42] == p43 then
						v46 = v_u_37[p42] == "reading"
					else
						v46 = false
					end
					if v46 then
						v_u_37[p42] = "dropped"
						v_u_38[p42] = nil
						local v47 = p_u_36.ended
						if v47 then
							v47(p42)
						end
					end
				end
				local v48 = p_u_36.fetch
				local v49, v50 = pcall(v48, p42)
				local v51
				if v_u_39[p42] == p43 then
					v51 = v_u_37[p42] == "reading"
				else
					v51 = false
				end
				if not v51 then
					return
				end
				if v49 then
					if not p_u_36.wanted(p42) then
						local v52
						if v_u_39[p42] == p43 then
							v52 = v_u_37[p42] == "reading"
						else
							v52 = false
						end
						if v52 then
							v_u_37[p42] = "dropped"
							v_u_38[p42] = nil
							local v53 = p_u_36.ended
							if v53 then
								v53(p42)
							end
						end
					end
					local v54 = p_u_36.value
					local v55
					v55, v50 = pcall(v54, v50)
					if v55 then
						local v56
						if v_u_39[p42] == p43 then
							v56 = v_u_37[p42] == "reading"
						else
							v56 = false
						end
						if v56 then
							v_u_37[p42] = "answered"
							v_u_38[p42] = v50
							local v57 = p_u_36.ended
							if v57 then
								v57(p42)
							end
						end
					end
				end
				if v44 == 1 then
					local v58 = ("%*\'s config did not load (%*): one retry in %* s"):format(v_u_41, v50, p_u_36.retryS)
					local v59 = p_u_36.log
					if v59 then
						v59(v58)
					end
					p_u_36.wait(p_u_36.retryS)
				else
					local v60 = ("%*\'s config did not load again (%*): control, not enrolled"):format(v_u_41, v50)
					local v61 = p_u_36.log
					if v61 then
						v61(v60)
					end
					local v62
					if v_u_39[p42] == p43 then
						v62 = v_u_37[p42] == "reading"
					else
						v62 = false
					end
					if not v62 then
						continue
					end
					v_u_37[p42] = "failed"
					v_u_38[p42] = nil
					local v63 = p_u_36.ended
					if not v63 then
						continue
					end
					v63(p42)
				end
			end
		end
		return {
			["begin"] = function(p_u_65) -- name: begin
				-- upvalues: (copy) v_u_37, (copy) v_u_39, (copy) v_u_40, (copy) p_u_36, (copy) v_u_64
				if v_u_37[p_u_65] == nil then
					local v_u_66 = {}
					v_u_39[p_u_65] = v_u_66
					v_u_40[p_u_65] = p_u_36.now()
					v_u_37[p_u_65] = "reading"
					p_u_36.spawn(function()
						-- upvalues: (ref) v_u_64, (copy) p_u_65, (copy) v_u_66
						v_u_64(p_u_65, v_u_66)
					end)
				end
			end,
			["state"] = function(p67) -- name: state
				-- upvalues: (copy) v_u_37
				return v_u_37[p67]
			end,
			["value"] = function(p68) -- name: value
				-- upvalues: (copy) v_u_38
				return v_u_38[p68]
			end,
			["await"] = function(p69, p70) -- name: await
				-- upvalues: (copy) v_u_40, (copy) p_u_36, (copy) v_u_37
				local v71 = (v_u_40[p69] or p_u_36.now()) + math.max(0, p70)
				local v72 = p_u_36.pollS
				local v73 = math.max(v72, 0.01)
				while v_u_37[p69] == "reading" and p_u_36.now() < v71 do
					local v74 = p_u_36.wait
					local v75 = v71 - p_u_36.now()
					v74((math.min(v73, v75)))
				end
				return v_u_37[p69]
			end,
			["drop"] = function(p76) -- name: drop
				-- upvalues: (copy) v_u_37, (copy) v_u_41, (copy) p_u_36
				if v_u_37[p76] == "reading" then
					v_u_37[p76] = "dropped"
					local v77 = ("%*\'s config did not answer in time: control, not enrolled"):format(v_u_41)
					local v78 = p_u_36.log
					if v78 then
						v78(v77)
					end
				end
			end,
			["remove"] = function(p79) -- name: remove
				-- upvalues: (copy) v_u_37, (copy) v_u_38, (copy) v_u_39, (copy) v_u_40
				v_u_37[p79] = nil
				v_u_38[p79] = nil
				v_u_39[p79] = nil
				v_u_40[p79] = nil
			end
		}
	end
}
return v_u_80