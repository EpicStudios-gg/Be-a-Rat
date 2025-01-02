local Lighting = game:GetService("Lighting")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Roact = require(Packages.roact)

local Create = Roact.createElement

local HatchEgg = require(ReplicatedStorage.Client.UI.HatchEgg)

local LightingSetups = {
    Nuke = {
        Bloom = {
            Intensity = 1,
            Size = 56,
            Threshold = 4
        }
    },
    Original = {
        Bloom = {
            Intensity = 0.5,
            Size = 24,
            Threshold = 2,
        }
    },
}

local ProductController = Knit.CreateController{
    Name = "ProductController",
}

function ProductController:KnitStart()
    ProductService = Knit.GetService("ProductService")
    NotificationController = Knit.GetController("NotificationController")

    ProductService.NukeLighting:Connect(function()
        self:SetLighting()
    end)

    MarketplaceService.PromptProductPurchaseFinished:Connect(function(UserId, ProductId, isPurchased)
        local Context = if isPurchased then "Positive" else "Negative"
        local Msg = if isPurchased then `Successful purchase!` else `Purchase unsuccessful!`
        NotificationController:Notify(Msg, Context)
    end)
end

function ProductController:SetLighting()
    TweenService:Create(Lighting.Bloom, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, true, 0), {
        Intensity = LightingSetups.Nuke.Bloom.Intensity,
        Size = LightingSetups.Nuke.Bloom.Size,
        Threshold = LightingSetups.Nuke.Bloom.Threshold
    }):Play()
    TweenService:Create(Lighting.ColorCorrection, TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, true, 0), {
        Brightness = 3,
        Contrast = 1,
        Saturation = 1,
        TintColor = Color3.fromRGB(0, 170, 0),
    }):Play()
end

function ProductController:HatchEgg(EggType: string, ItemToHatch: string)
    local mount

    local Egg = Create(HatchEgg, {
        Egg = ReplicatedStorage.Assets.Eggs[EggType],
        HatchedItem = ReplicatedStorage.Assets.Rats[ItemToHatch.."Rat"],
        Unmount = function()
            Roact.unmount(mount)
        end,
    })

    mount = Roact.mount(Egg, Players.LocalPlayer.PlayerGui)
end

return ProductController