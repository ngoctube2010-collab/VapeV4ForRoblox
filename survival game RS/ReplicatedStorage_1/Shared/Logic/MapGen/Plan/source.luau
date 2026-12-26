local v_u_1 = require("./Blockers")
local v_u_2 = require("../../Config/Map/Build")
local v_u_3 = require("./Columns")
local v_u_4 = require("./Counted")
local v_u_5 = require("./Geo")
local v_u_6 = require("../Hash")
local v_u_7 = require("../Hazard")
local v_u_8 = require("./Height")
local v_u_9 = require("../../Config/Map/Mechanics")
local v_u_10 = require("./Paint")
local v_u_11 = require("./Ring")
local v_u_12 = require("../Rng")
local v_u_13 = require("./Scatter")
local v_u_14 = require("./Secrets")
require("./Types")
local v_u_15 = require("./Zones")
local v_u_16 = {}
local v_u_17 = { "SunkenBoat", "DrownedCart" }
local function v_u_24(p18, p19, p20, p21) -- name: at
	-- upvalues: (copy) v_u_5
	local v22, v23 = v_u_5.toWorld(p18.x, p18.z, p18.yaw, p19, p21)
	return v22, p18.y + p20, v23
end
function v_u_16.cornucopiaOn(p25) -- name: cornucopiaOn
	local v26 = p25.cornucopia
	local v27
	if v26 == nil then
		v27 = false
	else
		v27 = v26.enabled == true
	end
	return v27
end
function v_u_16.toWorld(p28, p29, p30, p31, p32) -- name: toWorld
	-- upvalues: (copy) v_u_24
	local v33 = p28.landmarks[p29]
	local v34 = ("Plan: no landmark %*"):format(p29)
	return v_u_24(assert(v33, v34), p30, p31, p32)
end
local function v_u_44(p35, p36, p37, p38) -- name: box
	-- upvalues: (copy) v_u_5
	local v39 = p38.lx
	local v40 = p38.ly
	local v41 = p38.lz
	local v42, v43 = v_u_5.toWorld(p37.x, p37.z, p37.yaw, v39, v41)
	return {
		["zone"] = p35,
		["priority"] = p36,
		["x"] = v42,
		["y"] = p37.y + v40,
		["z"] = v43,
		["sx"] = p38.sx,
		["sy"] = p38.sy,
		["sz"] = p38.sz,
		["yaw"] = p37.yaw
	}
