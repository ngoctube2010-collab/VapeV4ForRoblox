local v_u_1 = require("./Backoff")
local v_u_2 = require("./CircuitBreaker")
local v_u_3 = require("./HttpBudget")
return {
	["encodeSegment"] = function(p4) -- name: encodeSegment
		return string.gsub(p4, "[^%w%-_%.~]", function(p5)
			return string.format("%%%02X", string.byte(p5))
		end)
	end,
	["new"] = function(p_u_6, p_u_7) -- name: new
		-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_1
		local v_u_8 = v_u_3.new(p_u_6.budget)
		local v_u_9 = v_u_2.new(p_u_6.breaker)
		local v_u_10 = "lobby"
		local v_u_11 = ""
		local v_u_12 = p_u_6.authHeader
		local v_u_13 = nil
		local v_u_14 = (-1 / 0)
		local v_u_15 = "ok"
		local v16 = {}
		local function v_u_23(p17) -- name: currentSecret
			-- upvalues: (copy) p_u_7, (ref) v_u_13, (ref) v_u_14, (copy) p_u_6
			local v18 = p_u_7.getSecret
			if v18 == nil then
				return nil
			end
			local v19 = p_u_7.now()
			if p17 or (v_u_13 == nil or v19 - v_u_14 >= p_u_6.secretRefreshS) then
				local v20, v21 = pcall(v18)
				if v20 and v21 ~= nil then
					v_u_13 = v21
					v_u_14 = v19
				elseif v_u_13 == nil then
					local v22 = ("GetSecret failed: %*"):format((tostring(v21)))
					if p_u_7.log then
						p_u_7.log("secret", v22)
					end
				end
			end
			return v_u_13
		end
		local function v_u_38(p_u_24, p25) -- name: withDeadline
			-- upvalues: (copy) p_u_7
			local v_u_26 = false
			local v_u_27 = false
			local v_u_28 = nil
			local v_u_29 = p_u_7.running()
			local v_u_30 = nil
			v_u_30 = p_u_7.delay(p25, function()
				-- upvalues: (ref) v_u_26, (ref) v_u_28, (ref) v_u_30, (ref) v_u_27, (ref) p_u_7, (copy) v_u_29
				local v31 = {
					["kind"] = "timeout"
				}
				if not v_u_26 then
					v_u_26 = true
					v_u_28 = v31
					if v_u_30 then
						v_u_30()
					end
					if v_u_27 then
						v_u_27 = false
						p_u_7.resume(v_u_29)
					end
				end
			end)
			p_u_7.spawn(function()
				-- upvalues: (ref) p_u_7, (copy) p_u_24, (ref) v_u_26, (ref) v_u_28, (ref) v_u_30, (ref) v_u_27, (copy) v_u_29
				local v32 = p_u_7.wire
				local v33 = p_u_24
				local v34, v35 = pcall(v32, v33)
				if v34 then
					local v36 = {
						["kind"] = "response",
						["response"] = nil,
						["response"] = v35
					}
					if v_u_26 then
						return
					end
					v_u_26 = true
					v_u_28 = v36
					if v_u_30 then
						v_u_30()
					end
					if v_u_27 then
						v_u_27 = false
						p_u_7.resume(v_u_29)
						return
					end
				else
					local v37 = {
						["kind"] = "error",
						["message"] = nil,
						["message"] = tostring(v35)
					}
					if v_u_26 then
						return
					end
					v_u_26 = true
					v_u_28 = v37
					if v_u_30 then
						v_u_30()
					end
					if v_u_27 then
						v_u_27 = false
						p_u_7.resume(v_u_29)
					end
				end
			end)
			if not v_u_26 then
				v_u_27 = true
				coroutine.yield()
			end
			return v_u_28
		end
		local function v_u_46(p39, p40, p41) -- name: headersFor
			-- upvalues: (ref) v_u_10, (copy) p_u_6, (ref) v_u_11, (copy) p_u_7, (copy) v_u_23, (ref) v_u_12
			local v42 = {
				["accept"] = "application/json",
				["x-sg-place"] = v_u_10
			}
			local v43 = p_u_6.contract
			v42["x-sg-contract"] = tostring(v43)
			v42["x-sg-priority"] = p39.priority
			if v_u_11 ~= "" then
				v42["x-sg-job"] = v_u_11
			end
			if p41 then
				v42["content-type"] = "application/json"
			end
			if p40 then
				v42["x-request-id"] = p40
			end
			if p_u_7.getSecret then
				local v44 = v_u_23(false)
				if v44 == nil then
					return v42, false
				end
				local v45 = v_u_12
				if v_u_12 == p_u_6.authHeader then
					v44 = p_u_7.bearer(v44)
				end
				v42[v45] = v44
			end
			return v42, true
		end
		local v_u_47 = false
		local function v_u_72(p48, p49, p50, p51) -- name: attempt
			-- upvalues: (copy) v_u_46, (copy) p_u_6, (copy) v_u_38, (copy) p_u_7, (ref) v_u_12, (ref) v_u_47, (ref) v_u_1
			local v52, v53 = v_u_46(p48, p49, p50 ~= nil)
			if not v53 then
				return {
					["status"] = 0,
					["body"] = nil,
					["failure"] = "noSecret",
					["retryAfterMs"] = nil,
					["attempts"] = nil,
					["attempts"] = p51
				}
			end
			local v54 = v_u_38({
				["Url"] = p_u_6.baseUrl .. p48.path,
				["Method"] = p48.method,
				["Headers"] = v52,
				["Body"] = p50,
				["Path"] = p48.path,
				["Payload"] = p48.body
			}, p48.timeoutS)
			if v54.kind == "timeout" then
				local v55 = ("%* %* timed out after %* s"):format(p48.method, p48.path, p48.timeoutS)
				if p_u_7.log then
					p_u_7.log("timeout", v55)
				end
				return {
					["status"] = 0,
					["body"] = nil,
					["failure"] = "timeout",
					["retryAfterMs"] = nil,
					["attempts"] = nil,
					["attempts"] = p51
				}
			end
			if v54.kind ~= "error" then
				local v56 = v54.response
				local v57 = v56.Headers or {}
				local v58 = v56.Decoded
				local v59 = nil
				if v58 == nil then
					local v60 = v56.Body
					if type(v60) == "string" and v56.Body ~= "" then
						local v61 = p_u_7.decode
						local v62 = v56.Body
						local v63, v64 = pcall(v61, v62)
						if v63 then
							v58 = v64
						elseif v56.StatusCode >= 200 and v56.StatusCode < 300 then
							v59 = "badBody"
						end
					end
				end
				return {
					["status"] = v56.StatusCode,
					["body"] = v58,
					["failure"] = v59,
					["retryAfterMs"] = v_u_1.retryAfterMs(v57, v58),
					["attempts"] = p51
				}
			end
			local v65 = v54.message
			local v66 = string.lower(v65)
			local v67
			if string.find(v66, "header", 1, true) == nil then
				v67 = false
			else
				v67 = string.find(v66, "httperror", 1, true) == nil
			end
			if v67 then
				local v68
				if v_u_12 == p_u_6.authHeader then
					v68 = p_u_6.fallbackAuthHeader
				else
					v68 = p_u_6.authHeader
				end
				v_u_12 = v68
				local v69 = ("request refused over a header; now using %*"):format(v_u_12)
				if p_u_7.log then
					p_u_7.log("header", v69)
				end
			end
			local v70 = ("%* %* failed: %*"):format(p48.method, p48.path, v54.message)
			if p_u_7.log then
				p_u_7.log("transport", v70)
			end
			local v71 = v54.message
			v_u_47 = string.find(string.lower(v71), "http requests are not enabled", 1, true) ~= nil
			return {
				["status"] = 0,
				["body"] = nil,
				["failure"] = "transport",
				["retryAfterMs"] = nil,
				["attempts"] = nil,
				["attempts"] = p51
			}
		end
		local function v_u_78(p73) -- name: acquire
			-- upvalues: (copy) p_u_6, (copy) v_u_8, (copy) p_u_7
			local v74
			if p73 == "p1" then
				v74 = p_u_6.maxWaitS.p1
			else
				v74 = p73 ~= "p2" and 0 or p_u_6.maxWaitS.p2
			end
			local v75 = 0
			while true do
				local v76, v77 = v_u_8.tryAcquire(p73, p_u_7.now())
				if v76 then
					break
				end
				if v74 < v75 + v77 then
					return false
				end
				p_u_7.sleep(v77)
				v75 = v75 + v77
			end
			return true
		end
		function v16.send(p79) -- name: send
			-- upvalues: (copy) p_u_7, (copy) p_u_6, (ref) v_u_12, (copy) v_u_9, (copy) v_u_78, (ref) v_u_47, (copy) v_u_72, (ref) v_u_15, (ref) v_u_13, (ref) v_u_14, (ref) v_u_1
			local v80
			if p79.body == nil then
				v80 = nil
			else
				local v81 = p_u_7.encode
				local v82 = p79.body
				local v83
				v83, v80 = pcall(v81, v82)
				if not v83 then
					local v84 = ("%*: the body does not encode: %*"):format(p79.path, (tostring(v80)))
					if p_u_7.log then
						p_u_7.log("encode", v84)
					end
					return {
						["status"] = 0,
						["body"] = nil,
						["failure"] = "encode",
						["retryAfterMs"] = nil,
						["attempts"] = 0
					}
				end
				if #v80 > p_u_6.maxRequestBytes then
					local v85 = ("%*: the body is %* bytes (limit %*)"):format(p79.path, #v80, p_u_6.maxRequestBytes)
					if p_u_7.log then
						p_u_7.log("tooLarge", v85)
					end
					return {
						["status"] = 0,
						["body"] = nil,
						["failure"] = "tooLarge",
						["retryAfterMs"] = nil,
						["attempts"] = 0
					}
				end
			end
			local v86
			if p79.method == "GET" then
				v86 = nil
			else
				v86 = p_u_7.guid()
			end
			local v87 = v_u_12
			local v88 = nil
			local v89 = 0
			local v90 = false
			local v91 = 0
			local v92 = 0
			while true do
				local v93 = v_u_9.allow(p79.priority, p_u_7.now())
				if v93 == "reject" then
					break
				end
				v90 = v93 == "once" and true or v90
				if not v_u_78(p79.priority) then
					return v88 or {
						["status"] = 0,
						["body"] = nil,
						["failure"] = "budget",
						["retryAfterMs"] = nil,
						["attempts"] = nil,
						["attempts"] = v89
					}
				end
				v89 = v89 + 1
				v_u_47 = false
				v88 = v_u_72(p79, v86, v80, v89)
				local v94 = v88.status
				if v88.failure == "noSecret" then
					return v88
				end
				if v94 == 401 then
					v_u_9.onSuccess()
					local v95 = v_u_9.degraded(p_u_7.now(), p_u_6.degradedAfterS) and "degraded" or "ok"
					if v95 ~= v_u_15 then
						v_u_15 = v95
						if p_u_7.onState then
							p_u_7.onState(v95)
						end
					end
					if v92 >= 2 or p_u_7.getSecret == nil then
						v_u_12 = v87
						return v88
					end
					v92 = v92 + 1
					if v92 == 1 then
						local v96 = p_u_7.getSecret
						if v96 == nil then
							continue
						end
						local v97 = p_u_7.now()
						local v98, v99 = pcall(v96)
						if v98 and v99 ~= nil then
							v_u_13 = v99
							v_u_14 = v97
						else
							if v_u_13 ~= nil then
								continue
							end
							local v100 = ("GetSecret failed: %*"):format((tostring(v99)))
							if not p_u_7.log then
								continue
							end
							p_u_7.log("secret", v100)
						end
					else
						local v101
						if v_u_12 == p_u_6.authHeader then
							v101 = p_u_6.fallbackAuthHeader
						else
							v101 = p_u_6.authHeader
						end
						v_u_12 = v101
					end
				else
					if v94 == 0 or v94 >= 500 then
						v_u_9.onFailure(p_u_7.now(), p_u_7.random())
					else
						v_u_9.onSuccess()
					end
					local v102 = v_u_9.degraded(p_u_7.now(), p_u_6.degradedAfterS) and "degraded" or "ok"
					if v102 ~= v_u_15 then
						v_u_15 = v102
						if p_u_7.onState then
							p_u_7.onState(v102)
						end
					end
					local v103 = v_u_1.isRetryable
					local v104 = v88.body
					local v105
					if type(v104) == "table" then
						local v106 = v104.error
						if type(v106) == "table" then
							local v107 = v106.retryable
							if type(v107) == "boolean" then
								v105 = v106.retryable
							else
								v105 = nil
							end
						else
							v105 = nil
						end
					else
						v105 = nil
					end
					if not v103(v94, v105) then
						return v88
					end
					if v90 or (v_u_47 or v_u_9.isOpen(p_u_7.now())) then
						return v88
					end
					if p79.maxRetries ~= nil and p79.maxRetries <= v91 then
						return v88
					end
					v91 = v91 + 1
					local v108 = v_u_1.delayS(v91, v88.retryAfterMs, p_u_7.random(), p_u_6.backoff)
					if v108 == nil then
						return v88
					end
					p_u_7.sleep(v108)
				end
			end
			return v88 or {
				["status"] = 0,
				["body"] = nil,
				["failure"] = "circuitOpen",
				["retryAfterMs"] = nil,
				["attempts"] = nil,
				["attempts"] = v89
			}
		end
		function v16.identify(p109, p110) -- name: identify
			-- upvalues: (ref) v_u_10, (ref) v_u_11
			v_u_10 = p109
			v_u_11 = p110
		end
		function v16.isOpen() -- name: isOpen
			-- upvalues: (copy) v_u_9, (copy) p_u_7
			return v_u_9.isOpen(p_u_7.now())
		end
		function v16.isDegraded() -- name: isDegraded
			-- upvalues: (ref) v_u_15
			return v_u_15 == "degraded"
		end
		function v16.perMinute() -- name: perMinute
			-- upvalues: (copy) v_u_8, (copy) p_u_7
			return v_u_8.count(p_u_7.now())
		end
		function v16.refreshSecret() -- name: refreshSecret
			-- upvalues: (ref) v_u_13, (ref) v_u_14
			v_u_13 = nil
			v_u_14 = (-1 / 0)
		end
		return v16
	end
}