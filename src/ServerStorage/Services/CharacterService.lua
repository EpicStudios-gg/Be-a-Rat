local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Promise = require(Packages.promise)
local TblUtil = require(Packages["table-util"])
local Sizing = require(ReplicatedStorage.Shared.Sizing)
local Rat = ReplicatedStorage.Assets.RatRig

--> Sanity Check
local function isTouchValid(Character, PartPos, Sizing_)
    local humanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then return false end

    local characterSize = Character:GetExtentsSize()
    local maxDimension = math.max(characterSize.X, characterSize.Y, characterSize.Z)*Sizing(Sizing_)

    local distance = (humanoidRootPart.Position - PartPos).Magnitude

    local threshold = maxDimension * 4

    if distance <= threshold then
        return true
    else
        return false
    end
end

local function isValid(Character, Part, Sizing_)
    local CharacterSize = Character:GetExtentsSize()*Sizing(Sizing_)
    local CharacterPivotPoint = Character:GetPivot() + Vector3.new(0, Character.Humanoid.HipHeight*Sizing(Sizing_), 0)

    local OverlapParams = OverlapParams.new()
    OverlapParams.FilterDescendantsInstances = {Part}
    OverlapParams.FilterType = Enum.RaycastFilterType.Include
    OverlapParams.MaxParts = 1

    local PartTest = Instance.new("Part")
    PartTest.Anchored = true
    PartTest.Parent = workspace
    PartTest.CanCollide = false
    PartTest.Size = CharacterSize*2
    PartTest.CFrame = CharacterPivotPoint

    local Result = workspace:GetPartBoundsInBox(CharacterPivotPoint, CharacterSize*1.5, OverlapParams)

    if #Result > 0 then
        return true
    else
        return false
    end
end

local function newIsValid(Player: Player, Food: Instance)
    local Part = workspace.FollowerParts:FindFirstChild(Player.Name)
    local TouchingParts = Part:GetTouchingParts()
end

local CharacterService = Knit.CreateService{
    Name = "CharacterService",
    Client = {
        ResetCamera = Knit.CreateSignal(),
        ResetUI = Knit.CreateSignal(),
        Size = Knit.CreateProperty(1),
        Sizes = Knit.CreateProperty({

        }),
    },
    Sizes = {},
    RatSquareFunctions = {},
}

function CharacterService:KnitStart()
    
end

function CharacterService:LoadRat(Player: Player)
    return Promise.new(function(Resolve, Reject)
        local newRat: Model = Rat:Clone()
        local OldChar = Player.Character
        newRat.Parent = workspace
    
        --> Remove character
        Player.Character = newRat
        --> Find a spawnpoint
        local Spawnpoints = workspace.Spawnpoints:GetChildren()
        local Location = Spawnpoints[math.random(1, #Spawnpoints)].CFrame
        newRat:PivotTo(Location)
    
        OldChar:Destroy()
        self.Sizes[Player.Name] = 1
    
        self.Client.ResetCamera:Fire(Player, newRat)
        
        Player.Character.Humanoid.Died:Once(function()
            self.Sizes[Player.Name] = nil
            self.Client.Sizes:Set(TblUtil.Copy(self.Sizes, true))
        end)

    
        Player.CharacterAdded:Once(function()
            self.Client.ResetUI:Fire(Player)
        end)
        Resolve(true)
    end)
end

function CharacterService.Client:EatFood(Player: Player, Food: Instance)
    local Character = Player.Character
    local FoodPos = Food:GetPivot().Position
    if Food:GetAttribute("Size") > self.Size:GetFor(Player) then return false end
    if isTouchValid(Character, FoodPos, self.Server.Sizes[Player.Name]) then 
        print("Rat is actually near")

        --> This will NOT happen eventually.
        local FoodAmount = Sizing(Food:GetAttribute("Size"))
        local FoodEaten = self.Size:GetFor(Player)
        local newSize = Sizing(FoodEaten + FoodAmount)
        self.Size:SetFor(Player, Food:GetAttribute("Size") + FoodEaten)
        Player.leaderstats.Size.Value = Food:GetAttribute("Size")  + FoodEaten
        self.Server.Sizes[Player.Name] = newSize
        self.Sizes:Set(TblUtil.Copy(self.Server.Sizes, true))

        Food:Destroy()

        return true
    else
        warn("Rat is nowhere near")
        return false
    end
end

function CharacterService.Client:LoadRat(Player: Player)
    local Result = self.Server:LoadRat(Player):catch(warn):await()
    return Result
end

return CharacterService