end
function v_u_16.build(p45) -- name: build
	-- upvalues: (copy) v_u_6, (copy) v_u_8, (copy) v_u_5, (copy) v_u_44, (copy) v_u_15, (copy) v_u_10, (copy) v_u_3, (copy) v_u_16, (copy) v_u_17, (copy) v_u_11, (copy) v_u_14, (copy) v_u_1, (copy) v_u_2, (copy) v_u_4, (copy) v_u_9, (copy) v_u_13, (copy) v_u_12, (copy) v_u_7
	local v46 = p45.terrain
	local v47 = p45.zones
	local v48 = v_u_6.root(p45.seed, p45.version)
	local v49 = v_u_8.field(v46, {})
	local v50 = {}
	local v51 = p45.cornucopia
	local v52 = p45.centre or v51
	local v53 = {
		["id"] = p45.centre and "centre" or "cornucopia",
		["x"] = v52.x,
		["z"] = v52.z,
		["y"] = v52.y,
		["flat"] = v52.pad.flat,
		["blend"] = v52.pad.blend,
		["paint"] = v52.pad.paint,
		["paintR"] = v52.pad.paintR,
		["paintRings"] = v52.pad.paintRings,
		["berm"] = v52.berm
	}
	table.insert(v50, v53)
	local v54 = table.clone(p45.landmarks)
	for _, v55 in p45.reserved or {} do
		table.insert(v54, v55)
	end
	for _, v56 in v54 do
		local v57 = v56.pad
		if not v57 then
			continue
		end
		local v58, v59 = v_u_5.toWorld(v56.x, v56.z, v56.yaw, v57.lx or 0, v57.lz or 0)
		local v60 = v56.y
		if not v60 then
			local v61 = v_u_8.natural(v49, v58, v59) / 0.5 + 0.5
			v60 = math.floor(v61) * 0.5
		end
		local v62 = {
			["id"] = v56.id,
			["x"] = v58,
			["z"] = v59,
			["y"] = v60,
			["flat"] = v57.flat,
			["blend"] = v57.blend,
			["box"] = v57.box and {
				["hx"] = v57.box.hx,
				["hz"] = v57.box.hz,
				["yaw"] = v56.yaw
			} or nil,
			["paint"] = v57.paint or "soil",
			["paintR"] = v57.paintR or v57.flat
		}
		table.insert(v50, v62)
	end
	local v63 = v_u_8.field(v46, v50)
	local v64 = {}
	for _, v65 in v50 do
		v64[v65.id] = v65.y
	end
	local v66 = {}
	local v67 = {}
	for _, v68 in p45.landmarks do
		local v69 = v68.y or (v64[v68.id] or v_u_8.at(v63, v68.x, v68.z))
		local v70 = {
			["id"] = v68.id,
			["kind"] = v68.kind,
			["zone"] = v68.zone,
			["x"] = v68.x,
			["y"] = v69,
			["z"] = v68.z,
			["yaw"] = v68.yaw,
			["name"] = v68.name
		}
		v66[v68.id] = v70
		table.insert(v67, v70)
	end
	local v71
	if p45.centre then
		v71 = {
			["id"] = "centre",
			["kind"] = "Centre",
			["zone"] = nil,
			["x"] = nil,
			["y"] = nil,
			["z"] = nil,
			["yaw"] = nil,
			["name"] = nil,
			["zone"] = v52.zone or "centre",
			["x"] = v52.x,
			["y"] = v52.y,
			["z"] = v52.z,
			["yaw"] = v52.yaw or 0,
			["name"] = v52.name or p45.name
		}
	else
		v71 = {
			["id"] = "cornucopia",
			["kind"] = "Cornucopia",
			["zone"] = "cornucopia",
			["x"] = nil,
			["y"] = nil,
			["z"] = nil,
			["yaw"] = nil,
			["name"] = "THE CORNUCOPIA",
			["x"] = v51.x,
			["y"] = v51.y,
			["z"] = v51.z,
			["yaw"] = v51.yaw
		}
	end
	local v72 = {}
	local v73 = {}
	for _, v74 in p45.landmarks do
		local v75 = v66[v74.id]
		for v76, v77 in v74.carves or {} do
			local v78 = v77.lx
			local v79 = v77.ly
			local v80 = v77.lz
			local v81, v82 = v_u_5.toWorld(v75.x, v75.z, v75.yaw, v78, v80)
			local v83 = v75.y + v79
			local v84 = {
				["id"] = ("%*:%*"):format(v74.id, v76),
				["x"] = v81,
				["y"] = v83,
				["z"] = v82,
				["sx"] = v77.sx,
				["sy"] = v77.sy,
				["sz"] = v77.sz,
				["yaw"] = v75.yaw,
				["material"] = v77.material or "Air"
			}
			table.insert(v72, v84)
		end
		for _, v85 in v74.caves or {} do
			local v86 = v_u_44("cave", v47.caveP, v75, v85)
			table.insert(v73, v86)
		end
	end
	local v87 = p45.pit
	local v88 = {
		["zone"] = "pit",
		["priority"] = nil,
		["x"] = nil,
		["y"] = nil,
		["z"] = nil,
		["sx"] = nil,
		["sy"] = nil,
		["sz"] = nil,
		["yaw"] = 0,
		["priority"] = v47.pitP,
		["x"] = v87.x,
		["y"] = v87.zone.y,
		["z"] = v87.z,
		["sx"] = v87.zone.size,
		["sy"] = v87.zone.height,
		["sz"] = v87.zone.size
	}
	local v89 = v_u_15.new(v47, v46, v73, v88)
	local v90 = v_u_10.new(v63, v89, v47)
	local v91 = v_u_3.new(v63, v90)
	local v92 = {}
	for _, v93 in p45.chests.standard or {} do
		local v94 = v_u_8.at(v63, v93.x, v93.z) + (v93.dy or 0)
		local v95 = {
			["id"] = nil,
			["kind"] = "standard",
			["x"] = nil,
			["y"] = nil,
			["z"] = nil,
			["yaw"] = nil,
			["zone"] = "",
			["prop"] = nil,
			["id"] = v93.id,
			["x"] = v93.x,
			["y"] = v94,
			["z"] = v93.z,
			["yaw"] = v93.yaw,
			["prop"] = v93.prop
		}
		v95.zone = v_u_15.at(v89, v95.x, v95.y + 1, v95.z)
		table.insert(v92, v95)
	end
	for _, v96 in v_u_16.cornucopiaOn(p45) and (p45.chests.cornucopia or {}) or {} do
		local v97 = v96.lx
		local v98 = v96.ly
		local v99 = v96.lz
		local v100, v101 = v_u_5.toWorld(v71.x, v71.z, v71.yaw, v97, v99)
		local v102 = v71.y + v98
		local v103 = {
			["id"] = nil,
			["kind"] = "cornucopia",
			["x"] = nil,
			["y"] = nil,
			["z"] = nil,
			["yaw"] = nil,
			["zone"] = "",
			["id"] = v96.id,
			["x"] = v100,
			["y"] = v102,
			["z"] = v101,
			["yaw"] = v71.yaw + v96.yaw
		}
		v103.zone = v_u_15.at(v89, v103.x, v103.y + 1, v103.z)
		table.insert(v92, v103)
	end
	local v104 = {}
	for _, v105 in p45.underwaterKinds or v_u_17 do
		v104[v105] = true
	end
	for _, v106 in p45.landmarks do
		local v107 = v66[v106.id]
		for _, v108 in v106.chests or {} do
			local v109 = v108.lx
			local v110 = v108.ly
			local v111 = v108.lz
			local v112, v113 = v_u_5.toWorld(v107.x, v107.z, v107.yaw, v109, v111)
			local v114 = v107.y + v110
			if v108.ground then
				v114 = v_u_8.at(v63, v112, v113) + v108.ly
			end
			local v115 = v108.kind
			local v116 = {
				["id"] = nil,
				["kind"] = nil,
				["x"] = nil,
				["y"] = nil,
				["z"] = nil,
				["yaw"] = nil,
				["zone"] = "",
				["luck"] = nil,
				["minTier"] = nil,
				["underwater"] = nil,
				["climb"] = nil,
				["sealed"] = nil,
				["landmark"] = nil,
				["id"] = v108.id,
				["kind"] = v115,
				["x"] = v112,
				["y"] = v114,
				["z"] = v113,
				["yaw"] = v107.yaw + v108.yaw
			}
			local v117
			if v115 == "vault" then
				v117 = p45.chests.vaultLuck
			else
				v117 = nil
			end
			v116.luck = v117
			v116.minTier = v115 == "cache" and "RARE" or nil
			v116.underwater = v104[v106.kind] and true or nil
			v116.climb = v108.climb == true and true or nil
			local v118 = v108.sealed
			local v119
			if type(v118) == "string" and v108.sealed ~= "" then
				v119 = v108.sealed
			else
				v119 = nil
			end
			v116.sealed = v119
			v116.landmark = v106.id
			v116.zone = v_u_15.at(v89, v116.x, v116.y + 1, v116.z)
			table.insert(v92, v116)
		end
	end
	local v120 = p45.plates
	local v121 = v52.y + (not v52.berm and 0 or v52.berm.height)
	local v122 = v_u_11.around(v52.x, v121 + v120.feetY, v52.z, v120.radius, v120.count, v120.startDeg)
	local v123 = {
		["x"] = v87.x,
		["y"] = v87.y,
		["z"] = v87.z,
		["radius"] = v87.floorRadius,
		["spawns"] = v_u_11.around(v87.x, v87.y, v87.z, v87.spawnRadius, v87.spawns, v87.spawnStartDeg),
		["gallery"] = v87.gallery
	}
	local v124 = {}
	for _, v125 in p45.landmarks do
		local v126 = v125.switch
		if not v126 then
			continue
		end
		local v127 = v66[v125.id]
		local v128 = v126.lx
		local v129 = v126.ly
		local v130 = v126.lz
		local v131, v132 = v_u_5.toWorld(v127.x, v127.z, v127.yaw, v128, v130)
		local v133 = v127.y + v129
		v124[v126.index] = {
			["index"] = v126.index,
			["x"] = v131,
			["y"] = v133,
			["z"] = v132,
			["yaw"] = v127.yaw + v126.yaw,
			["landmark"] = v125.id
		}
	end
	local v134 = {}
	for _, v135 in p45.landmarks do
		if v135.kind ~= "Cairn" then
			continue
		end
		v134 = v_u_14.cairn(v135.dims)
	end
	local v136 = p45.scatter.landmarkClear or {}
	local v137 = {}
	for _, v138 in v54 do
		local v139 = v66[v138.id] or v138
		local v140 = v136[v138.kind] or (v138.pad and (v138.pad.flat + 4 or 12) or 12)
		local v141 = v138.pad
		local v142
		if v141 then
			local v143, v144 = v_u_5.toWorld(v139.x, v139.z, v139.yaw, v141.lx or 0, v141.lz or 0)
			local v145 = v141.box
			v142 = {
				["x"] = v143,
				["z"] = v144,
				["hx"] = not v145 and 0 or v145.hx,
				["hz"] = not v145 and 0 or v145.hz,
				["yaw"] = v139.yaw,
				["grow"] = v141.flat
			}
		else
			v142 = nil
		end
		local v146 = {
			["x"] = v139.x,
			["z"] = v139.z,
			["r"] = v140,
			["footprint"] = v142
		}
		table.insert(v137, v146)
		local v147 = v138.footprint
		if not v147 then
			continue
		end
		local v148, v149 = v_u_5.toWorld(v139.x, v139.z, v139.yaw, (v147.x0 + v147.x1) / 2, (v147.z0 + v147.z1) / 2)
		local v150 = {
			["x"] = nil,
			["z"] = nil,
			["r"] = 0,
			["footprint"] = nil,
			["x"] = v148,
			["z"] = v149,
			["footprint"] = {
				["x"] = nil,
				["z"] = nil,
				["hx"] = nil,
				["hz"] = nil,
				["yaw"] = nil,
				["grow"] = 0,
				["x"] = v148,
				["z"] = v149,
				["hx"] = (v147.x1 - v147.x0) / 2,
				["hz"] = (v147.z1 - v147.z0) / 2,
				["yaw"] = v139.yaw
			}
		}
		table.insert(v137, v150)
	end
	local v151, v152, v153
	if p45.blockers then
		local v154 = {}
		for _, v155 in v92 do
			local v156 = {
				["x"] = v155.x,
				["z"] = v155.z
			}
			table.insert(v154, v156)
		end
		v151, v152, v153 = v_u_1.place(v63, v89, p45.blockers, {
			["landmarks"] = table.clone(v137),
			["chests"] = v154,
			["corridors"] = p45.scatter.corridors or {}
		}, v48)
		for _, v157 in { v151, v152, v153 } do
			for _, v158 in v157 do
				local v159 = p45.blockers.kinds[v158.kind]
				local v160 = nil
				if v159.shape == "box" then
					v160 = {
						["x"] = nil,
						["z"] = nil,
						["hx"] = nil,
						["hz"] = nil,
						["yaw"] = nil,
						["grow"] = 0,
						["x"] = v158.x,
						["z"] = v158.z,
						["hx"] = v159.l / 2,
						["hz"] = v159.t / 2,
						["yaw"] = v158.yaw
					}
				elseif v158.role == "climb" then
					local v161 = p45.blockers.leavesHalf
					v160 = {
						["x"] = nil,
						["z"] = nil,
						["hx"] = nil,
						["hz"] = nil,
						["yaw"] = nil,
						["grow"] = 0,
						["x"] = v158.x,
						["z"] = v158.z,
						["hx"] = v161,
						["hz"] = v161,
						["yaw"] = v158.yaw
					}
				end
				local v162 = {
					["x"] = v158.x,
					["z"] = v158.z,
					["r"] = v_u_1.clearOf(v159),
					["footprint"] = v160
				}
				table.insert(v137, v162)
			end
		end
	else
		v153 = {}
		v152 = {}
		v151 = {}
	end
	local v163 = {}
	for _, v164 in v47.zones do
		v163[v164.id] = v164.tint or "meadow"
	end
	local v165
	if p45.counted and #p45.counted > 0 then
		local v166 = v_u_2.counted
		local v167 = {}
		for _, v168 in v92 do
			local v169 = {
				["x"] = v168.x,
				["z"] = v168.z,
				["r"] = v166.chest
			}
			table.insert(v167, v169)
		end
		for _, v170 in v153 do
			local v171 = p45.blockers.kinds[v170.kind]
			local v172 = {
				["x"] = v170.x,
				["z"] = v170.z,
				["r"] = v171 and v171.r or v166.chest
			}
			table.insert(v167, v172)
		end
		for _, v173 in v124 do
			local v174 = {
				["x"] = v173.x,
				["z"] = v173.z,
				["r"] = v166.prompt
			}
			table.insert(v167, v174)
		end
		for _, v175 in p45.landmarks do
			local v176 = v66[v175.id]
			for _, v177 in v175.fit or {} do
				if v177.kind ~= "door" and v177.kind ~= "ladder" then
					continue
				end
				local v178 = v177.lx
				local v179 = v177.ly
				local v180 = v177.lz
				local v181, v182 = v_u_5.toWorld(v176.x, v176.z, v176.yaw, v178, v180)
				local _ = v176.y + v179
				local v183
				if v177.kind == "ladder" then
					v183 = v166.ladder
				else
					local v184 = v166.door
					local v185 = (v177.w or 0) / 2
					v183 = math.max(v184, v185)
				end
				table.insert(v167, {
					["x"] = v181,
					["z"] = v182,
					["r"] = v183
				})
			end
		end
		local v186 = v_u_4.place
		local v187 = p45.counted
		local v188 = {
			["half"] = p45.half - p45.scatter.wallMargin,
			["keep"] = v167,
			["avoid"] = v137,
			["tints"] = v163
		}
		local v189
		if p45.blockers then
			v189 = p45.blockers.exclude
		else
			v189 = nil
		end
		v188.exclude = v189
		v165 = v186(v63, v89, v187, v188, v48)
		for _, v190 in v165 do
			local v191 = v_u_4.radius(v190.kind, v190.scale) + v_u_9.hazard.keepOut
			local v192 = {
				["x"] = v190.x,
				["z"] = v190.z,
				["r"] = v191
			}
			table.insert(v137, v192)
		end
	else
		v165 = {}
	end
	for _, v193 in v92 do
		local v194 = {
			["x"] = v193.x,
			["z"] = v193.z,
			["r"] = p45.scatter.chestClear
		}
		table.insert(v137, v194)
	end
	local v195 = {}
	for _, v196 in p45.scatter.corridors or {} do
		local v197 = {
			["track"] = v_u_5.track(v196.xs, v196.zs, v196.r),
			["r"] = v196.r
		}
		table.insert(v195, v197)
	end
	local v198 = v_u_13.place(v63, v89, v47, {
		["rng"] = v_u_12.new(v_u_6.fork(v48, "scatter")),
		["cell"] = p45.scatter.cell,
		["half"] = p45.half - p45.scatter.wallMargin,
		["avoid"] = v137,
		["tracks"] = v195,
		["clearCentre"] = p45.scatter.clearCentre,
		["reach"] = p45.scatter.reach
	})
	if p45.scatter.shore then
		for _, v199 in v_u_13.shore(v63, {
			["rng"] = v_u_12.new(v_u_6.fork(v48, "shore")),
			["cell"] = p45.scatter.cell,
			["half"] = p45.half - p45.scatter.wallMargin,
			["avoid"] = v137,
			["tracks"] = v195,
			["clearCentre"] = p45.scatter.clearCentre
		}, p45.scatter.shore) do
			table.insert(v198, v199)
		end
	end
	for _, v200 in p45.scatter.fixed or {} do
		local v201, v202 = v_u_8.column(v63, v200.x, v200.z)
		if v202 ~= nil then
			continue
		end
		local v203 = {
			["kind"] = nil,
			["x"] = nil,
			["y"] = nil,
			["z"] = nil,
			["yaw"] = nil,
			["scale"] = 1.05,
			["tint"] = nil,
			["kind"] = v200.kind,
			["x"] = v200.x,
			["y"] = v201,
			["z"] = v200.z,
			["yaw"] = v200.yaw,
			["tint"] = v200.tint
		}
		table.insert(v198, v203)
	end
	local v204 = p45.scatter.props or {}
	local v205 = p45.scatter.propReach or {}
	for _, v206 in v92 do
		if v206.kind ~= "standard" or v206.prop == "none" then
			continue
		end
		local v207 = v206.prop or (v204[v206.zone] or "BoulderS")
		local v208 = p45.scatter.chestBack + p45.scatter.propGap + (v205[v207] or 3)
		local v209, v210 = v_u_5.toWorld(v206.x, v206.z, v206.yaw, 1.2, v208)
		local v211 = {
			["kind"] = nil,
			["x"] = nil,
			["y"] = nil,
			["z"] = nil,
			["yaw"] = nil,
			["scale"] = 1,
			["cover"] = true,
			["tint"] = nil,
			["kind"] = v207,
			["x"] = v209,
			["y"] = v_u_8.at(v63, v209, v210),
			["z"] = v210,
			["yaw"] = (v206.yaw + 35) % 360,
			["tint"] = v163[v206.zone] or "meadow"
		}
		table.insert(v198, v211)
	end
	local v212 = p45.emitters
	local v_u_213 = {}
	for _, v214 in v212.fixed or {} do
		local v215, v216, v217
		if v214.at then
			local v218
			if v214.at == "cornucopia" or v214.at == "centre" then
				v218 = v71
			else
				v218 = v66[v214.at]
			end
			local v219 = v214.lx
			local v220 = v214.ly
			local v221 = v214.lz
			v215, v216 = v_u_5.toWorld(v218.x, v218.z, v218.yaw, v219, v221)
			v217 = v218.y + v220
		else
			v215 = v214.x
			v217 = v214.y
			v216 = v214.z
		end
		local v222 = {
			["sound"] = v214.sound,
			["range"] = v214.range,
			["x"] = v215,
			["y"] = v217,
			["z"] = v216
		}
		table.insert(v_u_213, v222)
	end
	local function v232(p223, p224, p225) -- name: along
		-- upvalues: (ref) v_u_5, (copy) v_u_213
		local v226 = v_u_5.length(p223.xs, p223.zs)
		local v227 = p224.every / 2
		while v227 < v226 do
			local v228, v229 = v_u_5.along(p223.xs, p223.zs, v227)
			local v230 = v_u_213
			local v231 = {
				["sound"] = p224.sound,
				["range"] = p224.range,
				["x"] = v228,
				["y"] = p225 + 1,
				["z"] = v229
			}
			table.insert(v230, v231)
			v227 = v227 + p224.every
		end
	end
	if v46.stream and v212.stream then
		v232(v46.stream, v212.stream, v46.level)
	end
	if v46.creek and v212.creek then
		v232(v46.creek, v212.creek, v46.creek.level)
	end
	local v233 = v46.lake
	for v234 = 1, not (v233 and v212.lake) and 0 or v212.lake.count do
		local v235 = (v234 - 0.5) / v212.lake.count * 3.141592653589793 * 2
		local v236 = v233.x + math.cos(v235) * v233.ra * v212.lake.q
		local v237 = v233.z + math.sin(v235) * v233.rb * v212.lake.q
		if v_u_8.plateau(v63, v236, v237) >= 0.2 then
			continue
		end
		local v238 = {
			["sound"] = v212.lake.sound,
			["range"] = v212.lake.range,
			["x"] = v236,
			["y"] = v46.level + 1,
			["z"] = v237
		}
		table.insert(v_u_213, v238)
	end
	local v239 = not v212.walls and (1 / 0) or v212.walls.every
	local v240 = p45.wall.inner - 2
	local v241 = -p45.half + v239 / 2
	while v241 < p45.half do
		for _, v242 in {
			{ v241, -v240 },
			{ v240, v241 },
			{ -v241, v240 },
			{ -v240, -v241 }
		} do
			local v243 = v242[1]
			local v244 = v242[2]
			local v245 = {
				["sound"] = v212.walls.sound,
				["range"] = v212.walls.range,
				["x"] = v243,
				["y"] = v_u_8.at(v63, v243, v244) + 6,
				["z"] = v244
			}
			table.insert(v_u_213, v245)
		end
		v241 = v241 + v239
	end
	local v246 = {}
	for _, v247 in v165 do
		table.insert(v198, v247)
	end
	for _, v248 in v198 do
		local v249 = v_u_7.piece(v248.kind, v248.x, v248.y, v248.z, v248.scale)
		if not v249 then
			continue
		end
		table.insert(v246, v249)
	end
	return {
		["cfg"] = p45,
		["field"] = v63,
		["zones"] = v89,
		["painter"] = v90,
		["gen"] = v91,
		["pads"] = v50,
		["landmarks"] = v66,
		["landmarkList"] = v67,
		["carves"] = v72,
		["caves"] = v73,
		["spots"] = v92,
		["plates"] = v122,
		["pit"] = v123,
		["nature"] = v198,
		["emitters"] = v_u_213,
		["zoneBoxes"] = v_u_15.boxes(v89, p45.half),
		["switches"] = v124,
		["cairn"] = v134,
		["cornucopia"] = v71,
		["centre"] = v71,
		["blockers"] = v151,
		["climbs"] = v152,
		["hides"] = v153,
		["avoid"] = v137,
		["hazards"] = v246
	}
end
return v_u_16