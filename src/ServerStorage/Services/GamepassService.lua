local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

local GamepassService = Knit.CreateService{
    Name = "GamepassService",
    Client = {

    }
}

local GamepassFunctions = {
    [985184156] = function(Player: Player) --> No Bash Hatch
        Player:AddTag("NoBashHatch")
    end,
    [961004251] = function(Player: Player) --> Unlimited Nukes
        Player:AddTag("UnlimitedNukes")
    end,
    [960760664] = function(Player: Player) --> Double Collections
        Player:AddTag("DoubleCollections")
    end,
    [960137845] = function(Player: Player)
        Player:AddTag("VIP")
    end,
}

function GamepassService:KnitStart()
    for _,Plr in ipairs (Players:GetPlayers()) do
        for GamepassId, Func in pairs (GamepassFunctions) do
            if not MarketplaceService:UserOwnsGamePassAsync(Plr.UserId, GamepassId) then continue end
            Func(Plr)
        end
    end
    Players.PlayerAdded:Connect(function(Plr)
        for GamepassId, Func in pairs (GamepassFunctions) do
            if not MarketplaceService:UserOwnsGamePassAsync(Plr.UserId, GamepassId) then continue end
            Func(Plr)
        end
    end)
    
    MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(Player: Player, GamepassId: number)
        GamepassFunctions[GamepassId](Player)
    end)
end

return GamepassService