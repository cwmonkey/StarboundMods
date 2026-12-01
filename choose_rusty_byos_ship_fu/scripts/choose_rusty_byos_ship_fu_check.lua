function init()
	-- Track if we already triggered the function on this load
	self.hasTriggeredOnShip = false
end

function update(dt)
	if not self.hasTriggeredOnShip then
		-- sb.logInfo("choose_rusty_byos_ship_fu::update")
		-- Get the current world/ship unique identifier
		local worldId = player.worldId()
		local ownShipWorldId = player.ownShipWorldId()
		local fuChosenShip = world.getProperty("fuChosenShip")

		-- Check if the player is currently on their own player ship
		if worldId == ownShipWorldId then
			if fuChosenShip == true or fuChosenShip == false then
				self.hasTriggeredOnShip = true
				choose_rusty_byos_ship()
			end
		end
	end
end

function choose_rusty_byos_ship()
	sb.logInfo("choose_rusty_byos_ship_fu::choose_rusty_byos_ship")
	if not world.getProperty("fuChosenShip") and not world.getProperty("fu_byos") then
		sb.logInfo("choose_rusty_byos_ship_fu::choose_rusty_byos_ship: Creating ship...")
		local shipConfig = root.assetJson("/frackinship/configs/ships.config")
		local selectedShip = shipConfig.fu_defaultByos

		world.setProperty("fuChosenShip", true)
		world.sendEntityMessage("frackinshiphandler", "createShip", selectedShip, player.species())
		player.startQuest("fu_byos")
	end
end