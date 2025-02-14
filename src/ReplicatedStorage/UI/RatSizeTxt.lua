local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)

local Abbrieviate = require(ReplicatedStorage.Shared.Abbrieviate)

local Create = Roact.createElement

local function Component(props)
    local Size = props.Size
    local Adornee = props.Adornee
    local PlayerSize = props.PlayerSize
    local Shield = props.Shield

    return Create('BillboardGui', {
        LightInfluence = 0,
        Size = UDim2.fromScale(5, 5),
        Adornee = Adornee,
        ResetOnSpawn = false,
        StudsOffset = Vector3.new(0, 0, 0),
        AlwaysOnTop = true,
        MaxDistance = 150,
    }, {
        Text = Create('TextLabel', {
            Size = UDim2.fromScale(1, 0.7),
            TextScaled = true,
            Text = if Size then Abbrieviate(Size) else "SHIELD",
            BackgroundTransparency = 1,
            FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            TextColor3 = if Shield then Color3.fromRGB(0, 150, 255) elseif PlayerSize >= Size then Color3.fromRGB(0, 255, 0) else Color3.fromRGB(255, 0, 0)
        }, {
            Stroke = Create('UIStroke', {
                Thickness = 2,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
            })
        }),
        PlayerName = Create('TextLabel', {
            Size = UDim2.fromScale(1, 0.3),
            Position = UDim2.fromScale(0,0.7),
            TextScaled = true,
            Text = `@{props.PlayerName}`,
            BackgroundTransparency = 1,
            FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            TextColor3 = if Shield then Color3.fromRGB(0, 150, 255) elseif PlayerSize >= Size then Color3.fromRGB(0, 255, 0) else Color3.fromRGB(255, 0, 0)
        }, {
            Stroke = Create('UIStroke', {
                Thickness = 2,
                ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
            })
        }),
    })
end

return Component