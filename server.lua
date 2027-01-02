Slayer = Slayer or exec("./init.lua")
exec("./modes.lua")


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
    exec("./hooks.lua")
    exec("./spectator.lua")
    exec("./lives.lua")
    exec("./time.lua")
    exec("./bricks.lua")
    print("Slayer: Refreshed successfully")
end

function Slayer:RegisterLivePlayer(c: Client)
    if not c then
        return
    end
    self.currentRoundData.currentPlayers[c] = true
end

function Slayer:MarkDeadPlayer(c: Client)
    self.currentRoundData.currentPlayers[c] = false

    for _, isLive in self.currentRoundData.currentPlayers do
        if isLive then
            break
        end
        self.OnRoundEndedEarly()
        self:End()
    end
end

function Slayer:Stop()
    if self.roundSchedule then
        self.roundSchedule:Cancel()
        self.roundSchedule = nil
    end
    self.currentRoundData.status = "stopped"
    if not self.countdownSchedules then return end
    for message,_ in self.countdownSchedules do
        for _, cd in self.countdownSchedules[message] do
            if cd then
                cd:Cancel()
            end
        end
    end
end

function Slayer:End()
    local endTimeSeconds = 5
    GameServer:ChatMessage("Round " .. Color.rgb(0, 1, 0).. "#".. self.currentRoundData.round.. Color.WHITE .. " has ended. Restarting...")
    if self.roundSchedule then
        self.roundSchedule:Cancel()
        self.roundSchedule = nil
     end
    
    for message,_ in self.countdownSchedules do
        for _, cd in self.countdownSchedules[message] do
            if cd then
                cd:Cancel()
            end
        end
    end
    self:Countdown("before round resets.", true, endTimeSeconds, 1, 2, 3, 4, 5)

    self.currentRoundData.status = "ended"
    schedule(endTimeSeconds, function ()
        for client, _ in self.currentRoundData.currentPlayers do
            self.currentRoundData.currentPlayers[client] = true
            client.slayerLives = self.roundLives
            local player = client:GetPlayerEntity()
            if player then
                player:Despawn()
            end
            client:RequestRespawn()
        end
        if self.roundSchedule then
            self.roundSchedule = nil
        end
        self:Start()
    end)
end

function Slayer:IsRoundCurrentlyGoing()
    return self.currentRoundData.status == "ongoing"
end

function Slayer:GetRoundStatus()
    return self.currentRoundData.status
end

function Slayer:Start()
    if self.roundSchedule then
        error("Slayer: The round is already running")
        return
    end
    self:Countdown("before round ends.", false, nil, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 30, 45, 60)
    self.currentRoundData.status = "ongoing"
    self.currentRoundData.round += 1
    if self.maxRoundTime > 0 then
        self.roundSchedule = schedule(self.maxRoundTime, Slayer.End, self)
    end

    self:CurrentGamemode():Reset()
end
Preference.Apply:Connect("Slayer", "after", function (hook, values)
    Slayer:Refresh()
    return hook(values)
end)

Preferences.slayerStartRound.Change:Connect("SlayerStartRound", "after", function (hook: HookRunner, values)
    Slayer:Start()
    
    return hook(values)
end)

Preferences.slayerStopRound.Change:Connect("SlayerStopRound", "after", function (hook: HookRunner, values)
    Slayer:Stop()
    
    return hook(values)
end)

exec("./hooks.lua")
exec("./spectator.lua")
exec("./lives.lua")
exec("./time.lua")
exec("./bricks.lua")