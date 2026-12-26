local v_u_1 = require("./Geo")
local v_u_2 = require("../Hash")
local v_u_3 = require("./Height")
local v_u_4 = require("../Rng")
require("./Types")
local v_u_5 = require("./Zones")
local v_u_6 = {}
local function v_u_27(p7, p8) -- name: bucketed
	local v9 = {}
	for _, v10 in p7 do
		local v11 = v10.r + v10.margin + p8
		local v12 = v10.x
		local v13 = v10.z
		local v14 = v10.box
		if v14 then
			local v15 = v14.hx * v14.hx + v14.hz * v14.hz
			local v16 = math.sqrt(v15) + v14.grow + v10.margin + p8
			v11 = math.max(v11, v16)
			v12 = v14.x
			v13 = v14.z
		end
		local v17 = (v12 - v11) / 32
		local v18 = math.floor(v17)
		local v19 = (v12 + v11) / 32
		for v20 = v18, math.floor(v19) do
			local v21 = (v13 - v11) / 32
			local v22 = math.floor(v21)
			local v23 = (v13 + v11) / 32
			for v24 = v22, math.floor(v23) do
				local v25 = (v20 + 128) * 1024 + (v24 + 128)
				local v26 = v9[v25]
				if v26 == nil then
					v26 = {}
					v9[v25] = v26
				end
				table.insert(v26, v10)
			end
		end
	end
	return v9
end
local function v_u_43(p28, p29, p30, p31, p32) -- name: blocked
	-- upvalues: (copy) v_u_1
	local v33 = p29 / 32
	local v34 = math.floor(v33)
	local v35 = p30 / 32
	local v36 = math.floor(v35)
	local v37 = p28[(v34 + 128) * 1024 + (v36 + 128)]
	if v37 == nil then
		return false
	end
	for _, v38 in v37 do
		if p32 ~= nil and v38.chest == p32 then
			continue
		end
		local v39 = v38.box
		if v39 and v_u_1.boxDistance(p29, p30, v39.x, v39.z, v39.hx, v39.hz, v39.yaw) - v39.grow - v38.margin < p31 then
			return true
		end
		if v38.r <= 0 and v39 ~= nil then
			continue
		end
		local v40 = p29 - v38.x
		local v41 = p30 - v38.z
		local v42 = v38.r + v38.margin + p31
		if v40 * v40 + v41 * v41 >= v42 * v42 then
			continue
		end
		return true
	end
	return false
end
local function v_u_53(p44) -- name: chestRows
	local v45 = {}
	for v46, v47 in p44.spots or {} do
		v45[("%*,%*"):format(v47.x, v47.z)] = v46
	end
	local v48 = p44.cfg.scatter
	if v48 then
		v48 = p44.cfg.scatter.chestClear
	end
	local v49 = {}
	for v50, v51 in p44.avoid or {} do
		local v52 = v45[("%*,%*"):format(v51.x, v51.z)]
		if v52 == nil or (v51.r ~= v48 or v51.footprint ~= nil) then
			continue
		end
		v49[v50] = v52
	end
	return v49
end
local function v_u_76(p54, p55) -- name: obstaclesOf
	-- upvalues: (copy) v_u_53
	local v56 = p55.clear
	local v57 = v_u_53(p54)
	local v58 = {}
	for v59, v60 in p54.avoid or {} do
		local v61 = v60.footprint
		local v62 = {
			["x"] = v60.x,
			["z"] = v60.z,
			["r"] = v60.r,
			["margin"] = v56.landmark,
			["box"] = v61 and {
				["x"] = v61.x,
				["z"] = v61.z,
				["hx"] = v61.hx,
				["hz"] = v61.hz,
				["yaw"] = v61.yaw,
				["grow"] = v61.grow
			} or nil,
			["chest"] = v57[v59]
		}
		table.insert(v58, v62)
	end
	for _, v63 in { p54.blockers or {}, p54.climbs or {}, p54.hides or {} } do
		for _, v64 in v63 do
			local v65 = p54.cfg.blockers
			if v65 then
				v65 = p54.cfg.blockers.kinds[v64.kind]
			end
			local v66 = not v65 or (v65.clearR or v65.r)
			if not v66 then
				local v67 = (v65.l or 0) ^ 2 + (v65.t or 0) ^ 2
				v66 = math.sqrt(v67) / 2
			end
			local v68 = {
				["x"] = v64.x,
				["z"] = v64.z,
				["r"] = v66,
				["margin"] = v56.piece
			}
			table.insert(v58, v68)
		end
	end
	for v69, v70 in p54.spots or {} do
		local v71 = {
			["x"] = nil,
			["z"] = nil,
			["r"] = 2,
			["margin"] = nil,
			["chest"] = nil,
			["x"] = v70.x,
			["z"] = v70.z,
			["margin"] = v56.chest,
			["chest"] = v69
		}
		table.insert(v58, v71)
	end
	local v72 = p54.cfg.scatter and (p54.cfg.scatter.reach or {}) or {}
	for _, v73 in p54.nature or {} do
		local v74 = v72[v73.kind] or (p55.natureReach[v73.kind] or p55.natureDefault)
		local v75 = {
			["x"] = v73.x,
			["z"] = v73.z,
			["r"] = v74 * (v73.scale or 1),
			["margin"] = v56.nature
		}
		table.insert(v58, v75)
	end
	return v58
