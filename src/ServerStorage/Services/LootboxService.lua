local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Sift = require(Packages.sift)

--UTIL
local Eggs = require(ReplicatedStorage.Shared.Eggs)

local LootboxService = Knit.CreateService{
    Name = "LootboxService",
    Client = {

    }
}

function LootboxService:KnitStart()
    DataService = Knit.GetService("DataService")
end

function LootboxService:HatchEgg(Egg: string)
    local TotalWeight = 0
    for index, Data in ipairs (Eggs[Egg].Weights) do
        TotalWeight += Data.Weight
    end

    local RandomSelection = Random.new():NextInteger(0, TotalWeight)

    local Sum = 0
    local SelectedItem
    for Index, Data in ipairs (Eggs[Egg].Weights) do
        Sum += Data.Weight
        if Sum > RandomSelection then
            SelectedItem = Data.Name
            break
        end
    end

    return SelectedItem
end

function LootboxService:CanPlayerAffordEgg(Player: Player, Egg: string)
    local Cash: number = select(2, DataService:GetKey(Player, "Cash"):await())
    local EggPrice: number = Eggs[Egg].Price

    if Cash >= EggPrice then
        return true
    end

    return false
end

function LootboxService:PurchaseEgg(Player: Player, Egg: string)
    local CanPlayerAfford: boolean = self:CanPlayerAffordEgg(Player, Egg)
    local RandomItem: string = self:HatchEgg(Egg)

    local Cash: number = select(2, DataService:GetKey(Player, "Cash"):await())
    local Skins: table = select(2, DataService:GetKey(Player, "Skins"):await())
    local EggPrice: number = Eggs[Egg].Price

    if not RandomItem then return false end
    if CanPlayerAfford then
        Cash -= EggPrice
        DataService:SetKey(Player, "Cash", Cash):await()
        table.insert(Skins, RandomItem)
        DataService:SetKey(Player, "Skins", Skins):await()
        return true, RandomItem
    else
        return false
    end
end

function LootboxService.Client:PurchaseEgg(Player: Player, Egg: string)
    return self.Server:PurchaseEgg(Player, Egg) --> Should return either true or false, which shows whether the visual should or should not load!
end


return LootboxService