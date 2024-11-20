local BASE_INCREMENT = 0.001  -- Base amount of growth for small sizes
local GROWTH_DECAY = 0.5  -- Controls how quickly growth slows as size increases
local MAX_SIZE = 35  -- Maximum size achievable

local function calculateRatSize(currentSize)
    return math.min(1 + (currentSize*0.1), MAX_SIZE)
end

return calculateRatSize
