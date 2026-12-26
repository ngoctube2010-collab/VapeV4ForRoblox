local v_u_1 = require("./RevengeData")
local v2 = {}
local v_u_3 = {
	["P0"] = 0,
	["P1"] = 1,
	["P2"] = 2
}
local function v_u_10(p4, p5) -- name: same
	if p4.bought ~= p5.bought or (#p4.credits ~= #p5.credits or #p4.receipts ~= #p5.receipts) then
		return false
	end
	for v6, v7 in p4.credits do
		if p5.credits[v6] == v7 then
			continue
		end
		return false
	end
	for v8, v9 in p4.receipts do
		if p5.receipts[v8] == v9 then
			continue
		end
		return false
	end
	return true
end
function v2.new(p_u_11, p_u_12) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_10, (copy) v_u_3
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
	local function v_u_60(p_u_30, p31, p32, p33, p34) -- name: written
		-- upvalues: (ref) v_u_1, (copy) v_u_22, (copy) p_u_11, (ref) v_u_10, (copy) p_u_12, (ref) v_u_14, (ref) v_u_29, (copy) v_u_28, (copy) v_u_13
		p_u_30.sending = nil
		if p32 and p33 ~= nil then
			p_u_30.failures = 0
			local v35 = v_u_1.read(p33)
			if v35 then
				local v36 = p_u_30.data
				p_u_30.data = v_u_22(v35, p_u_30.pending)
				if p_u_30.stale then
					p_u_30.stale = false
					local v37 = ("%*: revenge record read back by a write after a failed read"):format(p_u_30.userId)
					local v38 = p_u_11.report
					if v38 then
						v38("info", v37)
					end
				end
				local v39 = p_u_11.changed
				if v39 and (p_u_30.present and (p_u_30.loaded and not v_u_10(v36, p_u_30.data))) then
					v39(p_u_30.userId, v_u_1.copy(p_u_30.data))
				end
			end
		elseif p32 then
			p_u_30.newer = true
			local v40 = p_u_30.pending
			table.clear(v40)
			local v41 = ("%*: revenge record stored by a newer release; this server no longer writes it"):format(p_u_30.userId)
			local v42 = p_u_11.report
			if v42 then
				v42("warn", v41)
			end
			local v43 = p_u_30.waiters
			p_u_30.waiters = {}
			for _, v44 in v43 do
				v44.result = false
				p_u_11.resume(v44.thread)
			end
		else
			p_u_30.failures = p_u_30.failures + 1
			if p_u_30.failures <= p_u_12.retries and not v_u_14 then
				local v45 = ("%*: revenge record write failed (%*); trying again in %* s"):format(p_u_30.userId, p34, p_u_12.retryS)
				local v46 = p_u_11.report
				if v46 then
					v46("warn", v45)
				end
				local v47 = table.clone(p31)
				table.move(p_u_30.pending, 1, #p_u_30.pending, #v47 + 1, v47)
				p_u_30.pending = v47
				local v48 = p_u_12.retryS
				local v_u_49 = p_u_11.now() + v48
				local v50 = p_u_30.saveAt
				if not v50 or v50 > v_u_49 then
					p_u_30.saveAt = v_u_49
					p_u_11.delay(v48, function()
						-- upvalues: (copy) p_u_30, (copy) v_u_49, (ref) v_u_29
						if p_u_30.saveAt == v_u_49 then
							p_u_30.saveAt = nil
							v_u_29(p_u_30, "P1")
						end
					end)
				end
			else
				local v51 = ("%*: revenge record write failed %* times (%*); %* changes lost"):format(p_u_30.userId, p_u_30.failures, p34, #p31)
				local v52 = p_u_11.report
				if v52 then
					v52("error", v51)
				end
				p_u_30.failures = 0
				local v53 = p_u_30.waiters
				p_u_30.waiters = {}
				for _, v54 in v53 do
					v54.result = false
					p_u_11.resume(v54.thread)
				end
			end
		end
		local v55 = p_u_30.again
		p_u_30.again = nil
		if #p_u_30.pending > 0 then
			if v55 then
				v_u_29(p_u_30, v55)
			elseif p_u_30.saveAt == nil then
				local v56 = p_u_12.saveDelayS
				local v_u_57 = p_u_11.now() + v56
				local v58 = p_u_30.saveAt
				if not v58 or v58 > v_u_57 then
					p_u_30.saveAt = v_u_57
					p_u_11.delay(v56, function()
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
			if v59 and (#p_u_30.waiters == 0 and v_u_13[p_u_30.userId] == p_u_30) then
				v_u_13[p_u_30.userId] = nil
			end
		end
	end
	v_u_29 = function(p_u_61, p_u_62)
		-- upvalues: (copy) p_u_11, (copy) v_u_13, (ref) v_u_3, (copy) v_u_28, (ref) v_u_1, (copy) v_u_22, (copy) v_u_60
		if p_u_61.newer then
			local v63 = p_u_61.pending
			table.clear(v63)
			local v64 = p_u_61.waiters
			p_u_61.waiters = {}
			for _, v65 in v64 do
				v65.result = false
				p_u_11.resume(v65.thread)
			end
			if not p_u_61.present then
				local v66
				if #p_u_61.pending == 0 and p_u_61.sending == nil then
					v66 = p_u_61.saveAt == nil
				else
					v66 = false
				end
				if v66 and (#p_u_61.waiters == 0 and v_u_13[p_u_61.userId] == p_u_61) then
					v_u_13[p_u_61.userId] = nil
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
				if v68 and (#p_u_61.waiters == 0 and v_u_13[p_u_61.userId] == p_u_61) then
					v_u_13[p_u_61.userId] = nil
				end
			end
		else
			local v_u_69 = p_u_61.pending
			p_u_61.pending = {}
			p_u_61.sending = v_u_69
			p_u_61.saveAt = nil
			p_u_11.spawn(function()
				-- upvalues: (ref) p_u_11, (copy) p_u_61, (copy) v_u_69, (ref) v_u_1, (ref) v_u_22, (copy) p_u_62, (ref) v_u_60
				local v70 = p_u_11.update
				local v71 = p_u_61.key
				local v_u_72 = v_u_69
				local function v75(p73)
					-- upvalues: (ref) v_u_1, (ref) v_u_22, (copy) v_u_72
					local v74 = v_u_1.read(p73)
					if v74 == nil then
						return nil
					else
						return v_u_1.encode((v_u_22(v74, v_u_72)))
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
		-- upvalues: (ref) v_u_1, (copy) v_u_13
		local v84 = {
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
			["userId"] = p82,
			["key"] = v_u_1.key(p82),
			["present"] = p83,
			["data"] = v_u_1.new(),
			["pending"] = {},
			["waiters"] = {}
		}
		v_u_13[p82] = v84
		return v84
	end
	local function v_u_107(p_u_86, p_u_87) -- name: load
		-- upvalues: (copy) p_u_11, (ref) v_u_1, (copy) v_u_22, (copy) p_u_12, (copy) v_u_13, (copy) v_u_107, (ref) v_u_10
		p_u_86.loading = true
		local v88 = p_u_11.get
		local v89 = p_u_86.key
		local v90, v91, v92, v93 = pcall(v88, v89, "P0")
		p_u_86.loading = false
		if not v90 then
			v93 = tostring(v91)
			v91 = false
			v92 = nil
		end
		if p_u_86.present then
			local v94 = p_u_86.data
			if v91 then
				local v95, v96 = v_u_1.read(v92)
				if v95 == nil then
					p_u_86.newer = true
					local v97 = p_u_86.pending
					table.clear(v97)
					local v98 = ("%*: revenge record stored by a newer release; nothing is written"):format(p_u_86.userId)
					local v99 = p_u_11.report
					if v99 then
						v99("warn", v98)
					end
				else
					if v96 then
						local v100 = ("%*: revenge record read with %*"):format(p_u_86.userId, v96)
						local v101 = p_u_11.report
						if v101 then
							v101("warn", v100)
						end
					end
					p_u_86.data = v_u_22(v_u_22(v95, p_u_86.sending), p_u_86.pending)
					p_u_86.stale = false
				end
			else
				p_u_86.stale = true
				if p_u_87 < p_u_12.retries then
					local v102 = ("%*: revenge record read failed (%*); trying again"):format(p_u_86.userId, v93)
					local v103 = p_u_11.report
					if v103 then
						v103("warn", v102)
					end
					p_u_11.delay(p_u_12.retryS, function()
						-- upvalues: (ref) v_u_13, (copy) p_u_86, (ref) v_u_107, (copy) p_u_87
						if v_u_13[p_u_86.userId] == p_u_86 and (p_u_86.present and (p_u_86.stale and not p_u_86.loading)) then
							v_u_107(p_u_86, p_u_87 + 1)
						end
					end)
				else
					local v104 = ("%*: revenge record read failed %* times (%*)"):format(p_u_86.userId, p_u_87, v93)
					local v105 = p_u_11.report
					if v105 then
						v105("error", v104)
					end
				end
			end
			p_u_86.loaded = true
			local v106 = p_u_11.changed
			if v106 and (p_u_86.present and (p_u_86.loaded and not v_u_10(v94, p_u_86.data))) then
				v106(p_u_86.userId, v_u_1.copy(p_u_86.data))
			end
		end
	end
	return {
		["join"] = function(p108) -- name: join
			-- upvalues: (copy) v_u_13, (copy) v_u_107, (copy) v_u_85
			local v109 = v_u_13[p108]
			if v109 then
				v109.present = true
				if not v109.loading and (not v109.loaded or v109.stale) then
					v_u_107(v109, 1)
				end
			else
				v_u_107(v_u_85(p108, true), 1)
				return
			end
		end,
		["leave"] = function(p110) -- name: leave
			-- upvalues: (copy) v_u_13, (ref) v_u_29
			local v111 = v_u_13[p110]
			if v111 and v111.present then
				v111.present = false
				v_u_29(v111, "P0")
			end
		end,
		["ready"] = function(p112) -- name: ready
			-- upvalues: (copy) v_u_13
			local v113 = v_u_13[p112]
			local v114 = v113 ~= nil and v113.present
			if v114 then
				v114 = v113.loaded
			end
			return v114
		end,
		["stale"] = function(p115) -- name: stale
			-- upvalues: (copy) v_u_13
			local v116 = v_u_13[p115]
			local v117 = v116 ~= nil and (v116.present and v116.loaded)
			if v117 then
				v117 = v116.stale
			end
			return v117
		end,
		["newer"] = function(p118) -- name: newer
			-- upvalues: (copy) v_u_13
			local v119 = v_u_13[p118]
			local v120 = v119 ~= nil and v119.present
			if v120 then
				v120 = v119.newer
			end
			return v120
		end,
		["get"] = function(p121) -- name: get
			-- upvalues: (copy) v_u_13, (ref) v_u_1
			local v122 = v_u_13[p121]
			if v122 and (v122.present and v122.loaded) then
				return v_u_1.copy(v122.data)
			else
				return nil
			end
		end,
		["update"] = function(p123, p124) -- name: update
			-- upvalues: (copy) v_u_13, (ref) v_u_1, (copy) p_u_11, (ref) v_u_10, (copy) p_u_12, (ref) v_u_29
			local v_u_125 = v_u_13[p123]
			if not v_u_125 or (not v_u_125.present or v_u_125.newer) then
				return false
			end
			local v126 = v_u_125.data
			local v127 = v_u_1.copy(v126)
			local v128, v129 = pcall(p124, v127)
			local v130, v131
			if v128 then
				v130 = v_u_1.read(v_u_1.encode(v127))
				v131 = nil
			else
				v131 = tostring(v129)
				v130 = nil
			end
			if not v130 then
				local v132 = ("%*: a revenge record change failed: %*"):format(p123, v131)
				local v133 = p_u_11.report
				if v133 then
					v133("warn", v132)
				end
				return false
			end
			v_u_125.data = v130
			local v134 = v_u_125.pending
			table.insert(v134, p124)
			local v135 = p_u_11.changed
			if v135 and (v_u_125.present and (v_u_125.loaded and not v_u_10(v126, v_u_125.data))) then
				v135(v_u_125.userId, v_u_1.copy(v_u_125.data))
			end
			local v136 = p_u_12.saveDelayS
			local v_u_137 = p_u_11.now() + v136
			local v138 = v_u_125.saveAt
			if not v138 or v138 > v_u_137 then
				v_u_125.saveAt = v_u_137
				p_u_11.delay(v136, function()
					-- upvalues: (copy) v_u_125, (copy) v_u_137, (ref) v_u_29
					if v_u_125.saveAt == v_u_137 then
						v_u_125.saveAt = nil
						v_u_29(v_u_125, "P1")
					end
				end)
			end
			return true
		end,
		["flush"] = function(p139) -- name: flush
			-- upvalues: (copy) v_u_13, (ref) v_u_29
			local v140 = v_u_13[p139]
			if not v140 then
				return true
			end
			v_u_29(v140, "P0")
			if v140.newer then
				return false
			end
			local v141
			if #v140.pending == 0 and v140.sending == nil then
				v141 = v140.saveAt == nil
			else
				v141 = false
			end
			if v141 then
				return true
			end
			local v142 = {
				["thread"] = nil,
				["result"] = nil,
				["thread"] = coroutine.running()
			}
			local v143 = v140.waiters
			table.insert(v143, v142)
			coroutine.yield()
			return v142.result == true
		end,
		["close"] = function() -- name: close
			-- upvalues: (ref) v_u_14, (copy) v_u_13, (ref) v_u_29
			v_u_14 = true
			for _, v144 in v_u_13 do
				v_u_29(v144, "P0")
			end
		end,
		["busy"] = function() -- name: busy
			-- upvalues: (copy) v_u_13
			for _, v145 in v_u_13 do
				if v145.newer or v145.sending == nil and #v145.pending <= 0 then
					continue
				end
				return true
			end
			return false
		end
	}
end
return v2