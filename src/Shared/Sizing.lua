-- Function to calculate level based on XP
local function getLevelFromXP(xp)
    local maxLevel = 35 -- Maximum level cap
    local maxXP = 500000 -- XP required to reach max level
    local exponent = 0.5 -- Lower exponent for much slower growth
    local k = (maxLevel - 1) / (math.log(maxXP + 1) ^ exponent) -- Recalculate scaling factor
    k = k/10

    -- Calculate level using the slower progressive formula
    local level = k * (math.log(xp + 1) ^ exponent) + 1

    -- Ensure level doesn't exceed the maximum level
    if level > maxLevel then
        level = maxLevel
    end

    print(level)

    return level
end

return getLevelFromXP