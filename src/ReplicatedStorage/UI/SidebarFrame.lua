local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Roact = require(Packages.roact)
local RoactRodux = require(Packages["roact-rodux"])
local Sounds = require(ReplicatedStorage.Shared.Sounds)
local Components = script.Parent
local Rodux = script.Parent.Parent.Rodux

--> Roact Methods
local Create = Roact.createElement
local Ref = Roact.createRef
local Binding = Roact.createBinding
local Fragment = Roact.createFragment
local Context = Roact.createContext

--> Required Frames
local SidebarButton = require(script.Parent.SidebarButton)
local CurrencySidebar = require(script.Parent.CurrencySidebar)

--> RoduxStores
local ShopRodux = require(Rodux.Shop)
local InventoryRodux = require(Rodux.Inventory)
local TimedRewardsRodux = require(Rodux.TimedRewards)

local function SidebarFrame(props)
    return Create("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 1,
        BorderColor3 = Color3.fromRGB(0, 0, 0),
        BorderSizePixel = 0,
        Position = UDim2.fromScale(0.01, 0.5),
        Size = UDim2.fromScale(0.15, 0.5),
        Visible = props.Sidebar
      }, {
        UIListLayout = Create("UIListLayout", {
          Padding = UDim.new(0.025, 0),
          HorizontalAlignment = Enum.HorizontalAlignment.Center,
          SortOrder = Enum.SortOrder.LayoutOrder,
          VerticalAlignment = Enum.VerticalAlignment.Center,
        }),

        --> Currencies
        GemCurrency = Create(CurrencySidebar, {
            ButtonGradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 187, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 255, 255))
            }),
            Currency = props.Gems,
            Image = "rbxassetid://122277774979051",
            LayoutOrder = 1,
            Callback = function()
                ShopRodux:dispatch{
                    type = "Update",
                    Visible = true
                }
            end,
        }),
        CashCurrency = Create(CurrencySidebar, {
            ButtonGradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(26, 255, 0)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(154, 255, 123))
            }),
            Currency = props.Cash,
            Image = "rbxassetid://103682553516230",
            LayoutOrder = 2,
            Callback = function()
                ShopRodux:dispatch{
                    type = "Update",
                    Visible = true
                }
            end,
        }),

        --> Buttons

        ShopButton = Create(SidebarButton, {
            ButtonGradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(26, 255, 0)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(154, 255, 123))
            }),
            Text = "SHOP",
            LayoutOrder = 3,
            Callback = function()
                ShopRodux:dispatch{
                    type = "ButtonPress"
                }
                Sounds.Click:Play()
            end,    
        }),
        SkinsButton = Create(SidebarButton, {
            ButtonGradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(222, 88, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 24, 255))
            }),
            Text = "SKINS",
            LayoutOrder = 4,
            Callback = function()
                InventoryRodux:dispatch{
                    type = "ButtonPress"
                }
                Sounds.Click:Play()
            end,
        }),
        TimedRewardsButton = Create(SidebarButton, {
            ButtonGradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 4)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 135, 137))
            }),
            Text = "TIMED REWARDS",
            LayoutOrder = 5,
            Callback = function()
                TimedRewardsRodux:dispatch{
                    type = "ButtonPress"
                }
                Sounds.Click:Play()
            end,
        }),
        --[[DAILYREWARDS = Create(SidebarButton, {
            ButtonGradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 16)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 110, 26))
            }),
            Text = "DAILY REWARDS",
            LayoutOrder = 4,
        }),]]
        --[[TIMEDREWARDS = Create(SidebarButton, {
            ButtonGradient = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 4)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 135, 137))
            }),
            Text = "TIMED REWARDS",
            LayoutOrder = 4,
        }),]]
      })
end

SidebarFrame = RoactRodux.connect(
    function(state, props)
        return {
            PlayButton = state.PlayButton,
            BottomBar = state.BottomBar,
            Sidebar = state.Sidebar,
            Gems = state.Gems,
            Cash = state.Cash,
        }
    end,
    function(dispatch)
        return {

        }
    end
)(SidebarFrame)

return SidebarFrame