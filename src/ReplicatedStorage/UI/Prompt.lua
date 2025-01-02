local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)

local Create = Roact.createElement
local Ref = Roact.createRef

local Prompt = Roact.Component:extend("Prompt")

Prompt.defaultProps = {
    Message = "Are you sure you want to buy X for X?",
    YesCallback = function()

    end,
    NoCallback = function()

    end,
    CloseCallback = function()

    end,
}

function Prompt:init(props)

end

function Prompt:didMount()

end

function Prompt:render()
    return Create("ScreenGui", {
        ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
      }, {
        Frame = Create("Frame", {
          AnchorPoint = Vector2.new(0.5, 0.5),
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.5, 0.45),
          Size = UDim2.fromScale(0.4, 0.4),
        }, {
          UIStroke = Create("UIStroke", {
            Thickness = 2.5,
          }),
      
          UIGradient = Create("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, Color3.fromRGB(207, 251, 255)),
              ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
            }),
            Rotation = 90,
          }),
      
          UICorner = Create("UICorner", {
            CornerRadius = UDim.new(0.05, 0),
          }),
      
          Title = Create("Frame", {
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            BorderSizePixel = 0,
            Position = UDim2.fromScale(-0.025, 0),
            Size = UDim2.fromScale(0.5, 0.2),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
          }, {
            UIStroke1 = Create("UIStroke", {
              Thickness = 2.5,
            }),
      
            UIGradient1 = Create("UIGradient", {
              Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 137, 139)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 4)),
              }),
              Rotation = 90,
            }),
      
            UICorner1 = Create("UICorner", {
              CornerRadius = UDim.new(0.1, 0),
            }),
      
            TextLabel = Create("TextLabel", {
              FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
              Text = "HEY",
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
              UIStroke2 = Create("UIStroke", {
                Thickness = 2.5,
              }),
            }),
          }),
      
          Close = Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            BorderSizePixel = 0,
            Position = UDim2.fromScale(1, 0),
            Size = UDim2.fromScale(0.2, 0.2),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
          }, {
            UIStroke3 = Create("UIStroke", {
              Thickness = 2.5,
            }),
      
            UIGradient2 = Create("UIGradient", {
              Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 111, 113)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 4)),
              }),
              Rotation = 90,
            }),
      
            UICorner2 = Create("UICorner", {
              CornerRadius = UDim.new(0.1, 0),
            }),
      
            TextLabel1 = Create("TextLabel", {
              FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
              Text = "X",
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
              UIStroke4 = Create("UIStroke", {
                Thickness = 2.5,
              }),
            }),
      
            Button = Create("TextButton", {
              FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json"),
              Text = "",
              TextColor3 = Color3.fromRGB(0, 0, 0),
              TextSize = 14,
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BackgroundTransparency = 1,
              BorderColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Size = UDim2.fromScale(1, 1),
              ZIndex = 5,
              [Roact.Event.Activated] = self.props.CloseCallback
            }),
          }),
      
          Inner = Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = 1,
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.5, 0.15),
            Size = UDim2.fromScale(0.9, 0.8),
          }, {
            Yes = Create("Frame", {
              AnchorPoint = Vector2.new(0.5, 0),
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BorderColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Position = UDim2.fromScale(0.65, 0.7),
              Size = UDim2.fromScale(0.23, 0.25),
            }, {
              UIStroke5 = Create("UIStroke", {
                Thickness = 2.5,
              }),
      
              UIGradient3 = Create("UIGradient", {
                Color = ColorSequence.new({
                  ColorSequenceKeypoint.new(0, Color3.fromRGB(9, 240, 17)),
                  ColorSequenceKeypoint.new(1, Color3.fromRGB(19, 179, 8)),
                }),
                Rotation = 90,
              }),
      
              UICorner3 = Create("UICorner", {
                CornerRadius = UDim.new(0.1, 0),
              }),
      
              TextLabel2 = Create("TextLabel", {
                FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
                Text = "YES",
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
                UIStroke6 = Create("UIStroke", {
                  Thickness = 2.5,
                }),
              }),
      
              Button1 = Create("TextButton", {
                FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json"),
                Text = "",
                TextColor3 = Color3.fromRGB(0, 0, 0),
                TextSize = 14,
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                BackgroundTransparency = 1,
                BorderColor3 = Color3.fromRGB(0, 0, 0),
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                ZIndex = 5,
                [Roact.Event.Activated] = self.props.YesCallback,
              }),
            }),
      
            No = Create("Frame", {
              AnchorPoint = Vector2.new(0.5, 0),
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BorderColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Position = UDim2.fromScale(0.35, 0.7),
              Size = UDim2.fromScale(0.23, 0.25),
            }, {
              UIStroke7 = Create("UIStroke", {
                Thickness = 2.5,
              }),
      
              UIGradient4 = Create("UIGradient", {
                Color = ColorSequence.new({
                  ColorSequenceKeypoint.new(0, Color3.fromRGB(234, 58, 42)),
                  ColorSequenceKeypoint.new(1, Color3.fromRGB(185, 33, 24)),
                }),
                Rotation = 90,
              }),
      
              UICorner4 = Create("UICorner", {
                CornerRadius = UDim.new(0.1, 0),
              }),
      
              TextLabel3 = Create("TextLabel", {
                FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
                Text = "NO",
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
                UIStroke8 = Create("UIStroke", {
                  Thickness = 2.5,
                }),
              }),
      
              Button2 = Create("TextButton", {
                FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json"),
                Text = "",
                TextColor3 = Color3.fromRGB(0, 0, 0),
                TextSize = 14,
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                BackgroundTransparency = 1,
                BorderColor3 = Color3.fromRGB(0, 0, 0),
                BorderSizePixel = 0,
                Size = UDim2.fromScale(1, 1),
                ZIndex = 5,
                [Roact.Event.Activated] = self.props.NoCallback,
              }),
            }),
      
            Message = Create("TextLabel", {
              FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
              Text = self.props.Message,
              TextColor3 = Color3.fromRGB(255, 255, 255),
              TextScaled = true,
              TextSize = 14,
              TextWrapped = true,
              AnchorPoint = Vector2.new(0.5, 0),
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BackgroundTransparency = 1,
              BorderColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Position = UDim2.fromScale(0.5, 0.05),
              Size = UDim2.fromScale(0.8, 0.5),
            }, {
              UIStroke9 = Create("UIStroke", {
                Thickness = 2.5,
              }),
            }),
          }),
        }),
      })
end

return Prompt