local v_u_1 = {}
local v2 = {}
for v3, v4 in {
	{
		"SKULL",
		"PERSON",
		"VIEW",
		"SETTINGS",
		"HELM",
		"VEST",
		"FLAME",
		"DROP",
		"SLOW",
		"ARROW",
		"BARBED",
		"DART",
		"RUN",
		"SLIDE",
		"STAR",
		"WINS"
	},
	{
		"SWORD",
		"DAGGER",
		"SPEAR",
		"BOW",
		"BLOWGUN",
		"HANDS",
		"FOOD",
		"TRAP",
		"BUSH",
		"FALL",
		"PIT",
		"POINT",
		"CHEVRON",
		"BAG",
		"TAP",
		"CLOCK"
	}
} do
	for v5, v6 in v4 do
		local v7 = v_u_1[v6] == nil
		local v8 = ("duplicate icon %*"):format(v6)
		assert(v7, v8)
		v_u_1[v6] = {
			["sheet"] = v3,
			["at"] = { (v5 - 1) % 4, (v5 - 1) // 4 }
		}
		table.insert(v2, v6)
	end
end
return {
	["sheets"] = nil,
	["halos"] = nil,
	["cell"] = 256,
	["grid"] = 4,
	["byName"] = nil,
	["order"] = nil,
	["sheets"] = { 132960884112361, 96598797427330 },
	["halos"] = { 88576556883500, 90231354267005 },
	["byName"] = v_u_1,
	["order"] = v2,
	["has"] = function(p9) -- name: has
		-- upvalues: (copy) v_u_1
		local v10
		if type(p9) == "string" then
			v10 = v_u_1[p9] ~= nil
		else
			v10 = false
		end
		return v10
	end
}