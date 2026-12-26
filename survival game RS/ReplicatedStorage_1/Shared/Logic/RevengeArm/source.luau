local v_u_48 = {
	["arm"] = function(p1) -- name: arm
		return p1 == true and "B" or "A"
	end,
	["spender"] = function(p2, p3) -- name: spender
		if p2 == true then
			return p3 == "Active" and "yes" or (p3 == "OtherPayer" and "no" or nil)
		else
			return nil
		end
	end,
	["withholds"] = function(p4, p5, p6) -- name: withholds
		local v7
		if p4 == "B" and p5 ~= "yes" then
			v7 = not p6
		else
			v7 = false
		end
		return v7
	end,
	["devArm"] = function(p8) -- name: devArm
		if type(p8) == "string" then
			local v9 = string.upper(p8)
			if v9 == "A" or v9 == "B" then
				return v9
			else
				return nil
			end
		else
			return nil
		end
	end,
	["devSpender"] = function(p10) -- name: devSpender
		if p10 == true then
			return "yes"
		elseif p10 == false then
			return "no"
		elseif p10 == "yes" or (p10 == "no" or p10 == "unknown") then
			return p10
		else
			return nil
		end
	end,
	["cache"] = function(p_u_11) -- name: cache
		-- upvalues: (copy) v_u_48
		local v_u_12 = {}
		local v_u_13 = {}
		local v_u_14 = {}
		local function v_u_26(p15, p16) -- name: readArm
			-- upvalues: (copy) v_u_14, (copy) p_u_11, (copy) v_u_12, (ref) v_u_48
			for v17 = 1, 2 do
				local v18
				if v_u_14[p15] == p16 then
					v18 = p_u_11.present(p15)
				else
					v18 = false
				end
				if not v18 then
					return
				end
				local v19 = p_u_11.readArm
				local v20, v21 = pcall(v19, p15)
				if v_u_14[p15] ~= p16 then
					return
				end
				if v20 then
					v_u_12[p15] = v_u_48.arm(v21)
					return
				end
				if v17 == 1 then
					local v22 = ("the experiment\'s config did not load (%*): one retry in %* s"):format(v21, p_u_11.retryS)
					local v23 = p_u_11.log
					if v23 then
						v23(v22)
					end
					p_u_11.wait(p_u_11.retryS)
				else
					local v24 = ("the experiment\'s config did not load again (%*): arm A this session"):format(v21)
					local v25 = p_u_11.log
					if v25 then
						v25(v24)
					end
					v_u_12[p15] = "A"
				end
			end
		end
		local function v_u_41(p27, p28) -- name: readSpender
			-- upvalues: (copy) v_u_14, (copy) p_u_11, (ref) v_u_48, (copy) v_u_13
			for v29 = 1, 2 do
				local v30
				if v_u_14[p27] == p28 then
					v30 = p_u_11.present(p27)
				else
					v30 = false
				end
				if not v30 then
					return
				end
				local v31 = p_u_11.readSpender
				local v32, v33, v34 = pcall(v31, p27)
				if v_u_14[p27] ~= p28 then
					return
				end
				local v35
				if v32 then
					v35 = v_u_48.spender(v33, v34)
				else
					v35 = nil
				end
				if v35 then
					v_u_13[p27] = v35
					return
				end
				local v36 = v32 and "no data" or tostring(v33)
				if v29 == 1 then
					local v37 = ("a player segment read held nothing (%*): one retry in %* s"):format(v36, p_u_11.retryS)
					local v38 = p_u_11.log
					if v38 then
						v38(v37)
					end
					p_u_11.wait(p_u_11.retryS)
				else
					local v39 = ("a player segment read held nothing again (%*): unknown this session"):format(v36)
					local v40 = p_u_11.log
					if v40 then
						v40(v39)
					end
					v_u_13[p27] = "unknown"
				end
			end
		end
		return {
			["add"] = function(p_u_42) -- name: add
				-- upvalues: (copy) v_u_14, (copy) v_u_12, (copy) v_u_13, (copy) p_u_11, (copy) v_u_26, (copy) v_u_41
				if v_u_14[p_u_42] == nil and (v_u_12[p_u_42] == nil or v_u_13[p_u_42] == nil) then
					local v_u_43 = {}
					v_u_14[p_u_42] = v_u_43
					local v_u_44 = 2
					p_u_11.spawn(function()
						-- upvalues: (ref) v_u_26, (copy) p_u_42, (copy) v_u_43, (ref) v_u_44, (ref) v_u_14
						v_u_26(p_u_42, v_u_43)
						v_u_44 = v_u_44 - 1
						if v_u_44 == 0 and v_u_14[p_u_42] == v_u_43 then
							v_u_14[p_u_42] = nil
						end
					end)
					p_u_11.spawn(function()
						-- upvalues: (ref) v_u_41, (copy) p_u_42, (copy) v_u_43, (ref) v_u_44, (ref) v_u_14
						v_u_41(p_u_42, v_u_43)
						v_u_44 = v_u_44 - 1
						if v_u_44 == 0 and v_u_14[p_u_42] == v_u_43 then
							v_u_14[p_u_42] = nil
						end
					end)
				end
			end,
			["remove"] = function(p45) -- name: remove
				-- upvalues: (copy) v_u_12, (copy) v_u_13, (copy) v_u_14
				v_u_12[p45] = nil
				v_u_13[p45] = nil
				v_u_14[p45] = nil
			end,
			["arm"] = function(p46) -- name: arm
				-- upvalues: (copy) v_u_12
				return v_u_12[p46]
			end,
			["spender"] = function(p47) -- name: spender
				-- upvalues: (copy) v_u_13
				return v_u_13[p47]
			end
		}
	end
}
return v_u_48