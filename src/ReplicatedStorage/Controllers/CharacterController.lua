local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

local Sizing = require(ReplicatedStorage.Shared.Sizing)
local Scale = require(ReplicatedStorage.Shared.Resize)

local Rodux = ReplicatedStorage.Client.Rodux
local Sounds = require(ReplicatedStorage.Shared.Sounds)

local HUD = require(Rodux.HUD)

local CharacterController = Knit.CreateController{
    Name = "CharacterController",
    IsRat = false,
}

function CharacterController:KnitStart()
    CharacterService = Knit.GetService("CharacterService")
    EdibleRat = require(ReplicatedStorage.Client.Components.EdibleRat)
    Sounds.LobbyMusic:Play()
    Sounds.MatchMusic:Play()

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
        newRat.Changed:Connect(function()
            Humanoid.WalkSpeed = 55
        end)
        self.IsRat = true
        TweenService:Create(Sounds.LobbyMusic, TweenInfo.new(0.25), {Volume = 0}):Play()
        TweenService:Create(Sounds.MatchMusic, TweenInfo.new(0.25), {Volume = 0.3}):Play()
    end)

    CharacterService.ResetUI:Connect(function()
        HUD:dispatch{
            type = "Update",
            Sidebar = true,
            BottomBar = true,
            PlayButton = true,
        }
        self.IsRat = false
        TweenService:Create(Sounds.LobbyMusic, TweenInfo.new(0.25), {Volume = 0.3}):Play()
        TweenService:Create(Sounds.MatchMusic, TweenInfo.new(0.25), {Volume = 0}):Play()
    end)

    CharacterService.Sizes:Observe(function(PlayerSizes: {["Player"]: number})
        for _,Player in (Players:GetPlayers()) do
            task.spawn(function()
                local Char = Player.Character or Player.CharacterAdded:Wait()
                if PlayerSizes[Player.Name] then
                    if Player == Players.LocalPlayer then
                        Char:ScaleTo(Sizing(PlayerSizes[Player.Name]))
                    else
                        local Comp = EdibleRat:FromInstance(Char)
                        Scale(Char.Cylinder, Sizing(PlayerSizes[Player.Name]))
                        Comp:UpdateSize(PlayerSizes[Player.Name])
                    end
                --[[else
                    Char:ScaleTo(1)]]
                end
            end)
        end
    end)
end

return CharacterController