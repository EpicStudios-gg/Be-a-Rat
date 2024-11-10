local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Rat = ReplicatedStorage.Assets.RatRig


local CharacterService = Knit.CreateService{
    Name = "CharacterService",
    Client = {}
}

function CharacterService:LoadRat(Player: Player)
    local newRat = Rat:Clone()
    newRat.Parent = workspace

    --> Remove character
    Player.Character:Destroy()
    Player.Character = newRat
    
    --> Find a spawnpoint
    local Spawnpoints = workspace.Spawnpoints:GetChildren()
    local Location = Spawnpoints[math.random(1, #Spawnpoints)].CFrame
    newRat:PivotTo(Location)
end

return CharacterService