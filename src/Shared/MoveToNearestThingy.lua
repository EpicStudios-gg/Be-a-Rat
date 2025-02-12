local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Promise = require(ReplicatedStorage.Packages.promise)
local Knit = require(ReplicatedStorage.Packages.knit)

Knit.OnStart():await()

local CharacterService = Knit.GetService("CharacterService")

local MoveTo = {}

local CollectionService = game:GetService("CollectionService")
local Players = game:GetService("Players")

local function findNearestFood(player)
    local Sizes = CharacterService.Sizes:Get()
    local MySize = Sizes[player.Name]
    local character = player.Character
    if not character or not character:FindFirstChild("HumanoidRootPart") then return nil end

    local rootPart = character.HumanoidRootPart
    local nearestFood = nil
    local shortestDistance = math.huge

    -- Get all objects tagged as "Food"
    local foodItems = CollectionService:GetTagged("Food")
    
    for _, food in pairs(foodItems) do
        if food:IsA("BasePart") or food:IsA("Model") then -- Ensure it's a valid part
        if not food:GetAttribute("Size") then continue end
            if food:GetAttribute("Size") <= math.clamp(MySize, 1, math.huge) then 
                local distance = (food:GetPivot().Position - rootPart.Position).Magnitude
                if distance < shortestDistance then
                    shortestDistance = distance
                    nearestFood = food
                end
            end
        end
    end

    return nearestFood
end

function MoveTo.MoveToPortal(Humanoid: Humanoid)
    return Promise.new(function(resolve, reject)
        Humanoid:MoveTo(Vector3.new(1329.407, 266.353, 245.114))
        Humanoid.MoveToFinished:Wait()
        resolve()
    end)
end

function MoveTo.MoveToNearestFood(Player: Player, Humanoid: Humanoid, NearestFood)
    return Promise.new(function(Resolve, Reject)
        Humanoid:MoveTo(NearestFood:GetPivot().Position)
    end)
end

function MoveTo.Wait()
    return Promise.new(function(Resolve, Reject)
        task.wait(5)
        Resolve()
    end)
end

function MoveTo.NearestFood(Player: Player)
    local Character = Player.Character or Player.CharacterAdded:Wait()
    local Humanoid: Humanoid = Character:WaitForChild("Humanoid")
    local IsRat = Character:HasTag("EdibleRat")

    if not IsRat then
        local Promises = {
            MoveTo.MoveToPortal(Humanoid),
            MoveTo.Wait()
        }
        return Promise.race(Promises)
    else
        local NearestFood = findNearestFood(Player)
        local Promises = {
            MoveTo.MoveToNearestFood(Player, Humanoid, NearestFood),
            MoveTo.Wait(),
            Promise.new(function(Resolve, Reject)
                NearestFood.Destroying:Wait()
                Resolve()
            end)
        }
        return Promise.race(Promises)
    end
end

return MoveTo