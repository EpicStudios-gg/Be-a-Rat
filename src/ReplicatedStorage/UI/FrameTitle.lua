local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Roact = require(Packages.roact)
local RoactRodux = require(Packages["roact-rodux"])
local Components = script.Parent
local Rodux = script.Parent.Parent.Rodux

--> Knit Services
local CharacterService = Knit.GetService("CharacterService")

--> Roact Methods
local Create = Roact.createElement
local Ref = Roact.createRef
local Binding = Roact.createBinding
local Fragment = Roact.createFragment
local Context = Roact.createContext

--> Required Frames
local BottomBarButton = require(script.Parent.BottomBarButton)

--> Required Rodux Stores
local HUD = require(Rodux.HUD)

local function Component(props)
    return Create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        Position = UDim2.fromScale(-0.025, 0),
        Size = UDim2.fromScale(0.5, 0.2),
        SizeConstraint = Enum.SizeConstraint.RelativeYY,
      }, {
        Create("UIStroke", {
          Thickness = 2.5,
        }),
      
        Create("UIGradient", {
          Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 213, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(52, 150, 255)),
          }),
          Rotation = 90,
        }),
      
        Create("UICorner", {
          CornerRadius = UDim.new(0.1, 0),
        }),
      
        Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = props.Title,
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextSize = 14,
          TextWrapped = true,
          AnchorPoint = Vector2.new(0.5, 0.5),
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.5, 0.5),
          Size = UDim2.fromScale(0.8, 0.8),
        }, {
          Create("UIStroke", {
            Thickness = 2.5,
          }),
        }),
      })
end

return Component