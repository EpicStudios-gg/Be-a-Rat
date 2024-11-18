local Debris = game:GetService("Debris")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Promise = require(Packages.promise)
local Sizing = require(ReplicatedStorage.Shared.Sizing)
local Rat = ReplicatedStorage.Assets.RatRig

--> Sanity Check
local function isTouchValid(Character, PartPos)
    local humanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then return false end

    local characterSize = Character:GetExtentsSize()
    local maxDimension = math.max(characterSize.X, characterSize.Y, characterSize.Z)

    local distance = (humanoidRootPart.Position - PartPos).Magnitude

    local threshold = maxDimension * 1.5

    if distance <= threshold then
        return true
    else
        return false
    end
end

local CharacterService = Knit.CreateService{
    Name = "CharacterService",
    Client = {
        ResetCamera = Knit.CreateSignal(),
        ResetUI = Knit.CreateSignal(),
        Size = Knit.CreateProperty(1),
    }
}

function CharacterService:KnitStart()

end

function CharacterService:LoadRat(Player: Player)
    return Promise.new(function(Resolve, Reject)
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
    
        Player.CharacterAdded:Once(function()
            self.Client.ResetUI:Fire(Player)
        end)
        Resolve(true)
    end)
end

function CharacterService.Client:EatFood(Player: Player, Food: Instance)
    local Character = Player.Character
    local FoodPos = Food:GetPivot().Position

    if isTouchValid(Character, FoodPos) then 
        print("Rat is actually near")

        --> This will NOT happen eventually.
        local FoodAmount = Sizing(Food:GetAttribute("Size"))
        local FoodEaten = self.Size:GetFor(Player)
        local newSize = Sizing(FoodEaten + FoodAmount)
        self.Size:SetFor(Player, FoodAmount + FoodEaten)

        Food:Destroy()

        Player.Character:ScaleTo(newSize)
    else
        warn("Rat is nowhere near")
        return false
    end
    return true
end

function CharacterService.Client:LoadRat(Player: Player)
    local Result = self.Server:LoadRat(Player):catch(warn):await()
    return Result
end

return CharacterService