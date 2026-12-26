local v_u_1 = {}
local v2 = table.freeze
local v3 = {
	["batchMax"] = 50,
	["retry"] = nil,
	["retry"] = table.freeze({
		["failure"] = table.freeze({
			["delayS"] = 1,
			["attempts"] = 5
		}),
		["flooded"] = table.freeze({
			["delayS"] = 15,
			["attempts"] = 3
		}),
		["gameEnded"] = table.freeze({
			["delayS"] = 5,
			["attempts"] = 6
		})
	})
}
v_u_1.DEFAULTS = v2(v3)
v_u_1.SETTLE_S = 15
v_u_1.FORGET_S = 120
v_u_1.RESERVE_GAP_S = 2
local v_u_4 = {
	["Failure"] = "failure",
	["Flooded"] = "flooded",
	["GameEnded"] = "gameEnded"
}
local v_u_5 = {
	["GameFull"] = true,
	["Unauthorized"] = true,
	["GameNotFound"] = true
}
function v_u_1.classOf(p6) -- name: classOf
	-- upvalues: (copy) v_u_5, (copy) v_u_4
	return p6 ~= "Success" and (p6 ~= "IsTeleporting" and not v_u_5[p6]) and (v_u_4[p6] or "failure") or nil
end
function v_u_1.decide(p7, p8, p9) -- name: decide
	-- upvalues: (copy) v_u_1, (copy) v_u_5, (copy) v_u_4
	local v10 = p9 or v_u_1.DEFAULTS
	if p7 == "Success" then
		return {
			["action"] = "done"
		}
	end
	if p7 == "IsTeleporting" then
		return {
			["action"] = "wait"
		}
	end
	if v_u_5[p7] then
		return {
			["action"] = "giveUp",
			["reason"] = nil,
			["reason"] = p7
		}
	end
	local v11 = v_u_1.classOf(p7) or "failure"
	local v12 = v10.retry[v11]
	return (p8[v11] or 0) >= v12.attempts and {
		["action"] = "giveUp",
		["reason"] = nil,
		["reason"] = not v_u_4[p7] and "Failure" or p7
	} or {
		["action"] = "retry",
		["delayS"] = nil,
		["class"] = nil,
		["delayS"] = v12.delayS,
		["class"] = v11
	}
end
function v_u_1.count(p13, p14) -- name: count
	p13[p14] = (p13[p14] or 0) + 1
end
function v_u_1.batches(p15, p16) -- name: batches
	-- upvalues: (copy) v_u_1
	local v17 = p16 or v_u_1.DEFAULTS.batchMax
	local v18 = v17 >= 1
	assert(v18, "TeleportPolicy.batches: the batch size must be at least 1")
	local v19 = {}
	local v20 = {}
	for _, v21 in p15 do
		if v17 <= #v19 then
			table.insert(v20, v19)
			v19 = {}
		end
		table.insert(v19, v21)
	end
	if #v19 > 0 then
		table.insert(v20, v19)
	end
	return v20
end
return v_u_1