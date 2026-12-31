Slayer = Slayer or exec("./init.lua")

function Slayer:Restart()
    self = exec("./init.lua")
end

Preference.OnChange:Connect("after", function()
    GameServer:ChatMessage(Color.rgb(0, 1, 0).." preferences updated. Restarting slayer.")
    Slayer:Restart()
end)

local function timeLeftWarn(remainingTime: number, centerPrint: boolean?)
    local sec = if remainingTime == 1 then "second" else "seconds"
    local message = Color.rgb(1, 0, 1) .. remainingTime .. " " .. sec .. Color.WHITE ..  " left before round ends."
    
    if centerPrint then
        GameServer:CenterPrint(message)
    else
        GameServer:ChatMessage(message)
    end
end

function Slayer:End()
end

function Slayer:Start()
    local timeWarns = {
        1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 30, 45, 60
    }
    for _, value in timeWarns do
        if self.maxRoundTime <= value then continue end
        schedule(self.maxRoundTime - value, timeLeftWarn, value, not self.alwaysChatMessageTimeLeft and value <= 10)
    end
    self.roundSchedule = schedule(self.maxRoundTime, Slayer.End, self)
end