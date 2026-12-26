local v_u_1 = game:GetService("Workspace")
local v_u_2 = require(script.Parent.BedMix)
local v17 = {
	["new"] = function(p3, p4, p5, p6) -- name: new
		-- upvalues: (copy) v_u_2
		return {
			["sfx"] = nil,
			["mix"] = nil,
			["playing"] = nil,
			["positions"] = nil,
			["failed"] = nil,
			["folder"] = nil,
			["positional"] = nil,
			["sfx"] = p3,
			["mix"] = v_u_2.new(p4, p5),
			["playing"] = {},
			["positions"] = {},
			["failed"] = {},
			["positional"] = p6 or {}
		}
	end,
	["update"] = function(p7, p8, p9, p10) -- name: update
		-- upvalues: (copy) v_u_2
		local v11 = {}
		for v12, v13 in p8 do
			if p7.failed[v12] then
				continue
			end
			v11[v12] = v13
		end
		v_u_2.setTargets(p7.mix, v11, p10)
		if p9 then
			p7.positions = p9
		end
		for v14, v15 in p7.positions do
			local v16 = p7.playing[v14]
			if not (v16 and v16.host) then
				continue
			end
			v16.host.WorldPosition = v15
		end
	end
}
local function v_u_24(p18, p19) -- name: start
	-- upvalues: (copy) v_u_1
	local _ = v_u_1.CurrentCamera
	local v20 = nil
	local v21
	if p18.positional[p19] then
		v21 = Instance.new("Attachment")
		v21.Name = p19
		local v22 = p18.positions[p19]
		if v22 then
			v21.WorldPosition = v22
		end
		v21.Parent = v_u_1.Terrain
		v20 = v21
	else
		v21 = p18.folder
		if not (v21 and v21.Parent) then
			v21 = Instance.new("Folder")
			v21.Name = "AmbienceHosts"
			v21.Parent = v_u_1.Terrain
			p18.folder = v21
		end
	end
	local v23 = p18.sfx.loop(p19, v21, {
		["level"] = 0
	})
	if v23 ~= nil then
		return {
			["sound"] = nil,
			["host"] = nil,
			["shown"] = 0,
			["sound"] = v23,
			["host"] = v20
		}
	end
	if v20 then
		v20:Destroy()
	end
	return nil
end
function v17.step(p25, p26) -- name: step
	-- upvalues: (copy) v_u_2, (copy) v_u_24
	for _, v27 in v_u_2.step(p25.mix, p26) do
		local v28 = v27.name
		local v29, v30, v31
		if v27.started then
			local v32 = v_u_24(p25, v28)
			if v32 then
				p25.playing[v28] = v32
				v29 = p25.playing[v28]
				if v29 == nil then
					continue
				end
				if v27.stopped then
					p25.sfx.fade(v29.sound, 0, 0.08, true)
					v30 = v29.host
					if v30 then
						task.delay(0.18, v30.Destroy, v30)
					end
					p25.playing[v28] = nil
				else
					v31 = v27.level - v29.shown
					if math.abs(v31) < 0.002 and not v27.started then
						continue
					end
					v29.shown = v27.level
					p25.sfx.level(v29.sound, v27.level)
				end
			else
				p25.failed[v28] = true
				p25.mix.running[v28] = nil
				p25.mix.level[v28] = nil
				p25.mix.target[v28] = nil
			end
		else
			v29 = p25.playing[v28]
			if v29 == nil then
				continue
			end
			if v27.stopped then
				p25.sfx.fade(v29.sound, 0, 0.08, true)
				v30 = v29.host
				if v30 then
					task.delay(0.18, v30.Destroy, v30)
				end
				p25.playing[v28] = nil
			else
				v31 = v27.level - v29.shown
				if math.abs(v31) < 0.002 and not v27.started then
					continue
				end
				v29.shown = v27.level
				p25.sfx.level(v29.sound, v27.level)
			end
		end
	end
end
function v17.levelOf(p33, p34) -- name: levelOf
	-- upvalues: (copy) v_u_2
	return v_u_2.levelOf(p33.mix, p34)
end
function v17.active(p_u_35) -- name: active
	-- upvalues: (copy) v_u_2
	local v36 = {}
	for v37 in p_u_35.playing do
		table.insert(v36, v37)
	end
	table.sort(v36, function(p38, p39)
		-- upvalues: (ref) v_u_2, (copy) p_u_35
		local v40 = v_u_2.levelOf(p_u_35.mix, p38)
		local v41 = v_u_2.levelOf(p_u_35.mix, p39)
		if v40 == v41 then
			return p38 < p39
		else
			return v41 < v40
		end
	end)
	return v36
end
function v17.destroy(p42) -- name: destroy
	for v43, v44 in p42.playing do
		v44.sound:Destroy()
		if v44.host then
			v44.host:Destroy()
		end
		p42.playing[v43] = nil
	end
	local v45 = p42.mix.running
	table.clear(v45)
	local v46 = p42.mix.level
	table.clear(v46)
	local v47 = p42.mix.target
	table.clear(v47)
	if p42.folder then
		p42.folder:Destroy()
		p42.folder = nil
	end
end
return v17