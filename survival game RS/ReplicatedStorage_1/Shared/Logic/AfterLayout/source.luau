local v_u_1 = require("../Config/Revenge")
local v_u_123 = {
	["screen"] = function(p2, p3) -- name: screen
		return {
			["x"] = p2.group.x + p3.x * p2.scale,
			["y"] = p2.group.y + p3.y * p2.scale,
			["w"] = p3.w * p2.scale,
			["h"] = p3.h * p2.scale
		}
	end,
	["result"] = function(p4) -- name: result
		-- upvalues: (copy) v_u_123
		local v5 = p4.spec
		local v6 = p4.safeRight - p4.safeLeft
		local v7 = math.max(1, v6)
		local v8 = p4.band.bottom - p4.band.top
		local v9 = math.max(1, v8)
		local v10 = v7 - v5.left - v5.gap
		local v11 = v5.rightMin
		local v12 = v5.rightMax
		local v13 = math.clamp(v10, v11, v12)
		local v14 = v5.left + v5.gap + v13
		local v15
		if p4.slot == "row" then
			v15 = v5.slotRow
		else
			v15 = p4.slot ~= "panel" and 0 or v5.slotPanel
		end
		local v16 = p4.party and (v5.party or 0) or 0
		local v17 = v5.what + v5.headGap + v5.result + v5.rowGap + (v15 <= 0 and 0 or v15 + v5.rowGap) + v5.pill + v5.pillGap + (v16 <= 0 and 0 or v16 + v5.pillGap) + v5.actions
		local v18 = v5.iconMax
		local v19 = v13 - v5.iconPad
		local v20 = math.min(v18, v19)
		local v21
		if p4.reward == "coins" then
			v21 = v5.coins
		else
			v21 = v20 + v5.chestGap + v5.name + v5.hint
		end
		local v22 = 0
		if p4.kills then
			local v23 = v17 + v5.kills
			if math.max(v23, v21) <= math.max(v17, v21, v9) then
				v22 = v5.kills
			end
		end
		local v24 = v17 + v22
		local v25 = math.max(v24, v21)
		local v26 = v7 / v14
		local v27 = v9 / v25
		local v28 = math.min(1, v26, v27)
		local v29 = v14 * v28
		local v30 = v25 * v28
		local v31 = p4.safeLeft + (v7 - v29) / 2
		local v32
		if p4.short then
			v32 = p4.band.bottom - v30
		else
			v32 = p4.band.top + (v9 - v30) / 2
		end
		local v33 = v25 - v24
		local v34 = v5.reportW or v5.report
		local v35 = v5.left - (not p4.report and 0 or v34 + v5.reportGap)
		local v36 = p4.report and {
			["x"] = v5.left - v34,
			["y"] = v33,
			["w"] = v34,
			["h"] = v5.report
		} or nil
		local v37
		if p4.invite then
			local v38 = v5.inviteW or 112
			local v39
			if v36 then
				v39 = v36.x - (v5.inviteGap or v5.reportGap)
			else
				v39 = v5.left
			end
			v37 = {
				["x"] = v39 - v38,
				["y"] = v33,
				["w"] = v38,
				["h"] = v5.report
			}
			v35 = v39 - v38 - v5.reportGap
		else
			v37 = nil
		end
		local v40 = {
			["x"] = 0,
			["y"] = nil,
			["w"] = nil,
			["h"] = nil,
			["y"] = v33,
			["w"] = v35,
			["h"] = v5.what
		}
		local v41 = v33 + (v5.what + v5.headGap)
		local v42 = {
			["x"] = 0,
			["y"] = nil,
			["w"] = nil,
			["h"] = nil,
			["y"] = v41,
			["w"] = v35,
			["h"] = v5.result
		}
		local v43 = v41 + v5.result
		local v44
		if v22 > 0 then
			v44 = {
				["x"] = 0,
				["y"] = nil,
				["w"] = nil,
				["h"] = nil,
				["y"] = v43,
				["w"] = v35,
				["h"] = v22
			}
			v43 = v43 + v22
		else
			v44 = nil
		end
		local v45 = v43 + v5.rowGap
		local v46
		if v15 > 0 then
			v46 = {
				["x"] = 0,
				["y"] = nil,
				["w"] = nil,
				["h"] = nil,
				["y"] = v45,
				["w"] = v5.left,
				["h"] = v15
			}
			v45 = v45 + (v15 + v5.rowGap)
		else
			v46 = nil
		end
		local v47 = {
			["x"] = 0,
			["y"] = nil,
			["w"] = nil,
			["h"] = nil,
			["y"] = v45,
			["w"] = v5.left,
			["h"] = v5.pill
		}
		local v48 = v45 + (v5.pill + v5.pillGap)
		local v49
		if v16 > 0 then
			v49 = {
				["x"] = 0,
				["y"] = nil,
				["w"] = nil,
				["h"] = nil,
				["y"] = v48,
				["w"] = v5.left,
				["h"] = v16
			}
			v48 = v48 + (v16 + v5.pillGap)
		else
			v49 = nil
		end
		local v50 = {
			["x"] = 0,
			["y"] = nil,
			["w"] = nil,
			["h"] = nil,
			["y"] = v48,
			["w"] = v5.left,
			["h"] = v5.actions
		}
		local v51 = v5.left + v5.gap
		local v52 = {
			["x"] = v51,
			["y"] = v25 - v21,
			["w"] = v13,
			["h"] = v21
		}
		local v53 = {
			["x"] = v51 + (v13 - v20) / 2,
			["y"] = v25 - v21,
			["w"] = v20,
			["h"] = v20
		}
		local v54 = {
			["x"] = v51,
			["y"] = v53.y + v20 + v5.chestGap,
			["w"] = v13,
			["h"] = v5.name
		}
		local v55 = {
			["x"] = v51,
			["y"] = v54.y + v5.name,
			["w"] = v13,
			["h"] = v5.hint
		}
		if p4.reward == "coins" then
			v53 = {
				["x"] = nil,
				["y"] = nil,
				["w"] = nil,
				["h"] = 0,
				["x"] = v51,
				["y"] = v25 - v21,
				["w"] = v13
			}
			v54 = {
				["x"] = nil,
				["y"] = nil,
				["w"] = nil,
				["h"] = 0,
				["x"] = v51,
				["y"] = v25,
				["w"] = v13
			}
			v55 = {
				["x"] = nil,
				["y"] = nil,
				["w"] = nil,
				["h"] = 0,
				["x"] = v51,
				["y"] = v25,
				["w"] = v13
			}
		end
		local v56 = {
			["scale"] = v28,
			["group"] = {
				["x"] = v31,
				["y"] = v32,
				["w"] = v29,
				["h"] = v30
			},
			["width"] = v14,
			["height"] = v25,
			["what"] = v40,
			["result"] = v42,
			["kills"] = v44,
			["report"] = v36,
			["invite"] = v37,
			["slot"] = v46,
			["pill"] = v47,
			["party"] = v49,
			["actions"] = v50,
			["reward"] = v52,
			["icon"] = v53,
			["name"] = v54,
			["hint"] = v55,
			["toast"] = {
				["x"] = 0,
				["y"] = 0,
				["w"] = 0,
				["h"] = 0
			}
		}
		local v57 = v_u_123.screen(v56, v52)
		local v58 = v57.x
		local v59 = p4.band.top
		local v60 = v57.w
		local v61 = v57.y - p4.band.top
		v56.toast = {
			["x"] = v58,
			["y"] = v59,
			["w"] = v60,
			["h"] = math.max(0, v61)
		}
		return v56
	end,
	["offer"] = function(p62) -- name: offer
		-- upvalues: (copy) v_u_1
		local v63 = v_u_1.ui.takeover
		local v64 = v_u_1.ui.skip
		local v65 = v_u_1.ui.bar
		local v66 = v63.short
		local v67
		if p62.short then
			v67 = v66.icon
		else
			v67 = v63.icon
		end
		local v68
		if p62.short then
			v68 = v66.titleHeight
		else
			v68 = v63.titleHeight
		end
		local v69
		if p62.short then
			v69 = v66.subHeight
		else
			v69 = v63.subHeight
		end
		local v70
		if p62.short then
			v70 = v66.gap
		else
			v70 = v63.gap
		end
		local v71 = v63.keyHeight
		local v72 = v64.height
		local v73 = math.max(v71, v72)
		local v74 = v63.keyWidth + v63.keysGap + v64.width
		local v75 = v63.subWidth
		local v76 = v65.width
		local v77 = math.max(v75, v74, v76)
		local v78 = v67 + v70 + v68 + v63.titleGap + v69 + v70 + v65.height + v70 + v63.barKeys + v73
		local v79 = p62.safe
		local v80 = v79.w / v77
		local v81 = v79.h / v78
		local v82 = math.min(1, v80, v81)
		local v83 = v77 * v82
		local v84 = v78 * v82
		local v85 = {
			["x"] = v79.x + (v79.w - v83) / 2,
			["y"] = v79.y + (v79.h - v84) / 2,
			["w"] = v83,
			["h"] = v84
		}
		local v86 = 0
		local v87 = {
			["x"] = (v77 - v67) / 2,
			["y"] = v86,
			["w"] = v67,
			["h"] = v67
		}
		local v88 = v86 + (v67 + v70)
		local v89 = {
			["x"] = 0,
			["y"] = nil,
			["w"] = nil,
			["h"] = nil,
			["y"] = v88,
			["w"] = v77,
			["h"] = v68
		}
		local v90 = v88 + (v68 + v63.titleGap)
		local v91 = {
			["x"] = (v77 - v63.subWidth) / 2,
			["y"] = v90,
			["w"] = v63.subWidth,
			["h"] = v69
		}
		local v92 = v90 + (v69 + v70)
		local v93 = {
			["x"] = (v77 - v65.width) / 2,
			["y"] = v92,
			["w"] = v65.width,
			["h"] = v65.height
		}
		local v94 = v92 + (v65.height + v70 + v63.barKeys)
		local v95 = (v77 - v74) / 2
		local v96 = {
			["scale"] = v82,
			["group"] = v85,
			["width"] = v77,
			["height"] = v78,
			["icon"] = v87,
			["title"] = v89,
			["sub"] = v91,
			["bar"] = v93,
			["price"] = {
				["x"] = v95,
				["y"] = v94 + (v73 - v63.keyHeight) / 2,
				["w"] = v63.keyWidth,
				["h"] = v63.keyHeight
			},
			["skip"] = {
				["x"] = v95 + v63.keyWidth + v63.keysGap,
				["y"] = v94 + (v73 - v64.height) / 2,
				["w"] = v64.width,
				["h"] = v64.height
			}
		}
		local v97
		if p62.short then
			v97 = v66.titleSize
		else
			v97 = v63.titleSize
		end
		v96.titleSize = v97
		local v98
		if p62.short then
			v98 = v66.subSize
		else
			v98 = v63.subSize
		end
		v96.subSize = v98
		local v99
		if p62.short then
			v99 = v66.keyText
		else
			v99 = v63.keyText
		end
		v96.keyText = v99
		local v100
		if p62.short then
			v100 = v66.skipText
		else
			v100 = v64.textSize
		end
		v96.skipText = v100
		return v96
	end,
	["barKey"] = function(p101) -- name: barKey
		local v102 = -p101.width / 2
		local v103 = p101.roomRight
		local v104 = p101.roomLeft
		if v103 and (v104 and p101.key > 0) then
			local v105 = v103 - p101.key
			local v106 = math.min(v102, v105)
			local v107 = math.floor(v106)
			if v104 - 0.001 <= v107 then
				return {
					["x"] = nil,
					["aside"] = true,
					["x"] = v107
				}
			end
		end
		local v108 = v102 + p101.button + p101.gap + p101.plate / 2
		local v109 = p101.width / 2 - p101.pill
		local v110 = v108 - p101.key / 2
		local v111 = v109 - p101.pillGap - p101.key
		local v112 = math.min(v110, v111)
		return {
			["x"] = nil,
			["aside"] = false,
			["x"] = math.floor(v112)
		}
	end,
	["endTile"] = function(p113, p114, p115) -- name: endTile
		local v116 = math.min(p115, p114)
		local v117 = (p114 - v116) / 2
		local v118 = math.max(0, v117)
		local v119 = v118 + v116 + v118
		local v120 = p113 - v119 - v118
		local v121 = math.max(0, v120)
		local v122 = {
			["icon"] = {
				["x"] = v118,
				["y"] = (p114 - v116) / 2,
				["w"] = v116,
				["h"] = v116
			},
			["name"] = {
				["x"] = v119,
				["y"] = p114 * 0.12,
				["w"] = v121,
				["h"] = p114 * 0.42
			},
			["hint"] = {
				["x"] = v119,
				["y"] = p114 * 0.54,
				["w"] = v121,
				["h"] = p114 * 0.34
			}
		}
		return v122
	end
}
return v_u_123