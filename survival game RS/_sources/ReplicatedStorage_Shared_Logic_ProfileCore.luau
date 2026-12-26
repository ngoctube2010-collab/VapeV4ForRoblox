local v_u_1 = require("./Profile")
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
				v14 = v_u_1.clean(v11)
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
	local function v_u_22(p16, p17, p18) -- name: publish
		-- upvalues: (ref) v_u_1, (copy) p_u_4
		if p16.present and p16.loaded then
			local v19 = p16.profile
			local v20 = not v_u_1.sameStats(p17, v19)
			local v21 = not v_u_1.sameSettings(p17.settings, v19.settings)
			if v20 or (v21 or not v_u_1.sameRoles(p17, v19)) then
				p_u_4.changed(p16.userId, v_u_1.copy(v19), v20, v21 and p18)
			end
		end
	end
	local function v_u_28(p23, p24) -- name: settle
		-- upvalues: (copy) p_u_4
		if p24 == nil then
			local v25
			if #p23.pending == 0 and p23.sending == nil then
				v25 = p23.saveAt == nil
			else
				v25 = false
			end
			if not v25 then
				return
			end
		end
		local v26 = p23.waiters
		p23.waiters = {}
		for _, v27 in v26 do
			v27.result = p24 == nil and true or p24
			p_u_4.resume(v27.thread)
		end
	end
	local v_u_29 = nil
	local function v_u_60(p_u_30, p31, p32, p33, p34) -- name: written
		-- upvalues: (ref) v_u_1, (copy) v_u_15, (copy) p_u_4, (copy) v_u_22, (copy) p_u_5, (ref) v_u_7, (ref) v_u_29, (copy) v_u_28, (copy) v_u_6
		p_u_30.sending = nil
		if p32 and p33 ~= nil then
			p_u_30.failures = 0
			local v35 = v_u_1.read(p33)
			if v35 then
				local v36 = p_u_30.profile
				p_u_30.profile = v_u_15(v35, p_u_30.pending)
				if p_u_30.stale then
					p_u_30.stale = false
					local v37 = ("%*: profile read back by a write after a failed read"):format(p_u_30.userId)
					local v38 = p_u_4.report
					if v38 then
						v38("info", v37)
					end
				end
				v_u_22(p_u_30, v36, true)
				local v39 = p_u_4.stored
				if v39 then
					v39(p_u_30.userId, v_u_1.copy(v35))
				end
			end
		elseif p32 then
			p_u_30.newer = true
			local v40 = p_u_30.pending
			table.clear(v40)
			local v41 = ("%*: profile stored by a newer release; this server no longer writes it"):format(p_u_30.userId)
			local v42 = p_u_4.report
			if v42 then
				v42("warn", v41)
			end
			local v43 = p_u_30.waiters
			p_u_30.waiters = {}
			for _, v44 in v43 do
				v44.result = false
				p_u_4.resume(v44.thread)
			end
		else
			p_u_30.failures = p_u_30.failures + 1
			if p_u_30.failures <= p_u_5.retries and not v_u_7 then
				local v45 = ("%*: profile write failed (%*); trying again in %* s"):format(p_u_30.userId, p34, p_u_5.retryS)
				local v46 = p_u_4.report
				if v46 then
					v46("warn", v45)
				end
				local v47 = table.clone(p31)
				table.move(p_u_30.pending, 1, #p_u_30.pending, #v47 + 1, v47)
				p_u_30.pending = v47
				local v48 = p_u_5.retryS
				local v_u_49 = p_u_4.now() + v48
				local v50 = p_u_30.saveAt
				if not v50 or v50 > v_u_49 then
					p_u_30.saveAt = v_u_49
					p_u_4.delay(v48, function()
						-- upvalues: (copy) p_u_30, (copy) v_u_49, (ref) v_u_29
						if p_u_30.saveAt == v_u_49 then
							p_u_30.saveAt = nil
							v_u_29(p_u_30, "P1")
						end
					end)
				end
			else
				local v51 = ("%*: profile write failed %* times (%*); %* changes lost"):format(p_u_30.userId, p_u_30.failures, p34, #p31)
				local v52 = p_u_4.report
				if v52 then
					v52("error", v51)
				end
				p_u_30.failures = 0
				local v53 = p_u_30.waiters
				p_u_30.waiters = {}
				for _, v54 in v53 do
					v54.result = false
					p_u_4.resume(v54.thread)
				end
			end
		end
		local v55 = p_u_30.again
		p_u_30.again = nil
		if #p_u_30.pending > 0 then
			if v55 then
				v_u_29(p_u_30, v55)
			elseif p_u_30.saveAt == nil then
				local v56 = p_u_5.saveDelayS
				local v_u_57 = p_u_4.now() + v56
				local v58 = p_u_30.saveAt
				if not v58 or v58 > v_u_57 then
					p_u_30.saveAt = v_u_57
					p_u_4.delay(v56, function()
						-- upvalues: (copy) p_u_30, (copy) v_u_57, (ref) v_u_29
						if p_u_30.saveAt == v_u_57 then
							p_u_30.saveAt = nil
							v_u_29(p_u_30, "P1")
						end
					end)
				end
			end
		end
		v_u_28(p_u_30)
		if not p_u_30.present then
			local v59
			if #p_u_30.pending == 0 and p_u_30.sending == nil then
				v59 = p_u_30.saveAt == nil
			else
				v59 = false
			end
			if v59 and (#p_u_30.waiters == 0 and v_u_6[p_u_30.userId] == p_u_30) then
				v_u_6[p_u_30.userId] = nil
			end
		end
	end
	v_u_29 = function(p_u_61, p_u_62)
		-- upvalues: (copy) p_u_4, (copy) v_u_6, (ref) v_u_3, (copy) v_u_28, (ref) v_u_1, (copy) v_u_15, (copy) v_u_60
		if p_u_61.newer then
			local v63 = p_u_61.pending
			table.clear(v63)
			local v64 = p_u_61.waiters
			p_u_61.waiters = {}
			for _, v65 in v64 do
				v65.result = false
				p_u_4.resume(v65.thread)
			end
			if not p_u_61.present then
				local v66
				if #p_u_61.pending == 0 and p_u_61.sending == nil then
					v66 = p_u_61.saveAt == nil
				else
					v66 = false
				end
				if v66 and (#p_u_61.waiters == 0 and v_u_6[p_u_61.userId] == p_u_61) then
					v_u_6[p_u_61.userId] = nil
				end
			end
			return
		elseif p_u_61.sending then
			local v67 = p_u_61.again
			if v67 == nil or v_u_3[p_u_62] < v_u_3[v67] then
				p_u_61.again = p_u_62
			end
			return
		elseif #p_u_61.pending == 0 then
			v_u_28(p_u_61)
			if not p_u_61.present then
				local v68
				if #p_u_61.pending == 0 and p_u_61.sending == nil then
					v68 = p_u_61.saveAt == nil
				else
					v68 = false
				end
				if v68 and (#p_u_61.waiters == 0 and v_u_6[p_u_61.userId] == p_u_61) then
					v_u_6[p_u_61.userId] = nil
				end
			end
		else
			local v_u_69 = p_u_61.pending
			p_u_61.pending = {}
			p_u_61.sending = v_u_69
			p_u_61.saveAt = nil
			p_u_4.spawn(function()
				-- upvalues: (ref) p_u_4, (copy) p_u_61, (copy) v_u_69, (ref) v_u_1, (ref) v_u_15, (copy) p_u_62, (ref) v_u_60
				local v70 = p_u_4.update
				local v71 = p_u_61.key
				local v_u_72 = v_u_69
				local function v75(p73)
					-- upvalues: (ref) v_u_1, (ref) v_u_15, (copy) v_u_72
					local v74 = v_u_1.read(p73)
					if v74 == nil then
						return nil
					else
						return v_u_1.encode((v_u_15(v74, v_u_72)))
					end
				end
				local v76 = p_u_62
				local v77 = { p_u_61.userId }
				local v78, v79, v80, v81 = pcall(v70, v71, v75, v76, v77)
				if v78 then
					v_u_60(p_u_61, v_u_69, v79, v80, v81)
				else
					v_u_60(p_u_61, v_u_69, false, nil, (tostring(v79)))
				end
			end)
		end
	end
	local function v_u_85(p82, p83) -- name: newEntry
		-- upvalues: (ref) v_u_1, (copy) v_u_6
		local v84 = {
			["userId"] = nil,
			["key"] = nil,
			["present"] = nil,
			["profile"] = nil,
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
			["userId"] = p82,
			["key"] = v_u_1.key(p82),
			["present"] = p83,
			["profile"] = v_u_1.new(),
			["pending"] = {},
			["waiters"] = {}
		}
		v_u_6[p82] = v84
		return v84
	end
	local function v_u_107(p_u_86, p_u_87) -- name: load
		-- upvalues: (copy) p_u_4, (ref) v_u_1, (copy) v_u_15, (copy) p_u_5, (copy) v_u_6, (copy) v_u_107, (copy) v_u_22
		p_u_86.loading = true
		local v88 = p_u_4.get
		local v89 = p_u_86.key
		local v90, v91, v92, v93 = pcall(v88, v89, "P0")
		p_u_86.loading = false
		if not v90 then
			v93 = tostring(v91)
			v91 = false
			v92 = nil
		end
		if p_u_86.present then
			local v94 = not p_u_86.loaded
			local v95 = p_u_86.profile
			if v91 then
				local v96, v97 = v_u_1.read(v92)
				if v96 == nil then
					p_u_86.newer = true
					local v98 = p_u_86.pending
					table.clear(v98)
					local v99 = ("%*: profile stored by a newer release; the session runs on the defaults"):format(p_u_86.userId)
					local v100 = p_u_4.report
					if v100 then
						v100("warn", v99)
					end
				else
					if v97 then
						local v101 = ("%*: profile read with %*"):format(p_u_86.userId, v97)
						local v102 = p_u_4.report
						if v102 then
							v102("warn", v101)
						end
					end
					p_u_86.profile = v_u_15(v_u_15(v96, p_u_86.sending), p_u_86.pending)
					p_u_86.stale = false
				end
			else
				p_u_86.stale = true
				if p_u_87 < p_u_5.retries then
					local v103 = ("%*: profile read failed (%*); the defaults until it is read"):format(p_u_86.userId, v93)
					local v104 = p_u_4.report
					if v104 then
						v104("warn", v103)
					end
					p_u_4.delay(p_u_5.retryS, function()
						-- upvalues: (ref) v_u_6, (copy) p_u_86, (ref) v_u_107, (copy) p_u_87
						if v_u_6[p_u_86.userId] == p_u_86 and (p_u_86.present and (p_u_86.stale and not p_u_86.loading)) then
							v_u_107(p_u_86, p_u_87 + 1)
						end
					end)
				else
					local v105 = ("%*: profile read failed %* times (%*); the session runs on the defaults"):format(p_u_86.userId, p_u_87, v93)
					local v106 = p_u_4.report
					if v106 then
						v106("error", v105)
					end
				end
			end
			if v94 then
				p_u_86.loaded = true
				p_u_4.loaded(p_u_86.userId, v_u_1.copy(p_u_86.profile))
			else
				v_u_22(p_u_86, v95, true)
			end
		else
			return
		end
	end
	return {
		["join"] = function(p108) -- name: join
			-- upvalues: (copy) v_u_6, (copy) p_u_4, (ref) v_u_1, (copy) v_u_107, (copy) v_u_85
			local v109 = v_u_6[p108]
			if v109 then
				v109.present = true
				if v109.loading then
					return
				elseif v109.loaded and not v109.stale then
					p_u_4.loaded(p108, v_u_1.copy(v109.profile))
				else
					v109.loaded = false
					v_u_107(v109, 1)
				end
			else
				v_u_107(v_u_85(p108, true), 1)
				return
			end
		end,
		["leave"] = function(p110) -- name: leave
			-- upvalues: (copy) v_u_6, (ref) v_u_29
			local v111 = v_u_6[p110]
			if v111 and v111.present then
				v111.present = false
				v_u_29(v111, "P0")
			end
		end,
		["ready"] = function(p112) -- name: ready
			-- upvalues: (copy) v_u_6
			local v113 = v_u_6[p112]
			local v114 = v113 ~= nil and v113.present
			if v114 then
				v114 = v113.loaded
			end
			return v114
		end,
		["stale"] = function(p115) -- name: stale
			-- upvalues: (copy) v_u_6
			local v116 = v_u_6[p115]
			local v117 = v116 ~= nil and (v116.present and v116.loaded)
			if v117 then
				v117 = v116.stale
			end
			return v117
		end,
		["newer"] = function(p118) -- name: newer
			-- upvalues: (copy) v_u_6
			local v119 = v_u_6[p118]
			local v120 = v119 ~= nil and v119.present
			if v120 then
				v120 = v119.newer
			end
			return v120
		end,
		["get"] = function(p121) -- name: get
			-- upvalues: (copy) v_u_6, (ref) v_u_1
			local v122 = v_u_6[p121]
			if v122 and (v122.present and v122.loaded) then
				return v_u_1.copy(v122.profile)
			else
				return nil
			end
		end,
		["update"] = function(p123, p124, p125) -- name: update
			-- upvalues: (copy) v_u_6, (ref) v_u_1, (copy) p_u_4, (copy) v_u_22, (copy) p_u_5, (ref) v_u_29
			local v_u_126 = v_u_6[p123]
			if not (v_u_126 and v_u_126.present) then
				return false
			end
			local v127 = p125 ~= false
			local v128 = v_u_126.profile
			local v129 = v_u_1.copy(v128)
			local v130, v131 = pcall(p124, v129)
			local v132, v133
			if v130 then
				v132 = v_u_1.clean(v129)
				v133 = nil
			else
				v133 = tostring(v131)
				v132 = nil
			end
			local v134
			if v132 then
				v_u_126.profile = v132
				local v135 = v_u_126.pending
				table.insert(v135, p124)
				v_u_22(v_u_126, v128, v127)
				v134 = true
			else
				local v136 = ("%*: a profile change failed: %*"):format(v_u_126.userId, v133)
				local v137 = p_u_4.report
				if v137 then
					v137("warn", v136)
					v134 = false
				else
					v134 = false
				end
			end
			if not v134 then
				return false
			end
			local v138 = p_u_5.saveDelayS
			local v_u_139 = p_u_4.now() + v138
			local v140 = v_u_126.saveAt
			if not v140 or v140 > v_u_139 then
				v_u_126.saveAt = v_u_139
				p_u_4.delay(v138, function()
					-- upvalues: (copy) v_u_126, (copy) v_u_139, (ref) v_u_29
					if v_u_126.saveAt == v_u_139 then
						v_u_126.saveAt = nil
						v_u_29(v_u_126, "P1")
					end
				end)
			end
			return true
		end,
		["recordMatch"] = function(p141, p142) -- name: recordMatch
			-- upvalues: (ref) v_u_1, (copy) p_u_4, (copy) v_u_6, (copy) v_u_85, (copy) v_u_22, (ref) v_u_29
			if p141 <= 0 or p141 % 1 ~= 0 then
				return false
			end
			local v143, v144 = v_u_1.checkResult(p142)
			if not v143 then
				local v145 = ("%*: match result refused (%*)"):format(p141, v144)
				local v146 = p_u_4.report
				if v146 then
					v146("warn", v145)
				end
				return false
			end
			local v_u_147 = table.clone(p142)
			local v148 = v_u_6[p141] or v_u_85(p141, false)
			local function v150(p149)
				-- upvalues: (ref) v_u_1, (copy) v_u_147
				v_u_1.recordMatch(p149, v_u_147)
			end
			local v151 = v148.profile
			local v152 = v_u_1.copy(v151)
			local v153, v154 = pcall(v150, v152)
			local v155, v156
			if v153 then
				v155 = v_u_1.clean(v152)
				v156 = nil
			else
				v156 = tostring(v154)
				v155 = nil
			end
			if v155 then
				v148.profile = v155
				local v157 = v148.pending
				table.insert(v157, v150)
				v_u_22(v148, v151, true)
			else
				local v158 = ("%*: a profile change failed: %*"):format(v148.userId, v156)
				local v159 = p_u_4.report
				if v159 then
					v159("warn", v158)
				end
			end
			v_u_29(v148, "P0")
			return true
		end,
		["flush"] = function(p160) -- name: flush
			-- upvalues: (copy) v_u_6, (ref) v_u_29
			local v161 = v_u_6[p160]
			if not v161 then
				return true
			end
			v_u_29(v161, "P0")
			if v161.newer then
				return false
			end
			local v162
			if #v161.pending == 0 and v161.sending == nil then
				v162 = v161.saveAt == nil
			else
				v162 = false
			end
			if v162 then
				return true
			end
			local v163 = {
				["thread"] = nil,
				["result"] = nil,
				["thread"] = coroutine.running()
			}
			local v164 = v161.waiters
			table.insert(v164, v163)
			coroutine.yield()
			return v163.result == true
		end,
		["close"] = function() -- name: close
			-- upvalues: (ref) v_u_7, (copy) v_u_6, (ref) v_u_29
			v_u_7 = true
			for _, v165 in v_u_6 do
				v_u_29(v165, "P0")
			end
		end,
		["busy"] = function() -- name: busy
			-- upvalues: (copy) v_u_6
			for _, v166 in v_u_6 do
				if v166.newer or v166.sending == nil and #v166.pending <= 0 then
					continue
				end
				return true
			end
			return false
		end
	}
end
return v2