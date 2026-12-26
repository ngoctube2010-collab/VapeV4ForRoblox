require(script.Parent.Blockers)
require(script.Parent.Common)
local v1 = require(script.Parent.Dustwater.Blockers)
local v2 = require(script.Parent.Dustwater.Landmarks)
local v3 = require(script.Parent.Hoarfell.Blockers)
local v4 = require(script.Parent.Hoarfell.Landmarks)
local v5 = require(script.Parent.Hollowmere.Blockers)
local v6 = require(script.Parent.Hollowmere.Landmarks)
local v7 = require(script.Parent.Rootfall.Blockers)
local v8 = require(script.Parent.Rootfall.Landmarks)
local v9 = game:GetService("ReplicatedStorage")
require(v9.Shared.Logic.MapGen.Plan)
require(v9.Shared.Logic.MapGen.Types)
local v_u_10 = {
	["hollowmere"] = {
		["landmarks"] = v6,
		["blockerSpecs"] = v5.specs
	},
	["rootfall"] = {
		["landmarks"] = v8,
		["blockerSpecs"] = v7.specs
	},
	["dustwater"] = {
		["landmarks"] = v2,
		["blockerSpecs"] = v1.specs
	},
	["hoarfell"] = {
		["landmarks"] = v4,
		["blockerSpecs"] = v3.specs
	}
}
return {
	["ids"] = {
		"hollowmere",
		"rootfall",
		"dustwater",
		"hoarfell"
	},
	["get"] = function(p11) -- name: get
		-- upvalues: (copy) v_u_10
		local v12 = v_u_10[p11]
		local v13 = ("Sets.Kits: no kit for map %*"):format(p11)
		return assert(v12, v13)
	end
}