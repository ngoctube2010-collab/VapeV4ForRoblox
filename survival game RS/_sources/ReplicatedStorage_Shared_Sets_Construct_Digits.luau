local v_u_1 = require(script.Parent.Kit)
local v_u_2 = {
	["THICK"] = 0.06
}
local v_u_3 = {
	["0"] = "abcdef",
	["1"] = "bc",
	["2"] = "abdeg",
	["3"] = "abcdg",
	["4"] = "bcfg",
	["5"] = "acdfg",
	["6"] = "acdefg",
	["7"] = "abc",
	["8"] = "abcdefg",
	["9"] = "abcdfg"
}
local v_u_4 = {
	["a"] = { 0, 1, 1 },
	["b"] = { 0.5, 0.5, 0 },
	["c"] = { 0.5, -0.5, 0 },
	["d"] = { 0, -1, 1 },
	["e"] = { -0.5, -0.5, 0 },
	["f"] = { -0.5, 0.5, 0 },
	["g"] = { 0, 0, 1 }
}
function v_u_2.build(p5, p6, p7, p8, p9) -- name: build
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_4, (copy) v_u_2
	local v10 = v_u_1.model("Number", p5)
	local v11 = p8 / 2
	local v12 = v11 * 0.22
	local v13 = v11 * 1.55
	local v14 = #p7
	for v15 = 1, v14 do
		local v16 = v_u_3[string.sub(p7, v15, v15)]
		if v16 == nil then
			continue
		end
		local v17 = (v15 - (v14 + 1) / 2) * v13
		for v18 = 1, #v16 do
			local v19 = string.sub(v16, v18, v18)
			local v20 = v_u_4[v19]
			local v21
			if v20[3] == 1 then
				local v22 = v11 + v12
				local v23 = v_u_2.THICK
				v21 = Vector3.new(v22, v23, v12)
			else
				local v24 = v_u_2.THICK
				local v25 = v11 + v12
				v21 = Vector3.new(v12, v24, v25)
			end
			v_u_1.part(v10, v19, p6 * CFrame.new(v17 + v20[1] * v11, 0, -v20[2] * v11), v21, p9, {
				["decor"] = true,
				["shadow"] = false
			})
		end
	end
	return v10
end
return v_u_2