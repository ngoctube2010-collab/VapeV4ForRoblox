local v1 = require("../Config/Revenge")
require("../Types/Revenge")
local v_u_2 = {}
local v_u_3 = v1.ui
function v_u_2.sub(p4) -- name: sub
	-- upvalues: (copy) v_u_3
	local v5 = v_u_3.sub
	local v_u_6 = string.upper(p4)
	return string.gsub(v5, "{NAME}", function()
		-- upvalues: (copy) v_u_6
		return v_u_6
	end)
end
function v_u_2.price(p7) -- name: price
	-- upvalues: (copy) v_u_3
	if p7.credit then
		return v_u_3.free
	end
	local v8
	if p7.robux == p7.robux then
		local v9 = p7.robux
		local v10 = math.floor(v9)
		v8 = math.max(0, v10)
	else
		v8 = 0
	end
	local v11 = v_u_3.robux
	local v_u_12 = tostring(v8)
	return string.gsub(v11, "{N}", function()
		-- upvalues: (copy) v_u_12
		return v_u_12
	end)
end
function v_u_2.answer(p13, p14) -- name: answer
	-- upvalues: (copy) v_u_3
	if p13 then
		return nil
	else
		local v15
		if p14 then
			v15 = v_u_3.answers[p14]
		else
			v15 = nil
		end
		if type(v15) == "string" then
			return v15
		else
			return v_u_3.answers.other
		end
	end
end
function v_u_2.closed(p16) -- name: closed
	-- upvalues: (copy) v_u_3
	local v17
	if p16 then
		v17 = v_u_3.closed[p16]
	else
		v17 = nil
	end
	if type(v17) == "string" then
		return v17
	else
		return nil
	end
end
function v_u_2.share(p18, p19, p20) -- name: share
	local v21 = p19 - p18
	if v21 ~= v21 or v21 <= 0 then
		return 0
	end
	local v22 = (p19 - p20) / v21
	return math.clamp(v22, 0, 1)
end
function v_u_2.live(p23) -- name: live
	return p23 == "open" and true or p23 == "prompting"
end
function v_u_2.windowShare(p24, p25) -- name: windowShare
	-- upvalues: (copy) v_u_2
	return v_u_2.share(p24.at, p24.endsAt, p25)
end
function v_u_2.skip(p26, p27) -- name: skip
	-- upvalues: (copy) v_u_3
	return v_u_3.skip.text, p27 and "busy" or (p26 and "armed" or "arming")
end
return v_u_2