end
function v_u_6.sightGrid(p77, p78) -- name: sightGrid
	-- upvalues: (copy) v_u_53, (copy) v_u_27
	local v79 = v_u_53(p77)
	local v80 = {}
	for v81, v82 in p77.avoid or {} do
		if v79[v81] ~= nil then
			continue
		end
		local v83 = v82.footprint
		local v84 = {
			["x"] = nil,
			["z"] = nil,
			["r"] = nil,
			["margin"] = 0,
			["box"] = nil,
			["x"] = v82.x,
			["z"] = v82.z,
			["r"] = v82.r,
			["box"] = v83 and {
				["x"] = v83.x,
				["z"] = v83.z,
				["hx"] = v83.hx,
				["hz"] = v83.hz,
				["yaw"] = v83.yaw,
				["grow"] = v83.grow
			} or nil
		}
		table.insert(v80, v84)
	end
	local v85 = p77.cfg.scatter and (p77.cfg.scatter.reach or {}) or {}
	for _, v86 in p77.nature or {} do
		local v87 = v85[v86.kind] or (p78.natureReach[v86.kind] or p78.natureDefault)
		local v88 = {
			["x"] = nil,
			["z"] = nil,
			["r"] = nil,
			["margin"] = 0,
			["x"] = v86.x,
			["z"] = v86.z,
			["r"] = v87 * (v86.scale or 1)
		}
		table.insert(v80, v88)
	end
	for v89, v90 in p77.spots or {} do
		local v91 = {
			["x"] = nil,
			["z"] = nil,
			["r"] = nil,
			["margin"] = 0,
			["chest"] = nil,
			["x"] = v90.x,
			["z"] = v90.z,
			["r"] = p78.chest.body,
			["chest"] = v89
		}
		table.insert(v80, v91)
	end
	return v_u_27(v80, p78.chest.sightR)
end
function v_u_6.arcStep(p92, p93, p94) -- name: arcStep
	local v95 = p93 / (p92 * 2)
	local v96 = math.min(1, v95)
	local v97 = math.asin(v96) * 2
	local v98 = math.deg(v97) / p94 - 1e-9
	return math.ceil(v98) * p94
end
function v_u_6.arcPlaces(p99) -- name: arcPlaces
	local v100 = (180 - p99 / 2) / p99 + 1e-9
	return math.floor(v100) * 2 + 1
end
function v_u_6.arcAt(p101, p102, p103, p104, p105, p106) -- name: arcAt
	local v107
	if p105 <= 1 then
		v107 = 0
	else
		local v108 = p105 / 2
		v107 = math.floor(v108)
	end
	local v109 = (p103 + (p105 % 2 == 0 and 1 or -1) * v107 * p106) % 360
	local v110 = math.rad(v109)
	return p101 + math.sin(v110) * p104, p102 + math.cos(v110) * p104, v109
end
function v_u_6.eligible(p111, p112) -- name: eligible
	-- upvalues: (copy) v_u_3
	local v113 = p112.chest
	local v114 = {}
	for _, v115 in v113.kinds do
		v114[v115] = true
	end
	local v116 = {}
	for v117, v118 in p111.spots do
		if not v114[v118.kind] or (v118.underwater or (v118.climb or v118.sealed ~= nil)) then
			continue
		end
		local v119 = v118.y - v_u_3.at(p111.field, v118.x, v118.z)
		if math.abs(v119) > v113.onGround then
			continue
		end
		table.insert(v116, v117)
	end
	return v116
