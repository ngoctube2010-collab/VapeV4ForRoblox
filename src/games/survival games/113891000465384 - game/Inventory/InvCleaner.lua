run(function()
	local InvCleaner
	local List
	
	InvCleaner = vape.Categories.Inventory:CreateModule({
		Name = 'InvCleaner',
		Function = function(callback)
			if callback then
				repeat
					local invState = debug.getupvalue(sg.InventoryController.drop, 1)
					if invState then
						for index, item in invState.hotbar do
							if item and table.find(List.ListEnabled, item.item) then
								sg.InventoryController.drop(index)
							end
						end
					end
	
					task.wait(0.05)
				until not InvCleaner.Enabled
			end
		end,
		Tooltip = 'Clean out unwanted items from your inventory.'
	})
	List = InvCleaner:CreateTextList({
		Name = 'Blacklist',
		Default = {'blowgun', 'snowball', 'mine', 'hide_bush', 'bear_trap'}
	})
end)
