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

    local Size = if newFood:IsA("BasePart") then newFood.Size.Y else newFood:GetExtentsSize().Y

    newFood:PivotTo(CFrame.new(self.Instance:GetPivot().Position + Vector3.new(0, Size/3, 0)))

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