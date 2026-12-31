
local teamDeathmatch = {
    teams = {},
    fragLimit = Preferences.slayerDeathmatchFragLimit:Get()
}

local function parseTeams()
    local teams = Preferences.slayerTeams:Get()
    local lines = {}

    for line in string.gmatch(teams, "[^,]+") do
        line = line:match("^%s*(.-)%s*$")
        if line ~= "" then
            lines[#lines + 1] = line
        end
    end

    return lines
end

function teamDeathmatch:CheckProgress(client)
    if not client then return end
    if client.score >= self.fragLimit then
        self:Finish(client)
    end
end

function teamDeathmatch:Finish(winner)
    GameServer:ChatMessage(winner.username .. " won this round.")
    Slayer:End()
end

function teamDeathmatch:EarlyFinish()
    local winScore = 0
    local bestClient
    for client, isLive in Slayer.currentRoundData.currentPlayers do
        if isLive then
            continue
        end
        if client.score > winScore then
            bestClient = client.score
            winScore = client.score
        end
    end
    if bestClient then
        GameServer:ChatMessage(bestClient.username .. " won this round.")
    else
        GameServer:ChatMessage("Nobody has won this round...")
    end
end

function teamDeathmatch:Reset()
    for c, _ in Slayer.currentRoundData.currentPlayers do
        c.score = 0
    end

    local teams = parseTeams()

    for _,team in teams do
        self.teams[team] = {}
        if not Teams[team] then
            Team.new(team)
        end
    end
    local maxTeams = #teams
    local currentTeam = 1
    for client,_ in Slayer.currentRoundData.currentPlayers do
        -- currentTeam += 1
        currentTeam = currentTeam % maxTeams + 1
        local t = teams[currentTeam]
        print(t)
        local player = client:GetPlayerEntity()
        client:SetTeam(Teams[t])
        player.Team = Teams[t]
        GameServer:ChatMessage("You're in \"".. t .."\" team.", Replicate.clients(client.id))
    end

    Entity.OnDeath:Connect("SlayerDeathmatchMode", "after", function (hook: HookRunner, damage, client)
        if damage then
            self:CheckProgress(damage.attackerClient)
        end
        return hook(damage, client)
    end)

    self.fragLimit = Preferences.slayerDeathmatchFragLimit:Get()
    GameServer:ChatMessage(Color.rgb(1, 0, 0) .. "Team Deathmatch. Frags for a team to win: " .. self.fragLimit)
end

setmetatable(teamDeathmatch, Slayer.GamemodeMT)

return teamDeathmatch