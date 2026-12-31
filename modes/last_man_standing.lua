local lastManStanding = {}

function lastManStanding:CheckProgress()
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

    GameServer:ChatMessage(Color.rgb(1, 0, 0) .. "Last Man Standing. Only one player alive wins.")
end

setmetatable(lastManStanding, Slayer.GamemodeMT)

return lastManStanding