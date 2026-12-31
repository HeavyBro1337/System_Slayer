

local deathmatch = {
    fragLimit = Preferences.slayerDeathmatchFragLimit:Get()
}

function deathmatch:CheckProgress(client)
    if not client then return end
    if client.score >= self.fragLimit then
        self:Finish(client)
    end
end

function deathmatch:Finish(winner)
    GameServer:ChatMessage(winner.username .. " won this round.")
    Slayer:End()
end

function deathmatch:EarlyFinish()
    local winScore = 0
    local bestClient
    for client, isLive in Slayer.currentRoundData.currentPlayers do
        if isLive then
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

function deathmatch:Reset()
    for c, _ in Slayer.currentRoundData.currentPlayers do
        c.score = 0
    end

    Entity.OnDeath:Connect("SlayerDeathmatchMode", "after", function (hook: HookRunner, damage, client)
        if damage then
            self:CheckProgress(damage.attackerClient)
        end
        return hook(damage, client)
    end)

    self.fragLimit = Preferences.slayerDeathmatchFragLimit:Get()
    GameServer:ChatMessage(Color.rgb(1, 0, 0) .. "Deathmatch. The frag limit is " .. self.fragLimit)
end

setmetatable(deathmatch, Slayer.GamemodeMT)

return deathmatch