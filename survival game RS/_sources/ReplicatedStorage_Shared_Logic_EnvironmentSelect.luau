return {
	["pick"] = function(p1, p2) -- name: pick
		if p1.sandbox == true then
			return {
				["env"] = "local",
				["transport"] = "local",
				["known"] = true
			}
		end
		if p1.studio then
			return {
				["env"] = "local",
				["transport"] = nil,
				["known"] = true,
				["transport"] = p1.backendMode == "dev" and "dev" or "local"
			}
		end
		local v3 = p1.gameId
		local v4 = p2[tostring(v3)] == "production"
		return p1.liveUrl == "" and {
			["env"] = "production",
			["transport"] = "none",
			["known"] = nil,
			["known"] = v4
		} or {
			["env"] = "production",
			["transport"] = "http",
			["known"] = nil,
			["known"] = v4
		}
	end,
	["jobId"] = function(p5, p6) -- name: jobId
		if p5 ~= "" then
			return p5
		end
		local v7 = ("studio-%*"):format((p6()))
		return string.sub(v7, 1, 64)
	end,
	["placeIds"] = function(p8, p9) -- name: placeIds
		if p9 == nil then
			return {
				["lobby"] = p8.lobbyPlaceId,
				["arena"] = p8.arenaPlaceId,
				["universe"] = p8.universeId
			}
		end
		local v10 = p8.sandboxes
		local v11
		if v10 then
			v11 = v10[p9]
		else
			v11 = nil
		end
		return v11 == nil and {
			["lobby"] = 0,
			["arena"] = 0,
			["universe"] = nil,
			["universe"] = p9
		} or {
			["lobby"] = v11.lobbyPlaceId,
			["arena"] = v11.arenaPlaceId,
			["universe"] = p9
		}
	end,
	["origin"] = function(p12) -- name: origin
		local v13 = string.match(p12, "^%s*(.-)%s*$") or p12
		return string.gsub(v13, "/+$", "")
	end
}