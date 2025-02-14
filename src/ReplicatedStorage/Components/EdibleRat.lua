local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local Packages = ReplicatedStorage.Packages
local Component = require(Packages.component)
local Knit = require(Packages.knit)
local Trove = require(Packages.trove)
local Roact = require(Packages.roact)

local Create = Roact.createElement

local SizeTxt = require(ReplicatedStorage.Client.UI.SizeTxt)

local Edible = Component.new { Tag = "EdibleRat" }

function Edible:Construct()
    self._trove = Trove.new()

    CharacterService = Knit.GetService("CharacterService")

    self.HumanoidRootPart = self.Instance:WaitForChild("HumanoidRootPart")

    self.Eaten = false
    self.Size = 1
end

function Edible:Start()
    local Char = Players.LocalPlayer.Character or Players.LocalPlayer.CharacterAdded:Wait()
    if self.Instance == Players.LocalPlayer.Character then return end
    if self.Instance.Name == Players.LocalPlayer.Name then return end
    self.ui = Create(SizeTxt, {
        Size = self.Size,
        Adornee = self.Instance.Cylinder,
        PlayerSize = 1,
        PlayerName = self.Instance.Name
    })

    self.mounted = Roact.mount(self.ui, Players.LocalPlayer:WaitForChild("PlayerGui"))
    
    self._trove:Add(CharacterService.Size:Observe(function(Size)
        Roact.update(self.mounted, Create(SizeTxt, {
            Size = self.Size,
            Adornee = self.Instance.Cylinder,
            PlayerSize = Size,
            PlayerName = self.Instance.Name
        }))
    end))

    self._trove:Add(function()
        Roact.unmount(self.mounted)
    end)

    self._trove:Connect(self.Instance.Cylinder.Touched, function(BodyPart: BasePart)
        if not BodyPart:IsDescendantOf(Players.LocalPlayer.Character) then return end
        if self.Eaten then return end
        self.Eaten = true
        CharacterService:EatRat(self.Instance):andThen(function(Result)
            if Result then
                self.Eaten = true
                SoundService.EatSound:Play()
            else
                self.Eaten = false
            end
        end)
    end)
end

function Edible:UpdateSize(newSize: number, mySize: number)
    self.Size = newSize
    Roact.update(self.mounted, Create(SizeTxt, {
        Size = newSize,
        Adornee = self.Instance.Cylinder,
        PlayerSize = mySize
    }))
end

function Edible:Stop()
    self._trove:Destroy()
end

return Edible