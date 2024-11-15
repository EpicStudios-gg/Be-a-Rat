local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

local CharacterController = Knit.CreateController{
    Name = "CharacterController",
}

function CharacterController:KnitStart()
    CharacterService = Knit.GetService("CharacterService")

    --> Sets up new rat!
    CharacterService.ResetCamera:Connect(function(newRat: Model)
        workspace.CurrentCamera.CameraSubject = newRat
        
        local Humanoid: Humanoid = newRat:WaitForChild("Humanoid")

        local WalkingAnimation: AnimationTrack = Humanoid:WaitForChild("Animator"):LoadAnimation(ReplicatedStorage.Assets.WalkingAnimation)
        Humanoid.Running:Connect(function(Speed)
            if Speed > 0 then
                if WalkingAnimation.IsPlaying then return end
                WalkingAnimation:Play(0.1, 1, 3)
            else
                WalkingAnimation:Stop()
            end
        end)
    end)
end

return CharacterController