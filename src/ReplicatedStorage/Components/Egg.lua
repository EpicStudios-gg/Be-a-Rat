local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Trove = require(Packages.trove)
local Component = require(Packages.component)

local Eggs = Component.new{ Tag = "Egg" }

function Eggs:Construct()
    self._trove = Trove.new()

    self.Prompt = Instance.new("ProximityPrompt")
    self.Prompt.ActionText = "Buy" --> Eventually add pricing in.
    self.Prompt.RequiresLineOfSight = false
    self.Prompt.Parent = self.Instance.Parent.Stands:WaitForChild("Rail")

    self._trove:Add(self.Prompt)
end

function Eggs:Start()

end

function Eggs:Stop()
    self._trove:Destroy()
end

return Eggs