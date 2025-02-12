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

local Edible = Component.new { Tag = "Food" }

function Edible:Construct()
    self._trove = Trove.new()

    CharacterService = Knit.GetService("CharacterService")

    self.Part = Instance.new("Part")
    self.Part.Parent = self.Instance
    self.Part.Transparency = 1
    self.Part.CanCollide = false
    self.Part.Anchored = true
    self.Part.CFrame = self.Instance:GetPivot()
    self._trove:Add(self.Part)
    if self.Instance:IsA("Model") then
        self._trove:Connect(self.Instance.ChildAdded, function()
            self.Part.Size = if self.Instance:IsA("Model") then self.Instance:GetExtentsSize() else self.Instance.Size
        end)
    end

    self.Eaten = false
end

function Edible:Start()
    self.ui = Create(SizeTxt, {
        Size = self.Instance:GetAttribute("Size"),
        Adornee = self.Instance,
        PlayerSize = 1,
        Shield = self.Instance:GetAttribute("Shield")
    })
    local Shield = self.Instance:GetAttribute("Shield")
    
    self.Part.Size = if self.Instance:IsA("Model") then self.Instance:GetExtentsSize() else self.Instance.Size

    self.mounted = Roact.mount(self.ui, Players.LocalPlayer:WaitForChild("PlayerGui"))

    self._trove:Add(CharacterService.Size:Observe(function(Size)
        Roact.update(self.mounted, Create(SizeTxt, {
            Size = self.Instance:GetAttribute("Size"),
            Adornee = self.Instance,
            PlayerSize = Size,
            Shield = self.Instance:GetAttribute("Shield")
        }))
    end))
    self._trove:Add(function()
        Roact.unmount(self.mounted)
    end)
    self._trove:Connect(self.Part.Touched, function(BodyPart: BasePart)
        if not BodyPart:IsDescendantOf(Players.LocalPlayer.Character) then return end
        if self.Eaten then return end
        local Location = self.Instance:GetPivot()
        CharacterService:EatFood(self.Instance):andThen(function(Result)
            if Result then
                self.Eaten = true
                SoundService.EatSound:Play()
                if Shield then
                    SoundService.Shield:Play()
                end
                workspace.Terrain.Attachment.CFrame = Location
                workspace.Terrain.Attachment.ParticleEmitter:Emit(10)
            end
        end)
    end)
end

function Edible:Stop()
    self._trove:Destroy()
end

return Edible