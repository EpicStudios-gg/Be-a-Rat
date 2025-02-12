local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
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

local Component = Roact.Component:extend("DeathScreen")

Component.defaultProps = {
    YourSize = 10,
    TheirSize = 20,
    TheirPlayerId = 6143375,
}

function Component:init(props)
  self.DeathBarRef = Ref()
  self:setState({
    SecondsLeft = 7,
  })
  self.Controls = require(Players.LocalPlayer.PlayerScripts.PlayerModule):GetControls()
end

function Component:didMount()
  self.Controls:Disable()
  task.delay(0.1, function()
    for i = 7, 0, -0.1 do
      self:setState({
        SecondsLeft = i
      })
      task.wait(0.1)
    end
    self.props.Unmount()
  end)
end

function Component:willUnmount()
  self.Controls:Enable()
end

function Component:willUpdate(nextProps, nextState)
  if not self.DeathBarRef:getValue().Parent then return end
  self.DeathBarRef:getValue():TweenSize(UDim2.fromScale(nextState.SecondsLeft/7, 0.9), Enum.EasingDirection.Out, Enum.EasingStyle.Sine, 0.1, true)

end

function Component:render()
  local userId = self.props.MostRecentKiller.UserId
  local thumbType = Enum.ThumbnailType.HeadShot
  local thumbSize = Enum.ThumbnailSize.Size420x420
  local content, isReady = Players:GetUserThumbnailAsync(userId, thumbType, thumbSize)


  return Create("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    BackgroundColor3 = Color3.fromRGB(0, 0, 0),
    BackgroundTransparency = 0.45,
    BorderColor3 = Color3.fromRGB(0, 0, 0),
    BorderSizePixel = 0,
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromScale(0.5, 0.5),
  }, {
    UIStroke = Create("UIStroke", {
      Thickness = 2.5,
    }),
  
    UICorner = Create("UICorner", {
      CornerRadius = UDim.new(0.05, 0),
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
      UIStroke1 = Create("UIStroke", {
        Thickness = 2.5,
      }),
  
      UIGradient = Create("UIGradient", {
        Color = ColorSequence.new({
          ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 111, 113)),
          ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 4)),
        }),
        Rotation = 90,
      }),
  
      UICorner1 = Create("UICorner", {
        CornerRadius = UDim.new(0.1, 0),
      }),
  
      TextLabel = Create("TextLabel", {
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
        UIStroke2 = Create("UIStroke", {
          Thickness = 2.5,
        }),
      }),
    }),
  
    Title = Create("Frame", {
      AnchorPoint = Vector2.new(0, 0.5),
      BackgroundColor3 = Color3.fromRGB(255, 255, 255),
      BorderColor3 = Color3.fromRGB(0, 0, 0),
      BorderSizePixel = 0,
      Position = UDim2.fromScale(-0.025, 0),
      Size = UDim2.fromScale(0.6, 0.2),
      SizeConstraint = Enum.SizeConstraint.RelativeYY,
    }, {
      UIStroke3 = Create("UIStroke", {
        Thickness = 2.5,
      }),
  
      UIGradient1 = Create("UIGradient", {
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
        Text = "YOU DIED",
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
    }),
  
    Products = Create("Frame", {
      AnchorPoint = Vector2.new(0.5, 0),
      BackgroundColor3 = Color3.fromRGB(255, 255, 255),
      BackgroundTransparency = 1,
      BorderColor3 = Color3.fromRGB(0, 0, 0),
      BorderSizePixel = 0,
      Position = UDim2.fromScale(0.5, 0.65),
      Size = UDim2.fromScale(0.6, 0.3),
    }, {
      UIGridLayout = Create("UIGridLayout", {
        CellPadding = UDim2.fromScale(0.05, 0.1),
        CellSize = UDim2.fromScale(0.4, 0.4),
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = Enum.VerticalAlignment.Center,
      }),
  
      RespawnX2 = Create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        LayoutOrder = 1,
        Position = UDim2.fromScale(-0.025, 0),
        Size = UDim2.fromScale(0.23, 1),
      }, {
        UIStroke5 = Create("UIStroke", {
          Thickness = 2.5,
        }),
  
        UIGradient2 = Create("UIGradient", {
          Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(179, 255, 65)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 255, 57)),
          }),
          Rotation = 90,
        }),
  
        UICorner3 = Create("UICorner", {
          CornerRadius = UDim.new(0.1, 0),
        }),
  
        Desc = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = "Respawn with x2 Size",
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextSize = 14,
          TextWrapped = true,
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.05, 0.6),
          Size = UDim2.fromScale(0.571, 0.3),
        }, {
          UIStroke6 = Create("UIStroke", {
            Thickness = 2,
          }),
        }),
  
        Price = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = "99",
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextSize = 27,
          TextWrapped = true,
          BackgroundColor3 = Color3.fromRGB(0, 0, 0),
          BackgroundTransparency = 0.3,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.7, 0),
          Size = UDim2.fromScale(0.3, 1),
        }, {
          UIStroke7 = Create("UIStroke", {
            Thickness = 2.5,
          }),
  
          UICorner4 = Create("UICorner", {
            CornerRadius = UDim.new(0.1, 0),
          }),
        }),
  
        Title1 = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = "RESPAWN X2",
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextSize = 14,
          TextWrapped = true,
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.05, 0.1),
          Size = UDim2.fromScale(0.571, 0.5),
        }, {
          UIStroke8 = Create("UIStroke", {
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
          ZIndex = 3,
          [Roact.Event.Activated] = function()
            MarketplaceService:PromptProductPurchase(Players.LocalPlayer, 2669019055)
          end,
        }),
      }),
  
      RevengeSteal = Create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        LayoutOrder = 2,
        Position = UDim2.fromScale(-0.025, 0),
        Size = UDim2.fromScale(0.23, 1),
      }, {
        UIStroke9 = Create("UIStroke", {
          Thickness = 2.5,
        }),
  
        UICorner5 = Create("UICorner", {
          CornerRadius = UDim.new(0.1, 0),
        }),
  
        UIGradient3 = Create("UIGradient", {
          Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 111, 113)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 4)),
          }),
          Rotation = 90,
        }),
  
        Desc1 = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = "Kill and get size",
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextSize = 14,
          TextWrapped = true,
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.05, 0.6),
          Size = UDim2.fromScale(0.571, 0.3),
        }, {
          UIStroke10 = Create("UIStroke", {
            Thickness = 2,
          }),
        }),
  
        Title2 = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = "REVENGE & STEAL",
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextSize = 14,
          TextWrapped = true,
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.05, 0.1),
          Size = UDim2.fromScale(0.571, 0.5),
        }, {
          UIStroke11 = Create("UIStroke", {
            Thickness = 2.5,
          }),
        }),
  
        Price1 = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = "199",
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextSize = 27,
          TextWrapped = true,
          BackgroundColor3 = Color3.fromRGB(0, 0, 0),
          BackgroundTransparency = 0.3,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.7, 0),
          Size = UDim2.fromScale(0.3, 1),
        }, {
          UIStroke12 = Create("UIStroke", {
            Thickness = 2.5,
          }),
  
          UICorner6 = Create("UICorner", {
            CornerRadius = UDim.new(0.1, 0),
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
          ZIndex = 3,
          [Roact.Event.Activated] = function()
            MarketplaceService:PromptProductPurchase(Players.LocalPlayer, 2669019320)
          end,

        }),
      }),
  
      Respawn = Create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        LayoutOrder = 3,
        Position = UDim2.fromScale(-0.025, 0),
        Size = UDim2.fromScale(0.23, 1),
      }, {
        UIStroke13 = Create("UIStroke", {
          Thickness = 2.5,
        }),
  
        UIGradient4 = Create("UIGradient", {
          Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(179, 255, 65)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 255, 57)),
          }),
          Rotation = 90,
        }),
  
        UICorner7 = Create("UICorner", {
          CornerRadius = UDim.new(0.1, 0),
        }),
  
        Title3 = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = "RESPAWN",
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextSize = 14,
          TextWrapped = true,
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.05, 0.1),
          Size = UDim2.fromScale(0.571, 0.5),
        }, {
          UIStroke14 = Create("UIStroke", {
            Thickness = 2.5,
          }),
        }),
  
        Desc2 = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = "Respawn with your size",
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextSize = 14,
          TextWrapped = true,
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.05, 0.6),
          Size = UDim2.fromScale(0.571, 0.3),
        }, {
          UIStroke15 = Create("UIStroke", {
            Thickness = 2,
          }),
        }),
  
        Price2 = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = "49",
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextSize = 27,
          TextWrapped = true,
          BackgroundColor3 = Color3.fromRGB(0, 0, 0),
          BackgroundTransparency = 0.3,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.7, 0),
          Size = UDim2.fromScale(0.3, 1),
        }, {
          UIStroke16 = Create("UIStroke", {
            Thickness = 2.5,
          }),
  
          UICorner8 = Create("UICorner", {
            CornerRadius = UDim.new(0.1, 0),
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
          ZIndex = 3,
          [Roact.Event.Activated] = function()
            MarketplaceService:PromptProductPurchase(Players.LocalPlayer, 2669019130)
          end,
        }),
      }),
  
      Revenge = Create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        LayoutOrder = 4,
        Position = UDim2.fromScale(-0.025, 0),
        Size = UDim2.fromScale(0.23, 1),
      }, {
        UIStroke17 = Create("UIStroke", {
          Thickness = 2.5,
        }),
  
        UICorner9 = Create("UICorner", {
          CornerRadius = UDim.new(0.1, 0),
        }),
  
        UIGradient5 = Create("UIGradient", {
          Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 111, 113)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 4)),
          }),
          Rotation = 90,
        }),
  
        Desc3 = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = "Kill",
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextSize = 14,
          TextWrapped = true,
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.05, 0.6),
          Size = UDim2.fromScale(0.571, 0.3),
        }, {
          UIStroke18 = Create("UIStroke", {
            Thickness = 2,
          }),
        }),
  
        Title4 = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = "REVENGE",
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextSize = 14,
          TextWrapped = true,
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.05, 0.1),
          Size = UDim2.fromScale(0.571, 0.5),
        }, {
          UIStroke19 = Create("UIStroke", {
            Thickness = 2.5,
          }),
        }),
  
        Price3 = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = "49",
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextSize = 27,
          TextWrapped = true,
          BackgroundColor3 = Color3.fromRGB(0, 0, 0),
          BackgroundTransparency = 0.3,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.7, 0),
          Size = UDim2.fromScale(0.3, 1),
        }, {
          UIStroke20 = Create("UIStroke", {
            Thickness = 2.5,
          }),
  
          UICorner10 = Create("UICorner", {
            CornerRadius = UDim.new(0.1, 0),
          }),
        }),
  
        Button3 = Create("TextButton", {
          FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json"),
          Text = "",
          TextColor3 = Color3.fromRGB(0, 0, 0),
          TextSize = 14,
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Size = UDim2.fromScale(1, 1),
          ZIndex = 3,
          [Roact.Event.Activated] = function()
            MarketplaceService:PromptProductPurchase(Players.LocalPlayer, 2669019223)
          end,
        }),
      }),
    }),
  
    SecondsLeftBar = Create("Frame", {
      AnchorPoint = Vector2.new(0.5, 0),
      BackgroundColor3 = Color3.fromRGB(53, 53, 53),
      BorderColor3 = Color3.fromRGB(0, 0, 0),
      BorderSizePixel = 0,
      Position = UDim2.fromScale(0.5, 0.55),
      Size = UDim2.fromScale(0.9, 0.075),
    }, {
      UICorner11 = Create("UICorner", {
        CornerRadius = UDim.new(1, 0),
      }),
  
      Filler = Create("Frame", {
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.0075, 0.05),
        Size = UDim2.fromScale(self.state.SecondsLeft/7, 0.9),
        [Roact.Ref] = self.DeathBarRef,
      }, {
        UICorner12 = Create("UICorner", {
          CornerRadius = UDim.new(1, 0),
        }),
  
        UIGradient6 = Create("UIGradient", {
          Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 111, 113)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 4)),
          }),
          Rotation = 90,
        }),
      }),
  
      SecondsLeft = Create("TextLabel", {
        FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
        Text = `{math.floor(self.state.SecondsLeft*100)/100} Seconds Left`,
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
        ZIndex = 3,
      }, {
        UIStroke21 = Create("UIStroke", {
          Thickness = 2.5,
        }),
      }),
    }),
  
    Killer = Create("Frame", {
      AnchorPoint = Vector2.new(0.5, 0),
      BackgroundColor3 = Color3.fromRGB(255, 255, 255),
      BackgroundTransparency = 1,
      BorderColor3 = Color3.fromRGB(0, 0, 0),
      BorderSizePixel = 0,
      Position = UDim2.fromScale(0.5, 0.15),
      Size = UDim2.fromScale(0.8, 0.375),
    }, {
      ImageLabel = Create("ImageLabel", {
        Image = content,
        ScaleType = Enum.ScaleType.Fit,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        LayoutOrder = -1,
        Size = UDim2.fromScale(0.3, 1),
      }),
  
      UIListLayout = Create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
      }),
  
      Sizing = Create("Frame", {
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        Size = UDim2.fromScale(0.3, 1),
      }, {
        UIListLayout1 = Create("UIListLayout", {
          HorizontalAlignment = Enum.HorizontalAlignment.Center,
          SortOrder = Enum.SortOrder.LayoutOrder,
        }),
  
        Size = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = "THEIR SIZE:",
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
          Size = UDim2.fromScale(0.8, 0.2),
        }, {
          UIStroke22 = Create("UIStroke", {
            Thickness = 2.5,
          }),
        }),
  
        Size1 = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = "YOUR SIZE:",
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextSize = 14,
          TextWrapped = true,
          AnchorPoint = Vector2.new(0.5, 0.5),
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          LayoutOrder = 2,
          Position = UDim2.fromScale(0.5, 0.5),
          Size = UDim2.fromScale(0.8, 0.2),
        }, {
          UIStroke23 = Create("UIStroke", {
            Thickness = 2.5,
          }),
        }),
  
        TheirSize = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = self.props.TheirSize,
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextSize = 14,
          TextWrapped = true,
          AnchorPoint = Vector2.new(0.5, 0.5),
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          LayoutOrder = 1,
          Position = UDim2.fromScale(0.5, 0.5),
          Size = UDim2.fromScale(0.8, 0.3),
        }, {
          UIStroke24 = Create("UIStroke", {
            Thickness = 2.5,
          }),
  
          UIGradient7 = Create("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 111, 113)),
              ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 4)),
            }),
            Rotation = 90,
          }),
        }),
  
        YourSize = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = self.props.YourSize,
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextSize = 14,
          TextWrapped = true,
          AnchorPoint = Vector2.new(0.5, 0.5),
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          LayoutOrder = 4,
          Position = UDim2.fromScale(0.5, 0.5),
          Size = UDim2.fromScale(0.8, 0.3),
        }, {
          UIStroke25 = Create("UIStroke", {
            Thickness = 2.5,
          }),
  
          UIGradient8 = Create("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, Color3.fromRGB(117, 255, 117)),
              ColorSequenceKeypoint.new(1, Color3.fromRGB(7, 255, 3)),
            }),
            Rotation = 90,
          }),
        }),
      }),
    }),
  })
end

return Component