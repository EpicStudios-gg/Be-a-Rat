local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

local InventoryService = Knit.CreateService{
    Name = "InventoryService",
    Client = {
    
    }
}

function InventoryService:KnitStart()
    DataService = Knit.GetService("DataService")
end

function InventoryService.Client:Equip(Player: Player, SkinName: string)
    local Skins = select(2, DataService:GetKey(Player, "Skins"):await())

    if not table.find(Skins, SkinName) and SkinName ~= "Basic" then return false, `You do not own the {SkinName} skin!` end
    DataService:SetKey(Player, "EquippedRat", SkinName):await()
    return true, `{SkinName} successfully equipped!`
end

return InventoryService