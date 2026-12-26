local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("Workspace")
local v3 = require(v1.Shared.Util.Sandbox)
local v_u_4 = {
	["Changed"] = require(v1.Shared.Util.Signal).new()
}
local v_u_5 = Vector2.new(844, 390)
local v_u_6 = v3.studio()
function v_u_4.parse(p7) -- name: parse
	if type(p7) == "string" then
		local v8, v9 = string.match(p7, "^%s*(%d+)%s*[xX]%s*(%d+)%s*$")
		local v10 = tonumber(v8)
		local v11 = tonumber(v9)
		if v10 == nil or (v11 == nil or (v10 < 200 or v11 < 200)) then
			return nil
		else
			return Vector2.new(v10, v11)
		end
	else
		return nil
	end
end
function v_u_4.touch() -- name: touch
	-- upvalues: (copy) v_u_6, (copy) v_u_2
	if v_u_6 then
		return v_u_2:GetAttribute("DevTouch") == true and true or v_u_2:GetAttribute("PreviewDevice") == "phone"
	else
		return false
	end
end
function v_u_4.viewport() -- name: viewport
	-- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_2, (copy) v_u_5
	if v_u_6 then
		local v12 = v_u_4.parse(v_u_2:GetAttribute("DevViewport"))
		if v12 then
			return v12
		elseif v_u_2:GetAttribute("PreviewDevice") == "phone" then
			return v_u_5
		else
			return nil
		end
	else
		return nil
	end
end
if v_u_6 then
	for _, v13 in { "DevTouch", "DevViewport", "PreviewDevice" } do
		v_u_2:GetAttributeChangedSignal(v13):Connect(function()
			-- upvalues: (copy) v_u_4
			v_u_4.Changed:Fire()
		end)
	end
end
return v_u_4