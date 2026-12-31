return {
    maxRoundTime = Preferences.slayerRoundTimeSeconds:Get(),
    mapRotation = {},
    roundLives = Preferences.slayerLivesAmount:Get(),
    currentRoundData = {
        round = 0,
        status = "stopped",
        spectators = {},
        currentPlayers = {},
    },
}