end
local function v_u_126(p120, p121, p122) -- name: excluded
	for _, v123 in p120.exclude or {} do
		local v124 = p121 - v123.x
		local v125 = p122 - v123.z
		if v124 * v124 + v125 * v125 >= v123.r * v123.r then
			continue
		end
		return true
	end
	return false
end
function v_u_6.sightClear(p127, p128, p129, p130, p131, p132, p133) -- name: sightClear
	-- upvalues: (copy) v_u_3, (copy) v_u_126, (copy) v_u_43
	local v134 = p128.chest
	local v135 = p127.spots[p133]
	local v136 = p127.field
	local v137 = v135.x - p130
	local v138 = v135.z - p132
	local v139 = v137 * v137 + v138 * v138
	local v140 = math.sqrt(v139)
	local v141 = 1 - v134.face / math.max(v140, 1e-6)
	local v142 = math.max(0, v141)
	local v143 = v140 * v142 / v134.sampleStep
	local v144 = math.ceil(v143)
	local v145 = math.max(1, v144)
	local v146 = p131 + v134.eye
	local v147 = v135.y + v134.look
	local v148 = v_u_3.at(v136, p130, p132)
	local v149 = 0
	for v150 = 1, v145 + 1 do
		local v151 = v150 > v145 and 1 or v142 * v150 / v145
		local v152 = p130 + v137 * v151
		local v153 = p132 + v138 * v151
		local v154, v155 = v_u_3.column(v136, v152, v153)
		if v155 ~= nil then
			return false, "water"
		end
		local v156 = v_u_3.plateau(v136, v152, v153)
		if p128.plateauLow < v156 and v156 < p128.plateauHigh then
			return false, "slope"
		end
		if v_u_126(p128, v152, v153) then
			return false, "cliff"
		end
		local v157 = v154 - v148
		if math.abs(v157) > v134.step * v140 * (v151 - v149) + 1e-9 then
			return false, "step"
		end
		if v150 <= v145 then
			if v146 + (v147 - v146) * v151 - v134.groundClear < v154 then
				return false, "ground"
			end
			if v_u_43(p129, v152, v153, v134.sightR, p133) then
				return false, "blocked"
			end
			v149 = v151
			v148 = v154
		else
			v149 = v151
			v148 = v154
		end
	end
	return true, nil
end
local v_u_158 = setmetatable({}, {
	["__mode"] = "k"
})
local function v_u_178(p159, p160, p161, p162) -- name: wetNear
	-- upvalues: (copy) v_u_158, (copy) v_u_3
	local v163 = v_u_158[p159]
	if v163 == nil then
		v163 = {}
		v_u_158[p159] = v163
	end
	local v164 = p160.shoreStep
	local v165 = p160.shoreClear + v164 * 0.75
	local v166 = (p161 - v165) / v164
	local v167 = math.floor(v166)
	local v168 = (p161 + v165) / v164
	for v169 = v167, math.ceil(v168) do
		local v170 = (p162 - v165) / v164
		local v171 = math.floor(v170)
		local v172 = (p162 + v165) / v164
		for v173 = v171, math.ceil(v172) do
			local v174 = v169 * v164
			local v175 = v173 * v164
			if (v174 - p161) ^ 2 + (v175 - p162) ^ 2 > v165 * v165 then
				continue
			end
			local v176 = (v169 + 128) * 1024 + (v173 + 128)
			local v177 = v163[v176]
			if v177 == nil then
				v177 = v_u_3.water(p159, v174, v175) ~= nil
				v163[v176] = v177
			end
			if not v177 then
				continue
			end
			return true
		end
	end
	return false
end
local function v_u_194(p179, p180, p181, p182) -- name: slotGround
	-- upvalues: (copy) v_u_3, (copy) v_u_178
	local v183 = p180.ringPoints
	local v184 = (1 / 0)
	local v185 = (-1 / 0)
	for v186 = 0, v183 do
		local v187, v188
		if v186 > 0 then
			local v189 = (v186 - 1) / v183 * 3.141592653589793 * 2
			v187 = p181 + math.cos(v189) * p180.footprint
			v188 = p182 + math.sin(v189) * p180.footprint
		else
			v188 = p182
			v187 = p181
		end
		local v190, v191, _, v192 = v_u_3.column(p179, v187, v188)
		if v191 ~= nil or (v192 == "lake" or (v192 == "stream" or v192 == "creek")) then
			return false, 0, 0
		end
		local v193 = v_u_3.plateau(p179, v187, v188)
		if p180.plateauLow < v193 and v193 < p180.plateauHigh then
			return false, 0, 0
		end
		v184 = math.min(v184, v190)
		v185 = math.max(v185, v190)
	end
	if v_u_178(p179, p180, p181, p182) then
		return false, 0, 0
	else
		return true, v184, v185
	end
