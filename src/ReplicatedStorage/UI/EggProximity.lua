local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)

local Eggs = require(ReplicatedStorage.Shared.Eggs)
local RatImage = require(script.Parent.RatImage)

local Create = Roact.createElement
local Ref = Roact.createRef

local Component = Roact.PureComponent:extend("EggProximity")

Component.defaultProps = {
    EggName = "Basic",
    EggPrice = 20,
    AttachedPrompt = nil,
}

function Component:init(props)
    self.billboardRef = Ref()
end

function Component:didMount()
    if self.props.AttachedPrompt then
        self.props.AttachedPrompt.PromptShown:Connect(function()
            TweenService:Create(self.billboardRef:getValue(), TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(12, 20)
            }):Play()
        end)
        self.props.AttachedPrompt.PromptHidden:Connect(function()
            TweenService:Create(self.billboardRef:getValue(), TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                Size = UDim2.fromScale(0, 0)
            }):Play()
        end)
    end
end

function Component:render()
  local ItemsByChances = {}
  local TotalWeight = 0
  local Available = Eggs[self.props.EggName].Weights
  for Index, Egg in pairs (Available) do
    ItemsByChances[Egg.Name] = Egg.Weight
    TotalWeight += Egg.Weight
  end

  local Chances = {}
  Chances["UICorner"] = Create("UICorner", {
    CornerRadius = UDim.new(0.1, 0),
  })

  Chances["GridLayout"] = Create("UIGridLayout", {
    CellPadding = UDim2.fromScale(0.05, 0.05),
    CellSize = UDim2.fromScale(0.25, 0.35),
    FillDirectionMaxCells = 3,
    SortOrder = Enum.SortOrder.LayoutOrder,
  })

  Chances["Padding"] = Create("UIPadding", {
    PaddingLeft = UDim.new(0.1, 0),
    PaddingTop = UDim.new(0.05, 0),
  })

  for RatName, RatChance in pairs (ItemsByChances) do
    Chances[RatName] = Create(RatImage, {
      RatName = RatName,
      RatChance = math.floor((RatChance/TotalWeight)*100),
      RatModel = ReplicatedStorage.Assets.Rats:FindFirstChild(`{RatName}Rat`)
    })
  end

    return Create("BillboardGui", {
        Active = true,
        ResetOnSpawn = false,
        AlwaysOnTop = true,
        ClipsDescendants = true,
        ExtentsOffsetWorldSpace = Vector3.new(0, 1, 0),
        LightInfluence = 1,
        Adornee = self.props.Adornee,
        MaxDistance = 100,
        Size = UDim2.fromScale(0, 0),
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        [Roact.Ref] = self.billboardRef
    }, {
        Bkground = Create("Frame", {
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          ClipsDescendants = true,
          Size = UDim2.fromScale(1, 1),
        }, {
            Chances = Create("Frame", {
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0.3,
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 0.4),
            }, Chances),
      
        PurchaseButton = Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0.3,
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.5, 0.875),
            Size = UDim2.fromScale(0.1, 0.1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
        }, {
            UICorner1 = Create("UICorner", {
              CornerRadius = UDim.new(0.1, 0),
            }),
      
            Button = Create("TextLabel", {
              FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
              Text = "BUY",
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
            }),
      
            TextButton = Create("TextButton", {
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
              [Roact.Event.Activated] = self.props.PurchaseCallback
            }),
        }),
      
        EggName = Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 1,
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.5, 0.75),
            Size = UDim2.fromScale(0.3, 0.05),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
        }, {
            UICorner2 = Create("UICorner", {
              CornerRadius = UDim.new(0.1, 0),
            }),
      
            Button1 = Create("TextLabel", {
              FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
              Text = `{self.props.EggName} Egg`,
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
              UIStroke = Create("UIStroke", {
                Thickness = 2,
              }),
            }),
        }),
      
        EggPrice = Create("Frame", {
            AnchorPoint = Vector2.new(0.5, 0),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 1,
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            BorderSizePixel = 0,
            Position = UDim2.fromScale(0.5, 0.825),
            Size = UDim2.fromScale(0.3, 0.05),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
        }, {
            UICorner3 = Create("UICorner", {
              CornerRadius = UDim.new(0.1, 0),
            }),
      
            Price = Create("TextLabel", {
              FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
              Text = `{self.props.EggPrice}`,
              TextColor3 = Color3.fromRGB(255, 255, 255),
              TextScaled = true,
              TextSize = 14,
              TextWrapped = true,
              TextXAlignment = Enum.TextXAlignment.Left,
              AnchorPoint = Vector2.new(0.5, 0.5),
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BackgroundTransparency = 1,
              BorderColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              LayoutOrder = 1,
              Position = UDim2.fromScale(0.5, 0.5),
              Size = UDim2.fromScale(0.4, 0.8),
            }, {
              UIStroke1 = Create("UIStroke", {
                Thickness = 2,
              }),
            }),
      
            ImageLabel = Create("ImageLabel", {
              Image = "rbxassetid://103682553516230",
              ScaleType = Enum.ScaleType.Fit,
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BackgroundTransparency = 1,
              BorderColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Size = UDim2.fromScale(0.15, 1),
            }),
      
            UIListLayout = Create("UIListLayout", {
              Padding = UDim.new(0.01, 0),
              FillDirection = Enum.FillDirection.Horizontal,
              HorizontalAlignment = Enum.HorizontalAlignment.Center,
              SortOrder = Enum.SortOrder.LayoutOrder,
              VerticalAlignment = Enum.VerticalAlignment.Center,
            }),
          }),
        }),
      })
end


return Component