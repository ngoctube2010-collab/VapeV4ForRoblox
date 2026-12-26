local v_u_1 = require("./Hash")
local v_u_52 = {
	["on"] = function(p2, p3) -- name: on
		local v4
		if p2 == "closed" then
			v4 = p3 ~= true
		else
			v4 = false
		end
		return v4
	end,
	["color"] = function(p5, p6) -- name: color
		if type(p6) == "string" and p5.none[p6] then
			return nil
		end
		local v7
		if type(p6) == "string" then
			v7 = p5.colors[p6]
		else
			v7 = nil
		end
		return v7 or p5.colors.standard
	end,
	["heat"] = function(p8, p9) -- name: heat
		local v10
		if type(p9) == "string" then
			v10 = p8.heat[p9]
		else
			v10 = nil
		end
		return v10 or p8.heat.standard or 1
	end,
	["rate"] = function(p11, p12) -- name: rate
		local v13
		if type(p12) == "string" then
			v13 = p11[p12]
		else
			v13 = nil
		end
		return v13 or p11.standard or 0
	end,
	["geometry"] = function(p14, p15, p16, p17, p18) -- name: geometry
		local v19
		if type(p15) == "string" then
			v19 = p14.kinds[p15]
		else
			v19 = nil
		end
		return v19 and {
			["h"] = v19.h,
			["x"] = v19.x,
			["z"] = v19.z
		} or {
			["h"] = p18,
			["x"] = p16 + p14.margin,
			["z"] = p17 + p14.margin
		}
	end,
	["line"] = function(p20, p21) -- name: line
		local v22 = -(p20.z + p21.proud)
		local v23 = p20.z - p21.back
		return {
			["x"] = 0,
			["y"] = nil,
			["z"] = nil,
			["sx"] = nil,
			["sy"] = nil,
			["sz"] = nil,
			["y"] = p20.h,
			["z"] = (v22 + v23) / 2,
			["sx"] = (p20.x + p21.proud) * 2,
			["sy"] = p21.thick,
			["sz"] = v23 - v22
		}
	end,
	["sides"] = function(p24, p25, p26) -- name: sides
		-- upvalues: (copy) v_u_52
		local v27 = v_u_52.line(p24, p25)
		local v28 = v27.sx / 2
		return {
			{
				["x"] = 0,
				["z"] = nil,
				["outX"] = 0,
				["outZ"] = -1,
				["length"] = nil,
				["z"] = v27.z - v27.sz / 2 - p26.off,
				["length"] = v27.sx
			},
			{
				["x"] = nil,
				["z"] = nil,
				["outX"] = 1,
				["outZ"] = 0,
				["length"] = nil,
				["x"] = v28 + p26.off,
				["z"] = v27.z,
				["length"] = v27.sz
			},
			{
				["x"] = nil,
				["z"] = nil,
				["outX"] = -1,
				["outZ"] = 0,
				["length"] = nil,
				["x"] = -(v28 + p26.off),
				["z"] = v27.z,
				["length"] = v27.sz
			}
		}
	end,
	["lip"] = function(p29, p30, p31) -- name: lip
		local v32 = {
			["x"] = 0,
			["y"] = nil,
			["z"] = nil,
			["sx"] = nil,
			["sy"] = nil,
			["sz"] = nil,
			["y"] = p29.h,
			["z"] = -(p29.z + p30.proud) - p31.out
		}
		local v33 = (p29.x - p31.inset) * 2
		v32.sx = math.max(0.2, v33)
		v32.sy = p31.thick
		v32.sz = p31.depth
		return v32
	end,
	["kit"] = function(p34, p35) -- name: kit
		-- upvalues: (copy) v_u_52
		local v36
		if type(p35) == "string" then
			v36 = p34.kits[p35]
		else
			v36 = nil
		end
		if v36 == nil then
			return nil
		end
		if v36.shape ~= "rim" then
			return v36.shape == "box" and { v_u_52.line({
					["h"] = v36.h,
					["x"] = v36.x or 0,
					["z"] = v36.z or 0
				}, p34.line) } or nil
		end
		local v37 = v36.x or 0
		local v38 = v36.z or 0
		local v39 = v36.width or 0.06
		local v40 = v36.thick or 0.03
		local v41 = v36.h + (v36.up or 0) - v40 / 2
		return {
			{
				["x"] = 0,
				["y"] = nil,
				["z"] = nil,
				["sx"] = nil,
				["sy"] = nil,
				["sz"] = nil,
				["y"] = v41,
				["z"] = -(v38 + v39 / 2),
				["sx"] = 2 * (v37 + v39),
				["sy"] = v40,
				["sz"] = v39
			},
			{
				["x"] = 0,
				["y"] = nil,
				["z"] = nil,
				["sx"] = nil,
				["sy"] = nil,
				["sz"] = nil,
				["y"] = v41,
				["z"] = v38 + v39 / 2,
				["sx"] = 2 * (v37 + v39),
				["sy"] = v40,
				["sz"] = v39
			},
			{
				["x"] = nil,
				["y"] = nil,
				["z"] = 0,
				["sx"] = nil,
				["sy"] = nil,
				["sz"] = nil,
				["x"] = -(v37 + v39 / 2),
				["y"] = v41,
				["sx"] = v39,
				["sy"] = v40,
				["sz"] = 2 * v38
			},
			{
				["x"] = nil,
				["y"] = nil,
				["z"] = 0,
				["sx"] = nil,
				["sy"] = nil,
				["sz"] = nil,
				["x"] = v37 + v39 / 2,
				["y"] = v41,
				["sx"] = v39,
				["sy"] = v40,
				["sz"] = 2 * v38
			}
		}
	end,
	["transparency"] = function(p42, p43) -- name: transparency
		local v44 = p43.transparency + (1 - p42) * p43.fade
		local v45 = math.clamp(v44, 0, 0.9)
		local v46 = v45 + p43.breathe
		return v45, math.clamp(v46, v45, 0.95)
	end,
	["brightness"] = function(p47, p48) -- name: brightness
		local v49 = p48.brightness * math.max(0, p47)
		return v49, v49 * p48.breathe
	end,
	["phase"] = function(p50, p51) -- name: phase
		-- upvalues: (copy) v_u_1
		if p51 <= 0 then
			return 0
		end
		if type(p50) ~= "string" then
			p50 = tostring(p50)
		end
		return v_u_1.fork(v_u_1.root(p50, 1), "seam") % 1000003 / 1000003 * p51
	end
}
return v_u_52