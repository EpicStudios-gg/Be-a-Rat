local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Rat = ReplicatedStorage.Assets.RatRig


local CharacterService = Knit.CreateService{
    Name = "CharacterService",
    Client = {
        ResetCamera = Knit.CreateSignal(),
    }
}

function CharacterService:LoadRat(Player: Player)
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

    local Forcefield = Instance.new("ForceField")
    Forcefield.Parent = newRat.HumanoidRootPart
    Forcefield.Visible = true
    --Debris:AddItem(Forcefield, 7)
    
end

return CharacterService