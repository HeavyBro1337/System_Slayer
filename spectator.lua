function Slayer:AddSpectator(client: Client)
    table.insert(self.currentRoundData.spectators, client)
    local camera = client:GetCameraEntity()
    camera.CameraController.controlMode = CameraControlMode.free
end

Client.RespawnPlayer:Connect("SlayerSpectator", 'before', function(hook: HookRunner, player: Entity)
    local client = player:GetClient()

    if Slayer.roundLives < 0 then
        -- We have disabled life system
        return hook(player)
    end
    
    if client then
        if client.slayerLives == nil then
            client.slayerLives = Slayer.roundLives
        end
        if client.slayerLives <= 0 then
            print("Spectating")
            Slayer:AddSpectator(client)
        end
    end

    return hook(player)
end)
