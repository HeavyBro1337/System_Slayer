Preference.number({
    name = "slayerRoundTimeSeconds",
    uiName = "Round Time Limit (Seconds)",
    uiSubcategory = "Slayer",
    default = 120,
    min = -1,
    step = 1,
})

Preference.number({
    name = "slayerLivesAmount",
    uiName = "Lives amount",
    uiSubcategory = "Slayer",
    default = -1,
    min = -1,
    step = 1,
})

Preference.dropdown({
    name = "slayerGameType",
    uiSubcategory = "Slayer",
    uiName = "Game Type",
    default = "lastManStanding",
    options = {
        { value = "lastManStanding", uiName = "Last Man Standing", },
        { value = "captureTheFlag",  uiName = "Capture the Flag", },
        { value = "deathmatch",      uiName = "Deathmatch", },
        { value = "teamDeathmatch",  uiName = "Team Deathmatch", },
    },
})
