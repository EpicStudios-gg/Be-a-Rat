local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Trove = require(Packages.trove)
local Component = require(Packages.component)
local Knit = require(Packages.knit)
local Roact = require(Packages.roact)

local EggData = require(ReplicatedStorage.Shared.Eggs)

local PromptComponent = require(ReplicatedStorage.Client.UI.Prompt)

local Eggs = Component.new{ Tag = "Egg" }

local LootboxService = Knit.GetService("LootboxService")

function Eggs:Construct()
    self._trove = Trove.new()

    self.Prompt = Instance.new("ProximityPrompt")
    self.Prompt.ActionText = "Buy" --> Eventually add pricing in.
    self.Prompt.RequiresLineOfSight = false
    self.Prompt.Parent = self.Instance.Parent.Stands:WaitForChild("Rail")

    self._trove:Add(self.Prompt)
end

function Eggs:Start()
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
            LootboxService:PurchaseEgg(self.Instance.Name):andThen(function(result, item)
                if result then
                    warn(item)
                    Knit.GetController("ProductController"):HatchEgg(self.Instance.Name, item)
                else
                    warn(`fail`)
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