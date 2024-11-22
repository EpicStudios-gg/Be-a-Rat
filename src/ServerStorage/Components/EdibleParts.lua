local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Component = require(Packages.component)
local Knit = require(Packages.knit)
local Trove = require(Packages.trove)

local EdiblePart = Component.new{ Tag = "EdiblePart" }

local Weights =  {}

for _,EdibleFoods in (ReplicatedStorage.Assets.EdibleFoods:GetChildren()) do
    for i = 0, EdibleFoods:GetAttribute("Weight") do
        table.insert(Weights, EdibleFoods)
    end
end

local function SelectRandomFood()
    local RandomNumber = Random.new():NextInteger(1, #Weights)
    return Weights[RandomNumber]:Clone()
end

function EdiblePart:Construct()
    self._trove = Trove.new()
end

function EdiblePart:Start()
    local newFood = SelectRandomFood()
    newFood.Parent = workspace.Edibles
    newFood:PivotTo(self.Instance:GetPivot())

    newFood.Destroying:Once(function()
        task.wait(10)
        self:SetNewFood()
    end)
end

function EdiblePart:SetNewFood()
    local newFood = SelectRandomFood()
    newFood.Parent = workspace.Edibles
    newFood:PivotTo(self.Instance:GetPivot())

    newFood.Destroying:Once(function()
        task.wait(10)
        self:SetNewFood()
    end)
end

function EdiblePart:Stop()
    self._trove:Destroy()
end

return EdiblePart