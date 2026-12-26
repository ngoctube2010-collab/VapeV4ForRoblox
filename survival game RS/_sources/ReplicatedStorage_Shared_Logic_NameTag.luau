local v_u_1 = require("../Config/Clan")
local v_u_2 = require("./Teams")
local v_u_80 = {
	["reason"] = function(p3) -- name: reason
		return p3.own and "own" or (p3.watched and "watched" or (p3.mate and "mate" or (not p3.alive and "dead" or (p3.hidden and "hidden" or (p3.prone and "prone" or (not p3.head and "head" or nil))))))
	end,
	["shown"] = function(p4) -- name: shown
		-- upvalues: (copy) v_u_80
		return v_u_80.reason(p4) == nil
	end,
	["alive"] = function(p5, p6) -- name: alive
		if p5 == false or p6 == nil then
			return false
		end
		local v7
		if p6 == p6 then
			v7 = p6 > 0
		else
			v7 = false
		end
		return v7
	end,
	["hidden"] = function(p8, p9) -- name: hidden
		if p8 == true then
			return true
		end
		local v10
		if p9 == nil then
			v10 = false
		else
			v10 = p9 > 0
		end
		return v10
	end,
	["mate"] = function(p11, p12, p13, p14) -- name: mate
		-- upvalues: (copy) v_u_2
		return type(p13) == "number" and table.find(p12, p13) ~= nil and true or v_u_2.same(p11, p14)
	end,
	["prone"] = function(p15, p16, p17) -- name: prone
		-- upvalues: (copy) v_u_2
		if type(p15) == "number" and p15 > 0 then
			return not v_u_2.same(p16, p17)
		else
			return false
		end
	end,
	["viewer"] = function(p18, p19, p20) -- name: viewer
		if p19 then
			return p20
		else
			return p18
		end
	end,
	["fade"] = function(p21, p22, p23) -- name: fade
		if p21 ~= p21 or p22 <= p21 then
			return 1
		end
		local v24 = p22 - math.clamp(p23, 0, p22)
		if p21 <= v24 then
			return 0
		end
		local v25 = (p21 - v24) / (p22 - v24)
		return v25 * v25 * (3 - v25 * 2)
	end,
	["near"] = function(p26, p27, p28) -- name: near
		local v29
		if p26 == p26 then
			v29 = p26 <= p27 + math.max(p28, 0)
		else
			v29 = false
		end
		return v29
	end,
	["step"] = function(p30) -- name: step
		local v31 = math.clamp(p30, 0, 1) * 20 + 0.5
		return math.floor(v31) / 20
	end,
	["seeThrough"] = function(p32, p33, p34) -- name: seeThrough
		return p34 <= 1 - (1 - math.clamp(p32, 0, 1)) * (1 - math.clamp(p33, 0, 1))
	end,
	["veil"] = function(p35, p36, p37, p38) -- name: veil
		local v39 = p36 and 0 or 1
		if p38 <= 0 then
			return v39
		else
			local v40 = math.max(p37, 0) / p38
			if p35 < v39 then
				local v41 = p35 + v40
				return math.min(v39, v41)
			else
				local v42 = p35 - v40
				return math.max(v39, v42)
			end
		end
	end,
	["lie"] = function(p43, p44, p45, p46, p47) -- name: lie
		-- upvalues: (copy) v_u_80
		local v48 = v_u_80.veil
		local v49 = not p44
		if not p44 then
			p46 = p47
		end
		return v48(p43, v49, p45, p46)
	end,
	["phase"] = function(p50) -- name: phase
		local v51 = (p50 + 0.6180339887498949) % 1
		return v51 ~= v51 and 0 or v51
	end,
	["text"] = function(p52, p53, p54) -- name: text
		local v55
		if p52 then
			local v56 = p52.display
			if v56 == nil or v56 == "" then
				v56 = nil
			end
			v55 = v56 or p52.name
		else
			if p53 == nil or p53 == "" then
				p53 = nil
			end
			v55 = p53 or p54
		end
		return string.upper(v55)
	end,
	["clan"] = function(p57, p58) -- name: clan
		-- upvalues: (copy) v_u_1
		if type(p57) ~= "string" or (#p57 ~= 4 or string.match(p57, "^[A-Z0-9]+$") == nil) then
			return nil, v_u_1.defaultColour
		end
		local v59 = v_u_1.colours
		if type(p58) ~= "string" or v59[p58] == nil then
			p58 = v_u_1.defaultColour
		end
		return ("[%*]"):format(p57), p58
	end,
	["rich"] = function(p60, p61, p62) -- name: rich
		if p61 == nil or p62 == nil then
			local v63 = string.gsub(p60, "&", "&amp;")
			local v64 = string.gsub(v63, "<", "&lt;")
			return string.gsub(v64, ">", "&gt;")
		end
		local v65 = string.find(p60, p61, 1, true)
		if v65 == nil then
			local v66 = string.gsub(p60, "&", "&amp;")
			local v67 = string.gsub(v66, "<", "&lt;")
			return string.gsub(v67, ">", "&gt;")
		end
		local v68 = v65 - 1
		local v69 = string.sub(p60, 1, v68)
		local v70 = v65 + #p61
		local v71 = string.sub(p60, v70)
		local v72 = string.gsub(v69, "&", "&amp;")
		local v73 = string.gsub(v72, "<", "&lt;")
		local v74 = string.gsub(v73, ">", "&gt;")
		local v75 = string.gsub(p61, "&", "&amp;")
		local v76 = string.gsub(v75, "<", "&lt;")
		local v77 = string.gsub(v76, ">", "&gt;")
		local v78 = string.gsub(v71, "&", "&amp;")
		local v79 = string.gsub(v78, "<", "&lt;")
		return ("%*<font color=\"%*\">%*</font>%*"):format(v74, p62, v77, (string.gsub(v79, ">", "&gt;")))
	end
}
return table.freeze(v_u_80)