local ShowModPanel
local OpenImmediately

local deployedGui

local function cleanupModPanel()
	local modPanel = replicatedStorage:FindFirstChild('ModPanel')
	if modPanel then
		local subsystems = modPanel:FindFirstChild('Subsystems')
		local aimLines = subsystems and subsystems:FindFirstChild('ModPanelAimLinesDisplayer')
		if aimLines then
			pcall(function()
				require(aimLines).SetEnabled(false)
			end)
		end
	end

	if deployedGui then
		pcall(function()
			deployedGui:Destroy()
		end)
		deployedGui = nil
	end
end

ShowModPanel = vape.Categories.Utility:CreateModule({
	Name = 'ShowModPanel',
	Function = function(callback)
		if callback then
			ShowModPanel:Clean(cleanupModPanel)

			task.spawn(function()
				local modPanel = replicatedStorage:FindFirstChild('ModPanel') or replicatedStorage:WaitForChild('ModPanel', 5)
				local modPanelGui = modPanel and modPanel:FindFirstChild('ModPanelGui')
				if not modPanelGui or not ShowModPanel.Enabled then return end

				local playerGui = lplr:FindFirstChildOfClass('PlayerGui') or lplr:WaitForChild('PlayerGui', 5)
				if not playerGui or not ShowModPanel.Enabled then return end

				if not playerGui:FindFirstChild('GameGui') then
					playerGui:WaitForChild('GameGui', 5)
				end
				if not ShowModPanel.Enabled then return end

				local existing = playerGui:FindFirstChild('ModPanelGui')
				if existing then
					existing.Enabled = true
					deployedGui = existing
				else
					local clone = modPanelGui:Clone()
					clone.ResetOnSpawn = false
					clone.Enabled = true
					local guiScript = clone:FindFirstChild('ModPanelGuiScript')
					if guiScript then
						guiScript.Enabled = true
					end
					clone.Parent = playerGui
					deployedGui = clone
				end

				if OpenImmediately.Enabled then
					task.defer(function()
						if not ShowModPanel.Enabled or not deployedGui or not deployedGui.Parent then return end
						local frame = deployedGui:FindFirstChild('Frame')
						local openBtn = deployedGui:FindFirstChild('ModPanelHUDOpenButton')
						if frame then
							frame.Visible = true
						end
						if openBtn then
							openBtn.Visible = false
						end
					end)
				end
			end)
		end
	end,
	Tooltip = 'Deploys and displays the Entrenched ModPanel GUI'
})
OpenImmediately = ShowModPanel:CreateToggle({
	Name = 'Open Immediately',
	Default = true
})
