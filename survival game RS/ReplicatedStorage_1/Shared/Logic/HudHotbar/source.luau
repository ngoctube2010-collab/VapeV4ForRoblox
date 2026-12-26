local v_u_49 = {
	["OUTSIDE"] = -1,
	["new"] = function() -- name: new
		return {
			["phase"] = "idle",
			["slot"] = 0,
			["pointer"] = nil,
			["filled"] = false,
			["startX"] = 0,
			["startY"] = 0,
			["startT"] = 0,
			["x"] = 0,
			["y"] = 0,
			["over"] = 0,
			["menuAt"] = 0
		}
	end,
	["press"] = function(p1, _, p2, p3, p4, p5, p6, p7) -- name: press
		if p1.pointer ~= nil then
			return nil
		end
		local v8 = p1.phase == "menu" and {
			["kind"] = "close",
			["slot"] = nil,
			["other"] = nil,
			["slot"] = p1.slot
		} or nil
		p1.phase = "pressing"
		p1.slot = p3
		p1.pointer = p2
		p1.filled = p7
		p1.startX = p4
		p1.startY = p5
		p1.startT = p6
		p1.x = p4
		p1.y = p5
		p1.over = p3
		return v8
	end,
	["move"] = function(p9, p10, p11, p12, p13, _, p14) -- name: move
		if p11 ~= p9.pointer or p9.pointer == nil then
			return nil
		end
		p9.x = p12
		p9.y = p13
		if p9.phase ~= "pressing" then
			if p9.phase == "dragging" then
				p9.over = p14
			end
			return nil
		end
		local v15 = p10.slopPx
		local v16 = p12 - p9.startX
		local v17 = p13 - p9.startY
		if v16 * v16 + v17 * v17 <= v15 * v15 then
			return nil
		end
		if p9.filled then
			p9.phase = "dragging"
			p9.over = p14
			return {
				["kind"] = "drag",
				["slot"] = nil,
				["other"] = nil,
				["slot"] = p9.slot
			}
		end
		local v18 = p9.slot
		p9.phase = "idle"
		p9.slot = 0
		p9.pointer = nil
		p9.filled = false
		p9.over = 0
		return {
			["kind"] = "cancel",
			["slot"] = nil,
			["other"] = nil,
			["slot"] = v18
		}
	end,
	["release"] = function(p19, p20, p21, p22, p23, p24, p25) -- name: release
		-- upvalues: (copy) v_u_49
		if p21 ~= p19.pointer or p19.pointer == nil then
			return nil
		end
		p19.x = p22
		p19.y = p23
		local v26 = p19.phase
		local v27 = p19.slot
		if v26 == "menu" then
			p19.pointer = nil
			p19.menuAt = p24
			return nil
		end
		if v26 == "dragging" then
			p19.phase = "idle"
			p19.slot = 0
			p19.pointer = nil
			p19.filled = false
			p19.over = 0
			return p25 == v_u_49.OUTSIDE and {
				["kind"] = nil,
				["slot"] = nil,
				["other"] = nil,
				["kind"] = p20.dragOutDrops == true and "dropOut" or "cancel",
				["slot"] = v27
			} or (p25 > 0 and p25 ~= v27 and {
				["kind"] = "swap",
				["slot"] = nil,
				["other"] = nil,
				["slot"] = v27,
				["other"] = p25
			} or {
				["kind"] = "cancel",
				["slot"] = nil,
				["other"] = nil,
				["slot"] = v27
			})
		end
		if v26 ~= "pressing" then
			p19.phase = "idle"
			p19.slot = 0
			p19.pointer = nil
			p19.filled = false
			p19.over = 0
			return nil
		end
		local v28 = p20.slopPx
		local v29 = p22 - p19.startX
		local v30 = p23 - p19.startY
		local v31 = v29 * v29 + v30 * v30 > v28 * v28
		p19.phase = "idle"
		p19.slot = 0
		p19.pointer = nil
		p19.filled = false
		p19.over = 0
		return {
			["kind"] = nil,
			["slot"] = nil,
			["other"] = nil,
			["kind"] = v31 and "cancel" or "select",
			["slot"] = v27
		}
	end,
	["tick"] = function(p32, p33, p34) -- name: tick
		if p32.phase == "pressing" and (p32.filled and p34 - p32.startT >= p33.longPressS - 1e-6) then
			p32.phase = "menu"
			p32.menuAt = p34
			return {
				["kind"] = "menu",
				["slot"] = nil,
				["other"] = nil,
				["slot"] = p32.slot
			}
		end
		if p32.phase ~= "menu" or (p32.pointer ~= nil or p34 - p32.menuAt < p33.menuS - 1e-6) then
			return nil
		end
		local v35 = p32.slot
		p32.phase = "idle"
		p32.slot = 0
		p32.pointer = nil
		p32.filled = false
		p32.over = 0
		return {
			["kind"] = "close",
			["slot"] = nil,
			["other"] = nil,
			["slot"] = v35
		}
	end,
	["drop"] = function(p36) -- name: drop
		if p36.phase ~= "menu" then
			return nil
		end
		local v37 = p36.slot
		p36.phase = "idle"
		p36.slot = 0
		p36.pointer = nil
		p36.filled = false
		p36.over = 0
		return {
			["kind"] = "drop",
			["slot"] = nil,
			["other"] = nil,
			["slot"] = v37
		}
	end,
	["holdKey"] = function(p38, p39, p40, p41) -- name: holdKey
		if p38.pointer ~= nil or (not p41 or p39 <= 0) then
			return nil
		end
		p38.phase = "menu"
		p38.slot = p39
		p38.filled = true
		p38.menuAt = p40
		return {
			["kind"] = "menu",
			["slot"] = nil,
			["other"] = nil,
			["slot"] = p39
		}
	end,
	["cancel"] = function(p42) -- name: cancel
		local v43 = p42.phase
		local v44 = p42.slot
		p42.phase = "idle"
		p42.slot = 0
		p42.pointer = nil
		p42.filled = false
		p42.over = 0
		return v43 == "menu" and {
			["kind"] = "close",
			["slot"] = nil,
			["other"] = nil,
			["slot"] = v44
		} or ((v43 == "pressing" or v43 == "dragging") and {
			["kind"] = "cancel",
			["slot"] = nil,
			["other"] = nil,
			["slot"] = v44
		} or nil)
	end,
	["holdFraction"] = function(p45, p46, p47) -- name: holdFraction
		if p45.phase ~= "pressing" or (not p45.filled or p46.longPressS <= 0) then
			return 0
		end
		local v48 = (p47 - p45.startT) / p46.longPressS
		return math.clamp(v48, 0, 1)
	end
}
return v_u_49