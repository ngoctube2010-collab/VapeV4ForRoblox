local v_u_1 = require("./Leaderboard")
local v2 = {}
local function v_u_10(p3, p4) -- name: maxTotals
	if p3 == nil then
		return {
			["wins"] = p4.wins,
			["kills"] = p4.kills
		}
	end
	local v5 = {}
	local v6 = p3.wins
	local v7 = p4.wins
	v5.wins = math.max(v6, v7)
	local v8 = p3.kills
	local v9 = p4.kills
	v5.kills = math.max(v8, v9)
	return v5
end
function v2.new(p_u_11, p_u_12) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_10
	local v_u_13 = {}
	local v_u_14 = {}
	local v_u_15 = {}
	local v_u_16 = {}
	local v_u_17 = 0
	local v_u_18 = v_u_1.pacer(p_u_12.write, p_u_11.now())
	local v_u_19 = false
	local v_u_20 = nil
	local v_u_21 = 0
	local v_u_22 = {}
	local v_u_23 = {
		["wins"] = {},
		["kills"] = {}
	}
	local v_u_24 = {
		["wins"] = {},
		["kills"] = {}
	}
	local v_u_25 = {}
	local v_u_26 = false
	local v_u_27 = 0
	local v_u_28 = false
	local v_u_29 = {
		["queued"] = 0,
		["inFlight"] = 0,
		["written"] = 0,
		["held"] = 0,
		["retried"] = 0,
		["dropped"] = 0,
		["reads"] = 0,
		["readFailures"] = 0,
		["nameCalls"] = 0,
		["refreshedAt"] = nil
	}
	local function v_u_34(p30) -- name: rebuild
		-- upvalues: (copy) v_u_23, (copy) v_u_24, (ref) v_u_1, (copy) v_u_22, (copy) p_u_12
		local v31 = {}
		for v32, v33 in v_u_23[p30] do
			v31[v32] = v33.value
		end
		v_u_24[p30] = v_u_1.rank(v_u_1.merge(v_u_22[p30] or {}, v31, p_u_12.fetched))
	end
	local function v_u_42(p35, p36) -- name: prune
		-- upvalues: (copy) v_u_22, (copy) v_u_23, (copy) p_u_12
		local v37 = {}
		for _, v38 in v_u_22[p35] or {} do
			v37[v38.userId] = v38.value
		end
		for v39, v40 in v_u_23[p35] do
			local v41 = v37[v39]
			if (v41 == nil or v40.value > v41) and p36 - v40.at <= p_u_12.oursS then
				continue
			end
			v_u_23[p35][v39] = nil
		end
	end
	local v_u_43 = nil
	local v_u_44 = nil
	local function v_u_49() -- name: earliest
		-- upvalues: (copy) v_u_15
		local v45 = nil
		local v46 = nil
		for v47, v48 in v_u_15 do
			if v45 ~= nil and (v48.due >= v45.due and (v48.due ~= v45.due or v48.seq >= v45.seq)) then
				continue
			end
			v46 = v47
			v45 = v48
		end
		return v46, v45
	end
	local function v_u_56() -- name: kick
		-- upvalues: (ref) v_u_19, (copy) v_u_49, (ref) v_u_20, (copy) p_u_11, (ref) v_u_21, (ref) v_u_43
		if v_u_19 then
			return
		else
			local _, v50 = v_u_49()
			if v50 == nil then
				return
			else
				local v51 = v50.due
				local v52 = v_u_20
				if v52 == nil or v52 > v51 then
					if v51 <= p_u_11.now() then
						v_u_21 = v_u_21 + 1
						v_u_20 = nil
						p_u_11.spawn(v_u_43)
					else
						v_u_21 = v_u_21 + 1
						local v_u_53 = v_u_21
						v_u_20 = v51
						local v54 = p_u_11.delay
						local v55 = v51 - p_u_11.now()
						v54(math.max(0, v55), function()
							-- upvalues: (ref) v_u_21, (copy) v_u_53, (ref) v_u_20, (ref) v_u_43
							if v_u_21 == v_u_53 then
								v_u_20 = nil
								v_u_43()
							end
						end)
					end
				else
					return
				end
			end
		end
	end
	local function v_u_86(p57, p58, p59) -- name: settle
		-- upvalues: (copy) v_u_13, (copy) v_u_29, (copy) v_u_23, (copy) p_u_11, (copy) v_u_34, (ref) v_u_26, (ref) v_u_44, (ref) v_u_1, (copy) p_u_12, (copy) v_u_15, (copy) v_u_14
		local v60 = p57.userId
		if p58 then
			if type(p59) ~= "number" then
				p59 = nil
			end
			local v61 = v_u_13[v60] or {
				["wins"] = 0,
				["kills"] = 0
			}
			local v62 = p57.value
			local v63 = math.max(v62, p59 or 0)
			local v64 = p57.board
			local v65 = v61[p57.board]
			v61[v64] = math.max(v65, v63)
			v_u_13[v60] = v61
			if p59 == nil then
				local v66 = v_u_29
				v66.held = v66.held + 1
			else
				local v67 = v_u_29
				v67.written = v67.written + 1
				v_u_23[p57.board][v60] = {
					["value"] = p59,
					["at"] = p_u_11.now()
				}
				v_u_34(p57.board)
				local v68 = p_u_11.changed
				if v68 then
					v68()
				end
				if v_u_26 then
					p_u_11.spawn(v_u_44)
					return
				end
			end
			return
		else
			p57.attempt = p57.attempt + 1
			local v69 = v_u_1.retryS(p57.attempt, p_u_12.retry, p_u_11.random())
			if v69 then
				local v70 = v_u_29
				v70.retried = v70.retried + 1
				local v71 = ("%* board: writing %* failed (%*); again in %* s"):format(p57.board, v60, tostring(p59), v69)
				local v72 = p_u_11.report
				if v72 then
					v72("info", v71)
				end
				local v73 = nil
				for _, v74 in v_u_15 do
					if v74.board ~= p57.board or v74.userId ~= v60 then
						continue
					end
					v73 = v74
				end
				if v73 then
					local v75 = v73.value
					local v76 = p57.value
					v73.value = math.max(v75, v76)
					local v77 = v73.attempt
					local v78 = p57.attempt
					v73.attempt = math.max(v77, v78)
					local v79 = v73.due
					local v80 = p_u_11.now() + v69
					v73.due = math.max(v79, v80)
				else
					p57.due = p_u_11.now() + v69
					local v81 = v_u_15
					table.insert(v81, p57)
				end
			else
				local v82 = v_u_29
				v82.dropped = v82.dropped + 1
				local v83 = ("%* board: writing %* failed %* times (%*); left to the next post"):format(p57.board, v60, p57.attempt, (tostring(p59)))
				local v84 = p_u_11.report
				if v84 then
					v84("warn", v83)
				end
				local v85 = v_u_14[v60]
				if v85 then
					v85[p57.board] = (v_u_13[v60] or {
						["wins"] = 0,
						["kills"] = 0
					})[p57.board]
				end
				return
			end
		end
	end
	local function v_u_96(p_u_87) -- name: send
		-- upvalues: (copy) v_u_16, (copy) p_u_11, (ref) v_u_1, (copy) v_u_86
		local v88 = p_u_87.board
		local v89 = p_u_87.userId
		local v90 = ("%*:%*"):format(v88, (string.format("%d", v89)))
		v_u_16[v90] = p_u_87
		local v_u_91 = p_u_87.value
		local function v93()
			-- upvalues: (ref) p_u_11, (copy) p_u_87, (ref) v_u_1, (copy) v_u_91
			return p_u_11.store(p_u_87.board):UpdateAsync(v_u_1.key(p_u_87.userId), function(p92)
				-- upvalues: (ref) v_u_1, (ref) v_u_91
				return v_u_1.raise(p92, v_u_91)
			end)
		end
		local v94, v95 = pcall(v93)
		v_u_16[v90] = nil
		v_u_86(p_u_87, v94, v95)
	end
	v_u_43 = function()
		-- upvalues: (ref) v_u_19, (copy) v_u_49, (copy) p_u_11, (ref) v_u_21, (ref) v_u_20, (ref) v_u_43, (ref) v_u_1, (copy) v_u_18, (copy) p_u_12, (copy) v_u_15, (copy) v_u_96
		if not v_u_19 then
			v_u_19 = true
			while true do
				local v97, v98 = v_u_49()
				if v97 == nil or v98 == nil then
					break
				end
				local v99 = p_u_11.now()
				if v99 < v98.due then
					v_u_19 = false
					local v100 = v98.due
					v_u_21 = v_u_21 + 1
					local v_u_101 = v_u_21
					v_u_20 = v100
					local v102 = p_u_11.delay
					local v103 = v100 - p_u_11.now()
					v102(math.max(0, v103), function()
						-- upvalues: (ref) v_u_21, (copy) v_u_101, (ref) v_u_20, (ref) v_u_43
						if v_u_21 == v_u_101 then
							v_u_20 = nil
							v_u_43()
						end
					end)
					return
				end
				local v104 = v_u_1.take
				local v105 = v_u_18
				local v106 = p_u_12.write
				local v107 = p_u_11.budget
				local v108
				if v107 == nil then
					v108 = nil
				else
					local v109
					v109, v108 = pcall(v107, "write")
					if not v109 or type(v108) ~= "number" then
						v108 = nil
					end
				end
				local v110, v111 = v104(v105, v106, v99, v108)
				if not v110 then
					v_u_19 = false
					local v112 = v99 + v111
					v_u_21 = v_u_21 + 1
					local v_u_113 = v_u_21
					v_u_20 = v112
					local v114 = p_u_11.delay
					local v115 = v112 - p_u_11.now()
					v114(math.max(0, v115), function()
						-- upvalues: (ref) v_u_21, (copy) v_u_113, (ref) v_u_20, (ref) v_u_43
						if v_u_21 == v_u_113 then
							v_u_20 = nil
							v_u_43()
						end
					end)
					return
				end
				table.remove(v_u_15, v97)
				v_u_96(v98)
			end
			v_u_19 = false
		end
	end
	local function v_u_123(p116, p117, p118) -- name: enqueue
		-- upvalues: (copy) v_u_15, (ref) v_u_17, (copy) p_u_11
		for _, v119 in v_u_15 do
			if v119.board ~= p116 or v119.userId ~= p117 then
				continue
			end
			local v120 = v119.value
			v119.value = math.max(v120, p118)
			return
		end
		v_u_17 = v_u_17 + 1
		local v121 = v_u_15
		local v122 = {
			["board"] = nil,
			["userId"] = nil,
			["value"] = nil,
			["attempt"] = 0,
			["due"] = nil,
			["seq"] = nil,
			["board"] = p116,
			["userId"] = p117,
			["value"] = p118,
			["due"] = p_u_11.now(),
			["seq"] = v_u_17
		}
		table.insert(v121, v122)
	end
	v_u_44 = function()
		-- upvalues: (copy) p_u_11, (ref) v_u_28, (copy) p_u_12, (ref) v_u_1, (copy) v_u_24, (copy) v_u_25, (copy) v_u_29
		local v124 = p_u_11.names
		if v124 == nil or v_u_28 then
			return
		end
		local v125 = p_u_11.now()
		local v126 = {}
		local v127 = {}
		for _, v128 in v_u_1.BOARDS do
			for v129, v130 in v_u_24[v128] do
				if p_u_12.shown < v129 then
					break
				end
				local v131 = v_u_25[v130.userId]
				if v126[v130.userId] then
					v126[v130.userId] = true
				else
					local v132
					if v131 == nil then
						if #v127 < p_u_12.names.batch then
							v132 = v130.userId
							table.insert(v127, v132)
						end
						v126[v130.userId] = true
					else
						local v133
						if v131.name then
							v133 = p_u_12.names.ttlS
						else
							v133 = p_u_12.names.retryS
						end
						if v133 < v125 - v131.at then
							if #v127 < p_u_12.names.batch then
								v132 = v130.userId
								table.insert(v127, v132)
							end
							v126[v130.userId] = true
						else
							v126[v130.userId] = true
						end
					end
				end
			end
		end
		for v134, v135 in v_u_25 do
			if v126[v134] then
				continue
			end
			local v136
			if v135.name then
				v136 = p_u_12.names.ttlS
			else
				v136 = p_u_12.names.retryS
			end
			if v136 >= v125 - v135.at then
				continue
			end
			v_u_25[v134] = nil
		end
		if #v127 == 0 then
			return
		end
		v_u_28 = true
		local v137 = v_u_29
		v137.nameCalls = v137.nameCalls + 1
		local v138, v139 = pcall(v124, v127)
		v_u_28 = false
		local v140 = p_u_11.now()
		local v141 = (not v138 or type(v139) ~= "table") and {} or v139
		if not v138 then
			local v142 = ("names for the boards not fetched (%*); asked again later"):format((tostring(v139)))
			local v143 = p_u_11.report
			if v143 then
				v143("info", v142)
			end
		end
		local v144 = false
		for _, v145 in v127 do
			local v146 = v141[v145]
			local v147
			if type(v146) == "table" then
				local v148 = v146.display
				if type(v148) == "string" then
					local v149 = v146.user
					if type(v149) == "string" and v146.user ~= "" then
						v_u_25[v145] = {
							["name"] = {
								["display"] = v146.display,
								["user"] = v146.user
							},
							["at"] = v140
						}
						v144 = true
					else
						v147 = v_u_25[v145]
						if v147 and v147.name then
							v147.at = v140 - p_u_12.names.ttlS + p_u_12.names.retryS
						else
							v_u_25[v145] = {
								["name"] = nil,
								["at"] = nil,
								["at"] = v140
							}
						end
					end
				else
					v147 = v_u_25[v145]
					if v147 and v147.name then
						v147.at = v140 - p_u_12.names.ttlS + p_u_12.names.retryS
					else
						v_u_25[v145] = {
							["name"] = nil,
							["at"] = nil,
							["at"] = v140
						}
					end
				end
			else
				v147 = v_u_25[v145]
				if v147 and v147.name then
					v147.at = v140 - p_u_12.names.ttlS + p_u_12.names.retryS
				else
					v_u_25[v145] = {
						["name"] = nil,
						["at"] = nil,
						["at"] = v140
					}
				end
			end
		end
		local v150 = v144 and p_u_11.changed
		if v150 then
			v150()
		end
	end
	local v_u_151 = nil
	v_u_151 = function(p_u_152, p_u_153)
		-- upvalues: (copy) p_u_11, (copy) p_u_12, (ref) v_u_27, (ref) v_u_151, (ref) v_u_1, (copy) v_u_29, (copy) v_u_22, (copy) v_u_42, (copy) v_u_34, (ref) v_u_44
		local v154 = p_u_11.budget
		local v155
		if v154 == nil then
			v155 = nil
		else
			local v156
			v156, v155 = pcall(v154, "read")
			if not v156 or type(v155) ~= "number" then
				v155 = nil
			end
		end
		if v155 == nil or v155 > p_u_12.read.reserve then
			local v157 = false
			local v158 = nil
			for _, v_u_159 in v_u_1.BOARDS do
				local function v160()
					-- upvalues: (ref) p_u_11, (copy) v_u_159, (ref) p_u_12
					return p_u_11.store(v_u_159):GetSortedAsync(false, p_u_12.fetched):GetCurrentPage()
				end
				local v161, v162 = pcall(v160)
				if v_u_27 ~= p_u_152 then
					return
				end
				if v161 then
					local v163 = v_u_29
					v163.reads = v163.reads + 1
					v_u_22[v_u_159] = v_u_1.entries(v162, p_u_12.maxCount)
					v_u_42(v_u_159, p_u_11.now())
					v_u_34(v_u_159)
					v157 = true
				else
					local v164 = v_u_29
					v164.readFailures = v164.readFailures + 1
					v158 = tostring(v162)
				end
			end
			if v157 then
				v_u_29.refreshedAt = p_u_11.now()
				local v165 = p_u_11.changed
				if v165 then
					v165()
				end
				v_u_44()
			end
			if v158 then
				local v166 = v_u_1.retryS(p_u_153 + 1, p_u_12.readRetry, p_u_11.random())
				if v166 then
					local v167 = ("reading the boards failed (%*); again in %* s"):format(v158, v166)
					local v168 = p_u_11.report
					if v168 then
						v168("info", v167)
					end
					local v_u_169 = p_u_153 + 1
					p_u_11.delay(v166, function()
						-- upvalues: (ref) v_u_27, (copy) p_u_152, (ref) v_u_151, (copy) v_u_169
						if v_u_27 == p_u_152 then
							v_u_151(p_u_152, v_u_169)
						end
					end)
					return
				end
				local v170 = ("reading the boards failed %* times (%*); left to the next refresh"):format(p_u_153 + 1, v158)
				local v171 = p_u_11.report
				if v171 then
					v171("warn", v170)
				end
			end
			local v172 = p_u_12.refreshS
			local v_u_173 = 0
			p_u_11.delay(v172, function()
				-- upvalues: (ref) v_u_27, (copy) p_u_152, (ref) v_u_151, (copy) v_u_173
				if v_u_27 == p_u_152 then
					v_u_151(p_u_152, v_u_173)
				end
			end)
		else
			local v174 = p_u_12.read.recheckS
			p_u_11.delay(v174, function()
				-- upvalues: (ref) v_u_27, (copy) p_u_152, (ref) v_u_151, (copy) p_u_153
				if v_u_27 == p_u_152 then
					v_u_151(p_u_152, p_u_153)
				end
			end)
		end
	end
	local v_u_197 = {
		["seen"] = function(p175, p176) -- name: seen
			-- upvalues: (copy) v_u_13, (ref) v_u_10, (copy) v_u_14
			if p175 > 0 then
				v_u_13[p175] = v_u_10(v_u_13[p175], p176)
				v_u_14[p175] = v_u_10(v_u_14[p175], p176)
			end
		end,
		["post"] = function(p177, p178) -- name: post
			-- upvalues: (ref) v_u_1, (copy) v_u_14, (copy) v_u_123, (copy) v_u_56
			local v179 = v_u_1.wants(p177, p178, v_u_14[p177])
			if #v179 == 0 then
				return v179
			end
			local v180 = v_u_14[p177] or {
				["wins"] = 0,
				["kills"] = 0
			}
			for _, v181 in v179 do
				v180[v181] = p178[v181]
				v_u_123(v181, p177, p178[v181])
			end
			v_u_14[p177] = v180
			v_u_56()
			return v179
		end,
		["forget"] = function(p182) -- name: forget
			-- upvalues: (copy) v_u_15, (copy) v_u_16, (copy) v_u_13, (copy) v_u_14
			for _, v183 in v_u_15 do
				if v183.userId ~= p182 then
					continue
				end
				return
			end
			for _, v184 in v_u_16 do
				if v184.userId ~= p182 then
					continue
				end
				return
			end
			v_u_13[p182] = nil
			v_u_14[p182] = nil
		end,
		["watch"] = function() -- name: watch
			-- upvalues: (ref) v_u_26, (copy) v_u_197
			if not v_u_26 then
				v_u_26 = true
				v_u_197.refresh()
			end
		end,
		["refresh"] = function() -- name: refresh
			-- upvalues: (ref) v_u_27, (copy) p_u_11, (ref) v_u_151
			v_u_27 = v_u_27 + 1
			local v_u_185 = v_u_27
			p_u_11.spawn(function()
				-- upvalues: (ref) v_u_151, (copy) v_u_185
				v_u_151(v_u_185, 0)
			end)
		end,
		["standings"] = function() -- name: standings
			-- upvalues: (ref) v_u_1, (copy) v_u_24
			local v186 = {}
			for _, v187 in v_u_1.BOARDS do
				local v188 = {}
				for _, v189 in v_u_24[v187] do
					local v190 = {
						["rank"] = v189.rank,
						["userId"] = v189.userId,
						["value"] = v189.value
					}
					table.insert(v188, v190)
				end
				v186[v187] = v188
			end
			return v186
		end,
		["rankOf"] = function(p191) -- name: rankOf
			-- upvalues: (ref) v_u_1, (copy) v_u_24
			return {
				["wins"] = v_u_1.rankOf(v_u_24.wins, p191),
				["kills"] = v_u_1.rankOf(v_u_24.kills, p191)
			}
		end,
		["nameOf"] = function(p192) -- name: nameOf
			-- upvalues: (copy) v_u_25
			local v193 = v_u_25[p192]
			if v193 then
				return v193.name
			else
				return nil
			end
		end,
		["view"] = function(p194) -- name: view
			-- upvalues: (ref) v_u_1, (copy) v_u_24, (copy) v_u_197, (copy) p_u_12
			return v_u_1.view(v_u_24, v_u_197.nameOf, p_u_12.shown, p194)
		end,
		["busy"] = function() -- name: busy
			-- upvalues: (copy) v_u_15, (copy) v_u_16
			return #v_u_15 > 0 and true or next(v_u_16) ~= nil
		end,
		["stats"] = function() -- name: stats
			-- upvalues: (copy) v_u_29, (copy) v_u_15, (copy) v_u_16
			local v195 = table.clone(v_u_29)
			v195.queued = #v_u_15
			local v196 = 0
			for _ in v_u_16 do
				v196 = v196 + 1
			end
			v195.inFlight = v196
			return v195
		end
	}
	return v_u_197
end
return v2