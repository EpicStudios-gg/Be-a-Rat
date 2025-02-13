local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)
local Knit = require(Packages.knit)

local DailyRewardsService = Knit.GetService("DailyRewardsService")

local Create = Roact.createElement

local function DailyReward(props)
    local day = props.Day 
    local claimed = props.Claimed
    local Reward = props.Reward
    local Unlocked = props.Unlocked

    return Create("Frame", {
        BackgroundColor3 = Color3.fromRGB(44, 44, 44),
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        LayoutOrder = day,
        Size = UDim2.fromScale(0.9, 0.9),
        SizeConstraint = Enum.SizeConstraint.RelativeYY,
      }, {
        Claim = Create("TextButton", {
          Size = UDim2.fromScale(1, 1),
          BackgroundTransparency = 1,
          Text = "",
          [Roact.Event.Activated] = function()
            DailyRewardsService:ClaimReward(day):andThen(function(Result)
              print(Result)
            end)
          end,
        }),

        uicorner = Create("UICorner", {
          CornerRadius = UDim.new(0.1, 0),
        }),
      
        day = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = day,
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextSize = 14,
          TextWrapped = true,
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Size = UDim2.fromScale(0.25, 0.25),
        }),
      
        image = Create("ImageLabel", {
          Image = "rbxassetid://122277774979051",
          AnchorPoint = Vector2.new(0.5, 0),
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.5, 0.1),
          Size = UDim2.fromScale(0.5, 0.5),
        }),
      
        claimed = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = if claimed then "CLAIMED" elseif Unlocked then "CLICK TO CLAIM" else "GEMS",
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextSize = 14,
          TextWrapped = true,
          AnchorPoint = Vector2.new(0.5, 0),
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.5, 0.75),
          Size = UDim2.fromScale(0.75, 0.2),
        }),
      
        amount = Create("TextLabel", {
          FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
          Text = `x{Reward}`,
          TextColor3 = Color3.fromRGB(255, 255, 255),
          TextScaled = true,
          TextSize = 14,
          TextWrapped = true,
          AnchorPoint = Vector2.new(0.5, 0),
          BackgroundColor3 = Color3.fromRGB(255, 255, 255),
          BackgroundTransparency = 1,
          BorderColor3 = Color3.fromRGB(0, 0, 0),
          BorderSizePixel = 0,
          Position = UDim2.fromScale(0.5, 0.55),
          Size = UDim2.fromScale(0.75, 0.2),
        }),
      })
end

return DailyReward