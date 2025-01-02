local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)

local Purchasable = Roact.PureComponent:extend("Purchasable")

local Create = Roact.createElement
local Ref = Roact.createRef

local Options = {
    ["Cash"] = "rbxassetid://103682553516230",
    ["Nukes"] = "rbxassetid://71119774646288",
    ["DoubleSizes"] = "rbxassetid://92606636749198",
    ["Shields"] = "rbxassetid://103576440502718",
    ["Gems"] = "rbxassetid://122277774979051",
    ["Gamepass"] = "rbxassetid://84401640545423",
}

local ColourSequences = {
    Cash = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 255, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(72, 153, 40)),
    }),
    Nukes = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 174, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 110, 52)),
    }),
    DoubleSizes = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(195, 0, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(52, 150, 255)),
    }),
    Shields = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 179)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(157, 52, 255)),
    }),
    Gems = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 213, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(52, 150, 255)),
    }),
    Gamepass = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 196, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 116, 52)),
    }),
}

Purchasable.defaultProps = {
    ProductId = 0,
    Price = 5,
    Name = "Product",
    Type = "Nukes",
    LayoutOrder = 0,
}

function Purchasable:init(props)
    self.imageRef = Ref()
end

function Purchasable:didMount()
    TweenService:Create(self.imageRef:getValue(), TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, -1, true), {
        Rotation = -self.imageRef:getValue().Rotation
    }):Play()
end

function Purchasable:render()
    return Create("Frame", {
        Size = UDim2.fromScale(0.9, 0.15),
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.fromScale(0.5, 0.025),
        LayoutOrder = self.props.LayoutOrder,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        [Roact.Ref] = self.BundleRef,
    }, {
        Stroke = Create("UIStroke", {
            Thickness = 2,
        }),
        Corner = Create("UICorner", {
            CornerRadius = UDim.new(0.1, 0),
        }),
        Gradient = Create("UIGradient", {
            Color = ColourSequences[self.props.Type],
            Rotation = 90,
        }),
        SideImage = Create("ImageLabel", {
            Size = UDim2.fromScale(1.1, 1.1),
            SizeConstraint = Enum.SizeConstraint.RelativeYY,
            Position = UDim2.fromScale(-0.025, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundTransparency = 1,
            Image = Options[self.props.Type],
            Rotation = Random.new():NextInteger(3, 7),
            [Roact.Ref] = self.imageRef
        }),
        Title = Create("TextLabel", {
            Size = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = 1,
            TextScaled = true,
            Text = self.props.Name,
            FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            TextColor3 = Color3.fromRGB(255, 255, 255),
            Position = UDim2.fromScale(0.2, 0.5),
            AnchorPoint = Vector2.new(0, 0.5),
        }, {
            Stroke = Create("UIStroke", {
                Thickness = 2,
            }),
        }),
        PriceOverlay = Create("Frame", {
            Size = UDim2.fromScale(0.2, 1),
            Position = UDim2.fromScale(0.8, 0),
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0.5,
        }, {
            Corner = Create("UICorner", {
                CornerRadius = UDim.new(0.1, 0),
            }),
            Price = Create("TextLabel", {
                Size = UDim2.fromScale(0.8, 0.8),
                BackgroundTransparency = 1,
                TextScaled = true,
                Text = `{self.props.Price}`,
                FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
                TextColor3 = Color3.fromRGB(255, 255, 255),
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
            }, {
                Stroke = Create("UIStroke", {
                    Thickness = 2,
                }),
            }),
        }),
        OverlayButton = Create("TextButton", {
            Size = UDim2.fromScale(1, 1),
            Text = "",
            BackgroundTransparency = 1,
            ZIndex = 5,
            [Roact.Event.Activated] = function()
                if self.props.Gamepass then
                    MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, self.props.ProductId)
                    return
                end
                MarketplaceService:PromptProductPurchase(Players.LocalPlayer, self.props.ProductId)
            end,
        })

    })
end

return Purchasable