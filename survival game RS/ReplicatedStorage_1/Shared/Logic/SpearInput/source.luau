local v_u_7 = {
	["attack"] = function(p1) -- name: attack
		return (p1 == "mouse" or p1 == "touch") and "thrust" or "hold"
	end,
	["repeats"] = function(p2) -- name: repeats
		-- upvalues: (copy) v_u_7
		return v_u_7.attack(p2) == "thrust"
	end,
	["rightThrows"] = function(p3) -- name: rightThrows
		return p3 == "spear"
	end,
	["rightTurns"] = function(p4, p5) -- name: rightTurns
		-- upvalues: (copy) v_u_7
		if p5 then
			p5 = v_u_7.rightThrows(p4)
		end
		return not p5
	end,
	["release"] = function(p6) -- name: release
		return p6 and "throw" or "queue"
	end
}
return v_u_7