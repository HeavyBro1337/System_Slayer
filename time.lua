local function timeLeftWarn(message: string, remainingTime: number, centerPrint: boolean?)
    if not Slayer:IsRoundCurrentlyGoing() then
        return
    end
    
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
    
    for _, value in table.pack(...) do
        if time <= value then continue end
        schedule(time - value, timeLeftWarn, message, value, center)
    end
    if center then
        schedule(time + 1, function ()
            GameServer:CenterPrint("")
        end)
    end
end