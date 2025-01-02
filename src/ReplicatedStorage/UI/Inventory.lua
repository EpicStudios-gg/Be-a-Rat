local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)
local RoactRodux = require(Packages["roact-rodux"])
local Components = script.Parent
local Rodux = script.Parent.Parent.Rodux

local Inventory = Roact.PureComponent:extend("Inventory")

local Create = Roact.createElement
local Ref = Roact.createRef

local CloseButton = require(Components.CloseButton)
local FrameTitle = require(Components.FrameTitle)
local SkinEquip = require(Components.SkinEquipItem)

local InventoryStore = require(Rodux.Inventory)

Inventory.defaultProps = {
    Visible = false,
    Skins = {
        'BasicRat',
    },
    Equipped = "Basic",
}

function Inventory:init(props)
    self.TweenRef = Ref()
end

function Inventory:willUpdate(nextProps, nextState)
    if nextProps.Visible and not self.props.Visible then
        self.TweenRef:getValue().Size = UDim2.fromScale(0, 0)
        TweenService:Create(self.TweenRef:getValue(), TweenInfo.new(0.5, Enum.EasingStyle.Back), {
            Size = UDim2.fromScale(0.74, 0.74)
        }):Play()
    end
end

function Inventory:didMount()

end

function Inventory:render()
    local ScrollingContents = {}

    ScrollingContents["Grid"] = Create("UIGridLayout", {
        CellPadding = UDim2.fromScale(0.02, 0.02),
        CellSize = UDim2.fromScale(0.18, 0.3),
        FillDirectionMaxCells = 5,
        SortOrder = Enum.SortOrder.LayoutOrder,
    })

    ScrollingContents["Padding"] = Create("UIPadding", {
        PaddingLeft = UDim.new(0.02, 0),
        PaddingTop = UDim.new(0.03, 0),
    })

    ScrollingContents["Basic"] = Create(SkinEquip, {
        RatName = "Basic",
        RatModel = ReplicatedStorage.Assets.Rats:FindFirstChild(`BasicRat`),
        EquippedRat = self.props.Equipped,
    })

    for i,v in ipairs (self.props.Skins) do
        ScrollingContents[v] = Create(SkinEquip, {
            RatName = v,
            RatModel = ReplicatedStorage.Assets.Rats:FindFirstChild(`{v}Rat`),
            EquippedRat = self.props.Equipped,
        })
    end

    --> Setup items here.

    return Create("Frame", {
        Size = UDim2.fromScale(0.74, 0.74),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Visible = self.props.Visible,
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        [Roact.Ref] = self.TweenRef
    }, {
        Gradient = Create("UIGradient", {
            Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 254, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(232, 215, 255)),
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
                InventoryStore:dispatch{
                    type = "ButtonPress"
                }
            end,
        }),
        Title = Create(FrameTitle, {
            Title = "SKINS"
        }),
        ScrollingFrame = Create("ScrollingFrame", {
            Size = UDim2.fromScale(0.9, 0.8),
            Position = UDim2.fromScale(0.05, 0.125),
            CanvasSize = UDim2.fromScale(0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            BackgroundTransparency = 1,
        }, ScrollingContents)
    })
end

Inventory = RoactRodux.connect(
    function(state, props)
        return {
            Visible = state.Visible,
            Skins = state.Inventory,
            Equipped = state.Equipped,
        }
    end,
    function(dispatch)

    end
)(Inventory)

return Inventory