local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

local HUDRodux = require(ReplicatedStorage.Client.Rodux.HUD)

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
        
    end)

end

return DataController