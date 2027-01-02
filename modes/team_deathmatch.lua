
local teamDeathmatch = {
    teams = {},
    fragLimit = Preferences.slayerDeathmatchFragLimit:Get()
}

function teamDeathmatch:CheckProgress(client)
    print("CheckProgress")
    if not client then return end
    if client.score >= self.fragLimit then
        self:Finish(client)
    end
end

function teamDeathmatch:Finish(winner)
    GameServer:ChatMessage("Team " .. winner.slayerTeamColor .. winner.slayerTeam .. Color.WHITE .. " won this round.")
    Slayer:End()
end

function teamDeathmatch:EarlyFinish()
    local winScore = 0
    local bestClient
    for client, isLive in Slayer.currentRoundData.currentPlayers do
        if not isLive then
            continue
        end
        if client.score > winScore then
            bestClient = client.score
            winScore = client.score
        end
    end
    if bestClient then
        GameServer:ChatMessage(bestClient.username .. " won this round.")
    else
        GameServer:ChatMessage("Nobody has won this round...")
    end
end

function teamDeathmatch:Reset()
    for c, _ in Slayer.currentRoundData.currentPlayers do
        c.score = 0
    end

    local teams = Preferences.slayerTeams:Get()

    for _,team in teams do
        if not Teams[team.name] then
            team.teamComponent = Team.new(team.name)
        else
            team.teamComponent = Teams[team.name]
        end
        team.teamComponent.friendlyFire = team.friendlyFire
    end
    local maxTeams = #teams
    local currentTeam = 1
    for client in Slayer.currentRoundData.currentPlayers do
        currentTeam = currentTeam % maxTeams + 1

        local t = teams[currentTeam]

        if t.maxPlayers > 0 then
            while t.playerCount and t.playerCount <= t.maxPlayers do
                currentTeam = currentTeam % maxTeams + 1
                t = teams[currentTeam]
            end
        end
        t.playerCount = if t.playerCount then t.playerCount + 1 else 1

        local player = client:GetPlayerEntity()
        client.slayerTeamColor = t.color
        client.slayerTeam = t.name
        client:Entity():SetTeam(t.teamComponent)
        player.Team = t.teamComponent
        GameServer:ChatMessage("You're in \"".. t.color .. t.name .. Color.WHITE.."\" team.", Replicate.clients(client.id))
    end

    Entity.OnDeath:Connect("SlayerDeathmatchMode", "after", function (hook: HookRunner, damage, client)
        if Slayer:GetRoundStatus() == "stopped" then return hook(damage, client) end
        self:CheckProgress(hook.inputs[2].attackerClient)
        return hook(damage, client)
    end)

    self.fragLimit = Preferences.slayerDeathmatchFragLimit:Get()
    GameServer:ChatMessage(Color.rgb(1, 0, 0) .. "Team Deathmatch. Frags for a team to win: " .. self.fragLimit)
    Entity.GetSpawnTransform:Connect("SlayerTeamDeathMatchSpawnPoint", "before", function (hook, self)
        if Slayer:IsRoundCurrentlyGoing() or Slayer:GetRoundStatus() == "ended" then
            local client = self:GetClient()
            if not Slayer.TeamSpawners or not Slayer.TeamSpawners[client.slayerTeam] then
                return hook(self)
            end
            local spawners = Slayer.TeamSpawners[client.slayerTeam]
            for _, brick in spawners do
                return Transform.new(brick.position:ToWorld() + Vec3.Y * 3)
            end
        end

        return hook(self)
    end)

    Client.RespawnPlayer:Connect("SlayerAssignTeamColor", "after", function (hook, player)
        if Slayer:GetRoundStatus() == "stopped" then return hook(player) end
        
        if not Preferences.slayerRecolorTorso:Get() then
            return hook(hook.inputs[1])
        end
        local client = hook.inputs[1]

        local torsoSocket = client:GetPlayerEntity().Avatar:GetSocketEntities().TorsoSocket
        local torsoChildren = torsoSocket.Children:Get()

        for _, child in torsoChildren do
            child.Tint = Tint.new(client.slayerTeamColor)
        end

        return hook(player)
    end)
end

setmetatable(teamDeathmatch, Slayer.GamemodeMT)

return teamDeathmatch