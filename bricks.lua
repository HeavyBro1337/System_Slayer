local function teamsDropDown() 
    local teams = Preferences.slayerTeams:Get()

    local result = {}

    for _, value in teams do
        table.insert(result,
            { value = value.name, uiName = value.name })
    end

    return result
end

brickComponentType({
    name = "SlayerTeamSpawner",
    uiName = "Team Spawner",
    icon = "box",
    category = "Minigame",
    fields = {
        { name = "enabled", uiName = "Enabled", control = "toggle", default = true, },
        { name = "targetTeam", uiName = "Target Team", control = "dropdown", options = teamsDropDown(), default = teamsDropDown()[1].value },
    },
    OnEnable = function (self)
        Slayer.TeamSpawners = Slayer.TeamSpawners or {}
        Slayer.TeamSpawners[self.targetTeam] = Slayer.TeamSpawners[self.targetTeam] or {}
        for t, v in Slayer.TeamSpawners do
            for id in v do
                if self.brick:Id() == id then
                    Slayer.TeamSpawners[t][self.brick:Id()] = nil
                    break
                end
            end
        end
        if self.enabled then
            Slayer.TeamSpawners[self.targetTeam] = Slayer.TeamSpawners[self.targetTeam] or {}
            Slayer.TeamSpawners[self.targetTeam][self.brick:Id()] = self.brick
        end
    end,
    OnDisable = function (self)
        for t, v in Slayer.TeamSpawners do
            for id in v do
                if self.brick:Id() == id then
                    Slayer.TeamSpawners[t][self.brick:Id()] = nil
                    break
                end
            end
        end
    end
})

local teamSpawnPointPrefab = BrickPrefab.new({
    bricks = {
        {
            shape = Base.BrickShape.octagon,
            size = BrickVec3.new(20, 2, 20),
            SlayerTeamSpawner = BrickComponents.SlayerTeamSpawner.new(),
            material = BrickMaterial.blink,
        }
    },
    usePaint = true,
})

local teamSpawnPoint = brickTemplate({
    name = "slayerTeamSpawnPoint",
    uiName = "Team Spawn Point",
    prefab = teamSpawnPointPrefab
})

Catalog.insert({
    prototype = teamSpawnPoint, category = "Slayer", subCategory = "Team Deathmatch",
})