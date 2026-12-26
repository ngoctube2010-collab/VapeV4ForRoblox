local v_u_1 = require("../../Config/Map/Build")
local v_u_2 = require("./Geo")
local v_u_3 = require("../Hash")
local v_u_4 = require("../Hazard")
local v_u_5 = require("./Height")
local v6 = require("../../Config/Map/Mechanics")
local v_u_7 = require("../Rng")
require("./Types")
local v_u_8 = require("./Zones")
local v_u_9 = {}
local v_u_10 = v6.hazard
local v_u_11 = {
	["lake"] = true,
	["stream"] = true,
	["creek"] = true,
	["marsh"] = true
}
function v_u_9.radius(p12, p13, p14) -- name: radius
	-- upvalues: (copy) v_u_4
	return v_u_4.touchR(p12, p13) or (p14 or 2) * (p13 or 1)
end
function v_u_9.place(p15, p16, p17, p18, p19) -- name: place
	-- upvalues: (copy) v_u_9, (copy) v_u_7, (copy) v_u_3, (copy) v_u_1, (copy) v_u_2, (copy) v_u_8, (copy) v_u_10, (copy) v_u_5, (copy) v_u_11
	local v20 = p18.half
	local v21 = p18.exclude or {}
	local v22 = {}
	local v23 = {}
	for v24, v25 in p17 do
		local v26 = v25.scale or 1
		local v27 = v_u_9.radius(v25.kind, v26, v25.r)
		local v28 = v_u_7.new(v_u_3.fork(p19, ("counted:%*:%*"):format(v25.kind, v25.zone), v24))
		local v29 = v25.draws or v25.count * v_u_1.counted.drawsPer
		local v30 = v25.within
		local v31 = -v20
		local v32 = -v20
		local v33, v34, v35
		if v30 then
			v33 = v_u_2.track(v30.xs, v30.zs, v30.half)
			local v36 = v33.minX
			v31 = math.max(v31, v36)
			local v37 = v33.maxX
			v34 = math.min(v20, v37)
			local v38 = v33.minZ
			v32 = math.max(v32, v38)
			local v39 = v33.maxZ
			v35 = math.min(v20, v39)
		else
			v34 = v20
			v35 = v34
			local v40 = v34
			v34 = v35
			v40 = v35
			v33 = nil
		end
		local v41 = 0
		for _ = 1, v29 do
			if v25.count <= v41 then
				break
			end
			local v42 = v28:next()
			local v43 = v28:next()
			local v44 = v28:next()
			local v45, v46
			if v33 then
				v45 = v31 + v42 * (v34 - v31)
				v46 = v32 + v43 * (v35 - v32)
				if v_u_2.distance(v33, v45, v46) > v33.reach then
					continue
				end
			else
				v45 = (v42 * 2 - 1) * v20
				v46 = (v43 * 2 - 1) * v20
			end
			if v_u_8.ground(p16, v45, v46) ~= v25.zone then
				continue
			end
			local v47 = true
			for _, v48 in v21 do
				local v49 = v45 - v48.x
				local v50 = v46 - v48.z
				if v49 * v49 + v50 * v50 >= v48.r * v48.r then
					continue
				end
				v47 = false
			end
			if not v47 then
				break
			end
			for _, v51 in v23 do
				local v52 = v45 - v51.x
				local v53 = v46 - v51.z
				if v52 * v52 + v53 * v53 >= v25.spacing * v25.spacing then
					continue
				end
				v47 = false
			end
			if not v47 then
				break
			end
			for _, v54 in p18.keep do
				local v55 = v45 - v54.x
				local v56 = v46 - v54.z
				local v57 = v54.r + v27 + v_u_10.keepOut
				if v55 * v55 + v56 * v56 >= v57 * v57 then
					continue
				end
				v47 = false
			end
			if not v47 then
				break
			end
			for _, v58 in p18.avoid do
				local v59 = v45 - v58.x
				local v60 = v46 - v58.z
				local v61 = v58.r + v27
				local v62 = v58.footprint
				if v59 * v59 + v60 * v60 >= v61 * v61 and (not v62 or v_u_2.boxDistance(v45, v46, v62.x, v62.z, v62.hx, v62.hz, v62.yaw) - v62.grow >= v27) then
					continue
				end
				v47 = false
			end
			if not v47 then
				break
			end
			for v63, v64 in p15.paths do
				if v_u_2.distance(v64, v45, v46) - v27 >= p15.pathHalf[v63] + v_u_10.pathEdge then
					continue
				end
				v47 = false
			end
			if not v47 then
				break
			end
			local v65, v66, _, v67 = v_u_5.column(p15, v45, v46)
			if v66 ~= nil or v67 ~= nil and v_u_11[v67] then
				break
			end
			table.insert(v23, {
				["x"] = v45,
				["z"] = v46,
				["r"] = v27
			})
			local v68 = {
				["kind"] = v25.kind,
				["x"] = v45,
				["y"] = v65,
				["z"] = v46
			}
			local v69 = v44 * 360
			v68.yaw = math.floor(v69)
			v68.scale = v26
			v68.tint = v25.tint or (p18.tints[v25.zone] or "meadow")
			table.insert(v22, v68)
			v41 = v41 + 1
		end
		if v41 >= v25.count then
			break
		end
		error((("MapGen.Counted: placed %* of %* %* in %* after %* draws (row %*)"):format(v41, v25.count, v25.kind, v25.zone, v29, v24)))
	end
	return v22
end
return v_u_9