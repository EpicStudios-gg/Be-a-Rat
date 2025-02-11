local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)
local Zone = require(Packages.zoneplus)

local ZoneController = Knit.CreateController{
    Name = "ZoneController",
}

local Rodux = ReplicatedStorage.Client.Rodux
local HUD = require(Rodux.HUD)

function ZoneController:KnitStart()
    CharacterService = Knit.GetService("CharacterService")

    TeleportZone = Zone.new(workspace.Zones.Teleport)
    VIPZone = Zone.new(workspace.Zones.VIPTeleport)

    TeleportZone.localPlayerEntered:Connect(function(Player: Player)
        CharacterService:LoadRat():andThen(function(Result)
            if Result then
                HUD:dispatch{
                    type = "Update",
                    Sidebar = false,
                    PlayButton = false,
                    BottomBar = true
                }
            else
                HUD:dispatch{
                    type = "Update",
                    Sidebar = true,
                    PlayButton = true,
                    BottomBar = true
                }
            end
        end)
    end)

    VIPZone.localPlayerEntered:Connect(function(Player: Player)
        if not Players.LocalPlayer:HasTag("VIP") then
            MarketplaceService:PromptGamePassPurchase(Players.LocalPlayer, 960137845)
            return
        end
        CharacterService:LoadRat():andThen(function(Result)
            if Result then
                HUD:dispatch{
                    type = "Update",
                    Sidebar = false,
                    PlayButton = false,
                    BottomBar = true
                }
            else
                HUD:dispatch{
                    type = "Update",
                    Sidebar = true,
                    PlayButton = true,
                    BottomBar = true
                }
            end
        end)
    end)

    CharacterService.CloseButtons:Connect(function()
        HUD:dispatch{
            type = "Update",
            Sidebar = false,
            PlayButton = false,
            BottomBar = true
        }
    end)
end

return ZoneController