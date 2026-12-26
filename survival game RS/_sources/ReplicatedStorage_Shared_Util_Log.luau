local v_u_1 = game:GetService("Workspace")
local v_u_2 = require(script.Parent.Sandbox)
local v_u_3 = {
	["debug"] = 1,
	["info"] = 2,
	["warn"] = 3,
	["error"] = 4
}
local v4 = {}
local v_u_5 = "info"
local v_u_6 = {}
local v_u_7 = {}
local function v_u_12(...) -- name: join
	local v8 = select("#", ...)
	local v9 = table.create(v8)
	for v10 = 1, v8 do
		local v11 = select(v10, ...)
		v9[v10] = tostring(v11)
	end
	return table.concat(v9, " ")
end
local function v_u_20(p13, p14, ...) -- name: emit
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_1, (ref) v_u_5, (copy) v_u_12
	local v15 = v_u_3[p13]
	local v16, v17, v18
	if v_u_2.studio() then
		local v19 = v_u_1:GetAttribute("DevLogLevel")
		if type(v19) == "string" and v_u_3[v19] then
			v16 = v_u_3[v19]
			if v15 < v16 then
				return
			else
				v17 = v_u_12(...)
				if p14 then
					v17 = ("[%*] %*"):format(p14, v17)
				end
				if p13 == "warn" or p13 == "error" then
					v18 = warn
					if p13 == "error" then
						v17 = ("ERROR %*"):format(v17)
					end
					v18(v17)
				else
					print(v17)
				end
			end
		else
			v16 = v_u_3[v_u_5]
			if v15 < v16 then
				return
			else
				v17 = v_u_12(...)
				if p14 then
					v17 = ("[%*] %*"):format(p14, v17)
				end
				if p13 == "warn" or p13 == "error" then
					v18 = warn
					if p13 == "error" then
						v17 = ("ERROR %*"):format(v17)
					end
					v18(v17)
				else
					print(v17)
				end
			end
		end
	else
		v16 = v_u_3[v_u_5]
		if v15 < v16 then
			return
		else
			v17 = v_u_12(...)
			if p14 then
				v17 = ("[%*] %*"):format(p14, v17)
			end
			if p13 == "warn" or p13 == "error" then
				v18 = warn
				if p13 == "error" then
					v17 = ("ERROR %*"):format(v17)
				end
				v18(v17)
			else
				print(v17)
			end
		end
	end
end
function v4.setLevel(p21) -- name: setLevel
	-- upvalues: (ref) v_u_5
	v_u_5 = p21
end
function v4.getLevel() -- name: getLevel
	-- upvalues: (ref) v_u_5
	return v_u_5
end
function v4.debug(...) -- name: debug
	-- upvalues: (copy) v_u_20
	v_u_20("debug", nil, ...)
end
function v4.info(...) -- name: info
	-- upvalues: (copy) v_u_20
	v_u_20("info", nil, ...)
end
function v4.warn(...) -- name: warn
	-- upvalues: (copy) v_u_20
	v_u_20("warn", nil, ...)
end
function v4.error(...) -- name: error
	-- upvalues: (copy) v_u_20
	v_u_20("error", nil, ...)
end
function v4.scope(p_u_22) -- name: scope
	-- upvalues: (copy) v_u_20, (copy) v_u_6, (copy) v_u_7
	return {
		["name"] = p_u_22,
		["debug"] = function(...) -- name: debug
			-- upvalues: (ref) v_u_20, (copy) p_u_22
			v_u_20("debug", p_u_22, ...)
		end,
		["info"] = function(...) -- name: info
			-- upvalues: (ref) v_u_20, (copy) p_u_22
			v_u_20("info", p_u_22, ...)
		end,
		["warn"] = function(...) -- name: warn
			-- upvalues: (ref) v_u_20, (copy) p_u_22
			v_u_20("warn", p_u_22, ...)
		end,
		["error"] = function(...) -- name: error
			-- upvalues: (ref) v_u_20, (copy) p_u_22
			v_u_20("error", p_u_22, ...)
		end,
		["once"] = function(p23, ...) -- name: once
			-- upvalues: (copy) p_u_22, (ref) v_u_6, (ref) v_u_20
			local v24 = ("%*\0%*"):format(p_u_22, p23)
			if not v_u_6[v24] then
				v_u_6[v24] = true
				v_u_20("warn", p_u_22, ...)
			end
		end,
		["every"] = function(p25, p26, ...) -- name: every
			-- upvalues: (copy) p_u_22, (ref) v_u_7, (ref) v_u_20
			local v27 = ("%*\0%*"):format(p_u_22, p25)
			local v28 = os.clock()
			local v29 = v_u_7[v27]
			if v29 and v28 - v29.at < p26 then
				v29.suppressed = v29.suppressed + 1
				return
			else
				local v30 = not v29 and 0 or v29.suppressed
				v_u_7[v27] = {
					["at"] = nil,
					["suppressed"] = 0,
					["at"] = v28
				}
				if v30 > 0 then
					v_u_20("warn", p_u_22, ("(%* more since)"):format(v30), ...)
				else
					v_u_20("warn", p_u_22, ...)
				end
			end
		end
	}
end
function v4.reset() -- name: reset
	-- upvalues: (copy) v_u_6, (copy) v_u_7
	local v31 = v_u_6
	table.clear(v31)
	local v32 = v_u_7
	table.clear(v32)
end
return v4