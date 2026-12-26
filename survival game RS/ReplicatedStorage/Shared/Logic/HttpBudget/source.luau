return {
	["new"] = function(p_u_1) -- name: new
		local v_u_2 = {}
		local v_u_3 = 1
		local function v_u_6(p4) -- name: prune
			-- upvalues: (copy) p_u_1, (ref) v_u_3, (ref) v_u_2
			local v5 = p4 - p_u_1.windowS
			while v_u_3 <= #v_u_2 and v_u_2[v_u_3] <= v5 do
				v_u_3 = v_u_3 + 1
			end
			if v_u_3 > 128 then
				v_u_2 = table.move(v_u_2, v_u_3, #v_u_2, 1, {})
				v_u_3 = 1
			end
		end
		local v_u_16 = {
			["count"] = function(p7) -- name: count
				-- upvalues: (copy) v_u_6, (ref) v_u_2, (ref) v_u_3
				v_u_6(p7)
				return #v_u_2 - v_u_3 + 1
			end,
			["overHard"] = function(p8) -- name: overHard
				-- upvalues: (copy) v_u_16, (copy) p_u_1
				return v_u_16.count(p8) >= p_u_1.hardLimit
			end,
			["tryAcquire"] = function(p9, p10) -- name: tryAcquire
				-- upvalues: (copy) v_u_6, (ref) v_u_2, (ref) v_u_3, (copy) p_u_1
				v_u_6(p10)
				local v11 = #v_u_2 - v_u_3 + 1
				if p9 ~= "p0" then
					local v12
					if p9 == "p2" then
						local v13 = p_u_1.softLimit * p_u_1.p2Share
						v12 = math.floor(v13)
					else
						v12 = p_u_1.softLimit
					end
					if v12 <= v11 then
						local v14 = v_u_2[v_u_3 + (v11 - v12)] + p_u_1.windowS - p10
						return false, math.max(v14, 0.05)
					end
				end
				local v15 = v_u_2
				table.insert(v15, p10)
				return true, 0
			end
		}
		return v_u_16
	end
}