local v_u_65 = {
	["toasts"] = function(p1) -- name: toasts
		return {
			["max"] = nil,
			["list"] = nil,
			["nextId"] = 0,
			["max"] = math.max(1, p1),
			["list"] = {}
		}
	end,
	["add"] = function(p2, p3, p4, p5) -- name: add
		p2.nextId = p2.nextId + 1
		local v6 = p2.nextId
		local v7 = p4 + p5
		if p3 then
			for v8, v9 in p2.list do
				if v9.key ~= p3 then
					continue
				end
				p2.list[v8] = {
					["id"] = v6,
					["key"] = p3,
					["expiresAt"] = v7
				}
				return {
					["id"] = v6,
					["replaced"] = v9.id,
					["evicted"] = {}
				}
			end
		end
		local v10 = p2.list
		table.insert(v10, {
			["id"] = v6,
			["key"] = p3,
			["expiresAt"] = v7
		})
		local v11 = {}
		while #p2.list > p2.max do
			local v12 = table.remove(p2.list, 1).id
			table.insert(v11, v12)
		end
		return {
			["id"] = nil,
			["replaced"] = nil,
			["evicted"] = nil,
			["id"] = v6,
			["evicted"] = v11
		}
	end,
	["expire"] = function(p13, p14) -- name: expire
		local v15 = {}
		for v16 = #p13.list, 1, -1 do
			local v17 = p13.list[v16]
			if v17.expiresAt > p14 then
				continue
			end
			table.remove(p13.list, v16)
			local v18 = v17.id
			table.insert(v15, 1, v18)
		end
		return v15
	end,
	["remove"] = function(p19, p20) -- name: remove
		for v21, v22 in p19.list do
			if v22.id ~= p20 then
				continue
			end
			table.remove(p19.list, v21)
			return true
		end
		return false
	end,
	["nextExpiry"] = function(p23) -- name: nextExpiry
		local v24 = nil
		for _, v25 in p23.list do
			if v24 ~= nil and v25.expiresAt >= v24 then
				continue
			end
			v24 = v25.expiresAt
		end
		return v24
	end,
	["room"] = function(p26, p27, p28, p29, p30) -- name: room
		local v31 = p27 - p26 + p29
		local v32 = p28 + p29
		local v33 = v31 / math.max(v32, 1e-6) + 1e-6
		local v34 = math.floor(v33)
		local v35 = math.max(1, p30)
		return math.clamp(v34, 1, v35)
	end,
	["slot"] = function(p36, p37, p38) -- name: slot
		local v39
		if p38 then
			local v40 = p37 - math.max(1, p38) + 1
			v39 = math.max(1, v40)
		else
			v39 = 1
		end
		if p36 < v39 then
			return nil
		else
			return p36 - v39 + 1
		end
	end,
	["over"] = function(p41) -- name: over
		-- upvalues: (copy) v_u_65
		local v42 = p41.panelTop - p41.gap
		if p41.own + p41.height <= v42 then
			return p41.own, v_u_65.room(p41.own, v42, p41.height, p41.gap, p41.max), nil
		end
		local v43 = p41.ceiling
		local v44 = v42 - p41.height
		local v45 = math.max(v43, v44)
		local v46 = p41.width
		local v47 = p41.bandLeft
		local v48 = p41.bandRight
		if v45 < p41.barBottom and (v47 and v48) then
			local v49 = p41.centre - v47
			local v50 = v48 - p41.centre
			local v51 = (math.min(v49, v50) - p41.gap) * 2
			local v52 = p41.width
			v46 = math.clamp(v51, 0, v52)
		end
		return v45, 1, v46
	end,
	["aside"] = function(p53) -- name: aside
		-- upvalues: (copy) v_u_65
		local v54 = p53.card
		local v55 = p53.rows * (p53.height + p53.gap) - p53.gap
		local v56 = p53.left or (p53.safeW - p53.width) / 2
		if p53.top >= v54.y + v54.h and true or p53.top + v55 <= v54.y or (v54.x + v54.w <= v56 and true or v56 + p53.width <= v54.x) then
			return nil
		end
		local v57 = v54.x - p53.gap
		local v58 = p53.top
		local v59 = p53.floor or p53.top
		local v60 = math.max(v58, v59)
		if p53.least > v57 then
			return {
				["top"] = nil,
				["left"] = nil,
				["width"] = nil,
				["rows"] = 1,
				["top"] = v54.y + v54.h + p53.gap,
				["left"] = p53.left,
				["width"] = p53.width
			}
		end
		local v61 = {
			["top"] = nil,
			["left"] = 0,
			["width"] = nil,
			["rows"] = nil,
			["top"] = v60
		}
		local v62 = p53.width
		v61.width = math.min(v57, v62)
		v61.rows = v_u_65.room(v60, p53.limit, p53.height, p53.gap, p53.max)
		return v61
	end,
	["prompts"] = function(p63, p64) -- name: prompts
		return {
			["shown"] = {},
			["waiting"] = {},
			["maxShown"] = math.max(1, p63),
			["maxWaiting"] = math.max(0, p64)
		}
	end
}
local function v_u_72(p66, p67) -- name: fill
	while #p66.shown < p66.maxShown and #p66.waiting > 0 do
		local v68 = table.remove(p66.waiting, 1)
		local v69 = p66.shown
		table.insert(v69, v68)
		local v70 = p67.show
		local v71 = v68.id
		table.insert(v70, v71)
	end
