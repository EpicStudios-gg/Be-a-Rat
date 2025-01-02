local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)
local Abbrieviate = require(ReplicatedStorage.Shared.Abbrieviate)

local Options = {
    ["Cash"] = "rbxassetid://103682553516230",
    ["Nukes"] = "rbxassetid://71119774646288",
    ["DoubleSizes"] = "rbxassetid://92606636749198",
    ["Shields"] = "rbxassetid://103576440502718",
    ["Gems"] = "rbxassetid://122277774979051",
}

local Create = Roact.createElement
local Ref = Roact.createRef
local Binding = Roact.createBinding

local BundleButton = Roact.PureComponent:extend("BundleButton")

BundleButton.defaultProps = {
    Title = "Starter Pack",
    Items = {
        Gems = 100,
        Cash = 5000,
        Nukes = 1,
        Shields = 3,
        DoubleSizes = 1,
    },
    Price = "50",
    ProductId = 2655042227,
    LayoutOrder = 1,
}

function BundleButton:init(props)
    self.BundleRef = Ref()
end

function BundleButton:didMount()

end

function BundleButton:willUpdate(nextProps, nextState)
    local newSize = if nextState.hover then UDim2.fromScale(1, 0.45) else UDim2.fromScale(0.9, 0.35)

    TweenService:Create(self.BundleRef:getValue(), TweenInfo.new(0.25), {Size = newSize}):Play()
end

function BundleButton:render()
    local Bundle = {}
    
    Bundle["ListLayout"] = Create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Center,
        VerticalAlignment = Enum.VerticalAlignment.Center,
        Padding = UDim.new(0, 5),
    })

    for Item, Qty in pairs (self.props.Items) do
        Bundle[Item] = Create("ImageLabel", {
            Size = UDim2.fromScale(0.75, 0.75),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            BackgroundTransparency = 0,
            ScaleType = Enum.ScaleType.Fit,
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            Image = Options[Item],
        }, {
            Stroke = Create("UIStroke", {
                Thickness = 2,
            }),
            Corner = Create("UICorner", {
                CornerRadius = UDim.new(0.1, 0),
            }),
            QtyText = Create("TextLabel", {
                Size = UDim2.fromScale(0.33, 0.33),
                Position = UDim2.fromScale(0.66, 0.66),
                TextScaled = true,
                Text = `+{Abbrieviate(Qty, false)}`,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
                BackgroundTransparency = 1,
            }, {
                Stroke = Create("UIStroke", {
                    Thickness = 2,
                }),
            })
        })
    end

    return Create("Frame", {
        Size = UDim2.fromScale(0.9, 0.35),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.025),
        LayoutOrder = self.props.LayoutOrder,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        [Roact.Ref] = self.BundleRef,
    }, {
        Corner = Create("UICorner", {
            CornerRadius = UDim.new(0.1, 0),
        }),
        Gradient = Create("UIGradient", {
            Color = ColorSequence.new({
              ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 213, 255)),
              ColorSequenceKeypoint.new(1, Color3.fromRGB(52, 150, 255)),
            }),
            Rotation = 90,
        }),
        Stroke = Create("UIStroke", {
            Thickness = 2,
        }),
        OverlayButton = Create("TextButton", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Text = "",
            ZIndex = 5,
            [Roact.Event.Activated] = function()
                SoundService.Purchase:Play()
                MarketplaceService:PromptProductPurchase(Players.LocalPlayer, self.props.ProductId)
            end,
            [Roact.Event.MouseEnter] = function()
                self:setState{
                    hover = true,
                }
            end,
            [Roact.Event.MouseLeave] = function()
                self:setState{
                    hover = false,
                }
            end,
        }),
        ItemFrame = Create("Frame", {
            Size = UDim2.fromScale(0.8, 0.4),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundTransparency = 1,
        }, Bundle),
        Title = Create("TextLabel", {
            Size = UDim2.fromScale(1, 0.2),
            BackgroundTransparency = 1,
            TextScaled = true,
            Text = self.props.Title,
            FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            TextColor3 = Color3.fromRGB(255, 255, 255),
        }, {
            Stroke = Create("UIStroke", {
                Thickness = 2,
            }),
        }),
        Price = Create("TextLabel", {
            Size = UDim2.fromScale(1, 0.2),
            BackgroundTransparency = 1,
            TextScaled = true,
            Text = `{self.props.Price}`,
            Position = UDim2.fromScale(0, 0.8),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
        }, {
            Stroke = Create("UIStroke", {
                Thickness = 2,
            }),
        }),
    })
end

return BundleButton