end
local function v_u_199(p195, p196, p197, p198) -- name: outOfBounds
	-- upvalues: (copy) v_u_126, (copy) v_u_3
	return (math.abs(p197) > p196.edge or math.abs(p198) > p196.edge) and true or (p197 * p197 + p198 * p198 < p196.centreClear * p196.centreClear and true or (v_u_126(p196, p197, p198) and true or v_u_3.lakeQ(p195.field, p197, p198) < p196.lakeQ))
end
function v_u_6.facing(p200, p201, p202, p203, p204) -- name: facing
	-- upvalues: (copy) v_u_1
	local v205 = (p203 - p201) ^ 2 + (p204 - p202) ^ 2
	local v206 = math.sqrt(v205)
	local v207 = (p200.chest.side or 0) / math.max(v206, 1e-6)
	local v208 = math.min(1, v207)
	local v209 = math.asin(v208)
	local v210 = math.deg(v209)
	local v211 = v_u_1.yawToward(p201, p202, p203, p204) + v210 + 0.5
	return math.floor(v211) % 360
end
local v_u_212 = {
	["slot"] = nil,
	["lo"] = 0,
	["hi"] = 0,
	["slot"] = {
		["x"] = 0,
		["y"] = 0,
		["z"] = 0,
		["yaw"] = 0
	}
}
local function v_u_226(p213, p214, p215, p216, p217, p218, p219) -- name: placeAt
	-- upvalues: (copy) v_u_199, (copy) v_u_43, (copy) v_u_5, (copy) v_u_194, (copy) v_u_6
	local v220 = p213.spots[p217]
	if v_u_199(p213, p214, p218, p219) or v_u_43(p215, p218, p219, p214.footprint, p217) then
		return nil
	end
	if v_u_5.ground(p213.zones, p218, p219) == (p214.centreZone or "cornucopia") then
		return nil
	end
	local v221, v222, v223 = v_u_194(p213.field, p214, p218, p219)
	if not v221 then
		return nil
	end
	local v224 = v223 + p214.feetY
	if not v_u_6.sightClear(p213, p214, p216, p218, v224, p219, p217) then
		return nil
	end
	local v225 = {
		["slot"] = {
			["x"] = p218,
			["y"] = v224,
			["z"] = p219,
			["yaw"] = v_u_6.facing(p214, p218, p219, v220.x, v220.z)
		},
		["lo"] = v222,
		["hi"] = v223
	}
	return v225
end
local function v_u_257(p227, p228, p229, p230, p231, p232, p233, p234) -- name: siteBy
	-- upvalues: (copy) v_u_6, (copy) v_u_226, (copy) v_u_212, (copy) v_u_5
	local v235 = p227.spots[p231]
	local v236 = v_u_6.arcStep(p233, p228.slots.gap, p228.chest.arcLattice)
	local v237 = p228.slots.span
	local v238 = {}
	local v239 = (1 / 0)
	local v240 = (-1 / 0)
	for v241 = 1, v_u_6.arcPlaces(v236) do
		local v242 = #v238
		if p228.slots.count <= v242 or v241 > 1 and v242 == 0 then
			break
		end
		if v242 > 0 then
			local v243 = v241 / 2
			if math.floor(v243) > v237[v242] then
				break
			end
		end
		local v244, v245, v246 = v_u_6.arcAt(v235.x, v235.z, p232, p233, v241, v236)
		local v247 = v246 * 1000 + 0.5
		local v248 = math.floor(v247)
		local v249 = p234[v248]
		if v249 == nil then
			v249 = v_u_226(p227, p228, p229, p230, p231, v244, v245) or v_u_212
			p234[v248] = v249
		end
		if v249 == v_u_212 then
			continue
		end
		local v250 = v249.lo
		local v251 = math.min(v239, v250)
		local v252 = v249.hi
		local v253 = math.max(v240, v252)
		if v253 - v251 > p228.maxRise then
			continue
		end
		local v254 = v249.slot
		local v255 = {
			["x"] = v254.x,
			["y"] = v254.y,
			["z"] = v254.z,
			["yaw"] = v254.yaw
		}
		table.insert(v238, v255)
		v240 = v253
		v239 = v251
	end
	if #v238 < p228.slots.need then
		return nil
	end
	local v256 = v238[1]
	return {
		["index"] = 0,
		["x"] = nil,
		["y"] = nil,
		["z"] = nil,
		["yaw"] = nil,
		["zone"] = nil,
		["capacity"] = nil,
		["slots"] = nil,
		["chest"] = nil,
		["x"] = v256.x,
		["y"] = v256.y,
		["z"] = v256.z,
		["yaw"] = v256.yaw,
		["zone"] = v_u_5.ground(p227.zones, v256.x, v256.z),
		["capacity"] = #v238,
		["slots"] = v238,
		["chest"] = v235.id
	}
