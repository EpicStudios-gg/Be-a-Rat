local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Roact = require(Packages.roact)
local RoactRodux = require(Packages["roact-rodux"])

local Sizing = require(ReplicatedStorage.Shared.Sizing)
local Scale = require(ReplicatedStorage.Shared.Resize)

local Rodux = ReplicatedStorage.Client.Rodux
local Sounds = require(ReplicatedStorage.Shared.Sounds)

local HUD = require(Rodux.HUD)
local UI = ReplicatedStorage.Client.UI

--> Roact Methods
local Create = Roact.createElement
local Ref = Roact.createRef
local Binding = Roact.createBinding
local Fragment = Roact.createFragment
local Context = Roact.createContext

local NukeAndStealComp = require(ReplicatedStorage.Client.UI.NukeandSteal)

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
        TweenService:Create(Sounds.MatchMusic, TweenInfo.new(0.25), {Volume = 1}):Play()

        local NukeComp = Create(NukeAndStealComp)

        Roact.mount(NukeComp, Players.LocalPlayer.PlayerGui, "NukeandSteal")
        
    end)

    CharacterService.ResetUI:Connect(function()
        HUD:dispatch{
            type = "Update",
            Sidebar = true,
            BottomBar = true,
            PlayButton = true,
        }
        self.IsRat = false
        TweenService:Create(Sounds.LobbyMusic, TweenInfo.new(0.25), {Volume = 1}):Play()
        TweenService:Create(Sounds.MatchMusic, TweenInfo.new(0.25), {Volume = 0}):Play()
    end)

    CharacterService.Sizes:Observe(function(PlayerSizes: {["Player"]: number})
        for _,Player in (Players:GetPlayers()) do
            task.spawn(function()
                local Char = Player.Character or Player.CharacterAdded:Wait()
                if PlayerSizes[Player.Name] then
                    if Player == Players.LocalPlayer then
                        Char:ScaleTo(Sizing(PlayerSizes[Player.Name]))
                        --Scale(Char.Cylinder, Sizing(PlayerSizes[Player.Name]))
                        Char.Humanoid.WalkSpeed = 55
                    else
                        local Comp = EdibleRat:FromInstance(Char)
                        local Cylinder = Char:FindFirstChild("Cylinder")
                        if Cylinder then 
                            Scale(Char.Cylinder, Sizing(PlayerSizes[Player.Name]))
                            Comp:UpdateSize(PlayerSizes[Player.Name], PlayerSizes[Players.LocalPlayer.Name])
                        end
                    end
                --[[else
                    Char:ScaleTo(1)]]
                end
            end)
        end
    end)

    CharacterService.DeathScreen:Connect(function()
        local Sizes = CharacterService.Sizes:Get()
        local MostRecentKiller = CharacterService.MostRecentKiller:Get()
        local MostRecentSize = CharacterService.MostRecentSize:Get()
        local mounted
        local connection

        local DeathScreen = Create("ScreenGui", {
            ResetOnSpawn = false,
            IgnoreGuiInset = false,
            Name = "DEATH",
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        }, {
            DeathScreen = Create(require(UI.DeathScreen), {
                YourSize = MostRecentSize,
                TheirSize = Sizes[MostRecentKiller.Name],
                MostRecentKiller = MostRecentKiller,
                Unmount = function()
                    Roact.unmount(mounted)
                end,
            })
        })
        connection = CharacterService.ResetCamera:Connect(function()
            Roact.unmount(mounted)
            connection:Disconnect()
        end)
        mounted = Roact.mount(DeathScreen, Players.LocalPlayer.PlayerGui)
    end)
end

return CharacterController