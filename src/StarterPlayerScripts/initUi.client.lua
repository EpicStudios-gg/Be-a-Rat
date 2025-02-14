local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Roact = require(Packages.roact)
local RoactRodux = require(Packages["roact-rodux"])

--> Roact Methods
local Create = Roact.createElement
local Ref = Roact.createRef
local Binding = Roact.createBinding
local Fragment = Roact.createFragment
local Context = Roact.createContext

Knit.OnStart():await()

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local UI = ReplicatedStorage.Client.UI
local Rodux = ReplicatedStorage.Client.Rodux

--> Relevant Components
local BottomButtonFrame = require(UI.BottomButtonFrame)
local SidebarFrame = require(UI.SidebarFrame)
local ShopFrame = require(UI.ShopFrame)
local InventoryFrame = require(UI.Inventory)
local AutoFarmButton = require(UI.AutoFarmButton)
local DailyRewards = require(UI.DailyRewardUI)
local TimedRewards = require(UI.PlaytimeRewards)

--> Relevant Stores
local HUDStore = require(Rodux.HUD)
local ShopStore = require(Rodux.Shop)
local InventoryStore = require(Rodux.Inventory)
local AutoFarmStore = require(Rodux.AutoFarm)
local DailyRewardsStore = require(Rodux.DailyRewards)
local TimedRewardsStore = require(Rodux.TimedRewards)

local HudUi = Create("ScreenGui", {
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    Name = "Hud",
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, {
    StoreProvider = Create(RoactRodux.StoreProvider, {
        store = HUDStore
    }, {
        BottomButtonFrame = Create(BottomButtonFrame, {
            Sidebar = true,
            BottomBar = true,
            PlayButton = true
        }),
    })
})

local SidebarUi = Create("ScreenGui", {
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    Name = "Sidebar",
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, {
    StoreProvider = Create(RoactRodux.StoreProvider, {
        store = HUDStore
    }, {
        SidebarFrame = Create(SidebarFrame, {
            Sidebar = true,
            BottomBar = true,
            PlayButton = true,
            Cash = 0,
            Gems = 0,
        })
    })
})

local ShopUi = Create("ScreenGui", {
    ResetOnSpawn = false,
    IgnoreGuiInset = false,
    Name = "Shop",
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, {
    StoreProvider = Create(RoactRodux.StoreProvider, {
        store = ShopStore
    }, {
        ShopFrame = Create(ShopFrame, {
            Visible = false,
        })
    })
})

local AutoFarmUi = Create("ScreenGui", {
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    Name = "AutoFarm",
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, {
    StoreProvider = Create(RoactRodux.StoreProvider, {
        store = AutoFarmStore
    }, {
        AutoFarmButton = Create(AutoFarmButton, {

        })
    })
})

local DailyRewardsUI = Create("ScreenGui", {
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, {
    StoreProvider = Create(RoactRodux.StoreProvider, {
        store = DailyRewardsStore
    }, {
        DailyRewards = Create(DailyRewards, {
            RewardsToClaim = {},
        })
    })
})

local TimedRewardsUI = Create("ScreenGui", {
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, {
    StoreProvider = Create(RoactRodux.StoreProvider, {
        store = TimedRewardsStore
    }, {
        TimedRewards = Create(TimedRewards, {
            Visible = false,
        })
    })
})

local InventoryUi = Create("ScreenGui", {
    ResetOnSpawn = false,
    IgnoreGuiInset = false,
    Name = "Inventory",
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, {
    StoreProvider = Create(RoactRodux.StoreProvider, {
        store = InventoryStore
    }, {
        InventoryFrame = Create(InventoryFrame, {
            Visible = false,
        })
    })
})



Roact.mount(HudUi, PlayerGui, `HUD`)
Roact.mount(SidebarUi, PlayerGui, `Sidebar`)
Roact.mount(ShopUi, PlayerGui, `Shop`)
Roact.mount(InventoryUi, PlayerGui, `Inventory`)
Roact.mount(AutoFarmUi, PlayerGui, 'AutoFarm')
Roact.mount(DailyRewardsUI, PlayerGui, 'DailyRewards')
Roact.mount(TimedRewardsUI, PlayerGui, 'TimedRewards')
--Roact.mount(testDeathScreen, PlayerGui)