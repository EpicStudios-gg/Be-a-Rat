local ReplicatedStorage = game:GetService("ReplicatedStorage")
local communicate = require(ReplicatedStorage.Shared.Communicate)

communicate.Data.Coins.listen(function(data)
    print(data.value)
end)