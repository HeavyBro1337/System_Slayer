Slayer = Slayer or exec("./init.lua")
exec("./spectator.lua")
exec("./lives.lua")
exec("./time.lua")

function Slayer:Refresh()
    local newSlayer = exec("./init.lua")
    if self:IsRoundCurrentlyGoing() then
        GameServer:ChatMessage("Slayer was refreshed. Force restarting round. ")
        self:End()
    end
    local isDifferent = false
    for k,v in newSlayer do
        if Slayer[k] == v then
            continue
        end
        if type(v) ~= "function" and type(v) ~= "table" then
            isDifferent = true
            print("Slayer: Changed " .. tostring(k) .. " from " .. tostring(Slayer[k]) .. " to " .. tostring(v))
        end
        Slayer[k] = v
    end

    if not isDifferent then
        warn("Slayer: Nothing has changed.")
    end
    print("Slayer: Refreshed successfully")
end

function Slayer:RegisterLivePlayer(c: Client)
    self.currentRoundData.currentPlayers[c] = true
end

function Slayer:MarkDeadPlayer(c: Client)
    self.currentRoundData.currentPlayers[c] = false

    for _, isLive in self.currentRoundData.currentPlayers do
        if isLive then
            continue
        end
        self:End()
    end
end 

function Slayer:End()
    if not self.roundSchedule then return end
    local endTimeSeconds = 5
    GameServer:ChatMessage("Round " .. Color.rgb(0, 1, 0).. "#".. self.currentRoundData.round.. Color.WHITE .. " has ended. Restarting...")
    self:Countdown("before round resets.", true, endTimeSeconds, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10)
    self.roundSchedule:Cancel()
    self.roundSchedule = nil
    schedule(endTimeSeconds, function ()
        for client, _ in self.currentRoundData.currentPlayers do
            self.currentRoundData[client] = true
            client.slayerLives = self.roundLives
            self.currentRoundData.isOngoing = false
            client:RequestRespawn()
        end
    end)
end

function Slayer:IsRoundCurrentlyGoing()
    return self.currentRoundData.isOngoing
end

function Slayer:Start()
    self:Countdown("before round ends.", false, nil, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 30, 45, 60)
    self.currentRoundData.isOngoing = true
    self.currentRoundData.round += 1
    self.roundSchedule = schedule(self.maxRoundTime, Slayer.End, self)
end

for _,v in {Preferences.slayerAlwaysUseChatBox, Preferences.slayerLivesAmount, Preferences.slayerRoundTimeSeconds} do
    v:Connect("Slayer", "after", function (hook: HookRunner, value, oldValue)
        exec("./lives.lua")
        Slayer:Refresh()
        return hook(value, oldValue)
    end)
end