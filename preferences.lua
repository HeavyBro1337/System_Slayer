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

Preference.toggle({
    name = "slayerAlwaysUseChatBox",
    uiSubcategory = "Slayer",
    uiName = "Always Use Chat box",
    default = false,
})