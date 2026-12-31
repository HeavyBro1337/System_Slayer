local lastManStanding = {}

function lastManStanding:CheckProgress(client)
    if not client then return end
    if client.score >= self.fragLimit then
        self:Finish(client)
    end
end

function lastManStanding:Finish(winner)
    GameServer:ChatMessage(winner.username .. " won this round.")
    Slayer:End()
end

function lastManStanding:EarlyFinish()
    GameServer:ChatMessage("Nobody has won this round...")
end

function lastManStanding:Reset()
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

setmetatable(lastManStanding, Slayer.GamemodeMT)

return lastManStanding