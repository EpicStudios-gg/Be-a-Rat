local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local Knit = require(Packages.knit)

return function (context, Player: Player)
    Knit.GetService("CharacterService"):LoadRat(Player)
end