Slayer.GamemodeMT = {
    CheckProgress = function(client: Client)
        GameServer:ChatMessage("Progress unimplemented")
    end,
    Finish = function (clientEnder: Client)
        GameServer:ChatMessage("Finish unimplemented")
        Slayer:End()
    end,
}

local deathmatch = {
    fragLimit = 
}

deathmatch = setmetatable(deathmatch, Slayer.GamemodeMT)

function Slayer:CurrentGamemode()
    local modes = {
        lastManStanding = Slayer.GamemodeMT,
        captureTheFlag = Slayer.GamemodeMT,
        deathmatch = deathmatch,
        teamDeathmatch = Slayer.GamemodeMT,
    }

    return modes[self.gameType]
end