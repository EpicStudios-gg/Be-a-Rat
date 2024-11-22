local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

Knit.AddServices(ServerStorage.Server.Services)

local function afterInit()
    for _,Component in (ServerStorage.Server.Components:GetChildren()) do
        require(Component)
    end
end

Knit.Start():andThen(afterInit):catch(warn)