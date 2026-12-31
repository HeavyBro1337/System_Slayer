Slayer.GamemodeMT = {
    CheckProgress = function(self, client: Client)
        GameServer:ChatMessage("Progress unimplemented")
    end,
    Finish = function (self, winner: Client)
        GameServer:ChatMessage("Finish unimplemented")
        Slayer:End()
    end,

    EarlyFinish = function ()
        GameServer:ChatMessage("Early Finish unimplemented")
    end,

    Reset = function (self)
        GameServer:ChatMessage("Reset unimplemented")
    end
}

local deathmatch = exec("./modes/deathmatch.lua")
local lastManStanding = exec("./modes/last_man_standing.lua")
local teamDeathmatch = exec("./modes/team_deathmatch.lua")

function Slayer:CurrentGamemode()
    local modes = {
        lastManStanding = lastManStanding,
        captureTheFlag = Slayer.GamemodeMT,
        deathmatch = deathmatch,
        teamDeathmatch = teamDeathmatch,
    }

    return modes[self.gameType]
end