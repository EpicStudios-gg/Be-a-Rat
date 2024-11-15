local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Roact = require(Packages.roact)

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

local HudUi = Create("ScreenGui", {
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    Name = "Hud",
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, {
    BottomButtonFrame = Create(BottomButtonFrame),
})

local SidebarUi = Create("ScreenGui", {
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    Name = "Sidebar",
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, {
    SidebarFrame = Create(SidebarFrame)
})

Roact.mount(HudUi, PlayerGui)
Roact.mount(SidebarUi, PlayerGui)