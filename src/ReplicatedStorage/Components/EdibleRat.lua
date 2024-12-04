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
end

function Edible:Start()

end

function Edible:Stop()
    self._trove:Destroy()
end

return Edible