Slayer.OnRoundEndedEarly = Hook.new("SlayerRoundEnded", function ()
    Slayer:CurrentGamemode():EarlyFinish()
end)