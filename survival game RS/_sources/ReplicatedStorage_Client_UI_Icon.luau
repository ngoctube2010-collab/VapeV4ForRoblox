local v_u_1 = game:GetService("ContentProvider")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = require(v2.Shared.Config.Icons)
local v4 = require(v2.Shared.Util.Log)
local v5 = require(v2.Shared.Util.Signal)
local v_u_6 = require(script.Parent.Create)
local v_u_7 = require(script.Parent.Theme)
local v_u_8 = v4.scope("Icon")
local v_u_9 = {
	["Loaded"] = v5.new()
}
local v_u_10 = {}
local v_u_11 = false
function v_u_9.has(p12) -- name: has
	-- upvalues: (copy) v_u_3
	return v_u_3.has(p12)
end
function v_u_9.cell(p13) -- name: cell
	-- upvalues: (copy) v_u_3
	local v14 = v_u_3.byName[p13]
	if v14 == nil then
		return nil
	end
	local v15 = v_u_3.cell
	return {
		["sheet"] = v14.sheet,
		["offset"] = Vector2.new(v14.at[1] * v15, v14.at[2] * v15),
		["size"] = Vector2.new(v15, v15)
	}
end
local function v_u_22(p16, p17, p18, p19, p20, p21) -- name: image
	-- upvalues: (copy) v_u_6
	return v_u_6.image({
		["Name"] = p16,
		["Size"] = UDim2.fromScale(1, 1),
		["Image"] = ("rbxassetid://%*"):format(p17),
		["ImageRectOffset"] = p18.offset,
		["ImageRectSize"] = p18.size,
		["ScaleType"] = Enum.ScaleType.Fit,
		["ImageColor3"] = p19,
		["ImageTransparency"] = p20,
		["ZIndex"] = p21
	})
end
function v_u_9.new(p23, p24, p25, p26) -- name: new
	-- upvalues: (copy) v_u_9, (copy) v_u_3, (copy) v_u_10, (copy) v_u_6, (copy) v_u_22, (copy) v_u_7
	local v27 = v_u_9.cell(p24)
	if v27 == nil then
		return nil
	end
	local v28 = v_u_3.sheets[v27.sheet] or 0
	local v29
	if v28 == 0 then
		v29 = false
	else
		v29 = v_u_10[v28] ~= "missing"
	end
	if not v29 then
		return nil
	end
	local v30 = (p23 == nil or not p23:IsA("GuiObject")) and 1 or p23.ZIndex
	local v31 = v_u_3.halos[v27.sheet] or 0
	local v32 = v_u_6.frame
	local v33 = {
		["Name"] = "Icon",
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil
	}
	if typeof(p25) ~= "UDim2" then
		p25 = UDim2.fromOffset(p25, p25)
	end
	v33.Size = p25
	v33.ZIndex = v30
	v33.Parent = p23
	local v34 = {}
	local v35
	if v31 == 0 then
		v35 = false
	else
		v35 = v_u_10[v31] ~= "missing"
	end
	if v35 then
		v35 = v_u_22("Halo", v31, v27, v_u_7.Color.Soot, 0.45, v30)
	end
	__set_list(v34, 1, {v35, v_u_22("Glyph", v28, v27, p26, 0, v30 + 1)})
	return v32(v33, v34)
end
function v_u_9.setColor(p36, p37) -- name: setColor
	local v38 = p36:FindFirstChild("Glyph")
	if v38 and v38:IsA("ImageLabel") then
		v38.ImageColor3 = p37
	end
end
function v_u_9.preload() -- name: preload
	-- upvalues: (ref) v_u_11, (copy) v_u_3, (copy) v_u_10, (copy) v_u_1, (copy) v_u_8, (copy) v_u_9
	if not v_u_11 then
		local v39 = {}
		local v_u_40 = {}
		for _, v41 in { v_u_3.sheets, v_u_3.halos } do
			for _, v42 in v41 do
				if v42 == 0 or (v_u_10[v42] == "loaded" or table.find(v39, v42)) then
					continue
				end
				table.insert(v39, v42)
				local v43 = ("rbxassetid://%*"):format(v42)
				table.insert(v_u_40, v43)
				v_u_10[v42] = "pending"
			end
		end
		if #v39 > 0 then
			v_u_11 = true
			local function v48()
				-- upvalues: (ref) v_u_1, (copy) v_u_40, (ref) v_u_10
				v_u_1:PreloadAsync(v_u_40, function(p44, p45)
					-- upvalues: (ref) v_u_10
					local v46 = string.match
					local v47 = tonumber(v46(p44, "(%d+)$"))
					if v47 ~= nil and v_u_10[v47] ~= nil then
						v_u_10[v47] = p45 == Enum.AssetFetchStatus.Success and "loaded" or "missing"
					end
				end)
			end
			local v49, v50 = pcall(v48)
			v_u_11 = false
			local v51 = {}
			for _, v52 in v39 do
				if v_u_10[v52] == "loaded" then
					continue
				end
				v_u_10[v52] = "missing"
				local v53 = tostring(v52)
				table.insert(v51, v53)
			end
			if #v51 > 0 then
				v_u_8.info((("icon atlases not available (%*%*): frame glyphs stay"):format(table.concat(v51, ", "), v49 and "" or (": %*"):format(v50))))
			end
		end
		v_u_9.Loaded:Fire(v_u_9.ready())
	end
end
function v_u_9.ready() -- name: ready
	-- upvalues: (copy) v_u_3, (copy) v_u_10
	for _, v54 in v_u_3.sheets do
		if v54 ~= 0 and v_u_10[v54] == "loaded" then
			continue
		end
		return false
	end
	return #v_u_3.sheets > 0
end
function v_u_9.devState() -- name: devState
	-- upvalues: (copy) v_u_10
	local v55 = {}
	for v56, v57 in v_u_10 do
		v55[tostring(v56)] = v57
	end
	return v55
end
return v_u_9