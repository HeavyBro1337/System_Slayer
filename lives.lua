Client.RespawnPlayer:Connect("SlayerRegistration", "after", function (hook: HookRunner, player)
    if not player then return hook(player) end
    local client = player:GetClient()
    Slayer:RegisterLivePlayer(client)

    return hook(self)
end)
Entity.ShowDeathMessage:Connect("SlayerScore", "after", function (hook: HookRunner, self: Entity, damage: Damage?, client: Client?)
    if not Slayer:IsRoundCurrentlyGoing() then
        return hook(self, damage, client)
    end
    
    local killer = hook.inputs[2].attackerClient
    killer.score += 1
    return hook(self, damage, client)
end)

if Slayer.roundLives < 0 then
    -- We have disabled life system
    return
end


Entity.OnDeath:Connect("SlayerLives", "after", function(hook: HookRunner)
    if not Slayer:IsRoundCurrentlyGoing() then 
        return hook()
    end
    
    local client = hook.inputs[3]

    if client and client.slayerLives ~= nil then
        client.slayerLives -= 1
    end

    if client.slayerLives <= 0 then
        Slayer:MarkDeadPlayer(client)
    end

    return hook()
end)



Client.RespawnPlayer:Connect("SlayerLives", 'before', function(hook: HookRunner, player: Entity)
    if Slayer:GetRoundStatus() == "stopped" then 
        return hook(player) 
    end
    
    local client = player:GetClient()

    if client then
        if client.slayerLives == nil then
            client.slayerLives = Slayer.roundLives
            return hook(player)
        end
        if client.slayerLives > 0 then
            GameServer:ChatMessage( Color.rgb(1, 0, 0).. "You have " .. Color.WHITE .. client.slayerLives .. Color.rgb(1, 0, 0) .. " lives left.", Replicate.clients(client.id))
            return hook(player)
        else
            client:CenterPrint( Color.rgb(1, 0, 0).. "You have no lives left. You can respawn in the next round.", Replicate.clients(client.id))
        end
    end
end)