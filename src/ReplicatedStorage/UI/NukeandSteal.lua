local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)

local Create = Roact.createElement
local Ref = Roact.createRef

local NukeAndSteal = Roact.Component:extend("NukeAndSteal")

NukeAndSteal.defaultProps = {
    
}

function NukeAndSteal:init(props)
    self.ButtonFrame = Ref()
    self.ImageRef = Ref()
end

function NukeAndSteal:didMount()
    TweenService:Create(
        self.ButtonFrame:getValue(),
        TweenInfo.new(1),
        {
            Size = UDim2.fromScale(0.1, 0.1),
        }
    ):Play()

    TweenService:Create(
        self.ImageRef:getValue(),
        TweenInfo.new(3, Enum.EasingStyle.Circular, Enum.EasingDirection.InOut, -1, true),
        {
            Rotation = 20
        }
    ):Play()
end

function NukeAndSteal:render()
    return Create("ScreenGui", {
        ResetOnSpawn = true,
        IgnoreGuiInset = true,
    }, {
        ButtonFrame = Create("Frame", {
            Size = UDim2.fromScale(0, 0),
            SizeConstraint = Enum.SizeConstraint.RelativeXX,
            Position = UDim2.fromScale(0.25, 0.25),
            BackgroundTransparency = 0.5,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Rotation = 0,
            [Roact.Ref] = self.ButtonFrame
        }, {
            Corner = Create("UICorner", {
                CornerRadius = UDim.new(1, 0),
            }),
            Stroke = Create("UIStroke", {
                Thickness = 2,
            }),
            Image = Create("ImageLabel", {
                Size = UDim2.fromScale(0.8, 0.8),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundTransparency = 1,
                Image = "rbxassetid://76458599789791",
                Rotation = -20,
                [Roact.Ref] = self.ImageRef,
            }),
            Activate = Create("TextButton", {
                Size = UDim2.fromScale(1, 1),
                BackgroundTransparency = 1,
                Text = "",

                [Roact.Event.Activated] = function()
                    MarketplaceService:PromptProductPurchase(Players.LocalPlayer, 2992094262)
                end,
            }),
            PriceLabel = Create("TextLabel", {
                Size = UDim2.fromScale(0.8, 0.2),
                Position = UDim2.fromScale(0.5, 0.7),
                AnchorPoint = Vector2.new(0.5, 0),
                BackgroundTransparency = 1,
                TextScaled = true,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                Text = "299",
                FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            }),
            Label = Create("TextLabel", {
                Size = UDim2.fromScale(0.8, 0.2),
                Position = UDim2.fromScale(0.5, 0.9),
                AnchorPoint = Vector2.new(0.5, 0),
                BackgroundTransparency = 1,
                TextScaled = true,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                Text = "Nuke & Steal",
                FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            })
        })
    })
end

return NukeAndSteal