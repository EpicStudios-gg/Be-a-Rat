local MarketplaceService = game:GetService("MarketplaceService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)


local ProductService = Knit.CreateService{
    Name = "ProductService",
    Client = {
        NukeLighting = Knit.CreateSignal(),
    },
    NukeInProgress = false,
}

local ProductTable = {
    Shields = 29,
    DoubleSizes = 79,
    Nukes = 99,
}

local ProductIds = {
    Nukes = 2655042481,
    DoubleSizes = 2684646070,
    Shields = 2684646589,
}

function ProductService:KnitStart()
    DataService = Knit.GetService("DataService")
    CharacterService = Knit.GetService("CharacterService")

    Nuke = require(ReplicatedStorage.Shared.Nuke)
end

function ProductService:AddProduct(Player: Player, ProductType: string)
    local Value = select(2, DataService:GetKey(Player, ProductType):await()) 
    if Value then
        Value += 1
        DataService:SetKey(Player, ProductType, Value):await()
    end
end

function ProductService.Client:FireNuke(Player: Player)
    local Nukes = select(2, DataService:GetKey(Player, "Nukes"):await())
    if Nukes > 0 or Player:HasTag("UnlimitedNukes") then
        if not Player:GetAttribute("IsRat") then return false end
        if self.NukeInProgress then return false end
        --> Player owns a nuke
        Nukes -= 1
        DataService:SetKey(Player, "Nukes", Nukes)

        --> Here we would fire a nuke.
        self.NukeInProgress = true
        Nuke:Fire(Player)
        print("Nuke fired")

        task.delay(10, function()
            self.NukeInProgress = false
        end)
        return true
    else
        --> Player doesn't own a nuke.
        self.Server:PurchaseItem(Player, "Nukes")
        return false
    end
end

function ProductService.Client:ActivateShield(Player: Player)
    local Shield = select(2, DataService:GetKey(Player, "Shields"):await())
    if Shield > 0 then
        if not Player:GetAttribute("IsRat") then return false end
        if Player:GetAttribute("Shield") then return false end
        --> Player owns shield currently.
        Shield -= 1
        DataService:SetKey(Player, "Shields", Shield)

        --> Here we would activate the shield.
        print("Shield activated")
        Nuke:Shield(Player)
        

        return true
    else
        --> Player doesn't own shield currently.
        self.Server:PurchaseItem(Player, "Shields")
        return false
    end
end

function ProductService.Client:DoubleSize(Player: Player)
    local DoubleSizes = select(2, DataService:GetKey(Player, "DoubleSizes"):await())

    if DoubleSizes > 0 then
        if not Player:GetAttribute("IsRat") then return false end
        --> Player owns a double size
        DoubleSizes -= 1
        DataService:SetKey(Player, "DoubleSizes", DoubleSizes)

        --> Here we would double the player's size.
        print("Size doubled")
        CharacterService:DoubleSize(Player)

        return true
    else
        self.Server:PurchaseItem(Player, "DoubleSizes")
        return false
    end
end

function ProductService:PurchaseItem(Player: Player, Product: string)
    if not ProductTable[Product] then return false end

    local Gems = select(2, DataService:GetKey(Player, "Gems"):await())
    if Gems < ProductTable[Product] then
        MarketplaceService:PromptProductPurchase(Player, ProductIds[Product])
        return false
    end
    Gems -= ProductTable[Product]
    DataService:SetKey(Player, "Gems", Gems)
    self:AddProduct(Player, Product)
    return true
end

return ProductService