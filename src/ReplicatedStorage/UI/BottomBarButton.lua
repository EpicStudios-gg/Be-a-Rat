local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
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

local Component = Roact.PureComponent:extend("BottomBarButton")

Component.defaultProps = {
    ButtonGradient = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(17, 255, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(101, 255, 66)),
    }),
    Text = "PLAY",
    Size = UDim2.fromScale(0.33, 0.45),
    Callback = function()
        warn(`ROACT BUTTON: {Component.defaultProps.Text} has no attached callback.`)
        Sounds.Click:Play()
    end,
    LayoutOrder = 1,
    Visible = true,
}

function Component:init(props)
  self.ButtonRef = Ref()
end

function Component:didMount()

end

function Component:willUnmount()

end

function Component:willUpdate(nextProps, nextState)

end

function Component:render()
    return Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        LayoutOrder = self.props.LayoutOrder,
        Position = UDim2.fromScale(0.5, -0.05),
        Size = self.props.Size,
        [Roact.Ref] = self.ButtonRef,
        Visible = self.props.Visible,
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
          Size = UDim2.fromScale(0.6, 0.6),
        }, {
          UIStroke1 = Create("UIStroke", {
            Thickness = 3,
          }),
        }),
      
        UIGradient = Create("UIGradient", {
          Color = self.props.ButtonGradient,
          Rotation = 90,
        }),

        Qty = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = self.props.Available,
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextXAlignment = Enum.TextXAlignment.Left,
          TextSize = 14,
          TextWrapped = true,
          Visible = self.props.Available ~= nil,
          AnchorPoint = Vector2.new(0, 0),
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.025, 0.45),
          Size = UDim2.fromScale(0.1, 0.5),
        }, {
          UIStroke1 = Create("UIStroke", {
            Thickness = 3,
          }),
        }),
        Price = Create("Frame", {
          Size = UDim2.fromScale(0.5, 0.35),
          Position = UDim2.fromScale(0.55, -0.1),
          AnchorPoint = Vector2.new(0.5, 0),
          BackgroundTransparency = 1,
          Visible = if self.props.Price then true else false
        }, {
          Img = Create("ImageLabel", {
            Image = "rbxassetid://122277774979051",
            BackgroundTransparency = 1,
            ScaleType = Enum.ScaleType.Fit,
            Size = UDim2.fromScale(0.3, 1),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.2, 0),
          }),
          Text = Create("TextLabel", {
            Size = UDim2.fromScale(0.6, 1),
            FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            BackgroundTransparency = 1,
            TextColor3 = Color3.fromRGB(255, 255, 255),
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.fromScale(0.8, 0),
            Text = self.props.Price,
            TextScaled = true,
            TextXAlignment = Enum.TextXAlignment.Left,
          }, {
            Stroke = Create("UIStroke", {
              Thickness = 2,
            })
          })
        }),


        ActivationButton = Create("TextButton", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Text = "",
            ZIndex = 5,
            [Roact.Event.Activated] = self.props.Callback,
            [Roact.Event.MouseEnter] = function()
              TweenService:Create(self.ButtonRef:getValue(), TweenInfo.new(0.25), {
                Size = UDim2.fromScale(self.props.Size.X.Scale*0.8, self.props.Size.Y.Scale*0.8)
              }):Play()
            end,
            [Roact.Event.MouseLeave] = function()
              TweenService:Create(self.ButtonRef:getValue(), TweenInfo.new(0.25), {
                Size = self.props.Size}):Play()
            end,
        })
      })
end

return Component