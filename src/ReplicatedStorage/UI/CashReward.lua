local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)

local Create = Roact.createElement
local Ref = Roact.createRef

local CashReward = Roact.Component:extend("CashReward")

CashReward.defaultProps = {
    Amount = 1,
}

function CashReward:init(props)
    self.ItemRef = Ref()
end

function CashReward:willUpdate(nextprops, nextstate)

end

function CashReward:didMount()
    self.ItemRef:getValue():TweenSize(UDim2.fromScale(0.1, 0.1), Enum.EasingDirection.Out, Enum.EasingStyle.Back, 1, true)
    SoundService.MoneySound:Play()
end

function CashReward:willUnmount()
    self.ItemRef:getValue():TweenSize(UDim2.fromScale(0, 0), Enum.EasingDirection.In, Enum.EasingStyle.Back, 1, true)
    task.wait(1)
end

function CashReward:render()

    return Create("ScreenGui", {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 5,
    }, {
        Frame = Create("Frame", {
            Size = UDim2.fromScale(0, 0),
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.2),
            [Roact.Ref] = self.ItemRef
        }, {
            ListLayout = Create("UIListLayout", {
                VerticalAlignment = Enum.VerticalAlignment.Center,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0.05, 0)
            }),
            PlusSign = Create("TextLabel", {
                Size = UDim2.fromScale(0.8, 0.8),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                TextScaled = true,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                Text = "+",
                BackgroundTransparency = 1,
                LayoutOrder = 0,
                FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            }, {
                Stroke = Create("UIStroke", {
                    Thickness = 3,
                })
            }),
            Image = Create("ImageLabel", {
                Size = UDim2.fromScale(1, 1),
                SizeConstraint = Enum.SizeConstraint.RelativeYY,
                BackgroundTransparency = 1,
                Image = "rbxassetid://103682553516230",
                ScaleType = Enum.ScaleType.Fit,
                LayoutOrder = 1,
            }),
            Amount = Create("TextLabel", {
                Size = UDim2.fromScale(0.4, 0.8),
                SizeConstraint = Enum.SizeConstraint.RelativeXY,
                TextScaled = true,
                TextColor3 = Color3.fromRGB(0, 255, 0),
                Text = self.props.Amount,
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            }, {
                Stroke = Create("UIStroke", {
                    Thickness = 3,
                })
            }),
        }),
    })
end

return CashReward