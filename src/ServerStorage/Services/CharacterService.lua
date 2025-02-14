local DataStoreService = game:GetService("DataStoreService")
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
local Nuke = require(ReplicatedStorage.Shared.Nuke)

local Rats = require(ReplicatedStorage.Shared.Rats)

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

local CharacterService = Knit.CreateService{
    Name = "CharacterService",
    Client = {
        ResetCamera = Knit.CreateSignal(),
        ResetUI = Knit.CreateSignal(),
        Size = Knit.CreateProperty(1),
        Sizes = Knit.CreateProperty({

        }),
        MostRecentKiller = Knit.CreateProperty(),
        MostRecentSize = Knit.CreateProperty(0),
        DeathScreen = Knit.CreateSignal(),
        CloseButtons = Knit.CreateSignal(),
        CashReward = Knit.CreateSignal(),
    },
    Sizes = {},
    RatSquareFunctions = {},
}

function CharacterService:KnitStart()
    DataService = Knit.GetService("DataService")
    ProductService = Knit.GetService("ProductService")
end

function CharacterService:ForceKill(Player: Player)
    return Promise.new(function(Resolve, Reject)
        local MostRecentKiller = self.Client.MostRecentKiller:GetFor(Player)
        local Size = self.Client.Size:GetFor(MostRecentKiller)
        if not MostRecentKiller then 
            return Reject('No recent killer')
        end

        local Rat = MostRecentKiller.Character
        if not Rat:FindFirstChild("Cylinder") then
            return Reject('Not alive')
        end

        Rat.Humanoid:TakeDamage(100)
    
    
        self.Client.MostRecentSize:SetFor(MostRecentKiller, Size)
        self.Client.MostRecentKiller:SetFor(MostRecentKiller, Player)
        self.Client.DeathScreen:Fire(MostRecentKiller)
        Resolve('Active')
    end)
end

function CharacterService:ForceKillAndSteal(Player: Player)
    return Promise.new(function(Resolve, Reject)
        local MostRecentKiller = self.Client.MostRecentKiller:GetFor(Player)
        local Size = self.Client.Size:GetFor(MostRecentKiller)
        if not MostRecentKiller then 
            return Reject('No recent killer')
        end

        local Rat = MostRecentKiller.Character
        if not Rat:FindFirstChild("Cylinder") then
            return Reject('Not alive')
        end

        Rat.Humanoid:TakeDamage(100)
    
    
        self.Client.MostRecentSize:SetFor(MostRecentKiller, Size)
        self.Client.MostRecentKiller:SetFor(MostRecentKiller, Player)
        self.Client.DeathScreen:Fire(MostRecentKiller)
        Resolve('Active')
    end)
end

function CharacterService:RevengeAndSteal(Player: Player, RatModel: Player)
    return Promise.new(function(Resolve, Reject)
        self:NukeRat(Player, RatModel)

        Resolve('Active')
    end)
end

function CharacterService:Respawn(Player: Player, Factor: number)
    return Promise.new(function(Resolve, Reject)
        local MostRecentSize = self.Client.MostRecentSize:GetFor(Player)
        local newSize = MostRecentSize * Factor
        self.Client.Size:SetFor(Player, newSize)
        Player.leaderstats.Size.Value = newSize
        self.Sizes[Player.Name] = newSize
        self.Client.Sizes:Set(TblUtil.Copy(self.Sizes, true))
    
        task.spawn(function()
            local Char = Player.Character or Player.CharacterAdded:Wait()
            if Char:FindFirstChild("Cylinder") then
                Char = Player.CharacterAdded:Wait()
            end
            self:LoadRat(Player):andThen(function()
                self.Client.CloseButtons:Fire(Player)
            end):catch(warn)
        end)
        Resolve()
    end)
end

