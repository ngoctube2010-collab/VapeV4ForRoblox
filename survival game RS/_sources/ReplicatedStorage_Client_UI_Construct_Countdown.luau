local v1 = {}
local v_u_2 = table.freeze({
	["visible"] = false,
	["text"] = "",
	["tone"] = "calm",
	["seconds"] = 0,
	["blink"] = false
})
local v_u_3 = {
	["calm"] = "calm",
	["warn"] = "warn",
	["critical"] = "critical"
}
function v1.state(p4, p5, p6) -- name: state
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	if p4 == nil then
		return v_u_2
	end
	local v7 = p6.phases[p4.phase]
	if v7 == nil then
		return v_u_2
	end
	local v8 = v7.text
	if v8 then
		return {
			["visible"] = true,
			["text"] = nil,
			["tone"] = nil,
			["seconds"] = 0,
			["blink"] = false,
			["text"] = v8,
			["tone"] = v_u_3[v7.tone] or "calm"
		}
	end
	if p4.endsAt <= 0 then
		return v_u_2
	end
	local v9 = p4.endsAt - p5
	local v10 = math.max(0, v9)
	local v11 = v_u_3[v7.tone] or "calm"
	local v12
	if v7.critical == true then
		v12 = v10 <= p6.criticalS
	else
		v12 = false
	end
	local v13 = v12 and "critical" or v11
	local v14 = p6.clock(v10)
	local v15 = {
		["visible"] = true,
		["text"] = nil,
		["tone"] = nil,
		["seconds"] = nil,
		["blink"] = nil
	}
	if v7.prefix then
		v14 = ("%* %*"):format(v7.prefix, v14)
	end
	v15.text = v14
	v15.tone = v13
	v15.seconds = v10
	v15.blink = v12
	return v15
end
return v1