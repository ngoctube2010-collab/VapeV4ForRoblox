local v_u_1 = game:GetService("HttpService")
local v_u_2 = game:GetService("Players")
local v_u_3 = require(script.Parent.Sandbox)
local v4 = {}
local function v_u_17(p5) -- name: decode
	-- upvalues: (copy) v_u_2, (copy) v_u_17
	if type(p5) == "table" then
		if p5.player == nil then
			local v6 = p5.v3
			if type(v6) == "table" then
				local v7 = p5.v3[1]
				local v8 = p5.v3[2]
				local v9 = p5.v3[3]
				return Vector3.new(v7, v8, v9)
			else
				local v10 = p5.path
				if type(v10) == "string" then
					local v11 = game
					for _, v12 in string.split(p5.path, ".") do
						if v11 then
							v11 = v11:FindFirstChild(v12)
						else
							v11 = nil
						end
					end
					return v11
				else
					local v13 = {}
					for v14, v15 in p5 do
						v13[v14] = v_u_17(v15)
					end
					return v13
				end
			end
		else
			local v16 = p5.player
			if type(v16) == "string" then
				return v_u_2:FindFirstChild(p5.player)
			else
				return v_u_2.LocalPlayer or v_u_2:GetPlayers()[1]
			end
		end
	else
		return p5
	end
end
local function v_u_26(p18, p19) -- name: encode
	-- upvalues: (copy) v_u_26
	local v20 = typeof(p18)
	if v20 == "number" then
		if p18 == p18 and math.abs(p18) ~= (1 / 0) then
			return p18
		else
			return tostring(p18)
		end
	elseif v20 == "string" or (v20 == "boolean" or v20 == "nil") then
		return p18
	elseif v20 == "Vector3" then
		return { p18.X, p18.Y, p18.Z }
	elseif v20 == "CFrame" then
		return { p18.X, p18.Y, p18.Z }
	elseif v20 == "Instance" then
		return p18:GetFullName()
	elseif v20 == "table" then
		if p19 > 8 then
			return "..."
		else
			local v21 = {}
			if #p18 > 0 then
				for v22, v23 in ipairs(p18) do
					v21[v22] = v_u_26(v23, p19 + 1)
				end
				return v21
			else
				for v24, v25 in p18 do
					v21[tostring(v24)] = v_u_26(v25, p19 + 1)
				end
				return v21
			end
		end
	else
		return tostring(p18)
	end
end
local function v_u_37(p27, p28) -- name: encodeList
	-- upvalues: (copy) v_u_1
	local v29 = table.create(p28)
	for v30 = 1, p28 do
		local v31 = p27[v30]
		local v32
		if v31 == nil then
			v32 = "null"
		else
			local v33 = v_u_1.JSONEncode
			local v34 = v_u_1
			local v35, v36 = pcall(v33, v34, v31)
			v32 = not v35 and "\"unencodable\"" or v36
		end
		v29[v30] = v32
	end
	return "[" .. table.concat(v29, ",") .. "]"
end
function v4.install(p_u_38, p_u_39) -- name: install
	-- upvalues: (copy) v_u_3, (copy) v_u_1, (copy) v_u_17, (copy) v_u_26, (copy) v_u_37
	if v_u_3.studio() then
		p_u_38:GetAttributeChangedSignal("DevCommand"):Connect(function()
			-- upvalues: (copy) p_u_38, (ref) v_u_1, (copy) p_u_39, (ref) v_u_17, (ref) v_u_26, (ref) v_u_37
			local v_u_40 = p_u_38:GetAttribute("DevCommand")
			if type(v_u_40) == "string" and v_u_40 ~= "" then
				task.spawn(function()
					-- upvalues: (ref) v_u_1, (copy) v_u_40, (ref) p_u_39, (ref) v_u_17, (ref) v_u_26, (ref) p_u_38, (ref) v_u_37
					local v41 = v_u_1.JSONDecode
					local v42 = v_u_1
					local v43 = v_u_40
					local v44, v45 = pcall(v41, v42, v43)
					local v46 = nil
					local v47 = false
					local v48 = {}
					local v49 = 1
					if v44 and type(v45) == "table" then
						v46 = v45.id
						local v50 = p_u_39[v45.target]
						local v51
						if type(v50) == "table" then
							v51 = v50[v45.fn]
						else
							v51 = nil
						end
						if type(v51) == "function" then
							local v52 = v_u_17(v45.args or {})
							local v53 = table.pack
							local v54 = #v52
							local v55 = table.unpack
							local v56 = v53(pcall(v51, v55(v52, 1, v54)))
							v47 = v56[1] == true
							v49 = v56.n - 1
							for v57 = 2, v56.n do
								v48[v57 - 1] = v_u_26(v56[v57], 1)
							end
						else
							v48[1] = ("no function %*.%*"):format(v45.target, v45.fn)
						end
					else
						v48[1] = "bad JSON"
					end
					local v58 = p_u_38
					local v59 = "DevResult"
					local v60 = string.format
					local v61 = "{\"id\":%s,\"ok\":%s,\"count\":%d,\"result\":%s}"
					local v62 = v46 or 0
					local v63
					if v62 == nil then
						v63 = "null"
					else
						local v64 = v_u_1.JSONEncode
						local v65 = v_u_1
						local v66, v67 = pcall(v64, v65, v62)
						v63 = not v66 and "\"unencodable\"" or v67
					end
					v58:SetAttribute(v59, v60(v61, v63, v47 and "true" or "false", v49, (v_u_37(v48, v49))))
				end)
			end
		end)
	end
end
return v4