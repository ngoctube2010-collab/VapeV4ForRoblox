local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Dressed)
local v_u_3 = require(v1.Shared.Meshes.MeshFactory)
local v_u_4 = require(v1.Shared.Sets.Construct.Kit)
require(v1.Shared.Logic.MapGen.Plan)
require(v1.Shared.Logic.MapGen.Types)
local v_u_115 = {
	["newCtx"] = function(p5) -- name: newCtx
		return {
			["plan"] = nil,
			["switches"] = nil,
			["movers"] = nil,
			["vault"] = nil,
			["plan"] = p5,
			["switches"] = {},
			["movers"] = {}
		}
	end,
	["origin"] = function(p6) -- name: origin
		local v7 = CFrame.new(p6.x, p6.y, p6.z)
		local v8 = CFrame.Angles
		local v9 = p6.yaw
		return v7 * v8(0, math.rad(v9), 0)
	end,
	["at"] = function(p10, p11, p12, p13, p14) -- name: at
		local v15 = p10 * CFrame.new(p11, p12, p13)
		if p14 and p14 ~= 0 then
			v15 = v15 * CFrame.Angles(0, math.rad(p14), 0)
		end
		return v15
	end,
	["box"] = function(p16, p17, p18, p19, p20, p21, p22, p23, p24, p25, p26) -- name: box
		-- upvalues: (copy) v_u_4
		return v_u_4.part(p16, p17, p18 * CFrame.new(p19, p20 + p23 / 2, p21), Vector3.new(p22, p23, p24), p25, p26)
	end,
	["walls"] = function(p_u_27, p_u_28, p29, p30, p31, p32, p33, p34, p_u_35, p_u_36, p37) -- name: walls
		-- upvalues: (copy) v_u_4
		for _, v_u_38 in {
			{
				["side"] = "front",
				["x"] = nil,
				["z"] = nil,
				["len"] = nil,
				["alongX"] = true,
				["x"] = p29,
				["z"] = p31 - p33 / 2 + p_u_35 / 2,
				["len"] = p32
			},
			{
				["side"] = "back",
				["x"] = nil,
				["z"] = nil,
				["len"] = nil,
				["alongX"] = true,
				["x"] = p29,
				["z"] = p31 + p33 / 2 - p_u_35 / 2,
				["len"] = p32
			},
			{
				["side"] = "left",
				["x"] = nil,
				["z"] = nil,
				["len"] = nil,
				["alongX"] = false,
				["x"] = p29 - p32 / 2 + p_u_35 / 2,
				["z"] = p31,
				["len"] = p33 - p_u_35 * 2
			},
			{
				["side"] = "right",
				["x"] = nil,
				["z"] = nil,
				["len"] = nil,
				["alongX"] = false,
				["x"] = p29 + p32 / 2 - p_u_35 / 2,
				["z"] = p31,
				["len"] = p33 - p_u_35 * 2
			}
		} do
			local function v48(p39, p40, p41, p42) -- name: piece
				-- upvalues: (copy) v_u_38, (copy) p_u_35, (ref) v_u_4, (copy) p_u_27, (copy) p_u_28, (copy) p_u_36
				if p40 > 0.05 and p42 > 0.05 then
					local v43
					if v_u_38.alongX then
						v43 = v_u_38.x + p39
					else
						v43 = v_u_38.x
					end
					local v44
					if v_u_38.alongX then
						v44 = v_u_38.z
					else
						v44 = v_u_38.z + p39
					end
					local v45
					if v_u_38.alongX then
						local v46 = p_u_35
						v45 = Vector3.new(p40, p42, v46)
					else
						local v47 = p_u_35
						v45 = Vector3.new(v47, p42, p40)
					end
					v_u_4.part(p_u_27, "Wall", p_u_28 * CFrame.new(v43, p41 + p42 / 2, v44), v45, p_u_36)
				end
			end
			if p37 and p37.side == v_u_38.side then
				local v49 = p37.offset or 0
				local v50 = v_u_38.len / 2 + v49 - p37.width / 2
				local v51 = v_u_38.len / 2 - v49 - p37.width / 2
				v48(-v_u_38.len / 2 + v50 / 2, v50, p30, p34)
				v48(v_u_38.len / 2 - v51 / 2, v51, p30, p34)
				v48(v49, p37.width, p30 + p37.height, p34 - p37.height)
			else
				v48(0, v_u_38.len, p30, p34)
			end
		end
	end,
	["gable"] = function(p52, p53, p54, p55, p56, p57, p58, p59, p60, p61, p62) -- name: gable
		-- upvalues: (copy) v_u_4
		local v63 = p57 / 2 + p60
		local v64 = v63 * v63 + p59 * p59
		local v65 = math.sqrt(v64)
		local v66 = math.atan2(p59, v63)
		for _, v67 in { -1, 1 } do
			local v68 = p53 * CFrame.new(p54 + v67 * v63 / 2, p55 + p59 / 2, p56) * CFrame.Angles(0, 0, v67 * -v66)
			local v69 = v_u_4.part
			local v70 = v65 + 0.2
			local v71 = p58 + p60 * 2
			v69(p52, "Roof", v68, Vector3.new(v70, 0.6, v71), p61)
		end
		local v72 = p62 or p61
		for _, v73 in { -1, 1 } do
			local v74 = p56 + v73 * (p58 / 2 - 0.3)
			for _, v75 in { -1, 1 } do
				local v76 = v75 > 0 and -1.5707963267948966 or 1.5707963267948966
				local v77 = p53 * CFrame.new(p54 + v75 * p57 / 4, p55 + p59 / 2, v74) * CFrame.Angles(0, v76, 0)
				local v78 = v_u_4.wedge
				local v79 = p57 / 2
				v78(p52, "Gable", v77, Vector3.new(0.6, p59, v79), v72)
			end
		end
		local v80 = v_u_4.part
		local v81 = p53 * CFrame.new(p54, p55 + p59 + 0.2, p56)
		local v82 = p58 + p60 * 2 + 0.2
		v80(p52, "Ridge", v81, Vector3.new(0.8, 0.5, v82), "roofDark")
	end,
	["switch"] = function(p83, p84, p85, p86) -- name: switch
		-- upvalues: (copy) v_u_4
		local v87 = v_u_4.model("Switch", p84)
		local v88 = v_u_4.part(v87, "Box", p85 * CFrame.new(0, 0, -0.3), Vector3.new(1.8, 2.6, 0.6), "steel", {
			["shadow"] = false
		})
		v_u_4.part(v87, "Plate", p85 * CFrame.new(0, 0, -0.62), Vector3.new(1.4, 2.2, 0.06), "ink", {
			["decor"] = true
		})
		local v89 = p85 * CFrame.new(0, -0.4, -0.7)
		local v90 = v_u_4.part(v87, "Lever", v89 * CFrame.new(0, 0.75, 0), Vector3.new(0.3, 1.5, 0.3), "hazardRed", {
			["decor"] = true
		})
		v_u_4.part(v87, "Knob", v89 * CFrame.new(0, 1.5, 0), Vector3.new(0.5, 0.5, 0.5), "ink", {
			["decor"] = true
		})
		local v91 = v_u_4.part(v87, "Lamp", p85 * CFrame.new(0, 1.65, -0.35), Vector3.new(0.5, 0.35, 0.35), "lampOff", {
			["decor"] = true
		})
		local v92 = v_u_4.attach(v88, "Prompt", p85 * CFrame.new(0, 0, -1.2))
		local v93 = v_u_4.prompt(v92, "THROW", "SWITCH", 1, 8)
		v87.PrimaryPart = v88
		v87:SetAttribute("Index", p86)
		v87:SetAttribute("Thrown", false)
		v87:AddTag("Switch")
		local v94 = {
			["index"] = p86,
			["model"] = v87,
			["prompt"] = v93,
			["handle"] = v90,
			["hinge"] = v89,
			["lamp"] = v91
		}
		p83.switches[p86] = v94
		return v94
	end,
	["dress"] = function(p95, p96, p97, p98, p99, p100, p101, p102) -- name: dress
		-- upvalues: (copy) v_u_2, (copy) v_u_115
		local v103 = v_u_2.place(p95, p96, v_u_115.at(p97, p98, p99, p100, p101), p102)
		local v104 = ("no Meshes/Data for %*"):format(p96)
		assert(v103, v104)
		return v103
	end,
	["socket"] = function(p105, p106) -- name: socket
		-- upvalues: (copy) v_u_3
		if not v_u_3.has(p105) then
			return nil
		end
		for _, v107 in v_u_3.data(p105).sockets do
			if v107.name ~= p106 then
				continue
			end
			local v108 = v107.frame
			if #v108 == 3 then
				return CFrame.new(v108[1], v108[2], v108[3])
			else
				return CFrame.new(v108[1], v108[2], v108[3], v108[4], v108[5], v108[6], v108[7], v108[8], v108[9], v108[10], v108[11], v108[12])
			end
		end
		return nil
	end,
	["PROPS"] = "Props",
	["props"] = function(p109) -- name: props
		-- upvalues: (copy) v_u_115, (copy) v_u_4
		local v110 = p109:FindFirstChild(v_u_115.PROPS)
		if v110 and v110:IsA("Model") then
			return v110
		else
			return v_u_4.model(v_u_115.PROPS, p109)
		end
	end,
	["lantern"] = function(p111, p112, p113) -- name: lantern
		-- upvalues: (copy) v_u_4
		v_u_4.part(p111, "LanternTop", p112 * CFrame.new(0, 0.55, 0), Vector3.new(0.7, 0.2, 0.7), "iron", {
			["decor"] = true
		})
		local v114 = v_u_4.part(p111, "Lantern", p112, Vector3.new(0.5, 0.8, 0.5), "lantern", {
			["decor"] = true,
			["shadow"] = false
		})
		v_u_4.pointLight(v114, p113)
	end
}
return v_u_115