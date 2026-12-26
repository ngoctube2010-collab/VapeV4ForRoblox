local v_u_1 = require("./Bracket")
local v2 = {}
local v_u_3 = {
	["P0"] = 0,
	["P1"] = 1,
	["P2"] = 2
}
function v2.new(p_u_4, p_u_5) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_3
	local v_u_6 = {}
	local v_u_7 = false
	local function v_u_15(p8, p9) -- name: replay
		-- upvalues: (ref) v_u_1
		for _, v10 in p9 or {} do
			local v11 = v_u_1.copy(p8)
			local v12, v13 = pcall(v10, v11)
			local v14
			if v12 then
				v14 = v_u_1.read(v_u_1.encode(v11))
			else
				tostring(v13)
				v14 = nil
			end
			if not v14 then
				continue
			end
			p8 = v14
		end
		return p8
	end
	local function v_u_21(p16, p17) -- name: settle
		-- upvalues: (copy) p_u_4
		if p17 == nil then
			local v18
			if #p16.pending == 0 and p16.sending == nil then
				v18 = p16.saveAt == nil
			else
				v18 = false
			end
			if not v18 then
				return
			end
		end
		local v19 = p16.waiters
		p16.waiters = {}
		for _, v20 in v19 do
			v20.result = p17 == nil and true or p17
			p_u_4.resume(v20.thread)
		end
	end
	local v_u_22 = nil
	local function v_u_55(p_u_23, p24, p25, p26, p27) -- name: written
		-- upvalues: (ref) v_u_1, (copy) v_u_15, (copy) p_u_4, (copy) p_u_5, (ref) v_u_7, (ref) v_u_22, (copy) v_u_21, (copy) v_u_6
		p_u_23.sending = nil
		if p25 and p26 ~= nil then
			p_u_23.failures = 0
			local v28 = v_u_1.read(p26)
			if v28 then
				local v29 = p_u_23.data
				p_u_23.data = v_u_15(v28, p_u_23.pending)
				if p_u_23.stale then
					p_u_23.stale = false
					local v30 = ("%*: bracket record read back by a write after a failed read"):format(p_u_23.userId)
					local v31 = p_u_4.report
					if v31 then
						v31("info", v30)
					end
				end
				local v32 = p_u_4.changed
				if v32 and (p_u_23.present and p_u_23.loaded) then
					local v33 = p_u_23.data
					local v34
					if v29.tier == v33.tier and v29.poor == v33.poor then
						v34 = v29.at == v33.at
					else
						v34 = false
					end
					if not v34 then
						v32(p_u_23.userId, v_u_1.copy(p_u_23.data))
					end
				end
			end
		elseif p25 then
			p_u_23.newer = true
			local v35 = p_u_23.pending
			table.clear(v35)
			local v36 = ("%*: bracket record stored by a newer release; this server no longer writes it"):format(p_u_23.userId)
			local v37 = p_u_4.report
			if v37 then
				v37("warn", v36)
			end
			local v38 = p_u_23.waiters
			p_u_23.waiters = {}
			for _, v39 in v38 do
				v39.result = false
				p_u_4.resume(v39.thread)
			end
		else
			p_u_23.failures = p_u_23.failures + 1
			if p_u_23.failures <= p_u_5.retries and not v_u_7 then
				local v40 = ("%*: bracket record write failed (%*); trying again in %* s"):format(p_u_23.userId, p27, p_u_5.retryS)
				local v41 = p_u_4.report
				if v41 then
					v41("warn", v40)
				end
				local v42 = table.clone(p24)
				table.move(p_u_23.pending, 1, #p_u_23.pending, #v42 + 1, v42)
				p_u_23.pending = v42
				local v43 = p_u_5.retryS
				local v_u_44 = p_u_4.now() + v43
				local v45 = p_u_23.saveAt
				if not v45 or v45 > v_u_44 then
					p_u_23.saveAt = v_u_44
					p_u_4.delay(v43, function()
						-- upvalues: (copy) p_u_23, (copy) v_u_44, (ref) v_u_22
						if p_u_23.saveAt == v_u_44 then
							p_u_23.saveAt = nil
							v_u_22(p_u_23, "P1")
						end
					end)
				end
			else
				local v46 = ("%*: bracket record write failed %* times (%*); %* changes lost"):format(p_u_23.userId, p_u_23.failures, p27, #p24)
				local v47 = p_u_4.report
				if v47 then
					v47("error", v46)
				end
				p_u_23.failures = 0
				local v48 = p_u_23.waiters
				p_u_23.waiters = {}
				for _, v49 in v48 do
					v49.result = false
					p_u_4.resume(v49.thread)
				end
			end
		end
		local v50 = p_u_23.again
		p_u_23.again = nil
		if #p_u_23.pending > 0 then
			if v50 then
				v_u_22(p_u_23, v50)
			elseif p_u_23.saveAt == nil then
				local v51 = p_u_5.saveDelayS
				local v_u_52 = p_u_4.now() + v51
				local v53 = p_u_23.saveAt
				if not v53 or v53 > v_u_52 then
					p_u_23.saveAt = v_u_52
					p_u_4.delay(v51, function()
						-- upvalues: (copy) p_u_23, (copy) v_u_52, (ref) v_u_22
						if p_u_23.saveAt == v_u_52 then
							p_u_23.saveAt = nil
							v_u_22(p_u_23, "P1")
						end
					end)
				end
			end
		end
		v_u_21(p_u_23)
		if not p_u_23.present then
			local v54
			if #p_u_23.pending == 0 and p_u_23.sending == nil then
				v54 = p_u_23.saveAt == nil
			else
				v54 = false
			end
			if v54 and (#p_u_23.waiters == 0 and v_u_6[p_u_23.userId] == p_u_23) then
				v_u_6[p_u_23.userId] = nil
			end
		end
	end
	v_u_22 = function(p_u_56, p_u_57)
		-- upvalues: (copy) p_u_4, (copy) v_u_6, (ref) v_u_3, (copy) v_u_21, (ref) v_u_1, (copy) v_u_15, (copy) v_u_55
		if p_u_56.newer then
			local v58 = p_u_56.pending
			table.clear(v58)
			local v59 = p_u_56.waiters
			p_u_56.waiters = {}
			for _, v60 in v59 do
				v60.result = false
				p_u_4.resume(v60.thread)
			end
			if not p_u_56.present then
				local v61
				if #p_u_56.pending == 0 and p_u_56.sending == nil then
					v61 = p_u_56.saveAt == nil
				else
					v61 = false
				end
				if v61 and (#p_u_56.waiters == 0 and v_u_6[p_u_56.userId] == p_u_56) then
					v_u_6[p_u_56.userId] = nil
				end
			end
			return
		elseif p_u_56.sending then
			local v62 = p_u_56.again
			if v62 == nil or v_u_3[p_u_57] < v_u_3[v62] then
				p_u_56.again = p_u_57
			end
			return
		elseif #p_u_56.pending == 0 then
			v_u_21(p_u_56)
			if not p_u_56.present then
				local v63
				if #p_u_56.pending == 0 and p_u_56.sending == nil then
					v63 = p_u_56.saveAt == nil
				else
					v63 = false
				end
				if v63 and (#p_u_56.waiters == 0 and v_u_6[p_u_56.userId] == p_u_56) then
					v_u_6[p_u_56.userId] = nil
				end
			end
		else
			local v_u_64 = p_u_56.pending
			p_u_56.pending = {}
			p_u_56.sending = v_u_64
			p_u_56.saveAt = nil
			p_u_4.spawn(function()
				-- upvalues: (ref) p_u_4, (copy) p_u_56, (copy) v_u_64, (ref) v_u_1, (ref) v_u_15, (copy) p_u_57, (ref) v_u_55
				local v65 = p_u_4.update
				local v66 = p_u_56.key
				local v_u_67 = v_u_64
				local function v70(p68)
					-- upvalues: (ref) v_u_1, (ref) v_u_15, (copy) v_u_67
					local v69 = v_u_1.read(p68)
					if v69 == nil then
						return nil
					else
						return v_u_1.encode((v_u_15(v69, v_u_67)))
					end
				end
				local v71 = p_u_57
				local v72 = { p_u_56.userId }
				local v73, v74, v75, v76 = pcall(v65, v66, v70, v71, v72)
				if v73 then
					v_u_55(p_u_56, v_u_64, v74, v75, v76)
				else
					v_u_55(p_u_56, v_u_64, false, nil, (tostring(v74)))
				end
			end)
		end
	end
	local function v_u_80(p77, p78) -- name: newEntry
		-- upvalues: (ref) v_u_1, (copy) p_u_5, (copy) v_u_6
		local v79 = {
			["userId"] = nil,
			["key"] = nil,
			["present"] = nil,
			["data"] = nil,
			["loaded"] = false,
			["loading"] = false,
			["stale"] = false,
			["newer"] = false,
			["pending"] = nil,
			["sending"] = nil,
			["again"] = nil,
			["saveAt"] = nil,
			["failures"] = 0,
			["waiters"] = nil,
			["userId"] = p77,
			["key"] = v_u_1.key(p77, p_u_5.prefix),
			["present"] = p78,
			["data"] = v_u_1.new(),
			["pending"] = {},
			["waiters"] = {}
		}
		v_u_6[p77] = v79
		return v79
	end
	local function v_u_104(p_u_81, p_u_82) -- name: load
		-- upvalues: (copy) p_u_4, (ref) v_u_1, (copy) v_u_15, (copy) p_u_5, (copy) v_u_6, (copy) v_u_104
		p_u_81.loading = true
		local v83 = p_u_4.get
		local v84 = p_u_81.key
		local v85, v86, v87, v88 = pcall(v83, v84, "P0")
		p_u_81.loading = false
		if not v85 then
			v88 = tostring(v86)
			v86 = false
			v87 = nil
		end
		if p_u_81.present then
			local v89 = p_u_81.data
			if v86 then
				local v90, v91 = v_u_1.read(v87)
				if v90 == nil then
					p_u_81.newer = true
					local v92 = p_u_81.pending
					table.clear(v92)
					local v93 = ("%*: bracket record stored by a newer release; nothing is written"):format(p_u_81.userId)
					local v94 = p_u_4.report
					if v94 then
						v94("warn", v93)
					end
				else
					if v91 then
						local v95 = ("%*: bracket record read with %*"):format(p_u_81.userId, v91)
						local v96 = p_u_4.report
						if v96 then
							v96("warn", v95)
						end
					end
					p_u_81.data = v_u_15(v_u_15(v90, p_u_81.sending), p_u_81.pending)
					p_u_81.stale = false
				end
			else
				p_u_81.stale = true
				if p_u_82 < p_u_5.retries then
					local v97 = ("%*: bracket record read failed (%*); trying again"):format(p_u_81.userId, v88)
					local v98 = p_u_4.report
					if v98 then
						v98("warn", v97)
					end
					p_u_4.delay(p_u_5.retryS, function()
						-- upvalues: (ref) v_u_6, (copy) p_u_81, (ref) v_u_104, (copy) p_u_82
						if v_u_6[p_u_81.userId] == p_u_81 and (p_u_81.present and (p_u_81.stale and not p_u_81.loading)) then
							v_u_104(p_u_81, p_u_82 + 1)
						end
					end)
				else
					local v99 = ("%*: bracket record read failed %* times (%*)"):format(p_u_81.userId, p_u_82, v88)
					local v100 = p_u_4.report
					if v100 then
						v100("error", v99)
					end
				end
			end
			p_u_81.loaded = true
			local v101 = p_u_4.changed
			if v101 and (p_u_81.present and p_u_81.loaded) then
				local v102 = p_u_81.data
				local v103
				if v89.tier == v102.tier and v89.poor == v102.poor then
					v103 = v89.at == v102.at
				else
					v103 = false
				end
				if not v103 then
					v101(p_u_81.userId, v_u_1.copy(p_u_81.data))
				end
			end
		end
	end
	return {
		["join"] = function(p105) -- name: join
			-- upvalues: (copy) v_u_6, (copy) v_u_104, (copy) v_u_80
			local v106 = v_u_6[p105]
			if v106 then
				v106.present = true
				if not v106.loading and (not v106.loaded or v106.stale) then
					v_u_104(v106, 1)
				end
			else
				v_u_104(v_u_80(p105, true), 1)
				return
			end
		end,
		["leave"] = function(p107) -- name: leave
			-- upvalues: (copy) v_u_6, (ref) v_u_22
			local v108 = v_u_6[p107]
			if v108 and v108.present then
				v108.present = false
				v_u_22(v108, "P0")
			end
		end,
		["ready"] = function(p109) -- name: ready
			-- upvalues: (copy) v_u_6
			local v110 = v_u_6[p109]
			local v111 = v110 ~= nil and v110.present
			if v111 then
				v111 = v110.loaded
			end
			return v111
		end,
		["stale"] = function(p112) -- name: stale
			-- upvalues: (copy) v_u_6
			local v113 = v_u_6[p112]
			local v114 = v113 ~= nil and (v113.present and v113.loaded)
			if v114 then
				v114 = v113.stale
			end
			return v114
		end,
		["newer"] = function(p115) -- name: newer
			-- upvalues: (copy) v_u_6
			local v116 = v_u_6[p115]
			local v117 = v116 ~= nil and v116.present
			if v117 then
				v117 = v116.newer
			end
			return v117
		end,
		["get"] = function(p118) -- name: get
			-- upvalues: (copy) v_u_6, (ref) v_u_1
			local v119 = v_u_6[p118]
			if v119 and (v119.present and v119.loaded) then
				return v_u_1.copy(v119.data)
			else
				return nil
			end
		end,
		["update"] = function(p120, p121) -- name: update
			-- upvalues: (copy) v_u_6, (ref) v_u_1, (copy) p_u_4, (copy) p_u_5, (ref) v_u_22
			local v_u_122 = v_u_6[p120]
			if not v_u_122 or (not v_u_122.present or v_u_122.newer) then
				return false
			end
			local v123 = v_u_122.data
			local v124 = v_u_1.copy(v123)
			local v125, v126 = pcall(p121, v124)
			local v127, v128
			if v125 then
				v127 = v_u_1.read(v_u_1.encode(v124))
				v128 = nil
			else
				v128 = tostring(v126)
				v127 = nil
			end
			if not v127 then
				local v129 = ("%*: a bracket record change failed: %*"):format(p120, v128)
				local v130 = p_u_4.report
				if v130 then
					v130("warn", v129)
				end
				return false
			end
			v_u_122.data = v127
			local v131 = v_u_122.pending
			table.insert(v131, p121)
			local v132 = p_u_4.changed
			if v132 and (v_u_122.present and v_u_122.loaded) then
				local v133 = v_u_122.data
				local v134
				if v123.tier == v133.tier and v123.poor == v133.poor then
					v134 = v123.at == v133.at
				else
					v134 = false
				end
				if not v134 then
					v132(v_u_122.userId, v_u_1.copy(v_u_122.data))
				end
			end
			local v135 = p_u_5.saveDelayS
			local v_u_136 = p_u_4.now() + v135
			local v137 = v_u_122.saveAt
			if not v137 or v137 > v_u_136 then
				v_u_122.saveAt = v_u_136
				p_u_4.delay(v135, function()
					-- upvalues: (copy) v_u_122, (copy) v_u_136, (ref) v_u_22
					if v_u_122.saveAt == v_u_136 then
						v_u_122.saveAt = nil
						v_u_22(v_u_122, "P1")
					end
				end)
			end
			return true
		end,
		["record"] = function(p138, p139) -- name: record
			-- upvalues: (copy) v_u_6, (copy) v_u_80, (ref) v_u_1, (copy) p_u_4, (ref) v_u_22
			local v140 = v_u_6[p138]
			if v140 == nil then
				v140 = v_u_80(p138, false)
			end
			if v140.newer then
				return false
			end
			if v140.present and v140.loaded then
				local v141 = v140.data
				local v142 = v_u_1.copy(v141)
				local v143, v144 = pcall(p139, v142)
				local v145, v146
				if v143 then
					v145 = v_u_1.read(v_u_1.encode(v142))
					v146 = nil
				else
					v146 = tostring(v144)
					v145 = nil
				end
				if not v145 then
					local v147 = ("%*: a bracket record change failed: %*"):format(p138, v146)
					local v148 = p_u_4.report
					if v148 then
						v148("warn", v147)
					end
					return false
				end
				v140.data = v145
				local v149 = p_u_4.changed
				if v149 and (v140.present and v140.loaded) then
					local v150 = v140.data
					local v151
					if v141.tier == v150.tier and v141.poor == v150.poor then
						v151 = v141.at == v150.at
					else
						v151 = false
					end
					if not v151 then
						v149(v140.userId, v_u_1.copy(v140.data))
					end
				end
			end
			local v152 = v140.pending
			table.insert(v152, p139)
			v_u_22(v140, "P0")
			return true
		end,
		["flush"] = function(p153) -- name: flush
			-- upvalues: (copy) v_u_6, (ref) v_u_22
			local v154 = v_u_6[p153]
			if not v154 then
				return true
			end
			v_u_22(v154, "P0")
			if v154.newer then
				return false
			end
			local v155
			if #v154.pending == 0 and v154.sending == nil then
				v155 = v154.saveAt == nil
			else
				v155 = false
			end
			if v155 then
				return true
			end
			local v156 = {
				["thread"] = nil,
				["result"] = nil,
				["thread"] = coroutine.running()
			}
			local v157 = v154.waiters
			table.insert(v157, v156)
			coroutine.yield()
			return v156.result == true
		end,
		["close"] = function() -- name: close
			-- upvalues: (ref) v_u_7, (copy) v_u_6, (ref) v_u_22
			v_u_7 = true
			for _, v158 in v_u_6 do
				v_u_22(v158, "P0")
			end
		end,
		["busy"] = function() -- name: busy
			-- upvalues: (copy) v_u_6
			for _, v159 in v_u_6 do
				if v159.newer or v159.sending == nil and #v159.pending <= 0 then
					continue
				end
				return true
			end
			return false
		end
	}
end
return v2