end
function v_u_6.pool(p258, p259, p260) -- name: pool
	-- upvalues: (copy) v_u_27, (copy) v_u_76, (copy) v_u_6, (copy) v_u_257
	local v261 = {}
	for _, v262 in p259.zones do
		v261[v262] = true
	end
	local v263 = p259.chest
	local v264 = v_u_27(v_u_76(p258, p259), p259.footprint)
	local v265 = v_u_6.sightGrid(p258, p259)
	local v266 = {}
	local v267 = {}
	for _, v268 in v_u_6.eligible(p258, p259) do
		if p260 then
			p260()
		end
		local v269 = p258.spots[v268]
		local v270 = {}
		for v271 in v263.ring do
			v270[v271] = {}
		end
		for v272 = 0, v263.bearings - 1 do
			local v273 = (v269.yaw + 180 + v272 * 360 / v263.bearings) % 360
			for v274, v275 in v263.ring do
				local v276 = v_u_257(p258, p259, v264, v265, v268, v273, v275, v270[v274])
				if v276 == nil or not v261[v276.zone] then
					continue
				end
				v276.index = #v266 + 1
				table.insert(v266, v276)
				local v277 = v267[v276.zone]
				if v277 == nil then
					v277 = {}
					v267[v276.zone] = v277
				end
				table.insert(v277, v276)
			end
		end
	end
	local v278 = {}
	for _, v279 in p259.zones do
		if not v267[v279] then
			continue
		end
		table.insert(v278, v279)
	end
	return {
		["sites"] = v266,
		["byZone"] = v267,
		["zones"] = v278
	}
end
local function v_u_289(p280, p281, p282) -- name: gapTo
	local v283 = (1 / 0)
	for _, v284 in p280 do
		local v285 = v284.x - p281
		local v286 = v284.z - p282
		local v287 = v285 * v285 + v286 * v286
		local v288 = math.sqrt(v287)
		v283 = math.min(v283, v288)
	end
	return v283
end
local function v_u_295(p290, p291) -- name: copy
	local v292 = {}
	for _, v293 in p290.slots do
		local v294 = {
			["x"] = v293.x,
			["y"] = v293.y,
			["z"] = v293.z,
			["yaw"] = v293.yaw
		}
		table.insert(v292, v294)
	end
	return {
		["index"] = p291,
		["x"] = p290.x,
		["y"] = p290.y,
		["z"] = p290.z,
		["yaw"] = p290.yaw,
		["zone"] = p290.zone,
		["capacity"] = p290.capacity,
		["slots"] = v292,
		["chest"] = p290.chest
	}
