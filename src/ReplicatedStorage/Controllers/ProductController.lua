local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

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

    ProductService.NukeLighting:Connect(function()
        self:SetLighting()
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

return ProductController