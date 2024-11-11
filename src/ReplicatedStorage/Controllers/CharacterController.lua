local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

local CharacterController = Knit.CreateController{
    Name = "CharacterController",
}

function CharacterController:KnitStart()
    CharacterService = Knit.GetService("CharacterService")

    CharacterService.ResetCamera:Connect(function(newRat: Model)
        workspace.CurrentCamera.CameraSubject = newRat
    end)
end

return CharacterController