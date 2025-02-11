local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Roact = require(Packages.roact)

local Shop = require(ReplicatedStorage.Client.Rodux.Shop)

--> Roact Methods
local Create = Roact.createElement
local Ref = Roact.createRef
local Binding = Roact.createBinding
local Fragment = Roact.createFragment
local Context = Roact.createContext

local Component = Roact.PureComponent:extend("CurrencySidebar")

Component.defaultProps = {
    ButtonGradient = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(17, 255, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(101, 255, 66)),
    }),
    Currency = "0",
    Image = "rbxasset://textures/ui/GuiImagePlaceholder.png",
    Callback = function()
        warn(`ROACT CURRENCY BUTTON has no attached callback.`)
    end,
    LayoutOrder = 1,
}

function Component:init(props)
  self.imageRef = Ref()
end

function Component:didMount()
  TweenService:Create(self.imageRef:getValue(), TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true, 0), {
    Rotation = 7
  }):Play()
end

function Component:willUnmount()

end

function Component:willUpdate(nextProps, nextState)

end

function Component:render()
  return Create("Frame", {
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 1,
    BorderColor3 = Color3.fromRGB(0, 0, 0),
    BorderSizePixel = 0,
    Size = UDim2.fromScale(1, 0.125),
    LayoutOrder = self.props.LayoutOrder,
  }, {
    Title = Create("TextLabel", {
      FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
      Text = self.props.Currency,
      TextColor3 = Color3.fromRGB(255, 255, 255),
      TextScaled = true,
      TextSize = 14,
      TextWrapped = true,
      TextXAlignment = Enum.TextXAlignment.Left,
      AnchorPoint = Vector2.new(0, 0.5),
      BackgroundColor3 = Color3.fromRGB(255, 255, 255),
      BackgroundTransparency = 1,
      BorderColor3 = Color3.fromRGB(0, 0, 0),
      BorderSizePixel = 0,
      Position = UDim2.fromScale(0.25, 0.5),
      Size = UDim2.fromScale(0.5, 0.8),
    }, {
      UIStroke = Create("UIStroke", {
        Thickness = 3,
      }),
    }),
  
    BuyCurrency = Create("Frame", {
      BackgroundColor3 = Color3.fromRGB(255, 255, 255),
      BorderColor3 = Color3.fromRGB(0, 0, 0),
      BorderSizePixel = 0,
      LayoutOrder = 5,
      Position = UDim2.fromScale(0.8, 0),
      Size = UDim2.fromScale(1, 1),
      SizeConstraint = Enum.SizeConstraint.RelativeYY,
    }, {
      UICorner = Create("UICorner", {
        CornerRadius = UDim.new(0.1, 0),
      }),
  
      UIStroke1 = Create("UIStroke", {
        Thickness = 3,
      }),
  
      Title1 = Create("TextLabel", {
        FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
        Text = "+",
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
        Size = UDim2.fromScale(1, 1),
      }, {
        UIStroke2 = Create("UIStroke", {
          Thickness = 3,
        }),
      }),
  
      UIGradient = Create("UIGradient", {
        Color = self.props.ButtonGradient,
        Rotation = 90,
      }),

      ActivationButton = Create("TextButton", {
        Size = UDim2.fromScale(1, 1),
        Text = "",
        BackgroundTransparency = 1,
        ZIndex = 5,
        [Roact.Event.Activated] = self.props.Callback
      })
    }),
  
    ImageLabel = Create("ImageLabel", {
      Image = self.props.Image,
      BackgroundColor3 = Color3.fromRGB(255, 255, 255),
      BackgroundTransparency = 1,
      BorderColor3 = Color3.fromRGB(0, 0, 0),
      BorderSizePixel = 0,
      Rotation = -7,
      Size = UDim2.fromScale(0.2, 1),
      [Roact.Ref] = self.imageRef
    }),
  })
end

return Component