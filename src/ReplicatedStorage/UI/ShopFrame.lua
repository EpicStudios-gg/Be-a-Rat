local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Roact = require(Packages.roact)
local RoactRodux = require(Packages["roact-rodux"])
local Components = script.Parent
local Rodux = script.Parent.Parent.Rodux
local Sounds = require(ReplicatedStorage.Shared.Sounds)

--> Roact Methods
local Create = Roact.createElement
local Ref = Roact.createRef
local Binding = Roact.createBinding
local Fragment = Roact.createFragment
local Context = Roact.createContext

--> Required Frames
local CloseButton = require(Components.CloseButton)
local NavBarButton = require(Components.NavbarButton)
local FrameTitle = require(Components.FrameTitle)
local BundleButton = require(Components.BundleButton)

--> RoduxStores
local ShopRodux = require(Rodux.Shop)

local Component = Roact.Component:extend("ShopFrame")

--> Spring Setup

function Component:init(props)
    self.BundleRef = Ref()
    self.PowersRef = Ref()
    self.CurrencyRef = Ref()
    self.PassesRef = Ref()
    self.PurchaseFrameRef = Ref()
end

function Component:didMount()

end

function Component:willUpdate(NextProps, NextState)

end

function Component:render(props)
    return Create("Frame", {
        Size = UDim2.fromScale(0.74, 0.74),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Visible = self.props.Visible,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    }, {
        PurchasingFrame = Create("ScrollingFrame", {
            Size = UDim2.fromScale(0.95, 0.75),
            Position = UDim2.fromScale(0.5, 0.2),
            CanvasSize = UDim2.fromScale(0, 0),
            AnchorPoint = Vector2.new(0.5, 0),
            [Roact.Ref] = self.PurchaseFrameRef,
            BackgroundTransparency = 1,
            ScrollingDirection = Enum.ScrollingDirection.X,
            AutomaticCanvasSize = Enum.AutomaticSize.X,
        }, {
            ListLayout = Create("UIListLayout", {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                Padding = UDim.new(0, 10),
            }),
            Bundles = Create("Frame", {
                Size = UDim2.fromScale(0.4, 1),
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                [Roact.Ref] = self.BundleRef
            }, {
                ListLayout = Create("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 10),
                }),
                StarterPack = Create(BundleButton, {
                    Title = "Starter Pack",
                    Items = {
                        Gems = 100,
                        Cash = 5000,
                        Nukes = 1,
                        Shields = 3,
                        DoubleSizes = 1,
                    },
                    Price = 99,
                    ProductId = 2655042227,
                    LayoutOrder = 1,
                }),
                MegaPack = Create(BundleButton, {
                    Title = "Mega Pack",
                    Items = {
                        Gems = 500,
                        Cash = 50000,
                        Nukes = 5,
                        Shields = 10,
                        DoubleSizes = 5,
                    },
                    Price = 499,
                    ProductId = 2655042290,
                    LayoutOrder = 2,
                })
            }),
            Powers = Create("Frame", {
                Size = UDim2.fromScale(0.3, 1),
                LayoutOrder = 2,
                BackgroundTransparency = 1,
                [Roact.Ref] = self.PowersRef
            }, {
                ListLayout = Create("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 10),
                }),
            }),
            Currency = Create("Frame", {
                Size = UDim2.fromScale(1, 1),
                LayoutOrder = 3,
                BackgroundTransparency = 1,
                [Roact.Ref] = self.CurrencyRef
            }, {
                ListLayout = Create("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 10),
                }),
            }),
            Passes = Create("Frame", {
                Size = UDim2.fromScale(0.4, 1),
                LayoutOrder = 4,
                BackgroundTransparency = 1,
                [Roact.Ref] = self.PassesRef
            }, {
                ListLayout = Create("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 10),
                }),
            }),
        }),
        Gradient = Create("UIGradient", {
            Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(207, 251, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
            }),
            Rotation = 90,
        }),
        Corner = Create("UICorner", {
            CornerRadius = UDim.new(0.05, 0),
        }),
        Stroke = Create("UIStroke", {
            Thickness = 2.5,
        }),
        Close = Create(CloseButton, {
            Callback = function()
                ShopRodux:dispatch{
                    type = "Update",
                    Visible = false,
                }
                Sounds.Click:Play()
            end,
        }),
        NavBar = Create("Frame", {
            Size = UDim2.fromScale(0.5, 0.1),
            Position = UDim2.fromScale(0.3, 0),
            AnchorPoint = Vector2.new(0, 0.5),
            BackgroundTransparency = 1,
        }, {
            Layout = Create("UIListLayout", {
                Padding = UDim.new(0.02, 0),
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }),
            Bundles = Create(NavBarButton, {
                Text = "BUNDLES",
                Callback = function()
                    TweenService:Create(self.PurchaseFrameRef:getValue(), TweenInfo.new(0.25), {CanvasPosition = Vector2.new(0, 0)}):Play()
                end,
            }),
            Powers = Create(NavBarButton, {
                Text = "POWERS",
                Callback = function()
                    local Value = self.BundleRef:getValue().AbsoluteSize.X
                    TweenService:Create(self.PurchaseFrameRef:getValue(), TweenInfo.new(0.25), {CanvasPosition = Vector2.new(Value, 0)}):Play()
                end,
            }),
            Currency = Create(NavBarButton, {
                Text = "CURRENCY",
                Callback = function()
                    local Value = self.BundleRef:getValue().AbsoluteSize.X + self.PowersRef:getValue().AbsoluteSize.X
                    TweenService:Create(self.PurchaseFrameRef:getValue(), TweenInfo.new(0.25), {CanvasPosition = Vector2.new(Value, 0)}):Play()
                end,
            }),
            Passes = Create(NavBarButton, {
                Text = "PASSES",
                Callback = function()
                    local Value = self.BundleRef:getValue().AbsoluteSize.X + self.PowersRef:getValue().AbsoluteSize.X + self.CurrencyRef:getValue().AbsoluteSize.X
                    TweenService:Create(self.PurchaseFrameRef:getValue(), TweenInfo.new(0.25), {CanvasPosition = Vector2.new(Value, 0)}):Play()
                end,
            })
        }),
        Title = Create(FrameTitle, {
            Title = "SHOP"
        }),
    })
end

Component = RoactRodux.connect(
    function(state, props)
        return {
            Visible = state.Visible
        }
    end,
    function(dispatch)

    end
)(Component)

return Component