local MAX_SIZE = 15
local a = 3
local b = 1

local function calculateRatSize(foodEaten)
    local size = a * math.log(b * foodEaten + 1)
    return math.min(size, MAX_SIZE)
end


return calculateRatSize