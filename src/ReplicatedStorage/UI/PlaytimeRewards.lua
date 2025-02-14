local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)
local RoactRodux = require(Packages["roact-rodux"])

local Create = Roact.createElement
local Ref = Roact.createRef

local TimedRewardsRodux = require(ReplicatedStorage.Client.Rodux.TimedRewards)

local TimedRewardItem = require(ReplicatedStorage.Client.UI.TimedRewardItem)

local PlaytimeRewards = Roact.Component:extend("PlaytimeRewards")

PlaytimeRewards.defaultProps = {
    Rewards = {},
    ElapsedTime = 0,
}

function PlaytimeRewards:init(props)

end

function PlaytimeRewards:didMount()

end

function PlaytimeRewards:render()

    local Rewards = {}
    Rewards.ListLayout = Create("UIListLayout", {
        Padding = UDim.new(0.05, 0),
        Wraps = true,
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
    })

    for Time, RewardData in (self.props.Rewards) do
        Rewards[tostring(Time)] = Create(TimedRewardItem, {
            Claimed = RewardData.Claimed,
            Unlocked = RewardData.Unlocked,
            Reward = RewardData.Reward,
            RewardTimeRequired = Time,
            ElapsedTime = self.props.ElapsedTime,
        })
    end
    


    return Create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.5, 0.45),
        Size = UDim2.fromScale(0.3, 0.5),
        Visible = self.props.Visible,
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

        title = Create("Frame", {
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BorderColor3 = Color3.fromRGB(0, 0, 0),
            BorderSizePixel = 0,
            Position = UDim2.fromScale(-0.025, 0),
            Size = UDim2.fromScale(0.5, 0.2),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
        }, {
            Create("UIStroke", {
                Thickness = 2.5,
            }),

            Create("UIGradient", {
                Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 137, 139)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 4)),
                }),
                Rotation = 90,
            }),

            Create("UICorner", {
                CornerRadius = UDim.new(0.1, 0),
            }),

            Create("TextLabel", {
                FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
                Text = "PLAYTIME REWARDS",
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
            Create("UIStroke", {
                Thickness = 2.5,
            }),

            Create("UIGradient", {
                Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 111, 113)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 4)),
                }),
                Rotation = 90,
            }),

            Create("UICorner", {
                CornerRadius = UDim.new(0.1, 0),
            }),

            Create("TextLabel", {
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
                Create("UIStroke", {
                    Thickness = 2.5,
                }),
                Create("TextButton", {
                    Size = UDim2.fromScale(1, 1),
                    BackgroundTransparency = 1,
                    Text = "",
                    
                    [Roact.Event.Activated] = function()
                        TimedRewardsRodux:dispatch{
                            type = "Visible",
                            Visible = false,
                        }
                    end,
                })
            }),
        }),

        rewards = Create("Frame", {
                AnchorPoint = Vector2.new(0.5, 0),
                BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                BackgroundTransparency = 1,
                BorderColor3 = Color3.fromRGB(0, 0, 0),
                BorderSizePixel = 0,
                Position = UDim2.fromScale(0.5, 0.15),
                Size = UDim2.fromScale(0.9, 0.8),
            }, Rewards),
        })
end

PlaytimeRewards = RoactRodux.connect(
    function(state, props)
        return {
            Visible = state.Visible,
            Rewards = state.Rewards,
            ElapsedTime = state.ElapsedTime
        }
    end,
    function(dispatch)

    end
)(PlaytimeRewards)

return PlaytimeRewards