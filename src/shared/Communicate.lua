local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local byteNet = require(Packages.bytenet)

local Packets = {}

Packets.Data = byteNet.defineNamespace("data", function()
    return {
        Coins = byteNet.definePacket({
            value = byteNet.uint32,
        }),
        Gems = byteNet.definePacket({
            value = byteNet.uint32
        }),
        SizeMultiplier = byteNet.definePacket({
            value = byteNet.uint32
        }),
        Nukes = byteNet.definePacket({
            value = byteNet.uint32,
        }),
        Shields = byteNet.definePacket({
            value = byteNet.uint32
        }),
        Skins = byteNet.definePacket({
            value = byteNet.map(byteNet.string, byteNet.string)
        })
    }
end)

return Packets