local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Component = require(Packages.component)
local Knit = require(Packages.knit)
local Trove = require(Packages.trove)
local Roact = require(Packages.roact)

local Edible = Component.new { Tag = "Food" }

function Edible:Construct()
    self._trove = Trove.new()

    CharacterService = Knit.GetService("CharacterService")
end

function Edible:Start()
    
end

function Edible:Stop()
    self._trove:Destroy()
end

return Edible