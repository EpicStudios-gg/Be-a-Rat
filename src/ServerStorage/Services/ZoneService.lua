local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Zone = require(Packages.zoneplus)
--> Required Rodux Stores
local Rodux = ReplicatedStorage.Client.Rodux
local HUD = require(Rodux.HUD)

local ZoneService = Knit.CreateService{
    Name = "ZoneService",
    Client = {}
}

function ZoneService:KnitStart()
    
end

return ZoneService