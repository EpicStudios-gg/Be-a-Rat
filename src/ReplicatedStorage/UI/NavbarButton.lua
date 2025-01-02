local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Roact = require(Packages.roact)
local Sounds = require(ReplicatedStorage.Shared.Sounds)

--> Roact Methods
local Create = Roact.createElement
local Ref = Roact.createRef
local Binding = Roact.createBinding
local Fragment = Roact.createFragment
local Context = Roact.createContext

local Component = Roact.PureComponent:extend("SidebarButton")

Component.defaultProps = {
    ButtonGradient = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(17, 255, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(101, 255, 66)),
    }),
    Text = "PLAY",
    Callback = function()
        warn(`ROACT BUTTON: {Component.defaultProps.Text} has no attached callback.`)
    end,
    LayoutOrder = 1,
}

function Component:init(props)

end

function Component:didMount()

end

function Component:willUnmount()

end

function Component:willUpdate(nextProps, nextState)

end

function Component:render()
  return Create("Frame", {
    AnchorPoint = Vector2.new(0, 0.5),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BorderColor3 = Color3.fromRGB(0, 0, 0),
    BorderSizePixel = 0,
    Position = UDim2.fromScale(-0.025, 0),
    Size = UDim2.fromScale(0.23, 1),
    LayoutOrder = self.props.LayoutOrder
  }, {
    Create("UIStroke", {
      Thickness = 2.5,
    }),
  
    Create("UIGradient", {
      Color = self.props.ButtonGradient,
      Rotation = 90,
    }),
  
    Create("UICorner", {
      CornerRadius = UDim.new(0.1, 0),
    }),
  
    Create("TextLabel", {
      FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
      Text = self.props.Text,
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
    Create("TextButton", {
      Size = UDim2.fromScale(1, 1),
      BackgroundTransparency = 1,
      Text = "",
      [Roact.Event.Activated] = self.props.Callback,
      [Roact.Event.MouseEnter] = function()
        Sounds.Hover:Play()
      end,
    })
  })
end

return Component