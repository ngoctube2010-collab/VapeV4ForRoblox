local v_u_1 = require("./Requeue")
return {
	["new"] = function(p_u_2, p_u_3) -- name: new
		-- upvalues: (copy) v_u_1
		local v_u_4 = {}
		local v_u_5 = {}
		for _, v6 in p_u_3.entryStates do
			v_u_4[v6] = true
		end
		local v_u_7 = p_u_3.windowS
		local v_u_8 = p_u_3.store
		local v_u_9 = {}
		local v_u_10 = {}
		local v_u_11 = {}
		local v_u_12 = {}
		local v_u_13 = {}
		local v_u_14 = false
		local v_u_15 = false
		local v_u_16 = false
		local v_u_17 = {}
		local v_u_18 = {
			["finishes"] = 0,
			["requeues"] = 0,
			["flushes"] = 0,
			["failures"] = 0,
			["dropped"] = 0
		}
		local function v_u_28(p_u_19, p20) -- name: chain
			-- upvalues: (copy) v_u_12, (copy) p_u_2
			local v21 = v_u_12[p_u_19]
			if v21 then
				table.insert(v21, p20)
			else
				local v_u_22 = { p20 }
				v_u_12[p_u_19] = v_u_22
				p_u_2.spawn(function()
					-- upvalues: (copy) v_u_22, (copy) p_u_19, (ref) p_u_2, (ref) v_u_12
					while #v_u_22 > 0 do
						local v23 = table.remove(v_u_22, 1)
						local v24, v25 = pcall(v23)
						if v24 then
							continue
						end
						local v26 = ("requeue store work for %* failed: %*"):format(p_u_19, v25)
						local v27 = p_u_2.report
						if not v27 then
							continue
						end
						pcall(v27, "warn", v26)
					end
					if v_u_12[p_u_19] == v_u_22 then
						v_u_12[p_u_19] = nil
					end
				end)
			end
		end
		local function v_u_39(p29, p30, p31, p32, p33) -- name: bump
			-- upvalues: (ref) v_u_1, (copy) p_u_2, (ref) v_u_13
			local v34, v35 = v_u_1.cellKeys(p29, p30, p31)
			local v36 = p_u_2.now()
			for _, v37 in { v34, v35 } do
				local v38 = v_u_13[v37]
				if v38 == nil then
					v38 = {
						["f"] = 0,
						["r"] = 0,
						["since"] = nil,
						["since"] = v36
					}
					v_u_13[v37] = v38
				end
				v38.f = v38.f + p32
				v38.r = v38.r + p33
			end
		end
		local function v_u_49(p40, p41, p42, p43) -- name: hit
			-- upvalues: (copy) v_u_39, (copy) v_u_18, (copy) p_u_2
			v_u_39(p41.at, p41.lane, p41.bucket, 0, 1)
			local v44 = v_u_18
			v44.requeues = v44.requeues + 1
			local v45 = p_u_2.hit
			if v45 then
				local v46 = p43 - p41.at
				local v47 = math.max(0, v46)
				local v48 = {
					["lane"] = p41.lane,
					["bucket"] = p41.bucket,
					["at"] = p41.at,
					["seconds"] = v47
				}
				pcall(v45, p40, v48, p42)
			end
		end
		function v_u_5.finished(p_u_50, p51, p52, p53) -- name: finished
			-- upvalues: (ref) v_u_16, (copy) p_u_2, (copy) v_u_39, (copy) v_u_18, (copy) v_u_9, (copy) v_u_10, (copy) p_u_3, (copy) v_u_49, (copy) v_u_8, (copy) v_u_7, (copy) v_u_28
			if p_u_50 <= 0 or v_u_16 then
				return
			else
				local v54 = p_u_2.now()
				v_u_39(p53, p51, p52, 1, 0)
				local v55 = v_u_18
				v55.finishes = v55.finishes + 1
				local v56 = {
					["lane"] = nil,
					["bucket"] = nil,
					["at"] = nil,
					["consumed"] = false,
					["lane"] = p51,
					["bucket"] = p52,
					["at"] = p53
				}
				v_u_9[p_u_50] = v56
				local v57 = v_u_10[p_u_50]
				v_u_10[p_u_50] = nil
				if v57 and (not v57.used and v54 - v57.at <= p_u_3.earlyS) then
					v57.used = true
					v56.consumed = true
					v_u_49(p_u_50, v56, v57.via, v54)
				end
				local v_u_58 = p_u_2.marks
				if v_u_58 ~= nil then
					local v_u_59 = {
						["l"] = p51,
						["b"] = p52,
						["at"] = p53,
						["c"] = v56.consumed and 1 or nil
					}
					local v_u_60
					if v56.consumed then
						v_u_60 = v_u_8.consumedS
					else
						local v61 = v_u_7 - (v54 - p53)
						v_u_60 = math.max(1, v61) + v_u_8.markGraceS
					end
					v_u_28(p_u_50, function()
						-- upvalues: (copy) v_u_58, (copy) p_u_50, (ref) v_u_8, (copy) v_u_59, (copy) v_u_60
						local v62 = p_u_50
						v_u_58:SetAsync(("%*%*"):format(v_u_8.markPrefix, v62), v_u_59, v_u_60)
					end)
				end
			end
		end
		function v_u_5.queued(p_u_63, p64, p_u_65) -- name: queued
			-- upvalues: (ref) v_u_16, (copy) v_u_4, (copy) v_u_11, (copy) p_u_2, (copy) v_u_9, (copy) v_u_7, (copy) v_u_49, (copy) v_u_28, (copy) v_u_8, (copy) v_u_10, (ref) v_u_1
			if p_u_63 <= 0 or v_u_16 then
				return
			elseif v_u_4[p64] then
				if v_u_11[p_u_63] then
					return
				else
					v_u_11[p_u_63] = true
					local v66 = p_u_2.now()
					local v67 = v_u_9[p_u_63]
					if v67 and (not v67.consumed and v66 - v67.at <= v_u_7) then
						v67.consumed = true
						v_u_49(p_u_63, v67, p_u_65, v66)
						local v_u_68 = p_u_2.marks
						if v_u_68 ~= nil then
							v_u_28(p_u_63, function()
								-- upvalues: (copy) v_u_68, (copy) p_u_63, (ref) v_u_8
								local v69 = p_u_63
								v_u_68:UpdateAsync(("%*%*"):format(v_u_8.markPrefix, v69), function(p70)
									if type(p70) ~= "table" or p70.c == 1 then
										return nil
									end
									local v71 = table.clone(p70)
									v71.c = 1
									return v71
								end, v_u_8.consumedS)
							end)
						end
					else
						local v_u_72 = {
							["at"] = nil,
							["via"] = nil,
							["used"] = false,
							["at"] = v66,
							["via"] = p_u_65
						}
						v_u_10[p_u_63] = v_u_72
						local v_u_73 = p_u_2.marks
						if v_u_73 ~= nil then
							v_u_28(p_u_63, function()
								-- upvalues: (ref) p_u_2, (copy) v_u_73, (copy) p_u_63, (ref) v_u_8, (ref) v_u_1, (ref) v_u_7, (copy) v_u_72, (ref) v_u_10, (ref) v_u_49, (copy) p_u_65
								local v_u_74 = p_u_2.now()
								local v_u_75 = nil
								local v76 = p_u_63
								v_u_73:UpdateAsync(("%*%*"):format(v_u_8.markPrefix, v76), function(p77)
									-- upvalues: (ref) v_u_75, (ref) v_u_1, (copy) v_u_74, (ref) v_u_7
									v_u_75 = nil
									if not v_u_1.consumable(p77, v_u_74, v_u_7) then
										return nil
									end
									local v78 = table.clone(p77)
									v78.c = 1
									v_u_75 = v78
									return v78
								end, v_u_8.consumedS)
								if v_u_75 ~= nil and not v_u_72.used then
									v_u_72.used = true
									if v_u_10[p_u_63] == v_u_72 then
										v_u_10[p_u_63] = nil
									end
									local v79 = v_u_75
									v_u_49(p_u_63, {
										["lane"] = v79.l,
										["bucket"] = v79.b,
										["at"] = v79.at
									}, p_u_65, v_u_74)
								end
							end)
						end
					end
				end
			else
				if p64 == "idle" then
					v_u_11[p_u_63] = nil
				end
				return
			end
		end
		function v_u_5.left(p80) -- name: left
			-- upvalues: (copy) v_u_11, (copy) v_u_10
			v_u_11[p80] = nil
			v_u_10[p80] = nil
		end
		function v_u_5.flush() -- name: flush
			-- upvalues: (copy) p_u_2, (ref) v_u_13, (ref) v_u_14, (ref) v_u_15, (copy) v_u_8, (copy) v_u_18, (copy) p_u_3, (copy) v_u_5
			local v_u_81 = p_u_2.counts
			if v_u_81 == nil then
				local v82 = v_u_13
				table.clear(v82)
				return true
			end
			if v_u_14 then
				v_u_15 = true
				return false
			end
			v_u_14 = true
			local v83 = v_u_13
			v_u_13 = {}
			local v84 = true
			for v_u_85, v86 in v83 do
				if v86.f == 0 and v86.r == 0 then
					continue
				end
				local v_u_87
				if string.sub(v_u_85, 1, 1) == "h" then
					v_u_87 = v_u_8.hourTtlS
				else
					v_u_87 = v_u_8.dayTtlS
				end
				local v_u_88 = v86.f
				local v_u_89 = v86.r
				local v95, v96 = pcall(function()
					-- upvalues: (copy) v_u_81, (copy) v_u_85, (copy) v_u_88, (copy) v_u_89, (copy) v_u_87
					v_u_81:UpdateAsync(v_u_85, function(p90)
						-- upvalues: (ref) v_u_88, (ref) v_u_89
						local v91
						if type(p90) == "table" then
							local v92 = p90.f
							v91 = type(v92) ~= "number" and 0 or p90.f
						else
							v91 = 0
						end
						local v93
						if type(p90) == "table" then
							local v94 = p90.r
							v93 = type(v94) ~= "number" and 0 or p90.r
						else
							v93 = 0
						end
						return {
							["f"] = v91 + v_u_88,
							["r"] = v93 + v_u_89
						}
					end, v_u_87)
				end)
				if v95 then
					continue
				end
				v84 = false
				local v97 = v_u_18
				v97.failures = v97.failures + 1
				if p_u_2.now() - v86.since > p_u_3.keepDeltaS then
					local v98 = v_u_18
					v98.dropped = v98.dropped + 1
					local v99 = ("requeue counts for %* dropped after %* s: %*"):format(v_u_85, p_u_3.keepDeltaS, v96)
					local v100 = p_u_2.report
					if not v100 then
						continue
					end
					pcall(v100, "warn", v99)
				else
					local v101 = v_u_13[v_u_85]
					if v101 then
						v101.f = v101.f + v_u_88
						v101.r = v101.r + v_u_89
						local v102 = v101.since
						local v103 = v86.since
						v101.since = math.min(v102, v103)
					else
						v_u_13[v_u_85] = {
							["f"] = v_u_88,
							["r"] = v_u_89,
							["since"] = v86.since
						}
					end
					local v104 = ("requeue counts for %* kept for the next flush: %*"):format(v_u_85, v96)
					local v105 = p_u_2.report
					if not v105 then
						continue
					end
					pcall(v105, "info", v104)
				end
			end
			local v106 = v_u_18
			v106.flushes = v106.flushes + 1
			v_u_14 = false
			if not v_u_15 then
				return v84
			end
			v_u_15 = false
			return v_u_5.flush() and v84
		end
		function v_u_5.close() -- name: close
			-- upvalues: (ref) v_u_16, (copy) v_u_5
			v_u_16 = true
			v_u_5.flush()
		end
		function v_u_5.read(p107, p108) -- name: read
			-- upvalues: (copy) p_u_2, (copy) v_u_17, (copy) p_u_3, (ref) v_u_1, (copy) v_u_7
			local v109 = p_u_2.now()
			local v110 = v_u_17[p107]
			if v110 and (p108 ~= true and v109 - v110.at < p_u_3.read.cacheS) then
				return true, v110.stats
			end
			local v_u_111 = p_u_2.counts
			local v_u_112, v_u_113, v114, v115 = v_u_1.range(p107, v109, v_u_7)
			local v116 = {}
			local v117 = false
			if v_u_111 then
				for v118 = 1, 10 do
					local function v121()
						-- upvalues: (copy) v_u_111, (ref) p_u_3, (ref) v_u_112, (copy) v_u_113
						local v119 = {
							["key"] = v_u_112
						}
						local v120 = {
							["key"] = v_u_113
						}
						return v_u_111:GetRangeAsync("Ascending", p_u_3.read.page, v119, v120)
					end
					local v122, v123 = pcall(v121)
					if not v122 or type(v123) ~= "table" then
						if v118 == 1 then
							local v124 = ("requeue stats for %* could not be read: %*"):format(p107, v123)
							local v125 = p_u_2.report
							if v125 then
								pcall(v125, "warn", v124)
							end
							return false, nil
						end
						v117 = true
						break
					end
					for _, v126 in v123 do
						if type(v126) ~= "table" then
							continue
						end
						local v127 = v126.key
						if type(v127) ~= "string" then
							continue
						end
						local v128 = {
							["key"] = v126.key,
							["value"] = v126.value
						}
						table.insert(v116, v128)
					end
					if #v123 < p_u_3.read.page then
						break
					end
					local v129 = v123[#v123].key
					if v118 == 10 then
						v_u_112 = v129
						v117 = true
					else
						v_u_112 = v129
					end
				end
			end
			local v130 = {
				["period"] = p107,
				["from"] = v114,
				["to"] = v115,
				["windowS"] = v_u_7,
				["cells"] = v_u_1.sum(v116),
				["partial"] = v117 and true or nil
			}
			v_u_17[p107] = {
				["at"] = v109,
				["stats"] = v130
			}
			return true, v130
		end
		function v_u_5.busy() -- name: busy
			-- upvalues: (ref) v_u_14, (copy) v_u_12, (ref) v_u_13
			if v_u_14 or next(v_u_12) ~= nil then
				return true
			end
			for _, v131 in v_u_13 do
				if v131.f == 0 and v131.r == 0 then
					continue
				end
				return true
			end
			return false
		end
		function v_u_5.state() -- name: state
			-- upvalues: (ref) v_u_13, (copy) v_u_9, (copy) v_u_11, (copy) v_u_18, (copy) v_u_5, (ref) v_u_16
			local v132 = {}
			for v133, v134 in v_u_13 do
				v132[v133] = {
					["f"] = v134.f,
					["r"] = v134.r
				}
			end
			local v135 = {}
			for v136, v137 in v_u_9 do
				v135[tostring(v136)] = {
					["lane"] = v137.lane,
					["bucket"] = v137.bucket,
					["at"] = v137.at,
					["consumed"] = v137.consumed
				}
			end
			local v138 = {}
			for v139 in v_u_11 do
				local v140 = tostring(v139)
				table.insert(v138, v140)
			end
			table.sort(v138)
			return {
				["counted"] = table.clone(v_u_18),
				["deltas"] = v132,
				["finishes"] = v135,
				["holding"] = v138,
				["busy"] = v_u_5.busy(),
				["closed"] = v_u_16
			}
		end
		return v_u_5
	end
}