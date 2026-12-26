local v_u_1 = require("../Config/Cards")
local v_u_2 = {
	["steps"] = table.freeze({
		"shown",
		"opened",
		"equipped",
		"replayed"
	})
}
local v_u_3 = v_u_1.firstMatchTest.words
function v_u_2.eligible(p4, p5, p6, p7) -- name: eligible
	if p4 ~= "cards" or (p7 ~= true or (type(p5) ~= "table" or type(p6) ~= "table")) then
		return false
	end
	if p5.first ~= false then
		return false
	end
	local v8 = p6.games
	local v9
	if type(v8) == "number" then
		v9 = v8 == 0
	else
		v9 = false
	end
	return v9
end
function v_u_2.arm(p10) -- name: arm
	return p10 == true and "B" or "A"
end
function v_u_2.devArm(p11) -- name: devArm
	if type(p11) == "string" then
		local v12 = string.upper(p11)
		if v12 == "A" or v12 == "B" then
			return v12
		else
			return nil
		end
	else
		return nil
	end
end
function v_u_2.withholds(p13, p14) -- name: withholds
	local v15
	if p13 == "B" then
		v15 = not p14
	else
		v15 = false
	end
	return v15
end
function v_u_2.reads(p_u_16) -- name: reads
	-- upvalues: (copy) v_u_2
	local v_u_17 = {}
	local v_u_18 = {}
	local v_u_19 = {}
	local function v_u_41(p20, p21) -- name: read
		-- upvalues: (copy) v_u_19, (copy) v_u_17, (copy) p_u_16, (copy) v_u_18, (ref) v_u_2
		for v22 = 1, 2 do
			local v23
			if v_u_19[p20] == p21 then
				v23 = v_u_17[p20] == "reading"
			else
				v23 = false
			end
			if not v23 then
				return
			end
			if not p_u_16.wanted(p20) then
				local v24
				if v_u_19[p20] == p21 then
					v24 = v_u_17[p20] == "reading"
				else
					v24 = false
				end
				if v24 then
					v_u_17[p20] = "dropped"
					v_u_18[p20] = "A"
					local _ = p_u_16.ended
				end
			end
			local v25 = p_u_16.fetch
			local v26, v27 = pcall(v25, p20)
			local v28
			if v_u_19[p20] == p21 then
				v28 = v_u_17[p20] == "reading"
			else
				v28 = false
			end
			if not v28 then
				return
			end
			if v26 then
				if not p_u_16.wanted(p20) then
					local v29
					if v_u_19[p20] == p21 then
						v29 = v_u_17[p20] == "reading"
					else
						v29 = false
					end
					if v29 then
						v_u_17[p20] = "dropped"
						v_u_18[p20] = "A"
						local _ = p_u_16.ended
					end
				end
				local v30 = p_u_16.value
				local v31
				v31, v27 = pcall(v30, v27)
				if v31 then
					local v32 = v_u_2.arm(v27)
					local v33
					if v_u_19[p20] == p21 then
						v33 = v_u_17[p20] == "reading"
					else
						v33 = false
					end
					if v33 then
						v_u_17[p20] = "answered"
						v_u_18[p20] = v32
						local v34 = p_u_16.ended
						if v34 then
							v34(p20)
						end
					end
				end
			end
			if v22 == 1 then
				local v35 = ("the first-match crate\'s config did not load (%*): one retry in %* s"):format(v27, p_u_16.retryS)
				local v36 = p_u_16.log
				if v36 then
					v36(v35)
				end
				p_u_16.wait(p_u_16.retryS)
			else
				local v37 = ("the first-match crate\'s config did not load again (%*): arm A, not enrolled"):format(v27)
				local v38 = p_u_16.log
				if v38 then
					v38(v37)
				end
				local v39
				if v_u_19[p20] == p21 then
					v39 = v_u_17[p20] == "reading"
				else
					v39 = false
				end
				if not v39 then
					continue
				end
				v_u_17[p20] = "failed"
				v_u_18[p20] = "A"
				local v40 = p_u_16.ended
				if not v40 then
					continue
				end
				v40(p20)
			end
		end
	end
	return {
		["begin"] = function(p_u_42) -- name: begin
			-- upvalues: (copy) v_u_17, (copy) v_u_19, (copy) p_u_16, (copy) v_u_41
			if v_u_17[p_u_42] == nil then
				local v_u_43 = {}
				v_u_19[p_u_42] = v_u_43
				v_u_17[p_u_42] = "reading"
				p_u_16.spawn(function()
					-- upvalues: (ref) v_u_41, (copy) p_u_42, (copy) v_u_43
					v_u_41(p_u_42, v_u_43)
				end)
			end
		end,
		["state"] = function(p44) -- name: state
			-- upvalues: (copy) v_u_17
			return v_u_17[p44]
		end,
		["arm"] = function(p45) -- name: arm
			-- upvalues: (copy) v_u_18
			return v_u_18[p45]
		end,
		["enrolled"] = function(p46) -- name: enrolled
			-- upvalues: (copy) v_u_17
			return v_u_17[p46] == "answered"
		end,
		["remove"] = function(p47) -- name: remove
			-- upvalues: (copy) v_u_17, (copy) v_u_18, (copy) v_u_19
			v_u_17[p47] = nil
			v_u_18[p47] = nil
			v_u_19[p47] = nil
		end
	}
