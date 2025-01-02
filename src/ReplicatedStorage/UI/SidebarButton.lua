local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Roact = require(Packages.roact)
local Hooks = require(Packages["roact-hooks"])
local Spring = require(Packages["roact-spring"])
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
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BorderColor3 = Color3.fromRGB(0, 0, 0),
    BorderSizePixel = 0,
    Size = UDim2.fromScale(1, 0.125),
    LayoutOrder = self.props.LayoutOrder,
  }, {
    UICorner = Create("UICorner", {
      CornerRadius = UDim.new(0.1, 0),
    }),
  
    UIStroke = Create("UIStroke", {
      Thickness = 3,
    }),
  
    Title = Create("TextLabel", {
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
      Size = UDim2.fromScale(0.7, 0.8),
    }, {
      UIStroke1 = Create("UIStroke", {
        Thickness = 3,
      }),
    }),
  
    UIGradient = Create("UIGradient", {
      Color = self.props.ButtonGradient,
      Rotation = 90,
    }),

    ActivationButton = Create("TextButton", {
      ZIndex = 5,
      Text = "",
      Size = UDim2.fromScale(1, 1),
      BackgroundTransparency = 1,
      [Roact.Event.Activated] = self.props.Callback,
      [Roact.Event.MouseEnter] = function()
        Sounds.Hover:Play()
      end,
    })
  })
end

return Component