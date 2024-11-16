local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Promise = require(Packages.promise)
local Rat = ReplicatedStorage.Assets.RatRig


local CharacterService = Knit.CreateService{
    Name = "CharacterService",
    Client = {
        ResetCamera = Knit.CreateSignal(),
        IsRat = Knit.CreateProperty(false),
    }
}

function CharacterService:KnitStart()

end

function CharacterService:LoadRat(Player: Player)
    return Promise.new(function(Resolve, Reject)
        self.Client.IsRat:SetFor(Player, true)
        local newRat = Rat:Clone()
        local OldChar = Player.Character
        newRat.Parent = workspace
    
        --> Remove character
        Player.Character = newRat
        --> Find a spawnpoint
        local Spawnpoints = workspace.Spawnpoints:GetChildren()
        local Location = Spawnpoints[math.random(1, #Spawnpoints)].CFrame
        newRat:PivotTo(Location)
    
        OldChar:Destroy()
    
        self.Client.ResetCamera:Fire(Player, newRat)
    
        newRat.Humanoid.Died:Once(function()
            self.Client.IsRat:SetFor(Player, false)
        end)
        Resolve(true)
    end)
end

function CharacterService.Client:LoadRat(Player: Player)
    return self.Server:LoadRat(Player):await()
end

return CharacterService