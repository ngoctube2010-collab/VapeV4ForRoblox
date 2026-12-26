local v_u_1 = {}
local v2 = {}
local v_u_3 = {
	["rose_spear"] = 72028696645727,
	["gilded_spear"] = 72028696645727
}
for v4, v5 in {
	{
		"stone_sword",
		"iron_sword",
		"construct_blade",
		"war_blade",
		"stone_dagger",
		"iron_dagger",
		"construct_needle",
		"wooden_spear",
		"hunting_spear",
		"bone_glaive",
		"shortbow",
		"longbow",
		"warden_bow",
		"arbiter_bow",
		"blowgun",
		"arrow"
	},
	{
		"barbed_arrow",
		"fire_arrow",
		"dart",
		"venom_dart",
		"rose_spear",
		"gilded_spear"
	}
} do
	for v6, v7 in v5 do
		local v8 = v_u_1[v7] == nil
		local v9 = ("duplicate item icon %*"):format(v7)
		assert(v8, v9)
		v_u_1[v7] = {
			["sheet"] = v4,
			["at"] = { (v6 - 1) % 4, (v6 - 1) // 4 }
		}
		table.insert(v2, v7)
	end
end
local v_u_16 = {
	["sheets"] = nil,
	["halos"] = nil,
	["cell"] = 256,
	["grid"] = 4,
	["byItem"] = nil,
	["order"] = nil,
	["sheets"] = { 76047569854280, 132487092949732 },
	["halos"] = { 97855868817190, 107752117906305 },
	["byItem"] = v_u_1,
	["order"] = v2,
	["cellOf"] = function(p10) -- name: cellOf
		-- upvalues: (copy) v_u_1
		return v_u_1[p10]
	end,
	["pending"] = function(p11) -- name: pending
		-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_16
		local v12 = v_u_1[p11]
		local v13 = v_u_3[p11]
		local v14
		if v12 == nil or v13 == nil then
			v14 = false
		else
			v14 = v_u_16.sheets[v12.sheet] == v13
		end
		return v14
	end,
	["of"] = function(p15) -- name: of
		-- upvalues: (copy) v_u_16, (copy) v_u_1
		if v_u_16.pending(p15) then
			return nil
		else
			return v_u_1[p15]
		end
	end
}
return v_u_16