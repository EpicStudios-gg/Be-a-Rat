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

--> Relevant Stores
local HUDStore = require(Rodux.HUD)
local ShopStore = require(Rodux.Shop)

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
            PlayButton = true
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

local testDeathScreen = Create("ScreenGui", {
    ResetOnSpawn = true,
    IgnoreGuiInset = false,
    Name = "DEATH",
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, {
    DeathScreen = Create(require(UI.DeathScreen))
})


Roact.mount(HudUi, PlayerGui)
Roact.mount(SidebarUi, PlayerGui)
Roact.mount(ShopUi, PlayerGui)
Roact.mount(testDeathScreen, PlayerGui)