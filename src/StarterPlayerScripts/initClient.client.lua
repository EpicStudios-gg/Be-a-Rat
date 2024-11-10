local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

Knit.AddControllers(ReplicatedStorage.Client.Controllers)

local function afterInit()

end

Knit.Start():andThen(afterInit):catch(warn)