end
function v_u_65.offer(p73, p74, p75) -- name: offer
	-- upvalues: (copy) v_u_72
	local v76 = {
		["show"] = nil,
		["hide"] = nil,
		["replaced"] = false,
		["show"] = {},
		["hide"] = {}
	}
	for v79, v78 in p73.shown do
		if v78.id ~= p74 then
			continue
		end
	end
	local v79 = nil
	if v79 then
		p73.shown[v79].expiresAt = p75
		v76.replaced = true
		return v76
	end
	for v82, v81 in p73.waiting do
		if v81.id ~= p74 then
			continue
		end
	end
	local v82 = nil
	if v82 then
		p73.waiting[v82].expiresAt = p75
		v76.replaced = true
		return v76
	end
	local v83 = p73.waiting
	table.insert(v83, {
		["id"] = p74,
		["expiresAt"] = p75
	})
	while #p73.waiting > p73.maxWaiting and #p73.shown >= p73.maxShown do
		local v84 = table.remove(p73.waiting, 1)
		local v85 = v76.hide
		local v86 = v84.id
		table.insert(v85, v86)
	end
	v_u_72(p73, v76)
	return v76
end
function v_u_65.withdraw(p87, p88) -- name: withdraw
	-- upvalues: (copy) v_u_72
	local v89 = {
		["show"] = nil,
		["hide"] = nil,
		["replaced"] = false,
		["show"] = {},
		["hide"] = {}
	}
	for v92, v91 in p87.shown do
		if v91.id ~= p88 then
			continue
		end
	end
	local v92 = nil
	if v92 then
		table.remove(p87.shown, v92)
		local v93 = v89.hide
		table.insert(v93, p88)
	else
		for v96, v95 in p87.waiting do
			if v95.id ~= p88 then
				continue
			end
		end
		local v96 = nil
		if v96 then
			table.remove(p87.waiting, v96)
			local v97 = v89.hide
			table.insert(v97, p88)
		end
	end
	v_u_72(p87, v89)
	return v89
end
function v_u_65.expirePrompts(p98, p99) -- name: expirePrompts
	-- upvalues: (copy) v_u_72
	local v100 = {
		["show"] = nil,
		["hide"] = nil,
		["replaced"] = false,
		["show"] = {},
		["hide"] = {}
	}
	for _, v101 in { p98.shown, p98.waiting } do
		for v102 = #v101, 1, -1 do
			local v103 = v101[v102]
			if not v103.expiresAt or v103.expiresAt > p99 then
				continue
			end
			table.remove(v101, v102)
			local v104 = v100.hide
			local v105 = v103.id
			table.insert(v104, v105)
		end
	end
	v_u_72(p98, v100)
	return v100
end
function v_u_65.front(p106) -- name: front
	local v107 = p106.shown[1]
	if v107 then
		return v107.id
	else
		return nil
	end
end
return v_u_65