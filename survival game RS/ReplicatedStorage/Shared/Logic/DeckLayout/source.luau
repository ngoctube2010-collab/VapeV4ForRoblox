local v1 = require("../Config/RolesUi")
local v_u_2 = require("./RolesLayout")
local v_u_3 = v1.deck.crate
local v_u_4 = v1.picker
local function v6(p5) -- name: metrics
	return {
		["width"] = p5.width,
		["titleBand"] = p5.titleBand,
		["titleSize"] = p5.titleSize,
		["art"] = p5.art,
		["headline"] = p5.headline,
		["gap"] = p5.gap,
		["padding"] = p5.padding,
		["key"] = p5.key,
		["noteSize"] = p5.noteSize
	}
end
local v_u_7 = v6(v_u_3.full)
local v_u_8 = v6(v_u_3.compact)
local v_u_9 = {}
local v_u_10 = v1.limited.bar
function v_u_9.texts(p11) -- name: texts
	-- upvalues: (copy) v_u_7, (copy) v_u_8, (copy) v_u_10
	local v12
	if p11 == "full" then
		v12 = v_u_7
	else
		v12 = v_u_8
	end
	return {
		["title"] = v12.titleSize,
		["headline"] = v12.headline,
		["key"] = v12.key.textSize,
		["note"] = v12.noteSize,
		["bar"] = v_u_10.textSize
	}
end
function v_u_9.crate(p13, p14) -- name: crate
	-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_7, (copy) v_u_8, (copy) v_u_10, (copy) v_u_3, (copy) v_u_9
	local v15 = p13.scale
	local v16 = math.max(v15, 0.01)
	local v17 = p13.safeW - v_u_4.gutter
	local v18 = p13.safeH - v_u_4.vgutter
	local v19 = v_u_2.picker(p13).mode
	local v20
	if v19 == "full" then
		v20 = v_u_7
	else
		v20 = v_u_8
	end
	local v21 = v20.width
	local v22 = v20.titleBand + v20.padding / 2
	local v23 = {
		["x"] = (v21 - v20.art) / 2,
		["y"] = v22,
		["w"] = v20.art,
		["h"] = v20.art
	}
	local v24 = v22 + (v20.art + v20.gap)
	local v25 = v20.headline * 1.2
	local v26 = math.ceil(v25)
	local v27 = {
		["x"] = v20.padding,
		["y"] = v24,
		["w"] = v21 - v20.padding * 2,
		["h"] = v26
	}
	local v28 = v24 + (v26 + v20.gap)
	local v29
	if p14 then
		local v30 = v_u_10.wide
		local v31 = v21 - v20.padding * 2
		local v32 = math.min(v30, v31)
		v29 = {
			["x"] = (v21 - v32) / 2,
			["y"] = v28,
			["w"] = v32,
			["h"] = v_u_10.height
		}
		v28 = v28 + (v_u_10.height + v20.gap)
	else
		v29 = nil
	end
	local v33 = {
		["x"] = (v21 - v20.key.width) / 2,
		["y"] = v28,
		["w"] = v20.key.width,
		["h"] = v20.key.height
	}
	local v34 = v28 + (v20.key.height + 4)
	local v35 = v20.noteSize * 1.25
	local v36 = math.ceil(v35)
	local v37 = {
		["x"] = v20.padding,
		["y"] = v34,
		["w"] = v21 - v20.padding * 2,
		["h"] = v36
	}
	local v38 = v34 + v36 + v_u_3.bottom
	local v39 = v17 / v21
	local v40 = v18 / v38
	local v41 = math.min(1, v39, v40)
	local v42 = v18 - v38 * v41
	local v43 = v_u_4.addressClear
	local v44 = math.clamp(v42, 0, v43)
	local v45 = (1 / 0)
	for _, v46 in v_u_9.texts(v19) do
		v45 = math.min(v45, v46)
	end
	local v47 = {
		["mode"] = v19,
		["m"] = v20,
		["k"] = v41,
		["px"] = v41 * v16,
		["width"] = v21,
		["height"] = v38
	}
	local v48 = (p13.safeW - v21 * v41) / 2
	v47.x = math.floor(v48)
	local v49 = v_u_4.vgutter / 2 + v44
	v47.y = math.floor(v49)
	v47.art = v23
	v47.headline = v27
	v47.bar = v29
	v47.key = v33
	v47.note = v37
	v47.minText = v45 * v41 * v16
	return v47
end
return v_u_9