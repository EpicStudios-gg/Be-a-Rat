local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

local Nuke = {}

function Nuke:Fire(Player: Player)
    local ProductService = Knit.GetService("ProductService")
    local CharacterService = Knit.GetService("CharacterService")

    -- Player is the player unaffected by the nuke.
    SoundService.NukeSound:Play()
    task.wait(3)
    ProductService.Client.NukeLighting:FireAll()
    task.wait(2)
    SoundService.NukeSound:Stop()
    SoundService.explosion:Play()
    for _,Plr in (Players:GetPlayers()) do
        if not Plr:GetAttribute("IsRat") then continue end
        if Plr:GetAttribute("Shield") then continue end 
        if Plr == Player then continue end
        CharacterService:ForceKill(Plr) 
    end
end

function Nuke:AndSteal(Player: Player)
    local ProductService = Knit.GetService("ProductService")
    local CharacterService = Knit.GetService("CharacterService")

    -- Player is the player unaffected by the nuke.
    SoundService.NukeSound:Play()
    task.wait(3)
    ProductService.Client.NukeLighting:FireAll()
    task.wait(2)
    SoundService.NukeSound:Stop()
    SoundService.explosion:Play()
    for _,Plr in (Players:GetPlayers()) do
        if not Plr:GetAttribute("IsRat") then continue end
        if Plr:GetAttribute("Shield") then continue end 
        if Plr == Player then continue end
        CharacterService:ForceKillAndSteal(Player, Plr.Character) 
    end
end

function Nuke:Shield(Player: Player)
    local Highlight = Instance.new("Highlight")
    Highlight.Parent = Player.Character
    Highlight.Adornee = Player.Character
    Highlight.FillColor = Color3.fromRGB(0, 150, 255)
    Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    Highlight.OutlineTransparency = 0
    Highlight.FillTransparency = 0.5

    Player:SetAttribute("Shield", true)
    task.delay(5, function()
        Player:SetAttribute("Shield", false)
        Highlight:Destroy()
    end)
end

return Nuke