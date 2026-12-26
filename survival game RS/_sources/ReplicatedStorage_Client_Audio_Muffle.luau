local v1 = {}
local v_u_2 = {
	{ 20000, 0, 0 },
	{ 6000, 0, -6 },
	{ 4000, 0, -12 },
	{ 2400, -3, -24 },
	{ 1200, -8, -40 },
	{ 800, -14, -55 },
	{ 600, -20, -65 },
	{ 500, -26, -75 },
	{ 300, -40, -80 }
}
local v_u_3 = v_u_2[#v_u_2][1]
local v_u_4 = v_u_2[1][1]
v1.groups = {
	"SFX",
	"Ambience",
	"Speakers",
	"Music"
}
v1.OFF = {
	["low"] = 0,
	["mid"] = 0,
	["high"] = 0
}
function v1.gains(p5) -- name: gains
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_2
	local v6 = v_u_3
	local v7 = v_u_4
	local v8 = math.clamp(p5, v6, v7)
	for v9 = 1, #v_u_2 - 1 do
		local v10 = v_u_2[v9]
		local v11 = v_u_2[v9 + 1]
		if v8 > v10[1] or v11[1] > v8 then
			continue
		end
		local v12 = v10[1]
		local v13 = math.log(v12) - math.log(v8)
		local v14 = v10[1]
		local v15 = math.log(v14)
		local v16 = v11[1]
		local v17 = v13 / (v15 - math.log(v16))
		return {
			["low"] = 0,
			["mid"] = nil,
			["high"] = nil,
			["mid"] = v10[2] + (v11[2] - v10[2]) * v17,
			["high"] = v10[3] + (v11[3] - v10[3]) * v17
		}
	end
	return {
		["low"] = 0,
		["mid"] = 0,
		["high"] = 0
	}
end
function v1.lowest(p18) -- name: lowest
	local v19 = nil
	for _, v20 in p18 do
		if v19 ~= nil and v20 >= v19 then
			continue
		end
		v19 = v20
	end
	return v19
end
return v1