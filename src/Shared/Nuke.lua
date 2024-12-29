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
        if Plr == Player then continue end
        CharacterService:ForceKill(Plr) 
    end
end

return Nuke