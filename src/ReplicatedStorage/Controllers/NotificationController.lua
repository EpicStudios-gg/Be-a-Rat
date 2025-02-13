local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Roact = require(Packages.roact)

local CashRewardComponent = require(ReplicatedStorage.Client.UI.CashReward)

local NotificationController = Knit.CreateController{
    Name = "NotificationController",
}

function NotificationController:KnitStart()
    CharacterService = Knit.GetService("CharacterService")

    CharacterService.CashReward:Connect(function(Reward)
        self:AwardMoney(Reward)
    end)
end

function NotificationController:AwardMoney(Amount: number)
    print(`Player has been awarded {Amount}`)

    local CashRewardComponent = Roact.createElement(CashRewardComponent, {
        Amount = Amount
    })

    local ScreenGui = Roact.mount(CashRewardComponent, Players.LocalPlayer.PlayerGui, "MoneyReward")

    task.wait(3)

    Roact.unmount(ScreenGui)
end

function NotificationController:Notify(Msg: string, Context: string)
    local MsgTemplate = if Context == "Positive" then Players.LocalPlayer.PlayerGui.NotificationBar.MsgFrame.PositiveMsg else Players.LocalPlayer.PlayerGui.NotificationBar.MsgFrame.NegativeMsg
    local newTemplate = MsgTemplate:Clone()
    newTemplate.Text = Msg
    newTemplate.Parent = MsgTemplate.Parent
    newTemplate.Visible = true
    newTemplate:TweenSize(UDim2.fromScale(1, 0.1), Enum.EasingDirection.Out, Enum.EasingStyle.Back, 0.25, true)
    SoundService.Notification:Play()
    task.delay(3, function()
        local delete = TweenService:Create(newTemplate, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Size = UDim2.fromScale(1, 0),
        })
        delete:Play()
        delete.Completed:Wait()
        newTemplate:Destroy()
    end)
end

return NotificationController