function CharacterService:LoadRat(Player: Player)
    return Promise.new(function(Resolve, Reject)
        local EquippedRat = select(2, DataService:GetKey(Player, "EquippedRat"):await())
        --local newRat: Model = Rat:Clone()
        local newRat: Model = ReplicatedStorage.Assets.Rats:FindFirstChild(`{EquippedRat}Rat`):Clone()
        local OldChar = Player.Character
        newRat.Name = Player.Name
        newRat.Parent = workspace
        newRat:SetAttribute("RatType", EquippedRat)

        --> Set Collision Groups
        if Player:HasTag("VIP") then
            for _,Part: Part in (newRat:GetDescendants()) do
                if not Part:IsA("BasePart") then continue end
                Part.CollisionGroup = "VIP"
            end
        end
    
        --> Remove character
        Player.Character = newRat
        --> Find a spawnpoint
        local IsVip = Player:HasTag("VIP")
        local Spawnpoints = if not IsVip then workspace.Spawnpoints:GetChildren() else workspace.VIPSpawnpoints:GetChildren()
        local Location = Spawnpoints[math.random(1, #Spawnpoints)].CFrame
        newRat:PivotTo(Location)
    
        OldChar:Destroy()
        --self.Sizes[Player.Name] = 1
        if not self.Sizes[Player.Name] then
            self.Sizes[Player.Name] = 1
        end

    
        self.Client.ResetCamera:Fire(Player, newRat)
        Player:SetAttribute("IsRat", true)
        self.Client.Sizes:Set(TblUtil.Copy(self.Sizes, true))
        Nuke:Shield(Player)

        newRat.Changed:Connect(function()
            newRat.Humanoid.WalkSpeed = 55
        end)
        
        Player.Character.Humanoid.Died:Once(function()
            Player:SetAttribute("IsRat", false)
            self.Client.Sizes:Set(TblUtil.Copy(self.Sizes, true))
            self.Client.Size:SetFor(Player, 1)
            Player.leaderstats.Size.Value = 1
            self.Sizes[Player.Name] = 1
            self.Client.Sizes:Set(TblUtil.Copy(self.Sizes, true))
        end)

    
        Player.CharacterAdded:Once(function(Char: Model)
            local UpperTorso = Char:WaitForChild("UpperTorso", 3)
            if UpperTorso then
                self.Client.ResetUI:Fire(Player)
            end
        end)
        Resolve(true)
    end)
end

function CharacterService:DoubleSize(Player: Player)
    local Character = Player.Character
    
    local FoodEaten = self.Client.Size:GetFor(Player)
    local newSize = FoodEaten*2
    self.Client.Size:SetFor(Player, newSize)
    Player.leaderstats.Size.Value = newSize
    self.Sizes[Player.Name] = newSize
    self.Client.Sizes:Set(TblUtil.Copy(self.Sizes, true))
end

function CharacterService.Client:EatFood(Player: Player, Food: Instance)
    local Character = Player.Character
    local FoodPos = Food:GetPivot().Position
    if Food:GetAttribute("Shield") then
        Food:SetAttribute("Eaten", true)
        Food:Destroy()
        Nuke:Shield(Player)
        return true
    end
    if Food:GetAttribute("Size") > self.Size:GetFor(Player) then return false end
    if Food:GetAttribute("Eaten") then return false end
    if isTouchValid(Character, FoodPos, self.Server.Sizes[Player.Name]) then 

        local FoodAmount = Food:GetAttribute("Size")*Rats[Character:GetAttribute("RatType")].GrowthAccelerator
        if Player:HasTag("DoubleCollections") then
            FoodAmount *= 2
        end
        local FoodEaten = self.Size:GetFor(Player)
        local newSize = FoodEaten + FoodAmount
        self.Size:SetFor(Player, newSize)
        Player.leaderstats.Size.Value = newSize
        self.Server.Sizes[Player.Name] = newSize
        self.Sizes:Set(TblUtil.Copy(self.Server.Sizes, true))
        Food:SetAttribute("Eaten", true)
        Food:Destroy()

        return true
    else
        warn("Rat is nowhere near")
        return false
    end
end

function CharacterService:NukeRat(Player: Player, Rat: Model)
    local Character = Player.Character
    local FoodPos = Rat:GetPivot().Position
    local Enemy = Players:GetPlayerFromCharacter(Rat)
    local Size = self.Client.Size:GetFor(Enemy)
    if Enemy:GetAttribute("Shield") then return false end
    if Rat.Humanoid.Health == 0 then return false end

    --> This will NOT happen eventually.
    local FoodAmount = Size*Rats[Character:GetAttribute("RatType")].GrowthAccelerator

    if Player:HasTag("DoubleCollections") then
        FoodAmount *= 2
    end
    local FoodEaten = self.Client.Size:GetFor(Player)
    local newSize = FoodEaten + FoodAmount
    self.Client.Size:SetFor(Player, newSize)
    Player.leaderstats.Size.Value = newSize
    self.Sizes[Player.Name] = newSize
    self.Client.Sizes:Set(TblUtil.Copy(self.Sizes, true))

    Rat.Humanoid:TakeDamage(100)
    self.Client.MostRecentSize:SetFor(Enemy, Size)
    self.Client.MostRecentKiller:SetFor(Enemy, Player)
    self.Client.DeathScreen:Fire(Enemy)

    local EnemyCash = select(2, DataService:GetKey(Enemy, "Cash"):await())
    EnemyCash += math.clamp((Size)/10, 1, 150000)
    DataService:SetKey(Enemy, "Cash", EnemyCash)
    self.Client.CashReward:Fire(Enemy, EnemyCash)
end

function CharacterService.Client:EatRat(Player: Player, Rat: Model)
    local Character = Player.Character
    local FoodPos = Rat:GetPivot().Position
    local Enemy = Players:GetPlayerFromCharacter(Rat)
    local Size = self.Size:GetFor(Enemy)
    if Enemy:GetAttribute("Shield") then return false end
    if Size > self.Size:GetFor(Player) then return false end
    if Rat.Humanoid.Health == 0 then return false end
    if isTouchValid(Character, FoodPos, self.Server.Sizes[Player.Name]) then 

        --> This will NOT happen eventually.
        local FoodAmount = Size*Rats[Character:GetAttribute("RatType")].GrowthAccelerator

        if Player:HasTag("DoubleCollections") then
            FoodAmount *= 2
        end
        local FoodEaten = self.Size:GetFor(Player)
        local newSize = FoodEaten + FoodAmount
        self.Size:SetFor(Player, newSize)
        Player.leaderstats.Size.Value = newSize
        self.Server.Sizes[Player.Name] = newSize
        self.Sizes:Set(TblUtil.Copy(self.Server.Sizes, true))

        Rat.Humanoid:TakeDamage(100)
        self.MostRecentSize:SetFor(Enemy, Size)
        self.MostRecentKiller:SetFor(Enemy, Player)
        self.DeathScreen:Fire(Enemy)

        local EnemyCash = select(2, DataService:GetKey(Enemy, "Cash"):await())
        EnemyCash += math.clamp((Size)/10, 1, 150000)
        DataService:SetKey(Enemy, "Cash", EnemyCash)
        self.CashReward:Fire(Enemy, EnemyCash)

        return true
    else
        warn("Rat is nowhere near")
        return false
    end
end

function CharacterService.Client:LoadRat(Player: Player)
    local Result, Msg = self.Server:LoadRat(Player):catch(warn):await()
    return Result
end

return CharacterService