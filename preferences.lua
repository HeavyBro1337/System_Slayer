const SLAYER_SUBCATEGORY = "Mini-game"

Preference.number({
    name = "slayerRoundTimeSeconds",
    uiName = "Round Time Limit",
    uiSubcategory = SLAYER_SUBCATEGORY,
    default = 120,
    min = 0,
    step = 1,
    suffix = "s",
})


Preference.dropdown({
    name = "slayerGameType",
    uiSubcategory = SLAYER_SUBCATEGORY,
    uiName = "Game Type",
    default = "lastManStanding",
    options = {
        { value = "lastManStanding", uiName = "Last Man Standing", },
        { value = "captureTheFlag",  uiName = "Capture the Flag", },
        { value = "deathmatch",      uiName = "Deathmatch", },
        { value = "teamDeathmatch",  uiName = "Team Deathmatch", },
    },
})

Preference.text({
    name = "slayerTeams",
    uiName = "Teams (Team Deathmatch)",
    uiSubcategory = SLAYER_SUBCATEGORY,
    default = "Red Team,Blue Team",
    placeholder = "Red Team, Blue Team, Green Team",
    description = "Comma-separated team names.",
})

Preference.number({
    name = "slayerDeathmatchFragLimit",
    uiName = "Frags to win (Deathmatch)",
    uiSubcategory = SLAYER_SUBCATEGORY,
    default = 10,
    min = -1,
    step = 1,
})

Preference.number({
    name = "slayerCTFFLagLimit",
    uiName = "Flags to win (CTF)",
    uiSubcategory = SLAYER_SUBCATEGORY,
    default = 3,
    min = 1,
    step = 1,
})

Preference.number({
    name = "slayerLivesAmount",
    uiName = "Lives amount (Last Man Standing)",
    uiSubcategory = SLAYER_SUBCATEGORY,
    default = -1,
    min = -1,
    step = 1,
})