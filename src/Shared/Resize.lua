local ReplicatedStorage = game:GetService("ReplicatedStorage")
local function ScaleRecursively(ScaleModel: Part, Scale: number)
    local ReplicaModel = ReplicatedStorage.Assets.RatRig
    -- Scale the part size with precise rounding
    ScaleModel.Size = Vector3.new(
        math.round(ReplicaModel.Cylinder.Size.X * Scale * 1000) / 1000,
        math.round(ReplicaModel.Cylinder.Size.Y * Scale * 1000) / 1000,
        math.round(ReplicaModel.Cylinder.Size.Z * Scale * 1000) / 1000
    )
    ScaleModel.Parent.HumanoidRootPart.Size = Vector3.new(
        math.round(ReplicaModel.HumanoidRootPart.Size.X * Scale * 1000) / 1000,
        math.round(ReplicaModel.HumanoidRootPart.Size.Y * Scale * 1000) / 1000,
        math.round(ReplicaModel.HumanoidRootPart.Size.Z * Scale * 1000) / 1000
    )
    ScaleModel.Parent.HumanoidRootPart.Position = Vector3.new(ScaleModel.Parent.HumanoidRootPart.Position.X, ReplicaModel.HumanoidRootPart.Position.Y, ScaleModel.Parent.HumanoidRootPart.Position.Z) - Vector3.new(0, math.round(Scale * 1000)/1000, 0)

    -- Scale the positions of bones with precise rounding
    for _, bones in ScaleModel:GetDescendants() do
        if not bones:IsA("Bone") then continue end
        local basePosition = ReplicaModel:FindFirstChild(bones.Name, true)
        bones.Position = Vector3.new(
            math.round(basePosition.Position.X * Scale * 1000) / 1000,
            math.round(basePosition.Position.Y * Scale * 1000) / 1000,
            math.round(basePosition.Position.Z * Scale * 1000) / 1000
        )
    end
end

return ScaleRecursively
