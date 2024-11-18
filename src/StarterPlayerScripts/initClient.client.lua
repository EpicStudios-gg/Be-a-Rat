local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

Knit.AddControllers(ReplicatedStorage.Client.Controllers)

local function afterInit()
    for _,Component in (ReplicatedStorage.Client.Components:GetChildren()) do
        require(Component)
    end
end

Knit.Start():andThen(afterInit):catch(warn)