end
function v_u_6.pick(p_u_296, p297, p_u_298) -- name: pick
	-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_289, (copy) v_u_295
	local v_u_299 = v_u_4.new(v_u_2.fork(v_u_2.root(tostring(p297), 1), "spawns"))
	local v300 = p_u_298.count
	local v301 = #p_u_296.sites
	local v_u_302 = math.min(v300, v301)
	local v_u_303 = {}
	local v_u_304 = {}
	local v_u_305 = p_u_298.spacing
	local v_u_306 = table.clone(p_u_296.zones)
	local v_u_307 = {}
	local function v326() -- name: round
		-- upvalues: (copy) v_u_306, (copy) v_u_299, (copy) v_u_303, (copy) v_u_302, (copy) v_u_307, (copy) p_u_296, (copy) p_u_298, (copy) v_u_304, (ref) v_u_289, (ref) v_u_305, (ref) v_u_295
		local v308 = false
		for v309 = #v_u_306, 2, -1 do
			local v310 = v_u_299:int(1, v309)
			local v311 = v_u_306
			local v312 = v_u_306
			local v313 = v_u_306[v310]
			local v314 = v_u_306[v309]
			v311[v309] = v313
			v312[v310] = v314
		end
		for _, v315 in v_u_306 do
			if v_u_302 <= #v_u_303 or v_u_307[v315] then
				continue
			end
			local v316 = p_u_296.byZone[v315]
			local v317 = -1
			local v318 = nil
			for _ = 1, p_u_298.bestOf do
				local v319 = v316[v_u_299:int(1, #v316)]
				if v_u_304[v319] then
					continue
				end
				local v320 = v_u_289(v_u_303, v319.x, v319.z)
				if v_u_305 > v320 or v317 >= v320 then
					continue
				end
				v318 = v319
				v317 = v320
			end
			if v318 == nil then
				local v321 = v_u_299:int(1, #v316)
				for v322 = 0, #v316 - 1 do
					local v323 = v316[(v321 - 1 + v322) % #v316 + 1]
					if v_u_304[v323] or v_u_305 > v_u_289(v_u_303, v323.x, v323.z) then
						continue
					end
					v318 = v323
				end
			end
			if v318 then
				v_u_304[v318] = true
				local v324 = v_u_303
				local v325 = v_u_295(v318, #v_u_303 + 1)
				table.insert(v324, v325)
				v308 = true
			else
				v_u_307[v315] = true
			end
		end
		return v308
	end
	local v327 = v_u_305
	while #v_u_303 < v_u_302 do
		if v326() then
			continue
		end
		if v327 <= 0 then
			break
		end
		if p_u_298.minSpacing < v327 then
			local v328 = p_u_298.minSpacing
			local v329 = v327 * p_u_298.relax
			v_u_305 = math.max(v328, v329)
			v327 = v_u_305
		else
			v_u_305 = 0
			v327 = v_u_305
		end
		table.clear(v_u_307)
	end
	return v_u_303
end
function v_u_6.book(p330) -- name: book
	return {
		["sites"] = p330,
		["siteOf"] = {},
		["slotOf"] = {}
	}
end
local function v_u_337(p331, p332, p333, p334) -- name: heldSlots
	local v335 = {}
	for v336 in p333 do
		if v336 == p334 or p331.siteOf[v336] ~= p332 then
			continue
		end
		v335[p331.slotOf[v336]] = true
	end
	return v335
end
function v_u_6.assign(p_u_338, p_u_339, p340, p341, p342) -- name: assign
	-- upvalues: (copy) v_u_337
	local v_u_343 = {}
	local function v346(p344, p345) -- name: give
		-- upvalues: (copy) p_u_338, (copy) p_u_339, (copy) v_u_343
		p_u_338.siteOf[p_u_339] = p344
		p_u_338.slotOf[p_u_339] = p345
		return p344, p345, v_u_343
	end
	local v347 = p_u_338.siteOf[p_u_339]
	if p340 ~= nil then
		local v348 = {}
		for v349, v350 in p342 do
			local v351 = p_u_338.siteOf[v349]
			if v349 == p_u_339 or (v350 ~= p340 or (v351 == nil or table.find(v348, v351))) then
				continue
			end
			table.insert(v348, v351)
		end
		table.sort(v348)
		for _, v352 in v348 do
			local v353 = v_u_337(p_u_338, v352, p342, p_u_339)
			local v356
			if v347 == v352 then
				v356 = p_u_338.slotOf[p_u_339]
			else
				v356 = nil
			end
			local v355 = p_u_338.sites[v352].capacity
			if not v356 or (v356 > v355 or v353[v356]) then
				for v356 = 1, v355 do
					if v353[v356] then
						continue
					end
				end
				v356 = nil
			end
			if not v356 then
				continue
			end
			return v346(v352, v356)
		end
	end
	if v347 ~= nil then
		local v357 = v_u_337(p_u_338, v347, p342, p_u_339)
		local v358 = false
		for v359, v360 in p342 do
			if v359 == p_u_339 or (p_u_338.siteOf[v359] ~= v347 or v360 == p340) then
				continue
			end
			v358 = true
		end
		local v363 = p_u_338.slotOf[p_u_339]
		local v362 = p_u_338.sites[v347].capacity
		if not v363 or (v363 > v362 or v357[v363]) then
			for v363 = 1, v362 do
				if v357[v363] then
					continue
				end
			end
			v363 = nil
		end
		if not v358 and v363 then
			return v346(v347, v363)
		end
	end
	local v364 = {}
	for v365, v366 in p_u_338.siteOf do
		if v365 == p_u_339 then
			continue
		end
		v364[v366] = true
	end
	local v367 = 0
	for _, v368 in p_u_338.sites do
		local v369 = v368.capacity
		v367 = math.max(v367, v369)
	end
	local v370 = math.min(p341, v367)
	for v371 = 1, 2 do
		for v372, v373 in p_u_338.sites do
			if v364[v372] or v371 ~= 2 and v370 > v373.capacity then
				continue
			end
			return v346(v372, 1)
		end
	end
	local v374 = {}
	for v375 in p342 do
		local v376 = p_u_338.siteOf[v375]
		if v375 == p_u_339 or v376 == nil then
			continue
		end
		v374[v376] = true
	end
	for v377 in p_u_338.sites do
		if v374[v377] then
			continue
		end
		for v378, v379 in p_u_338.siteOf do
			if v378 == p_u_339 or v379 ~= v377 then
				continue
			end
			table.insert(v_u_343, v378)
		end
		table.sort(v_u_343)
		for _, v380 in v_u_343 do
			p_u_338.siteOf[v380] = nil
			p_u_338.slotOf[v380] = nil
		end
		return v346(v377, 1)
	end
	for v381 in p_u_338.sites do
		local v382 = v_u_337(p_u_338, v381, p342, p_u_339)
		for v384 = 1, p_u_338.sites[v381].capacity do
			if v382[v384] then
				continue
			end
		end
		local v384 = nil
		if not v384 then
			break
		end
		return v346(v381, v384)
	end
	return v346(1, 1)
end
function v_u_6.late(p_u_385, p_u_386, p387, p388, p_u_389, p390) -- name: late
	-- upvalues: (copy) v_u_337
	local function v398(p391) -- name: nearest
		-- upvalues: (copy) p_u_389
		local v392 = (1 / 0)
		for _, v393 in p_u_389 do
			local v394 = v393.x - p391.x
			local v395 = v393.z - p391.z
			local v396 = v394 * v394 + v395 * v395
			local v397 = math.sqrt(v396)
			v392 = math.min(v392, v397)
		end
		return v392
	end
	local function v401(p399, p400) -- name: give
		-- upvalues: (copy) p_u_385, (copy) p_u_386
		p_u_385.siteOf[p_u_386] = p399
		p_u_385.slotOf[p_u_386] = p400
		return p399, p400
	end
	if p387 ~= nil then
		local v402 = {}
		for v403, v404 in p388 do
			local v405 = p_u_385.siteOf[v403]
			if v403 == p_u_386 or (v404 ~= p387 or (v405 == nil or table.find(v402, v405))) then
				continue
			end
			table.insert(v402, v405)
		end
		table.sort(v402)
		for _, v406 in v402 do
			local v407 = v_u_337(p_u_385, v406, p388, p_u_386)
			for v409 = 1, p_u_385.sites[v406].capacity do
				if v407[v409] then
					continue
				end
			end
			local v409 = nil
			if not v409 or p390 > v398(p_u_385.sites[v406]) then
				break
			end
			return v401(v406, v409)
		end
	end
	local v410 = {}
	for v411, v412 in p_u_385.siteOf do
		if v411 == p_u_386 then
			continue
		end
		v410[v412] = true
	end
	local v413 = -1
	local v414 = nil
	for v415, v416 in p_u_385.sites do
		if v410[v415] then
			continue
		end
		local v417 = v398(v416)
		if v413 >= v417 then
			continue
		end
		v414 = v415
		v413 = v417
	end
	if v414 == nil then
		return nil, nil
	else
		return v401(v414, 1)
	end
end
function v_u_6.release(p418, p419) -- name: release
	p418.siteOf[p419] = nil
	p418.slotOf[p419] = nil
end
function v_u_6.frame(p420, p421) -- name: frame
	local v422 = p420.siteOf[p421]
	if v422 == nil then
		return nil
	end
	local v423 = p420.sites[v422]
	local v424 = v423.slots[p420.slotOf[p421]] or v423.slots[1]
	return {
		["index"] = p421,
		["x"] = v424.x,
		["y"] = v424.y,
		["z"] = v424.z,
		["yaw"] = v424.yaw or v423.yaw
	}
end
return v_u_6