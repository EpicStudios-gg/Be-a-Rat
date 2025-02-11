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
local Purchasable = require(Components.Purchasable)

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
    self.TweenRef = Ref()
end

function Component:didMount()

end

function Component:willUpdate(NextProps, NextState)
    if NextProps.Visible and not self.props.Visible then
        self.TweenRef:getValue().Size = UDim2.fromScale(0, 0)
        TweenService:Create(self.TweenRef:getValue(), TweenInfo.new(0.5, Enum.EasingStyle.Back), {
            Size = UDim2.fromScale(0.74, 0.74)
        }):Play()
    end
end

function Component:render(props)
    return Create("Frame", {
        Size = UDim2.fromScale(0.74, 0.74),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Visible = self.props.Visible,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        [Roact.Ref] = self.TweenRef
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
            Nukes_Frame = Create("Frame", {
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
                x1Nuke = Create(Purchasable, {
                    Type = "Nukes",
                    ProductId = 2655042481,
                    Name = "x1 Nuke",
                    LayoutOrder = 0,
                    Price = 99,
                }),
                x3Nuke = Create(Purchasable, {
                    Type = "Nukes",
                    ProductId = 2655042631,
                    Name = "x3 Nuke",
                    LayoutOrder = 2,
                    Price = 269,
                }),
                x5Nuke = Create(Purchasable, {
                    Type = "Nukes",
                    ProductId = 2685612748,
                    Name = "x5 Nuke",
                    LayoutOrder = 3,
                    Price = 449,
                }),
                x10Nuke = Create(Purchasable, {
                    Type = "Nukes",
                    ProductId = 2685613362,
                    Name = "x10 Nuke",
                    LayoutOrder = 4,
                    Price = 879,
                }),
                x25Nuke = Create(Purchasable, {
                    Type = "Nukes",
                    ProductId = 2685613743,
                    Name = "x25 Nuke",
                    LayoutOrder = 5,
                    Price = 1749,
                })
            }),
            DoubleSize_Frame = Create("Frame", {
                Size = UDim2.fromScale(0.3, 1),
                LayoutOrder = 2,
                BackgroundTransparency = 1,
            }, {
                ListLayout = Create("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 10),
                }),
                x1DoubleSize = Create(Purchasable, {
                    Type = "DoubleSizes",
                    ProductId = 2684646070,
                    Name = "x1 Double Size",
                    LayoutOrder = 1,
                    Price = 85,
                }),
                x3DoubleSize = Create(Purchasable, {
                    Type = "DoubleSizes",
                    ProductId = 2685615691,
                    Name = "x3 Double Size",
                    LayoutOrder = 2,
                    Price = 239,
                }),
                x5DoubleSize = Create(Purchasable, {
                    Type = "DoubleSizes",
                    ProductId = 2685612748,
                    Name = "x5 Double Size",
                    LayoutOrder = 3,
                    Price = 449,
                }),
                x10DoubleSize = Create(Purchasable, {
                    Type = "DoubleSizes",
                    ProductId = 2685616546,
                    Name = "x10 Double Size",
                    LayoutOrder = 4,
                    Price = 709,
                }),
                x25DoubleSize = Create(Purchasable, {
                    Type = "DoubleSizes",
                    ProductId = 2685616938,
                    Name = "x25 Double Size",
                    LayoutOrder = 5,
                    Price = 1599,
                })
            }),
            Shield_Frame = Create("Frame", {
                Size = UDim2.fromScale(0.3, 1),
                LayoutOrder = 2,
                BackgroundTransparency = 1,
            }, {
                ListLayout = Create("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 10),
                }),
                x1Shield = Create(Purchasable, {
                    Type = "Shields",
                    ProductId = 2684646589,
                    Name = "x1 Shield",
                    LayoutOrder = 1,
                    Price = 19,
                }),
                x3Shield = Create(Purchasable, {
                    Type = "Shields",
                    ProductId = 2685618054,
                    Name = "x3 Shield",
                    LayoutOrder = 2,
                    Price = 49,
                }),
                x5Shield = Create(Purchasable, {
                    Type = "Shields",
                    ProductId = 2685618614,
                    Name = "x5 Shield",
                    LayoutOrder = 3,
                    Price = 89,
                }),
                x10Shield = Create(Purchasable, {
                    Type = "Shields",
                    ProductId = 2685618986,
                    Name = "x10 Shield",
                    LayoutOrder = 4,
                    Price = 179,
                }),
                x25Shield = Create(Purchasable, {
                    Type = "Shields",
                    ProductId = 2685619299,
                    Name = "x25 Shield",
                    LayoutOrder = 5,
                    Price = 349,
                })
            }),
            Currency = Create("Frame", {
                Size = UDim2.fromScale(0.4, 1),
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
                x100Gems = Create(Purchasable, {
                    Type = "Gems",
                    ProductId = 2685626330,
                    Name = "+100 Gems",
                    LayoutOrder = 1,
                    Price = 99,
                }),
                x200Gems = Create(Purchasable, {
                    Type = "Gems",
                    ProductId = 2685626652,
                    Name = "+200 Gems",
                    LayoutOrder = 2,
                    Price = 189,
                }),
                x500Gems = Create(Purchasable, {
                    Type = "Gems",
                    ProductId = 2685626983,
                    Name = "+500 Gems",
                    LayoutOrder = 3,
                    Price = 399,
                }),
                x1000Gems = Create(Purchasable, {
                    Type = "Gems",
                    ProductId = 2685627345,
                    Name = "+1K Gems",
                    LayoutOrder = 4,
                    Price = 1069,
                }),
                x10000Gems = Create(Purchasable, {
                    Type = "Gems",
                    ProductId = 2685627731,
                    Name = "+10K Gems",
                    LayoutOrder = 5,
                    Price = 3699,
                }),
            }),
            Currency2 = Create("Frame", {
                Size = UDim2.fromScale(0.4, 1),
                LayoutOrder = 3,
                BackgroundTransparency = 1,
            }, {
                ListLayout = Create("UIListLayout", {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 10),
                }),
                x1000Cash = Create(Purchasable, {
                    Type = "Cash",
                    ProductId = 2685628976,
                    Name = "+1K Cash",
                    LayoutOrder = 1,
                    Price = 19,
                }),
                x2000Cash = Create(Purchasable, {
                    Type = "Cash",
                    ProductId = 2685629721,
                    Name = "+2K Cash",
                    LayoutOrder = 2,
                    Price = 35,
                }),
                x10000Cash = Create(Purchasable, {
                    Type = "Cash",
                    ProductId = 2685630064,
                    Name = "+10K Cash",
                    LayoutOrder = 3,
                    Price = 169,
                }),
                x25000Cash = Create(Purchasable, {
                    Type = "Cash",
                    ProductId = 2685630390,
                    Name = "+25K Cash",
                    LayoutOrder = 4,
                    Price = 359,
                }),
                x100000Cash = Create(Purchasable, {
                    Type = "Cash",
                    ProductId = 2685630846,
                    Name = "+100K Cash",
                    LayoutOrder = 5,
                    Price = 1399,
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
                DoubleSizeCollection = Create(Purchasable, {
                    Type = "Gamepass",
                    ProductId = 960760664,
                    Name = "Collect 2x Size",
                    LayoutOrder = 1,
                    Price = 499,
                    Gamepass = true,
                }),
                UnlimitedNukes = Create(Purchasable, {
                    Type = "Gamepass",
                    ProductId = 961004251,
                    Name = "Unlimited Nukes!",
                    LayoutOrder = 2,
                    Price = 4999,
                    Gamepass = true,
                }),
                VIP = Create(Purchasable, {
                    Type = "Gamepass",
                    ProductId = 960137845,
                    Name = "VIP",
                    LayoutOrder = 3,
                    Price = 299,
                    Gamepass = true,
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
                LayoutOrder = 1,
                Text = "BUNDLES",
                Callback = function()
                    TweenService:Create(self.PurchaseFrameRef:getValue(), TweenInfo.new(0.25), {CanvasPosition = Vector2.new(0, 0)}):Play()
                end,
            }),
            Powers = Create(NavBarButton, {
                LayoutOrder = 2,
                Text = "POWERS",
                Callback = function()
                    local Value = self.BundleRef:getValue().AbsoluteSize.X
                    TweenService:Create(self.PurchaseFrameRef:getValue(), TweenInfo.new(0.25), {CanvasPosition = Vector2.new(Value, 0)}):Play()
                end,
            }),
            Currency = Create(NavBarButton, {
                LayoutOrder = 3,
                Text = "CURRENCY",
                Callback = function()
                    local Value = self.BundleRef:getValue().AbsoluteSize.X + self.PowersRef:getValue().AbsoluteSize.X
                    TweenService:Create(self.PurchaseFrameRef:getValue(), TweenInfo.new(0.25), {CanvasPosition = Vector2.new(Value, 0)}):Play()
                end,
            }),
            Passes = Create(NavBarButton, {
                Text = "PASSES",
                LayoutOrder = 4,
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