local v_u_3 = {
	["VERSION"] = 1,
	["MAX_RECEIPTS"] = 100,
	["MAX_CREDITS"] = 50,
	["MAX_ID"] = 100,
	["key"] = function(p1) -- name: key
		return ("r_%*"):format(p1)
	end,
	["new"] = function() -- name: new
		-- upvalues: (copy) v_u_3
		return {
			["v"] = nil,
			["bought"] = 0,
			["credits"] = nil,
			["receipts"] = nil,
			["v"] = v_u_3.VERSION,
			["credits"] = {},
			["receipts"] = {}
		}
	end,
	["copy"] = function(p2) -- name: copy
		return {
			["v"] = p2.v,
			["bought"] = p2.bought,
			["credits"] = table.clone(p2.credits),
			["receipts"] = table.clone(p2.receipts)
		}
	end
}
local function v_u_10(p4, p5) -- name: idList
	-- upvalues: (copy) v_u_3
	local v6 = {}
	if type(p4) ~= "table" then
		return v6
	end
	local v7 = {}
	for _, v8 in p4 do
		local v9
		if type(v8) == "string" and #v8 > 0 then
			v9 = #v8 <= v_u_3.MAX_ID
		else
			v9 = false
		end
		if not v9 or v7[v8] then
			continue
		end
		v7[v8] = true
		table.insert(v6, v8)
	end
	while p5 < #v6 do
		table.remove(v6, 1)
	end
	return v6
end
function v_u_3.read(p11) -- name: read
	-- upvalues: (copy) v_u_3, (copy) v_u_10
	if p11 == nil then
		return v_u_3.new(), nil
	end
	if type(p11) ~= "table" then
		return v_u_3.new(), "not a table"
	end
	local v12 = p11.v
	if type(v12) == "number" and v_u_3.VERSION < v12 then
		return nil, "Newer"
	end
	local v13 = {
		["v"] = v_u_3.VERSION
	}
	local v14 = p11.bought
	v13.bought = (type(v14) ~= "number" or (v14 ~= v14 or (v14 < 0 or v14 == (1 / 0)))) and 0 or math.floor(v14)
	v13.credits = v_u_10(p11.credits, v_u_3.MAX_CREDITS)
	v13.receipts = v_u_10(p11.receipts, v_u_3.MAX_RECEIPTS)
	return v13, nil
end
function v_u_3.encode(p15) -- name: encode
	-- upvalues: (copy) v_u_3
	local v16 = {
		["v"] = v_u_3.VERSION
	}
	local v17 = p15.bought
	v16.bought = (type(v17) ~= "number" or (v17 ~= v17 or (v17 < 0 or v17 == (1 / 0)))) and 0 or math.floor(v17)
	v16.credits = table.clone(p15.credits)
	v16.receipts = table.clone(p15.receipts)
	return v16
end
function v_u_3.known(p18, p19) -- name: known
	return table.find(p18.receipts, p19) ~= nil
end
function v_u_3.grant(p20, p21) -- name: grant
	-- upvalues: (copy) v_u_3
	local v22
	if type(p21) == "string" and #p21 > 0 then
		v22 = #p21 <= v_u_3.MAX_ID
	else
		v22 = false
	end
	if not v22 then
		return "BadRequest"
	end
	if v_u_3.known(p20, p21) then
		return "Known"
	end
	local v23 = p20.receipts
	table.insert(v23, p21)
	while #p20.receipts > v_u_3.MAX_RECEIPTS do
		table.remove(p20.receipts, 1)
	end
	local v24 = p20.bought
	p20.bought = ((type(v24) ~= "number" or (v24 ~= v24 or (v24 < 0 or v24 == (1 / 0)))) and 0 or math.floor(v24)) + 1
	if table.find(p20.credits, p21) == nil then
		local v25 = p20.credits
		table.insert(v25, p21)
		while #p20.credits > v_u_3.MAX_CREDITS do
			table.remove(p20.credits, 1)
		end
	end
	return "Granted"
end
function v_u_3.oldest(p26) -- name: oldest
	return p26.credits[1]
end
function v_u_3.credits(p27) -- name: credits
	return #p27.credits
end
function v_u_3.spend(p28, p29) -- name: spend
	-- upvalues: (copy) v_u_3
	local v30
	if type(p29) == "string" and #p29 > 0 then
		v30 = #p29 <= v_u_3.MAX_ID
	else
		v30 = false
	end
	if not v30 then
		return false
	end
	local v31 = table.find(p28.credits, p29)
	if v31 == nil then
		return false
	end
	table.remove(p28.credits, v31)
	return true
end
function v_u_3.refund(p32, p33) -- name: refund
	-- upvalues: (copy) v_u_3
	local v34
	if type(p33) == "string" and #p33 > 0 then
		v34 = #p33 <= v_u_3.MAX_ID
	else
		v34 = false
	end
	if not v34 or table.find(p32.credits, p33) ~= nil then
		return false
	end
	local v35 = p32.credits
	table.insert(v35, 1, p33)
	while #p32.credits > v_u_3.MAX_CREDITS do
		table.remove(p32.credits)
	end
	return true
end
function v_u_3.kind(p36) -- name: kind
	return (p36 == nil or p36.bought < 1) and "first" or "again"
end
return v_u_3