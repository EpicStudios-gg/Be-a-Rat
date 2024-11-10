local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerStorage = game:GetService("ServerStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

Knit.AddServices(ServerStorage.Server.Services)

local function afterInit()

end

Knit.Start():andThen(afterInit):catch(warn)