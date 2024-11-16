local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Roact = require(Packages.roact)
local RoactRodux = require(Packages["roact-rodux"])
local Components = script.Parent

--> Roact Methods
local Create = Roact.createElement
local Ref = Roact.createRef
local Binding = Roact.createBinding
local Fragment = Roact.createFragment
local Context = Roact.createContext

--> Required Frames
local BottomBarButton = require(script.Parent.BottomBarButton)

local function BottomBarFrame(props)
    return Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.5, 0.8),
        Size = UDim2.fromScale(0.5, 0.175),
    }, {
        BottomFrame = Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = 1,
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 0.5),
            Visible = props.BottomBar,
          }, {
            UIListLayout = Create("UIListLayout", {
              Padding = UDim.new(0.025, 0),
              FillDirection = Enum.FillDirection.Horizontal,
              HorizontalAlignment = Enum.HorizontalAlignment.Center,
              SortOrder = Enum.SortOrder.LayoutOrder,
            }),
            X2SizeButton = Create(BottomBarButton, {
                ButtonGradient = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(168, 61, 255)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(119, 0, 255))
                }),
                Text = "X2 SIZE",
                LayoutOrder = 0,
                Size = UDim2.fromScale(0.33, 1)
            }),
            NukeButton = Create(BottomBarButton, {
                ButtonGradient = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 195, 16)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 123, 57))
                }),
                Text = "NUKE",
                LayoutOrder = 1,
                Size = UDim2.fromScale(0.33, 1)
            }),
            ShieldButton = Create(BottomBarButton, {
                ButtonGradient = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(135, 33, 33)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 128, 106))
                }),
                Text = "SHIELD",
                LayoutOrder = 2,
                Size = UDim2.fromScale(0.33, 1)
            }),
        }),
        Play = Create(BottomBarButton, {
            ButtonGradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(17, 255, 0)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(101, 255, 66)),
            }),
            Text = "PLAY",
            Size = UDim2.fromScale(0.33, 0.45),
            Visible = props.PlayButton,
        })
    })
end

BottomBarFrame = RoactRodux.connect(
    function(state, props)
        return {
            PlayButton = state.PlayButton,
            BottomBar = state.BottomBar,
            Sidebar = state.Sidebar
        }
    end,
    function(dispatch)

    end
)(BottomBarFrame)

return BottomBarFrame