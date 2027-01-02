const SLAYER_CATEGORY = "Minigame"

Preference.new({
    control = "number",
    name = "slayerRoundTimeSeconds",
    uiName = "Round Time Limit",
    uiSubcategory = "Rounds",
    uiCategory = SLAYER_CATEGORY,
    default = 120,
    min = 0,
    step = 1,
    suffix = "s",
})

Preference.new({
    control = "dropdown",

    name = "slayerGameType",
    uiSubcategory = "Rounds",
    uiCategory = SLAYER_CATEGORY,
    uiName = "Game Type",
    default = "lastManStanding",
    options = {
        { value = "lastManStanding", uiName = "Last Man Standing", },
        { value = "captureTheFlag",  uiName = "Capture the Flag", },
        { value = "deathmatch",      uiName = "Deathmatch", },
        { value = "teamDeathmatch",  uiName = "Team Deathmatch", },
    },
})

Preference.new({
    control = "list",
    name = "slayerTeams",
    uiName = "Teams",
    uiCategory = SLAYER_CATEGORY,
    uiSubcategory = "Team Deathmatch",
    entryName = "Team",
    min = 2,
    max = 8,
    fields = {
        { name = "name", uiName = "Name", control = "text", default = "New Team", maxLength = 24 },
        { name = "color", uiName = "Color", control = "color", default = Color.rgb(1, 1, 1) },
        { name = "friendlyFire", uiName = "Friendly Fire", control = "toggle", default = false },
        { name = "maxPlayers", uiName = "Max. Players", control = "number", default = 0}
    },
    default = {
        { name = "Red", color = Color.rgb(1, 0, 0), friendlyFire = false, maxPlayers = 0 },
        { name = "Blue", color = Color.rgb(0, 0, 1), friendlyFire = false, maxPlayers = 0 },
    },
    isVisible = function(values) return values.slayerGameType == "teamDeathmatch" end,
})

Preference.new({
    control = "toggle",
    name = "slayerRecolorTorso",
    uiName = "Recolor Torso by Team",
    uiSubcategory = "Team Deathmatch",
    uiCategory = SLAYER_CATEGORY,
    default = true,
    isVisible = function(values) return values.slayerGameType == "teamDeathmatch" end,
})

Preference.new({
    control = "number",
    name = "slayerDeathmatchFragLimit",
    uiName = "Frags to win (TDM/Deathmatch)",
    uiSubcategory = "General",
    uiCategory = SLAYER_CATEGORY,
    default = 10,
    min = -1,
    step = 1,
    isVisible = function(values) return values.slayerGameType == "deathmatch" or values.slayerGameType == "teamDeathmatch" end,
})

Preference.new({
    control = "number",
    name = "slayerCTFFLagLimit",
    uiName = "Flags to win (CTF)",
    uiSubcategory = "Capture the Flag",
    uiCategory = SLAYER_CATEGORY,
    default = 3,
    min = 1,
    step = 1,
    isVisible = function(values) return values.slayerGameType == "captureTheFlag" end,
})

Preference.new({
    control = "number",
    name = "slayerLivesAmount",
    uiName = "Lives amount",
    uiSubcategory = "Rounds",
    uiCategory = SLAYER_CATEGORY,
    default = -1,
    min = -1,
    step = 1,
})

Preference.new({
    control = "button",
    name = "slayerStartRound",
    uiName = "Slayer Round",
    uiSubcategory = "General",
    uiCategory = SLAYER_CATEGORY,
    buttonText = "Start",
    isVisible = function ()
        return not Slayer:IsRoundCurrentlyGoing()
    end
})

Preference.new({
    control = "button",
    name = "slayerStopRound",
    uiName = "Slayer Round",
    uiSubcategory = "General",
    uiCategory = SLAYER_CATEGORY,
    buttonText = "Stop",
    isVisible = function ()
        return Slayer:IsRoundCurrentlyGoing()
    end
})