Client.RespawnPlayer:Connect("SlayerLives", 'before', function(hook: HookRunner, player: Entity)
    local client = player:GetClient()

    if Slayer.roundLives < 0 then
        -- We have disabled life system
        return hook(player)
    end
    
    if client then
        if client.slayerLives == nil then
            client.slayerLives = Slayer.roundLives
            return hook(player)
        else 
            client.slayerLives -= 1
        end
        if client.slayerLives > 0 then
            GameServer:ChatMessage( Color.rgb(1, 0, 0).. "You have " .. Color.WHITE .. client.slayerLives .. Color.rgb(1, 0, 0) .. " lives left.", Replicate.clients(client.id))
            return hook(player)
        else
            GameServer:ChatMessage( Color.rgb(1, 0, 0).. "You have no lives left. You can respawn in the next round.", Replicate.clients(client.id))

        end
    end
end)