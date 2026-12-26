require("../Types/Combat")
local v1 = {}
local v_u_2 = {
	["Body"] = 1,
	["Head"] = 2,
	["Kill"] = 3
}
function v1.kind(p3) -- name: kind
	return p3.refused == nil and (p3.killed and "Kill" or (p3.head and "Head" or "Body")) or nil
end
function v1.marks(p4) -- name: marks
	return {
		["window"] = nil,
		["seen"] = nil,
		["count"] = 0,
		["window"] = p4,
		["seen"] = {}
	}
end
function v1.accept(p5, p6, p7, p8) -- name: accept
	-- upvalues: (copy) v_u_2
	local v9 = v_u_2[p7]
	local v10 = p5.seen[p6]
	if v10 and p8 - v10.at <= p5.window then
		if v9 <= v10.rank then
			return false
		end
		v10.rank = v9
		v10.at = p8
		return true
	else
		p5.seen[p6] = {
			["rank"] = v9,
			["at"] = p8
		}
		p5.count = p5.count + 1
		if p5.count > 64 then
			local v11 = 0
			for v12, v13 in p5.seen do
				if p8 - v13.at > p5.window then
					p5.seen[v12] = nil
				else
					v11 = v11 + 1
				end
			end
			p5.count = v11
		end
		return true
	end
end
function v1.edges(p14) -- name: edges
	local v15 = math.rad(p14)
	local v16 = math.cos(v15)
	local v17 = math.sin(v15)
	local v18 = math.max(v16, 0)
	local v19 = math.max(v17, 0)
	local v20 = -v16
	local v21 = math.max(v20, 0)
	local v22 = -v17
	return v18, v19, v21, math.max(v22, 0)
end
function v1.strength(p23, p24) -- name: strength
	if p23 ~= p23 or p23 <= 0 then
		return 0
	end
	local v25 = p24.fullAt
	local v26 = p23 / math.max(v25, 1)
	local v27 = math.clamp(v26, 0, 1)
	return p24.least + (1 - p24.least) * v27
end
return v1