local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)
local RoactRodux = require(Packages["roact-rodux"])

local DailyRewardItem = require(script.Parent.DailyRewardItem)
local DailyRewardsValues = require(ReplicatedStorage.Shared.DailyRewards)

local Create = Roact.createElement

local DailyRewards = Roact.Component:extend("DailyRewards")

function DailyRewards:init(props)
  self:setState({
    visible = true
  })
end

function DailyRewards:didMount()

end

function DailyRewards:willUnmount()

end

function DailyRewards:render()
  local RewardChildren = {}
  RewardChildren.ListLayout = Create("UIListLayout", {
    Padding = UDim.new(0.025, 0),
    FillDirection = Enum.FillDirection.Horizontal,
    HorizontalAlignment = Enum.HorizontalAlignment.Center,
    SortOrder = Enum.SortOrder.LayoutOrder,
    VerticalAlignment = Enum.VerticalAlignment.Center,
  })

  for Index, Reward in ipairs (self.props.RewardsToClaim) do
    RewardChildren[`Day{Index}`] = Create(DailyRewardItem, {
      Day = Index,
      Claimed = Reward.Claimed,
      Reward = DailyRewardsValues[Index],
      Unlocked = Reward.Unlocked,
    })
  end

    return Create("ScreenGui", {
      ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
      Enabled = self.state.Visible
    }, {
      Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.5, 0.45),
        Size = UDim2.fromScale(0.5, 0.25),
      }, {
        stroke = Create("UIStroke", {
          Thickness = 2.5,
        }),
    
        gradient = Create("UIGradient", {
          Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(207, 251, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
          }),
          Rotation = 90,
        }),
    
        corner = Create("UICorner", {
          CornerRadius = UDim.new(0.05, 0),
        }),
    
        close = Create("Frame", {
          AnchorPoint = Vector2.new(0.5, 0.5),
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(1, 0),
          Size = UDim2.fromScale(0.2, 0.2),
          SizeConstraint = Enum.SizeConstraint.RelativeYY,
        }, {
          stroke = Create("UIStroke", {
            Thickness = 2.5,
          }),

          CloseButton = Create("TextButton", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Text = "",
            [Roact.Event.Activated] = function()
              self:setState({
                Visible = false
              })
            end
          }),
    
          gradient = Create("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 111, 113)),
              ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 4)),
            }),
            Rotation = 90,
          }),
    
         corner =  Create("UICorner", {
            CornerRadius = UDim.new(0.1, 0),
          }),
    
          close_label = Create("TextLabel", {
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
            stroke = Create("UIStroke", {
              Thickness = 2.5,
            }),
          }),
        }),
    
        title = Create("Frame", {
          AnchorPoint = Vector2.new(0, 0.5),
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(-0.025, 0),
          Size = UDim2.fromScale(0.7, 0.2),
          SizeConstraint = Enum.SizeConstraint.RelativeYY,
        }, {
          stroke = Create("UIStroke", {
            Thickness = 2.5,
          }),
    
          gradient = Create("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, Color3.fromRGB(128, 0, 255)),
              ColorSequenceKeypoint.new(1, Color3.fromRGB(160, 97, 255)),
            }),
            Rotation = 90,
          }),
    
          corner = Create("UICorner", {
            CornerRadius = UDim.new(0.1, 0),
          }),
    
          title = Create("TextLabel", {
            FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            Text = "DAILY REWARDS",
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
            stroke = Create("UIStroke", {
              Thickness = 2.5,
            }),
          }),
        }),
    
        rewards = Create("Frame", {
          AnchorPoint = Vector2.new(0.5, 0.5),
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.5, 0.5),
          Size = UDim2.fromScale(0.975, 0.7),
        }, RewardChildren),
      }),
    })
end


DailyRewards = RoactRodux.connect(
    function(state, props)
        return {
            RewardsToClaim = state.RewardsToClaim
        }
    end,
    function(dispatch)

    end
)(DailyRewards)


return DailyRewards