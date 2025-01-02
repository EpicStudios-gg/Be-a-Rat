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
        if not Player:GetAttribute("IsRat") then return false, `You must be in-game to fire a nuke!` end
        if self.NukeInProgress then return false, `There is already a Nuke in progress!` end
        --> Player owns a nuke
        Nukes -= 1
        DataService:SetKey(Player, "Nukes", Nukes)

        --> Here we would fire a nuke.
        self.NukeInProgress = true
        Nuke:Fire(Player)

        task.delay(10, function()
            self.NukeInProgress = false
        end)
        return true, `Nuke fired!`
    else
        --> Player doesn't own a nuke.
        local Result = self.Server:PurchaseItem(Player, "Nukes")
        if not Result then
            return false, `You cannot afford a Nuke!`
        else
            return true, `You have purchased a Nuke!`
        end
        return false, `You do not own a Nuke!`
    end
end

function ProductService.Client:ActivateShield(Player: Player)
    local Shield = select(2, DataService:GetKey(Player, "Shields"):await())
    if Shield > 0 then
        if not Player:GetAttribute("IsRat") then return false, `You must be in-game to activate a shield!` end
        if Player:GetAttribute("Shield") then return false, `You cannot already have a shield activated!` end
        --> Player owns shield currently.
        Shield -= 1
        DataService:SetKey(Player, "Shields", Shield)

        --> Here we would activate the shield.
        print("Shield activated")
        Nuke:Shield(Player)
        

        return true, `Shield activated!`
    else
        --> Player doesn't own shield currently.
        local Result = self.Server:PurchaseItem(Player, "Shields")
        if not Result then
            return false, `You cannot afford a Shield!`
        else
            return true, `You have purchased a Shield!`
        end
        return false
    end
end

function ProductService.Client:DoubleSize(Player: Player)
    local DoubleSizes = select(2, DataService:GetKey(Player, "DoubleSizes"):await())

    if DoubleSizes > 0 then
        if not Player:GetAttribute("IsRat") then return false, `You must be in-game to activate a x2 Size!`  end
        --> Player owns a double size
        DoubleSizes -= 1
        DataService:SetKey(Player, "DoubleSizes", DoubleSizes)

        --> Here we would double the player's size.
        print("Size doubled")
        CharacterService:DoubleSize(Player)

        return true, `You have activated x2 Size!`
    else
        local Result = self.Server:PurchaseItem(Player, "DoubleSizes")
        if not Result then
            return false, `You cannot afford a x2 Size!`
        else
            return true, `You have purchased a x2 Size!`
        end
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