end
function v_u_2.equipTarget(p48, p49) -- name: equipTarget
	-- upvalues: (copy) v_u_1
	local v50 = p49 or v_u_1.firstChest.role
	if type(p48) ~= "table" then
		return nil
	end
	for _, v51 in p48 do
		if type(v51) ~= "string" or (v51 == v50 or v51 == "") then
			continue
		end
		return v51
	end
	return nil
end
function v_u_2.equipKey(p52, p53) -- name: equipKey
	-- upvalues: (copy) v_u_3
	return p53 == p52 and {
		["text"] = nil,
		["enabled"] = false,
		["equipped"] = true,
		["text"] = v_u_3.equipped
	} or {
		["text"] = nil,
		["enabled"] = true,
		["equipped"] = false,
		["text"] = v_u_3.equip
	}
end
function v_u_2.summary(p54) -- name: summary
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v55 = {}
	if p54.more > 0 then
		local v56 = {
			["name"] = "NextKey",
			["text"] = nil,
			["primary"] = nil,
			["enabled"] = true,
			["text"] = p54.next or "OPEN NEXT",
			["primary"] = not p54.again
		}
		table.insert(v55, v56)
	end
	local v57 = p54.target
	if v57 then
		local v58 = v_u_2.equipKey(v57, p54.equipped)
		local v59 = {
			["name"] = "EquipKey",
			["text"] = nil,
			["primary"] = false,
			["enabled"] = nil,
			["text"] = v58.text,
			["enabled"] = v58.enabled
		}
		table.insert(v55, v59)
	end
	local v60 = {
		["name"] = "DoneKey",
		["text"] = nil,
		["primary"] = nil,
		["enabled"] = true,
		["text"] = p54.done
	}
	local v61 = not p54.again
	if v61 then
		v61 = p54.more == 0
	end
	v60.primary = v61
	table.insert(v55, v60)
	if p54.again then
		local v62 = {
			["name"] = "AgainKey",
			["text"] = nil,
			["primary"] = true,
			["enabled"] = true,
			["text"] = v_u_3.again
		}
		table.insert(v55, v62)
	end
	local v_u_63 = p54.name
	local v64
	if v57 and (v_u_63 and v_u_63 ~= "") then
		v64 = string.gsub(v_u_3.unlocked, "{NAME}", function()
			-- upvalues: (copy) v_u_63
			return string.upper(v_u_63)
		end)
	else
		v64 = nil
	end
	return {
		["sub"] = v64,
		["keys"] = v55
	}
end
return v_u_2