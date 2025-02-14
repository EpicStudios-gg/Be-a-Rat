local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Trove = require(Packages.trove)
local Component = require(Packages.component)
local Knit = require(Packages.knit)
local Roact = require(Packages.roact)
local PolicyService = game:GetService("PolicyService")

local Player = Players.LocalPlayer

local Success,Result = pcall(function()
    return PolicyService:GetPolicyInfoForPlayerAsync(Player)
end)

local EggData = require(ReplicatedStorage.Shared.Eggs)

local PromptComponent = require(ReplicatedStorage.Client.UI.Prompt)
local EggProximityComponent = require(ReplicatedStorage.Client.UI.EggProximity)

local Eggs = Component.new{ Tag = "Egg" }

local LootboxService = Knit.GetService("LootboxService")
local NotificationController = Knit.GetController("NotificationController")

function Eggs:Construct()
    self._trove = Trove.new()

    self.Prompt = Instance.new("ProximityPrompt")
    self.Prompt.ActionText = "Buy" --> Eventually add pricing in.
    self.Prompt.RequiresLineOfSight = false
    self.Prompt.MaxActivationDistance = 30
    self.Prompt.Parent = self.Instance.Parent.Stands:WaitForChild("Rail")
    self.Prompt.Style = Enum.ProximityPromptStyle.Custom

    self._trove:Add(self.Prompt)
end

function Eggs:Start()
    
    self.EggUi = Roact.createElement(EggProximityComponent, {
        EggName = self.Instance.Name,
        EggPrice = EggData[self.Instance.Name].Price,
        Adornee = self.Instance.Parent.Stands:FindFirstChild("Special", true),
        PurchaseCallback = function()
            self:CreateUi()
        end,
        AttachedPrompt = self.Prompt,
    })

    self.mountedEggUI = Roact.mount(self.EggUi, Players.LocalPlayer:WaitForChild("PlayerGui"))
    self._trove:Add(function()
        Roact.unmount(self.mountedEggUI)
    end)

    self.Prompt.Triggered:Connect(function()
        self:CreateUi()
    end)
end

function Eggs:CreateUi()
    local newUI
    local mounted
    newUI = Roact.createElement(PromptComponent, {
        Message = `Would you like to buy this {self.Instance.Name} egg for {EggData[self.Instance.Name].Price} cash?`,
        YesCallback = function()
            if Success then
                if Result.ArePaidRandomItemsRestricted then
                    NotificationController:Notify(`Random items are banned in your region!`, `Negative`)
                    return
                end
            end
            LootboxService:PurchaseEgg(self.Instance.Name):andThen(function(result, item)
                if result then
                    Knit.GetController("ProductController"):HatchEgg(self.Instance.Name, item)
                else
                    NotificationController:Notify(`You need more cash to purchase this Egg!`, `Negative`)
                end
            end)
            Roact.unmount(mounted)
        end,
        NoCallback = function()
            Roact.unmount(mounted)
        end,
        CloseCallback = function()
            Roact.unmount(mounted)
        end,
    })

    mounted = Roact.mount(newUI, Players.LocalPlayer.PlayerGui)

    return newUI
end

function Eggs:Stop()
    self._trove:Destroy()
end

return Eggs