return {
	["kind"] = function(p1, p2) -- name: kind
		return type(p1) == "number" and p1 == p1 and (p1 > 0 and (p1 % 1 == 0 and p1 < 9007199254740992) and "player" or (p1 <= p2 and "bot" or "plain")) or "plain"
	end,
	["new"] = function(p3) -- name: new
		return {
			["params"] = nil,
			["images"] = nil,
			["gaveUp"] = nil,
			["busy"] = nil,
			["running"] = 0,
			["waiting"] = nil,
			["attempts"] = nil,
			["dueAt"] = nil,
			["params"] = p3,
			["images"] = {},
			["gaveUp"] = {},
			["busy"] = {},
			["waiting"] = {},
			["attempts"] = {},
			["dueAt"] = {}
		}
	end,
	["image"] = function(p4, p5) -- name: image
		return p4.images[p5]
	end,
	["failed"] = function(p6, p7) -- name: failed
		return p6.gaveUp[p7] == true
	end,
	["want"] = function(p8, p9, p10) -- name: want
		if p8.images[p9] then
			return "ready"
		end
		if p8.gaveUp[p9] then
			return "failed"
		end
		if p8.busy[p9] then
			return "busy"
		end
		local v11 = table.find(p8.waiting, p9)
		if v11 then
			table.remove(p8.waiting, v11)
		else
			p8.dueAt[p9] = p10
		end
		local v12 = p8.waiting
		table.insert(v12, 1, p9)
		return "queued"
	end,
	["take"] = function(p13, p14) -- name: take
		if p13.running >= p13.params.inFlight then
			return nil
		end
		for v15, v16 in p13.waiting do
			if (p13.dueAt[v16] or 0) > p14 then
				continue
			end
			table.remove(p13.waiting, v15)
			p13.dueAt[v16] = nil
			p13.busy[v16] = true
			p13.running = p13.running + 1
			p13.attempts[v16] = (p13.attempts[v16] or 0) + 1
			return v16
		end
		return nil
	end,
	["finish"] = function(p17, p18, p19, p20) -- name: finish
		if not p17.busy[p18] then
			return "stale"
		end
		p17.busy[p18] = nil
		p17.running = p17.running - 1
		if p19 ~= nil and p19 ~= "" then
			p17.images[p18] = p19
			p17.attempts[p18] = nil
			return "ready"
		end
		if (p17.attempts[p18] or 0) >= p17.params.tries then
			p17.gaveUp[p18] = true
			p17.attempts[p18] = nil
			return "failed"
		end
		p17.dueAt[p18] = p20 + p17.params.retryS
		local v21 = p17.waiting
		table.insert(v21, p18)
		return "retry"
	end,
	["nextAt"] = function(p22) -- name: nextAt
		local v23 = nil
		for _, v24 in p22.waiting do
			local v25 = p22.dueAt[v24] or 0
			if v23 ~= nil and v25 >= v23 then
				continue
			end
			v23 = v25
		end
		return v23
	end
}