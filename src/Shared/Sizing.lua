local BASE_GROWTH = 1.05  -- Base multiplier for growth
local GROWTH_EXPONENT = 0.8  -- Controls diminishing returns
local MAX_SIZE = 1e6  -- Maximum size achievable

local function calculateRatSize(currentSize, foodSize)
    -- Growth factor scales based on current size and food size
    local growth = (foodSize^GROWTH_EXPONENT) * BASE_GROWTH
    local newSize = currentSize + growth
    return math.min(newSize, MAX_SIZE)
end

return calculateRatSize
