local v1 = require("../Config/Matchmaking")
require("../Types/Queue")
local v2 = {}
local v_u_3 = v1.lobbySize
function v2.compute(p4) -- name: compute
	-- upvalues: (copy) v_u_3
	local v5 = {
		["Online"] = false,
		["Forming"] = 0,
		["Need"] = nil,
		["Queued"] = 0,
		["Present"] = nil,
		["StartsAt"] = 0,
		["FillFrom"] = 0,
		["FillFloor"] = 0,
		["Need"] = v_u_3,
		["Present"] = p4.present
	}
	if not p4.service then
		return v5
	end
	v5.Online = true
	if p4.forming ~= nil then
		v5.Forming = p4.forming
		local v6 = p4.need
		if v6 ~= nil and v6 > 0 then
			v5.Need = v6
		end
	end
	local v7 = 0
	for _, v8 in p4.statuses do
		if v8.state == "offline" then
			v5.Online = false
		else
			if v8.state ~= "queued" then
				continue
			end
			v7 = v7 + 1
			local v9 = v5.StartsAt
			local v10 = v8.startsAt or 0
			v5.StartsAt = math.max(v9, v10)
			if p4.forming ~= nil then
				continue
			end
			local v11 = v5.Forming
			local v12 = v8.forming
			v5.Forming = math.max(v11, v12)
			local v13
			if v8.need > 0 then
				v13 = v8.need
			else
				v13 = v5.Need
			end
			v5.Need = v13
		end
	end
	local v14 = p4.fill
	local v15 = false
	if v14 ~= nil and (p4.forming ~= nil and (v14.from > 0 and v14.startsAt > v14.from)) then
		v5.FillFrom = v14.from
		v5.StartsAt = v14.startsAt
		local v16 = v14.floor
		v5.FillFloor = (v16 == nil or v16 <= 0) and 0 or v16
		if v14.full == true then
			v5.Forming = v5.Need
			v15 = true
		end
	end
	if p4.queued ~= nil then
		v7 = p4.queued
	end
	v5.Queued = v7
	if p4.online ~= nil then
		v5.Online = p4.online
	end
	if v5.Queued <= 0 and not v15 then
		v5.Forming = 0
		v5.StartsAt = 0
		v5.FillFrom = 0
		v5.FillFloor = 0
	end
	return v5
end
return v2