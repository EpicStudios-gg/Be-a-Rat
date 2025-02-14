local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

local HUDRodux = require(ReplicatedStorage.Client.Rodux.HUD)
local InventoryRodux = require(ReplicatedStorage.Client.Rodux.Inventory)
local DailyRewards = require(ReplicatedStorage.Client.Rodux.DailyRewards)
local TimedRewards = require(ReplicatedStorage.Client.Rodux.TimedRewards)

local DataController = Knit.CreateController{
    Name = "DataController",
}

function DataController:KnitStart()
    DataService = Knit.GetService("DataService")
    TimedRewardsService = Knit.GetService("TimedRewardsService")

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

    TimedRewardsService.TimedRewardsData:Observe(function(Data)
        print(`Rewards loaded`, Data)
        TimedRewards:dispatch{
            type = "UpdateRewards",
            Rewards = Data
        }
    end)

    TimedRewardsService.CurrentElapsedTime:Observe(function(Data)
        TimedRewards:dispatch{
            type = "UpdateTime",
            ElapsedTime = Data
        }
    end)

end

return DataController