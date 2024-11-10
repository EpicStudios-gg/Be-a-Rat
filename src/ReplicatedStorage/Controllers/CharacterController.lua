local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

local CharacterController = Knit.CreateController{
    Name = "CharacterController",
}

function CharacterController:KnitStart()

end

return CharacterController