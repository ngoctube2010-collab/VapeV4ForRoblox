local v_u_127 = {
	["new"] = function(p1) -- name: new
		local v2 = Instance.new("Model")
		v2.Name = p1
		return {
			["id"] = p1,
			["model"] = v2,
			["frameParts"] = {},
			["frameRest"] = {},
			["joints"] = {},
			["order"] = {},
			["sockets"] = {},
			["_parts"] = {},
			["_cframes"] = {},
			["_frame"] = CFrame.identity,
			["_world"] = {}
		}
	end,
	["addJoint"] = function(p3, p4, p5, p6) -- name: addJoint
		local v7 = p3.joints[p4] == nil
		local v8 = ("joint %* exists"):format(p4)
		assert(v7, v8)
		local v9 = p5 == nil and true or p3.joints[p5]
		local v10 = ("parent joint %* does not exist"):format(p5)
		assert(v9, v10)
		p3.joints[p4] = {
			["name"] = p4,
			["parent"] = p5,
			["pivot"] = p6,
			["parts"] = {},
			["rest"] = {}
		}
		local v11 = p3.order
		table.insert(v11, p4)
	end,
	["restFrame"] = function(p12, p13) -- name: restFrame
		local v14 = CFrame.identity
		while p13 do
			local v15 = p12.joints[p13]
			v14 = v15.pivot * v14
			p13 = v15.parent
		end
		return v14
	end,
	["addPart"] = function(p16, p17, p18, p19) -- name: addPart
		-- upvalues: (copy) v_u_127
		p17.Anchored = true
		p17.CanCollide = false
		p17.CanQuery = false
		p17.CanTouch = false
		p17.CastShadow = false
		p17.Massless = true
		p17.Parent = p16.model
		if p19 then
			local v20 = p16.joints[p19]
			local v21 = ("joint %* does not exist"):format(p19)
			assert(v20, v21)
			local v22 = v20.parts
			table.insert(v22, p17)
			local v23 = v20.rest
			local v24 = v_u_127.restFrame(p16, p19):Inverse() * p18
			table.insert(v23, v24)
		else
			local v25 = p16.frameParts
			table.insert(v25, p17)
			local v26 = p16.frameRest
			table.insert(v26, p18)
		end
		local v27 = p16._parts
		table.insert(v27, p17)
		local v28 = p16._cframes
		table.insert(v28, p18)
	end,
	["extent"] = function(p29) -- name: extent
		local v30 = Vector3.new(inf, inf, inf)
		local v31 = -v30
		for v32, v33 in p29._parts do
			local v34 = p29._cframes[v32]
			local v35 = v33.Size / 2
			for _, v36 in { -v35.X, v35.X } do
				for _, v37 in { -v35.Y, v35.Y } do
					for _, v38 in { -v35.Z, v35.Z } do
						local v39 = v34 * Vector3.new(v36, v37, v38)
						local v40 = v30.X
						local v41 = v39.X
						local v42 = math.min(v40, v41)
						local v43 = v30.Y
						local v44 = v39.Y
						local v45 = math.min(v43, v44)
						local v46 = v30.Z
						local v47 = v39.Z
						local v48 = math.min(v46, v47)
						v30 = Vector3.new(v42, v45, v48)
						local v49 = v31.X
						local v50 = v39.X
						local v51 = math.max(v49, v50)
						local v52 = v31.Y
						local v53 = v39.Y
						local v54 = math.max(v52, v53)
						local v55 = v31.Z
						local v56 = v39.Z
						local v57 = math.max(v55, v56)
						v31 = Vector3.new(v51, v54, v57)
					end
				end
			end
		end
		return v30, v31
	end,
	["fit"] = function(p58, p59, p60) -- name: fit
		-- upvalues: (copy) v_u_127
		local v61, v62 = v_u_127.extent(p58)
		local v63 = v62 - v61
		local v64 = v63.X
		local v65 = v63.Y
		local v66 = v63.Z
		local v67 = p59 / math.max(v64, v65, v66, 0.001)
		local v68 = math.min(1, v67)
		local v69 = (v61.X + v62.X) / 2
		local v70 = v61.Y
		local v71 = (v61.Z + v62.Z) / 2
		local v72 = p60 - Vector3.new(v69, v70, v71) * v68
		for v73, v74 in p58.frameParts do
			v74.Size = v74.Size * v68
			local v75 = p58.frameRest
			local v76 = p58.frameRest[v73]
			v75[v73] = v76 - v76.Position + v76.Position * v68 + v72
		end
		for _, v77 in p58.joints do
			local v78
			if v77.parent then
				local v79 = v77.pivot
				v78 = v79 - v79.Position + v79.Position * v68
			else
				local v80 = v77.pivot
				v78 = v80 - v80.Position + v80.Position * v68 + v72
			end
			v77.pivot = v78
			for v81, v82 in v77.parts do
				v82.Size = v82.Size * v68
				local v83 = v77.rest
				local v84 = v77.rest[v81]
				v83[v81] = v84 - v84.Position + v84.Position * v68
			end
		end
		for v85, v86 in p58._cframes do
			p58._cframes[v85] = v86 - v86.Position + v86.Position * v68 + v72
		end
		local v87 = p58.sockets.Grip
		if v87 and v87.joint == nil then
			v87.offset = v87.offset.Rotation
		end
		return v63 * v68
	end,
	["setSocket"] = function(p88, p89, p90, p91) -- name: setSocket
		-- upvalues: (copy) v_u_127
		if p91 then
			p90 = v_u_127.restFrame(p88, p91):Inverse() * p90
		end
		p88.sockets[p89] = {
			["joint"] = p91,
			["offset"] = p90
		}
	end,
	["pose"] = function(p92, p93, p94, p95) -- name: pose
		local v96 = p92._parts
		local v97 = p92._cframes
		local v98 = p92._world
		local v99 = 0
		for v100, v101 in p92.frameParts do
			v99 = v99 + 1
			v96[v99] = v101
			v97[v99] = p93 * p92.frameRest[v100]
		end
		for _, v102 in p92.order do
			local v103 = p92.joints[v102]
			local v104
			if p95 then
				v104 = p95[v102]
			else
				v104 = p95
			end
			if not v104 then
				local v105
				if v103.parent then
					v105 = v98[v103.parent]
				else
					v105 = p93
				end
				local v106
				if p94 then
					v106 = p94[v102]
				else
					v106 = p94
				end
				if v106 then
					v104 = v105 * v103.pivot * v106
				else
					v104 = v105 * v103.pivot
				end
			end
			v98[v102] = v104
			for v107, v108 in v103.parts do
				v99 = v99 + 1
				v96[v99] = v108
				v97[v99] = v104 * v103.rest[v107]
			end
		end
		p92._frame = p93
		workspace:BulkMoveTo(v96, v97, Enum.BulkMoveMode.FireCFrameChanged)
	end,
	["socket"] = function(p109, p110) -- name: socket
		local v111 = p109.sockets[p110]
		if not v111 then
			return nil
		end
		local v112
		if v111.joint then
			v112 = p109._world[v111.joint] or p109._frame
		else
			v112 = p109._frame
		end
		return v112 * v111.offset
	end,
	["restSocket"] = function(p113, p114) -- name: restSocket
		-- upvalues: (copy) v_u_127
		local v115 = p113.sockets[p114]
		if v115 then
			if v115.joint then
				return v_u_127.restFrame(p113, v115.joint) * v115.offset
			else
				return v115.offset
			end
		else
			return nil
		end
	end,
	["jointWorld"] = function(p116, p117) -- name: jointWorld
		return p116._world[p117]
	end,
	["setVisible"] = function(p118, p119) -- name: setVisible
		-- upvalues: (copy) v_u_127
		v_u_127.setFade(p118, p119 and 0 or 1)
	end,
	["setFade"] = function(p120, p121) -- name: setFade
		for _, v122 in p120._parts do
			v122.LocalTransparencyModifier = p121
		end
	end,
	["destroy"] = function(p123) -- name: destroy
		local v124 = p123.onDestroy
		p123.onDestroy = nil
		if v124 then
			v124()
		end
		p123.model:Destroy()
		local v125 = p123._parts
		table.clear(v125)
		local v126 = p123._cframes
		table.clear(v126)
	end
}
return v_u_127