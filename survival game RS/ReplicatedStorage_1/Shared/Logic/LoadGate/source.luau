local v_u_1 = require("../Config/Loading")
local v_u_23 = {
	["groundReady"] = function(p2, p3) -- name: groundReady
		-- upvalues: (copy) v_u_1
		local v4 = p3 or v_u_1
		local v5 = not p2.held
		if v5 then
			v5 = not p2.plate or p2.streamed or p2.ground >= v4.groundShare
		end
		return v5
	end,
	["decide"] = function(p6, p7) -- name: decide
		-- upvalues: (copy) v_u_1, (copy) v_u_23
		local v8 = p7 or v_u_1
		local v9 = (p6.phase == "" or p6.phase == "waiting") and true or p6.phase == "arrival"
		local v10 = p6.arriving or p6.body
		local v11 = v10 and "seat" or (p6.plateKnown and "stream" or "arena")
		if p6.elapsed >= v8.maxS then
			return {
				["stage"] = nil,
				["share"] = 1,
				["ready"] = true,
				["why"] = "timeout",
				["stage"] = v11
			}
		elseif p6.out or p6.phase == "ended" then
			return {
				["stage"] = nil,
				["share"] = 1,
				["ready"] = true,
				["why"] = "out",
				["stage"] = v11
			}
		elseif v10 then
			if p6.root and (p6.footing and not p6.held) then
				if p6.streamed or (p6.ground >= v8.groundShare or p6.inStage >= v8.streamMaxS) then
					return {
						["stage"] = "seat",
						["share"] = 1,
						["ready"] = true,
						["why"] = "body"
					}
				end
				local v12 = p6.root and p6.footing and 0.9 or (p6.root and 0.7 or (p6.body and 0.4 or 0))
				return {
					["stage"] = "seat",
					["share"] = nil,
					["ready"] = false,
					["why"] = nil,
					["share"] = math.clamp(v12, 0, 1)
				}
			end
			if p6.root and (not p6.held and p6.inStage >= v8.footingMaxS) then
				return {
					["stage"] = "seat",
					["share"] = 1,
					["ready"] = true,
					["why"] = "footing"
				}
			end
			if not (p6.body or p6.plateKnown) then
				local v13 = p6.mapBuilt and 0.6 or 0
				return {
					["stage"] = "arena",
					["share"] = nil,
					["ready"] = false,
					["why"] = nil,
					["share"] = math.clamp(v13, 0, 1)
				}
			end
			if p6.body or v_u_23.groundReady(p6, v8) then
				local v14 = p6.root and p6.footing and 0.9 or (p6.root and 0.7 or (p6.body and 0.4 or 0))
				return {
					["stage"] = "seat",
					["share"] = nil,
					["ready"] = false,
					["why"] = nil,
					["share"] = math.clamp(v14, 0, 1)
				}
			end
			local v15 = p6.plate and 0.3 or 0
			local v16 = p6.ground
			local v17 = v15 + math.clamp(v16, 0, 1) * 0.5 + (p6.streamed and 0.2 or 0)
			if p6.held then
				v17 = math.min(v17, 0.8)
			end
			return {
				["stage"] = "stream",
				["share"] = nil,
				["ready"] = false,
				["why"] = nil,
				["share"] = math.clamp(v17, 0, 1)
			}
		else
			if not v9 then
				if p6.elapsed >= v8.watchGraceS then
					return {
						["stage"] = nil,
						["share"] = 1,
						["ready"] = true,
						["why"] = "watch",
						["stage"] = v11
					}
				end
				local v18 = p6.mapBuilt and 0.6 or 0
				return {
					["stage"] = "arena",
					["share"] = nil,
					["ready"] = false,
					["why"] = nil,
					["share"] = math.clamp(v18, 0, 1)
				}
			end
			if not p6.plateKnown then
				local v19 = p6.mapBuilt and 0.6 or 0
				return {
					["stage"] = "arena",
					["share"] = nil,
					["ready"] = false,
					["why"] = nil,
					["share"] = math.clamp(v19, 0, 1)
				}
			end
			if v_u_23.groundReady(p6, v8) then
				return {
					["stage"] = "stream",
					["share"] = 1,
					["ready"] = true,
					["why"] = "plate"
				}
			end
			if p6.plate and (not p6.held and p6.inStage >= v8.streamMaxS) then
				return {
					["stage"] = "stream",
					["share"] = 1,
					["ready"] = true,
					["why"] = "stream"
				}
			end
			local v20 = p6.plate and 0.3 or 0
			local v21 = p6.ground
			local v22 = v20 + math.clamp(v21, 0, 1) * 0.5 + (p6.streamed and 0.2 or 0)
			if p6.held then
				v22 = math.min(v22, 0.8)
			end
			return {
				["stage"] = "stream",
				["share"] = nil,
				["ready"] = false,
				["why"] = nil,
				["share"] = math.clamp(v22, 0, 1)
			}
		end
	end
}
return v_u_23