local v_u_1 = require("./CardsData")
local v2 = {}
local v_u_3 = {
	["P0"] = 0,
	["P1"] = 1,
	["P2"] = 2
}
local function v_u_4(_) -- name: keep end
local function v_u_10(p5, p6) -- name: deepSame
	-- upvalues: (copy) v_u_10
	if p5 == p6 then
		return true
	end
	if type(p5) ~= "table" or type(p6) ~= "table" then
		return false
	end
	for v7, v8 in p5 do
		if v_u_10(v8, p6[v7]) then
			continue
		end
		return false
	end
	for v9 in p6 do
		if p5[v9] ~= nil then
			continue
		end
		return false
	end
	return true
end
function v2.new(p_u_11, p_u_12) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_10, (copy) v_u_3, (copy) v_u_4
	local v_u_13 = {}
	local v_u_14 = false
	local function v_u_22(p15, p16) -- name: replay
		-- upvalues: (ref) v_u_1
		for _, v17 in p16 or {} do
			local v18 = v_u_1.copy(p15)
			local v19, v20 = pcall(v17, v18)
			local v21
			if v19 then
				v21 = v_u_1.read(v_u_1.encode(v18))
			else
				tostring(v20)
				v21 = nil
			end
			if not v21 then
				continue
			end
			p15 = v21
		end
		return p15
	end
	local function v_u_28(p23, p24) -- name: settle
		-- upvalues: (copy) p_u_11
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
			p_u_11.resume(v27.thread)
		end
	end
	local v_u_29 = nil
	local function v_u_61(p_u_30, p31, p32, p33, p34) -- name: written
		-- upvalues: (ref) v_u_1, (copy) v_u_22, (copy) p_u_11, (ref) v_u_10, (copy) p_u_12, (ref) v_u_14, (ref) v_u_29, (copy) v_u_28, (copy) v_u_13
		p_u_30.sending = nil
		if p32 and p33 ~= nil then
			p_u_30.failures = 0
			local v35 = v_u_1.read(p33)
			if v35 then
				p_u_30.stored = true
				local v36 = p_u_30.data
				p_u_30.data = v_u_22(v35, p_u_30.pending)
				if p_u_30.stale then
					p_u_30.stale = false
					local v37 = ("%*: cards record read back by a write after a failed read"):format(p_u_30.userId)
					local v38 = p_u_11.report
					if v38 then
						v38("info", v37)
					end
				end
				local v39 = p_u_11.changed
				if v39 and (p_u_30.present and p_u_30.loaded) then
					local v40 = p_u_30.data
					if not v_u_10(v_u_1.encode(v36), v_u_1.encode(v40)) then
						v39(p_u_30.userId, v_u_1.copy(p_u_30.data))
					end
				end
			end
		elseif p32 then
			p_u_30.newer = true
			local v41 = p_u_30.pending
			table.clear(v41)
			local v42 = ("%*: cards record stored by a newer release; this server no longer writes it"):format(p_u_30.userId)
			local v43 = p_u_11.report
			if v43 then
				v43("warn", v42)
			end
			local v44 = p_u_30.waiters
			p_u_30.waiters = {}
			for _, v45 in v44 do
				v45.result = false
				p_u_11.resume(v45.thread)
			end
		else
			p_u_30.failures = p_u_30.failures + 1
			if p_u_30.failures <= p_u_12.retries and not v_u_14 then
				local v46 = ("%*: cards record write failed (%*); trying again in %* s"):format(p_u_30.userId, p34, p_u_12.retryS)
				local v47 = p_u_11.report
				if v47 then
					v47("warn", v46)
				end
				local v48 = table.clone(p31)
				table.move(p_u_30.pending, 1, #p_u_30.pending, #v48 + 1, v48)
				p_u_30.pending = v48
				local v49 = p_u_12.retryS
				local v_u_50 = p_u_11.now() + v49
				local v51 = p_u_30.saveAt
				if not v51 or v51 > v_u_50 then
					p_u_30.saveAt = v_u_50
					p_u_11.delay(v49, function()
						-- upvalues: (copy) p_u_30, (copy) v_u_50, (ref) v_u_29
						if p_u_30.saveAt == v_u_50 then
							p_u_30.saveAt = nil
							v_u_29(p_u_30, "P1")
						end
					end)
				end
			else
				local v52 = ("%*: cards record write failed %* times (%*); %* changes lost"):format(p_u_30.userId, p_u_30.failures, p34, #p31)
				local v53 = p_u_11.report
				if v53 then
					v53("error", v52)
				end
				p_u_30.failures = 0
				local v54 = p_u_30.waiters
				p_u_30.waiters = {}
				for _, v55 in v54 do
					v55.result = false
					p_u_11.resume(v55.thread)
				end
			end
		end
		local v56 = p_u_30.again
		p_u_30.again = nil
		if #p_u_30.pending > 0 then
			if v56 then
				v_u_29(p_u_30, v56)
			elseif p_u_30.saveAt == nil then
				local v57 = p_u_12.saveDelayS
				local v_u_58 = p_u_11.now() + v57
				local v59 = p_u_30.saveAt
				if not v59 or v59 > v_u_58 then
					p_u_30.saveAt = v_u_58
					p_u_11.delay(v57, function()
						-- upvalues: (copy) p_u_30, (copy) v_u_58, (ref) v_u_29
						if p_u_30.saveAt == v_u_58 then
							p_u_30.saveAt = nil
							v_u_29(p_u_30, "P1")
						end
					end)
				end
			end
		end
		v_u_28(p_u_30)
		if not p_u_30.present then
			local v60
			if #p_u_30.pending == 0 and p_u_30.sending == nil then
				v60 = p_u_30.saveAt == nil
			else
				v60 = false
			end
			if v60 and (#p_u_30.waiters == 0 and v_u_13[p_u_30.userId] == p_u_30) then
				v_u_13[p_u_30.userId] = nil
			end
		end
	end
	v_u_29 = function(p_u_62, p_u_63)
		-- upvalues: (copy) p_u_11, (copy) v_u_13, (ref) v_u_3, (copy) v_u_28, (ref) v_u_1, (copy) v_u_22, (copy) v_u_61
		if p_u_62.newer then
			local v64 = p_u_62.pending
			table.clear(v64)
			local v65 = p_u_62.waiters
			p_u_62.waiters = {}
			for _, v66 in v65 do
				v66.result = false
				p_u_11.resume(v66.thread)
			end
			if not p_u_62.present then
				local v67
				if #p_u_62.pending == 0 and p_u_62.sending == nil then
					v67 = p_u_62.saveAt == nil
				else
					v67 = false
				end
				if v67 and (#p_u_62.waiters == 0 and v_u_13[p_u_62.userId] == p_u_62) then
					v_u_13[p_u_62.userId] = nil
				end
			end
			return
		elseif p_u_62.sending then
			local v68 = p_u_62.again
			if v68 == nil or v_u_3[p_u_63] < v_u_3[v68] then
				p_u_62.again = p_u_63
			end
			return
		elseif #p_u_62.pending == 0 then
			v_u_28(p_u_62)
			if not p_u_62.present then
				local v69
				if #p_u_62.pending == 0 and p_u_62.sending == nil then
					v69 = p_u_62.saveAt == nil
				else
					v69 = false
				end
				if v69 and (#p_u_62.waiters == 0 and v_u_13[p_u_62.userId] == p_u_62) then
					v_u_13[p_u_62.userId] = nil
				end
			end
		else
			local v_u_70 = p_u_62.pending
			p_u_62.pending = {}
			p_u_62.sending = v_u_70
			p_u_62.saveAt = nil
			p_u_11.spawn(function()
				-- upvalues: (ref) p_u_11, (copy) p_u_62, (copy) v_u_70, (ref) v_u_1, (ref) v_u_22, (copy) p_u_63, (ref) v_u_61
				local v71 = p_u_11.update
				local v72 = p_u_62.key
				local v_u_73 = v_u_70
				local function v76(p74)
					-- upvalues: (ref) v_u_1, (ref) v_u_22, (copy) v_u_73
					local v75 = v_u_1.read(p74)
					if v75 == nil then
						return nil
					else
						return v_u_1.encode((v_u_22(v75, v_u_73)))
					end
				end
				local v77 = p_u_63
				local v78 = { p_u_62.userId }
				local v79, v80, v81, v82 = pcall(v71, v72, v76, v77, v78)
				if v79 then
					v_u_61(p_u_62, v_u_70, v80, v81, v82)
				else
					v_u_61(p_u_62, v_u_70, false, nil, (tostring(v80)))
				end
			end)
		end
	end
	local function v_u_86(p83, p84) -- name: newEntry
		-- upvalues: (ref) v_u_1, (copy) v_u_13
		local v85 = {
			["userId"] = nil,
			["key"] = nil,
			["present"] = nil,
			["data"] = nil,
			["loaded"] = false,
			["loading"] = false,
			["stale"] = false,
			["newer"] = false,
			["stored"] = false,
			["pending"] = nil,
			["sending"] = nil,
			["again"] = nil,
			["saveAt"] = nil,
			["failures"] = 0,
			["waiters"] = nil,
			["userId"] = p83,
			["key"] = v_u_1.key(p83),
			["present"] = p84,
			["data"] = v_u_1.new(),
			["pending"] = {},
			["waiters"] = {}
		}
		v_u_13[p83] = v85
		return v85
	end
	local function v_u_114(p_u_87, p_u_88) -- name: load
		-- upvalues: (copy) p_u_11, (ref) v_u_1, (copy) v_u_22, (ref) v_u_4, (copy) p_u_12, (ref) v_u_29, (copy) v_u_13, (copy) v_u_114, (ref) v_u_10
		p_u_87.loading = true
		local v89 = p_u_11.get
		local v90 = p_u_87.key
		local v91, v92, v93, v94 = pcall(v89, v90, "P0")
		p_u_87.loading = false
		if not v91 then
			v94 = tostring(v92)
			v92 = false
			v93 = nil
		end
		if p_u_87.present then
			local v95 = p_u_87.data
			if v92 then
				local v96, v97 = v_u_1.read(v93)
				if v96 == nil then
					p_u_87.newer = true
					local v98 = p_u_87.pending
					table.clear(v98)
					local v99 = ("%*: cards record stored by a newer release; nothing is written"):format(p_u_87.userId)
					local v100 = p_u_11.report
					if v100 then
						v100("warn", v99)
					end
				else
					if v97 then
						local v101 = ("%*: cards record read with %*"):format(p_u_87.userId, v97)
						local v102 = p_u_11.report
						if v102 then
							v102("warn", v101)
						end
					end
					p_u_87.data = v_u_22(v_u_22(v96, p_u_87.sending), p_u_87.pending)
					p_u_87.stale = false
					p_u_87.stored = p_u_87.stored or v93 ~= nil
					if v_u_1.outdated(v93) and #p_u_87.pending == 0 then
						local v103 = p_u_87.pending
						local v104 = v_u_4
						table.insert(v103, v104)
						local v105 = p_u_12.saveDelayS
						local v_u_106 = p_u_11.now() + v105
						local v107 = p_u_87.saveAt
						if not v107 or v107 > v_u_106 then
							p_u_87.saveAt = v_u_106
							p_u_11.delay(v105, function()
								-- upvalues: (copy) p_u_87, (copy) v_u_106, (ref) v_u_29
								if p_u_87.saveAt == v_u_106 then
									p_u_87.saveAt = nil
									v_u_29(p_u_87, "P1")
								end
							end)
						end
					end
				end
			else
				p_u_87.stale = true
				if p_u_88 < p_u_12.retries then
					local v108 = ("%*: cards record read failed (%*); trying again"):format(p_u_87.userId, v94)
					local v109 = p_u_11.report
					if v109 then
						v109("warn", v108)
					end
					p_u_11.delay(p_u_12.retryS, function()
						-- upvalues: (ref) v_u_13, (copy) p_u_87, (ref) v_u_114, (copy) p_u_88
						if v_u_13[p_u_87.userId] == p_u_87 and (p_u_87.present and (p_u_87.stale and not p_u_87.loading)) then
							v_u_114(p_u_87, p_u_88 + 1)
						end
					end)
				else
					local v110 = ("%*: cards record read failed %* times (%*)"):format(p_u_87.userId, p_u_88, v94)
					local v111 = p_u_11.report
					if v111 then
						v111("error", v110)
					end
				end
			end
			p_u_87.loaded = true
			local v112 = p_u_11.changed
			if v112 and (p_u_87.present and p_u_87.loaded) then
				local v113 = p_u_87.data
				if not v_u_10(v_u_1.encode(v95), v_u_1.encode(v113)) then
					v112(p_u_87.userId, v_u_1.copy(p_u_87.data))
				end
			end
		end
	end
	return {
		["join"] = function(p115) -- name: join
			-- upvalues: (copy) v_u_13, (copy) v_u_114, (copy) v_u_86
			local v116 = v_u_13[p115]
			if v116 then
				v116.present = true
				if not v116.loading and (not v116.loaded or v116.stale) then
					v_u_114(v116, 1)
				end
			else
				v_u_114(v_u_86(p115, true), 1)
				return
			end
		end,
		["leave"] = function(p117) -- name: leave
			-- upvalues: (copy) v_u_13, (ref) v_u_29
			local v118 = v_u_13[p117]
			if v118 and v118.present then
				v118.present = false
				v_u_29(v118, "P0")
			end
		end,
		["ready"] = function(p119) -- name: ready
			-- upvalues: (copy) v_u_13
			local v120 = v_u_13[p119]
			local v121 = v120 ~= nil and v120.present
			if v121 then
				v121 = v120.loaded
			end
			return v121
		end,
		["stale"] = function(p122) -- name: stale
			-- upvalues: (copy) v_u_13
			local v123 = v_u_13[p122]
			local v124 = v123 ~= nil and (v123.present and v123.loaded)
			if v124 then
				v124 = v123.stale
			end
			return v124
		end,
		["newer"] = function(p125) -- name: newer
			-- upvalues: (copy) v_u_13
			local v126 = v_u_13[p125]
			local v127 = v126 ~= nil and v126.present
			if v127 then
				v127 = v126.newer
			end
			return v127
		end,
		["stored"] = function(p128) -- name: stored
			-- upvalues: (copy) v_u_13
			local v129 = v_u_13[p128]
			local v130 = v129 ~= nil and v129.present
			if v130 then
				v130 = v129.stored
			end
			return v130
		end,
		["get"] = function(p131) -- name: get
			-- upvalues: (copy) v_u_13, (ref) v_u_1
			local v132 = v_u_13[p131]
			if v132 and (v132.present and v132.loaded) then
				return v_u_1.copy(v132.data)
			else
				return nil
			end
		end,
		["update"] = function(p133, p134) -- name: update
			-- upvalues: (copy) v_u_13, (ref) v_u_1, (copy) p_u_11, (ref) v_u_10, (copy) p_u_12, (ref) v_u_29
			local v_u_135 = v_u_13[p133]
			if not v_u_135 or (not v_u_135.present or v_u_135.newer) then
				return false
			end
			local v136 = v_u_135.data
			local v137 = v_u_1.copy(v136)
			local v138, v139 = pcall(p134, v137)
			local v140, v141
			if v138 then
				v140 = v_u_1.read(v_u_1.encode(v137))
				v141 = nil
			else
				v141 = tostring(v139)
				v140 = nil
			end
			if not v140 then
				local v142 = ("%*: a cards record change failed: %*"):format(p133, v141)
				local v143 = p_u_11.report
				if v143 then
					v143("warn", v142)
				end
				return false
			end
			v_u_135.data = v140
			local v144 = v_u_135.pending
			table.insert(v144, p134)
			local v145 = p_u_11.changed
			if v145 and (v_u_135.present and v_u_135.loaded) then
				local v146 = v_u_135.data
				if not v_u_10(v_u_1.encode(v136), v_u_1.encode(v146)) then
					v145(v_u_135.userId, v_u_1.copy(v_u_135.data))
				end
			end
			local v147 = p_u_12.saveDelayS
			local v_u_148 = p_u_11.now() + v147
			local v149 = v_u_135.saveAt
			if not v149 or v149 > v_u_148 then
				v_u_135.saveAt = v_u_148
				p_u_11.delay(v147, function()
					-- upvalues: (copy) v_u_135, (copy) v_u_148, (ref) v_u_29
					if v_u_135.saveAt == v_u_148 then
						v_u_135.saveAt = nil
						v_u_29(v_u_135, "P1")
					end
				end)
			end
			return true
		end,
		["updateAway"] = function(p150, p151) -- name: updateAway
			-- upvalues: (copy) v_u_13, (copy) v_u_86, (ref) v_u_1, (copy) p_u_11, (ref) v_u_10, (ref) v_u_29
			local v152 = v_u_13[p150] or v_u_86(p150, false)
			if v152.newer then
				return false
			end
			if v152.present and v152.loaded then
				local v153 = v152.data
				local v154 = v_u_1.copy(v153)
				local v155, v156 = pcall(p151, v154)
				local v157
				if v155 then
					v157 = v_u_1.read(v_u_1.encode(v154))
				else
					tostring(v156)
					v157 = nil
				end
				if v157 then
					v152.data = v157
					local v158 = p_u_11.changed
					if v158 and (v152.present and v152.loaded) then
						local v159 = v152.data
						if not v_u_10(v_u_1.encode(v153), v_u_1.encode(v159)) then
							v158(v152.userId, v_u_1.copy(v152.data))
						end
					end
				end
			end
			local v160 = v152.pending
			table.insert(v160, p151)
			v_u_29(v152, "P0")
			return true
		end,
		["flush"] = function(p161) -- name: flush
			-- upvalues: (copy) v_u_13, (ref) v_u_29
			local v162 = v_u_13[p161]
			if not v162 then
				return true
			end
			v_u_29(v162, "P0")
			if v162.newer then
				return false
			end
			local v163
			if #v162.pending == 0 and v162.sending == nil then
				v163 = v162.saveAt == nil
			else
				v163 = false
			end
			if v163 then
				return true
			end
			local v164 = {
				["thread"] = nil,
				["result"] = nil,
				["thread"] = coroutine.running()
			}
			local v165 = v162.waiters
			table.insert(v165, v164)
			coroutine.yield()
			return v164.result == true
		end,
		["close"] = function() -- name: close
			-- upvalues: (ref) v_u_14, (copy) v_u_13, (ref) v_u_29
			v_u_14 = true
			for _, v166 in v_u_13 do
				v_u_29(v166, "P0")
			end
		end,
		["busy"] = function() -- name: busy
			-- upvalues: (copy) v_u_13
			for _, v167 in v_u_13 do
				if v167.newer or v167.sending == nil and #v167.pending <= 0 then
					continue
				end
				return true
			end
			return false
		end
	}
end
return v2