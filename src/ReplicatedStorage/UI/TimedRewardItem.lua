local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)
local Knit = require(Packages.knit)

local SoundService = game:GetService("SoundService")
local TimedRewardsService = Knit.GetService("TimedRewardsService")

local function Format(Int)
	return string.format("%02i", Int)
end

local function convertToHMS(Seconds)
	local Minutes = (Seconds - Seconds%60)/60
	Seconds = Seconds - Minutes*60
	local Hours = (Minutes - Minutes%60)/60
	Minutes = Minutes - Hours*60
	return Format(Minutes)..":"..Format(Seconds)
end

local Create = Roact.createElement

local function DailyReward(props)
  local Claimed = props.Claimed
  local Unlocked = props.Unlocked
  local Reward = props.Reward
  local RewardTimeRequired = props.RewardTimeRequired
  local ElapsedTime = props.ElapsedTime

  local TimeRemaining = RewardTimeRequired - ElapsedTime

    return Create("Frame", {
        BackgroundColor3 = Color3.fromRGB(44, 44, 44),
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        LayoutOrder = RewardTimeRequired/10,
        Size = UDim2.fromScale(0.3, 0.3),
        SizeConstraint = Enum.SizeConstraint.RelativeYY,
      }, {
        Claim = Create("TextButton", {
          Size = UDim2.fromScale(1, 1),
          BackgroundTransparency = 1,
          Text = "",
          [Roact.Event.Activated] = function()
            TimedRewardsService:Claim(tonumber(RewardTimeRequired)):andThen(function(Result)
              if Result then
                SoundService.MoneySound:Play()
              end
            end)
          end,
        }),

        uicorner = Create("UICorner", {
          CornerRadius = UDim.new(1, 0),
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
          Text = if Claimed then `CLAIMED` elseif Unlocked then `CLAIM` elseif TimeRemaining < 0 then `CLAIM` else convertToHMS(TimeRemaining) ,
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
          Text = `x{Reward} GEMS`,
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