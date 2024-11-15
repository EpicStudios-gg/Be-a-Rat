local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Zone = require(Packages.zoneplus)

local ZoneService = Knit.CreateService{
    Name = "ZoneService",
    Client = {}
}

function ZoneService:KnitStart()
    CharacterService = Knit.GetService("CharacterService")

    TeleportZone = Zone.new(workspace.Zones.Teleport)

    TeleportZone.playerEntered:Connect(function(Player: Player)
        CharacterService:LoadRat(Player)
    end)
end

return ZoneService