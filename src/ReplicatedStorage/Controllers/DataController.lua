local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

local HUDRodux = require(ReplicatedStorage.Client.Rodux.HUD)
local InventoryRodux = require(ReplicatedStorage.Client.Rodux.Inventory)
local DailyRewards = require(ReplicatedStorage.Client.Rodux.DailyRewards)

local DataController = Knit.CreateController{
    Name = "DataController",
}

function DataController:KnitStart()
    DataService = Knit.GetService("DataService")

    DataService.Profile:Observe(function(Profile)
        HUDRodux:dispatch{
            type = 'Items',
            Nukes = Profile.Nukes,
            Shields = Profile.Shields,
            DoubleSizes = Profile.DoubleSizes,
        }
        HUDRodux:dispatch{
            type = 'Currency',
            Cash = Profile.Cash,
            Gems = Profile.Gems,
        }
        InventoryRodux:dispatch{
            type = 'UpdateSkins',
            Inventory = Profile.Skins,
        }
        InventoryRodux:dispatch{
            type = 'Equipped',
            Equipped = if Profile.EquippedRat then Profile.EquippedRat else "Basic",
        }
        DailyRewards:dispatch{
            type = "Update",
            RewardsToClaim = Profile.RewardsToClaim,
            LoginStreak = Profile.LoginStreak,
            LastLoginDay = Profile.LastLoginDay
        }
    end)

end

return DataController