return {
    currentRound = 1,
    maxRoundTime = Preferences.slayerRoundTimeSeconds:Get(),
    mapRotation = {},
    roundLives = Preferences.slayerLivesAmount:Get(),
    alwaysChatMessageTimeLeft = Preferences.slayerAlwaysUseChatBox:Get(),
}