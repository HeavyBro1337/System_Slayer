local function timeLeftWarn(message: string, remainingTime: number, centerPrint: boolean?)
    local sec = if remainingTime == 1 then "second" else "seconds"
    local out = Color.rgb(1, 0, 1) .. remainingTime .. " " .. sec .. Color.WHITE ..  " " .. message
    
    if centerPrint then
        GameServer:CenterPrint(out)
    else
        GameServer:ChatMessage(out)
    end
end

function Slayer:Countdown(message, center, time, ...)
    time = time or self.maxRoundTime

    self.countdownSchedules = self.countdownSchedules or {}

    self.countdownSchedules[message] = self.countdownSchedules[message] or {}
    
    for _, value in table.pack(...) do
        if time <= value then continue end
        table.insert(self.countdownSchedules[message], schedule(time - value, timeLeftWarn, message, value, center))
    end
    if center then
        table.insert(self.countdownSchedules[message], schedule(time + 1, function ()
            GameServer:CenterPrint("")
        end))
    end
end