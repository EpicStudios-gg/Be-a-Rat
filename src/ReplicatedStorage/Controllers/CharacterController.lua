local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

local Rodux = ReplicatedStorage.Client.Rodux

local HUD = require(Rodux.HUD)

local CharacterController = Knit.CreateController{
    Name = "CharacterController",
    IsRat = false,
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
        self.IsRat = true
    end)

    CharacterService.ResetUI:Connect(function()
        HUD:dispatch{
            type = "Update",
            Sidebar = true,
            BottomBar = true,
            PlayButton = true,
        }
        self.IsRat = false
    end)
end

return CharacterController