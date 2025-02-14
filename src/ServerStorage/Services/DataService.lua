local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local MarketplaceService = game:GetService("MarketplaceService")
local Packages = ReplicatedStorage.Packages
local knit = require(Packages.knit)
local ProfileService = require(Packages.profileservice)
local Promise = require(ReplicatedStorage.Packages.promise)

local dataTemplate = {
    Gems = 0,
    Cash = 0,
	Nukes = 0,
	DoubleSizes = 0,
	Shields = 0,
	EquippedRat = "Basic",
	LastLoginDay = 1,
	LoginStreak = 0,
	RewardsToClaim = {
		[1] = {
			Unlocked = false,
			Claimed = false,
		},
		[2] = {
			Unlocked = false,
			Claimed = false,
		},
		[3] = {
			Unlocked = false,
			Claimed = false,
		},
		[4] = {
			Unlocked = false,
			Claimed = false,
		},
		[5] = {
			Unlocked = false,
			Claimed = false,
		}
	},
	Spins = 1,
    Skins = {
		
    },
    DeveloperProducts = {},
}

local Nuke = require(ReplicatedStorage.Shared.Nuke)

local PurchaseIdLog = 50 -- Maximum number of purchase IDs to store

-- Util files

local GameProfileStore = ProfileService.GetProfileStore("TEST_1", dataTemplate) -- Create a profile store for player data

local Profiles = {} -- Table to store player profiles

-- Create the DataService using Knit
local DataService = knit.CreateService{
	Name = "DataService",
	Client = {
		Profile = knit.CreateProperty({})
	}
}

local Products = {
	[2669019320] = function(Profile, Player: Player) -- Revenge & Steal -- Revenges and takes their size.
		CharacterService = knit.GetService("CharacterService")

		CharacterService:RevengeAndSteal(Player):andThen(function(Msg)
		
		end):catch(warn)--[[function()
			--> Add something here to save in units.
		end)]]
	end,
	[2669019223] = function(Profile: {}, Player: Player) -- Revenge -- kills the person who killed you.
		CharacterService = knit.GetService("CharacterService")

		CharacterService:ForceKill(Player):andThen(function(Msg)
			warn(Msg)
		end):catch(function()
			--> Add something here to save in units.
		end)
	end,
	[2669019130] = function(Profile, Player: Player) -- Respawn -- respawns with the same size.
		CharacterService = knit.GetService("CharacterService")

		CharacterService:Respawn(Player, 1):andThen(function(Msg)
			warn(Msg)
		end):catch(warn)--[[function()
			--> Add something here to save in units.
		end)]]
	end,
	[2669019055] = function(Profile, Player) -- Respawn x2 -- respawns with DOUBLE SIZE.
		CharacterService = knit.GetService("CharacterService")

		CharacterService:Respawn(Player, 2):andThen(function(Msg)
			warn(Msg)
		end):catch(warn)--[[function()
			--> Add something here to save in units.
		end)]]
	end,
	[2655042290] = function(Profile, Player) -- MEGA PACK
		DataService:SetKey(Player, "Nukes", Profile.Data.Nukes + 5)
		DataService:SetKey(Player, "Shields", Profile.Data.Shields + 10)
		DataService:SetKey(Player, "Cash", Profile.Data.Cash + 50000)
		DataService:SetKey(Player, "Gems", Profile.Data.Gems + 500)
		DataService:SetKey(Player, "DoubleSizes", Profile.Data.DoubleSizes + 5)
	end,
	[2655042227] = function(Profile, Player) -- STARTER PACK
		DataService:SetKey(Player, "Nukes", Profile.Data.Nukes + 1)
		DataService:SetKey(Player, "Shields", Profile.Data.Shields + 3)
		DataService:SetKey(Player, "Cash", Profile.Data.Cash + 5000)
		DataService:SetKey(Player, "Gems", Profile.Data.Gems + 100)
		DataService:SetKey(Player, "DoubleSizes", Profile.Data.DoubleSizes + 1)
	end,
	[2655042481] = function(Profile, Player) -- 1x POISON NUKE
		DataService:SetKey(Player, "Nukes", Profile.Data.Nukes + 1)
	end,
	[2992094262] = function(Profile, Player) -- 1x POISON NUKE
		Nuke:AndSteal(Player)
	end,
	[2655042631] = function(Profile, Player) -- 3x POISON NUKE
		DataService:SetKey(Player, "Nukes", Profile.Data.Nukes + 3)
	end,
	[2685612748] = function(Profile, Player) -- 5x POISON NUKE
		DataService:SetKey(Player, "Nukes", Profile.Data.Nukes + 5)
	end,
	[2685613362] = function(Profile, Player) -- 10x POISON NUKE
		DataService:SetKey(Player, "Nukes", Profile.Data.Nukes + 10)
	end,
	[2685613743] = function(Profile, Player) -- 25x POISON NUKE
		DataService:SetKey(Player, "Nukes", Profile.Data.Nukes + 25)
	end,
	[2684646070] = function(Profile, Player) -- 1x Double Sizes
		DataService:SetKey(Player, "DoubleSizes", Profile.Data.DoubleSizes + 1)
	end,
	[2685615691] = function(Profile, Player) -- 3x Double Sizes
		DataService:SetKey(Player, "DoubleSizes", Profile.Data.DoubleSizes + 3)
	end,
	[2685616006] = function(Profile, Player) -- 5x Double Sizes
		DataService:SetKey(Player, "DoubleSizes", Profile.Data.DoubleSizes + 5)
	end,
	[2685616546] = function(Profile, Player) -- 10x Double Sizes
		DataService:SetKey(Player, "DoubleSizes", Profile.Data.DoubleSizes + 10)
	end,
	[2685616938] = function(Profile, Player) -- 25x Double Sizes
		DataService:SetKey(Player, "DoubleSizes", Profile.Data.DoubleSizes + 25)
	end,
	[2684646589] = function(Profile, Player) -- 1x Shield
		DataService:SetKey(Player, "Shields", Profile.Data.Shields + 1)
	end,
	[2685618054] = function(Profile, Player) -- 3x Shield
		DataService:SetKey(Player, "Shields", Profile.Data.Shields + 1)
	end,
	[2685618614] = function(Profile, Player) -- 5x Shield
		DataService:SetKey(Player, "Shields", Profile.Data.Shields + 1)
	end,
	[2685618986] = function(Profile, Player) -- 10x Shield
		DataService:SetKey(Player, "Shields", Profile.Data.Shields + 1)
	end,
	[2685619299] = function(Profile, Player) -- 25x Shield
		DataService:SetKey(Player, "Shields", Profile.Data.Shields + 1)
	end,
	[2685628976] = function(Profile, Player) -- +1K Cash
		DataService:SetKey(Player, "Cash", Profile.Data.Cash + 1000)
	end,
	[2685629721] = function(Profile, Player) -- +2K Cash
		DataService:SetKey(Player, "Cash", Profile.Data.Cash + 2000)
	end,
	[2685630064] = function(Profile, Player) -- +10K Cash
		DataService:SetKey(Player, "Cash", Profile.Data.Cash + 10000)
	end,
	[2685630390] = function(Profile, Player) -- +25K Cash
		DataService:SetKey(Player, "Cash", Profile.Data.Cash + 25000)
	end,
	[2685630846] = function(Profile, Player) -- +100K Cash
		DataService:SetKey(Player, "Cash", Profile.Data.Cash + 100000)
	end,
	[2685626330] = function(Profile, Player) -- +100 Gems
		DataService:SetKey(Player, "Gems", Profile.Data.Gems + 100)
	end,
	[2685626652] = function(Profile, Player) -- +200 Gems
		DataService:SetKey(Player, "Gems", Profile.Data.Gems + 200)
	end,
	[2685626983] = function(Profile, Player) -- +500 Gems
		DataService:SetKey(Player, "Gems", Profile.Data.Gems + 500)
	end,
	[2685627345] = function(Profile, Player) -- +1K Gems
		DataService:SetKey(Player, "Gems", Profile.Data.Gems + 1000)
	end,
	[2685627731] = function(Profile, Player) -- +10K Gems
		DataService:SetKey(Player, "Gems", Profile.Data.Gems + 10000)
	end,
}

local function deepCopy(original)
	local copy = {}
	for k, v in pairs(original) do
		if type(v) == "table" then
			v = deepCopy(v)
		end
		copy[k] = v
	end
	return copy
end


--- Function to check the purchase ID and grant the product.
-- @param profile The player's profile.
-- @param purchase_id The purchase ID to check.
-- @param grantCallback The callback function to grant the product.
-- @return Enum.ProductPurchaseDecision The decision on whether to grant the product or not.
local function PurchaseIdCheckAsync(profile, purchase_id: number, grantCallback: () -> ()): Enum.ProductPurchaseDecision
	if not profile:IsActive() then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	else
		local MetaData = profile.MetaData

		local loggedPurchaseIds = MetaData.MetaTags.ProfilePurchaseIds
		if not loggedPurchaseIds then
			loggedPurchaseIds = {}
			MetaData.MetaTags.ProfilePurchaseIds = loggedPurchaseIds
		end

		if not table.find(loggedPurchaseIds, purchase_id) then
			while #loggedPurchaseIds >= PurchaseIdLog do
				table.remove(loggedPurchaseIds, 1)
			end
			table.insert(loggedPurchaseIds, purchase_id)
			task.spawn(grantCallback)
		end

		local result = nil

		local function checkMetaTags()
			local savedPurchaseIds = MetaData.MetaTagsLatest.ProfilePurchaseIds
			if savedPurchaseIds and table.find(savedPurchaseIds, purchase_id) then
				result = Enum.ProductPurchaseDecision.PurchaseGranted
			end
		end

		checkMetaTags()

		local metaTagsConnection = profile.MetaTagsUpdated:Connect(function()
			checkMetaTags()
			if not profile:IsActive() and not result then
				result = Enum.ProductPurchaseDecision.NotProcessedYet
			end
		end)

		while not result do
			task.wait()
		end

		metaTagsConnection:Disconnect()

		return result
	end
end

--- Function to get the player's profile asynchronously.
-- @param Player The player for which to retrieve the profile.
-- @return any The player's profile.
local function GetPlayerProfileAsync(Player: Player): any
	local profile = Profiles[Player]
	while not profile and Player:IsDescendantOf(Players) do
		task.wait()
		profile = Profiles[Player]
	end
	return profile
end

--- Function to grant a product to the player.
-- @param Player The player to grant the product to.
-- @param ProductId The ID of the product to grant.
local function GrantProduct(Player: Player, ProductId: number)
	local profile = Profiles[Player]
	local product_function = Products[ProductId]
	if product_function then
		product_function(profile, Player)
	else
		warn("Product number "..ProductId.." does not have an attached function.")
	end
end

--- Function called when processing a receipt from a player's purchase.
-- @param receiptInfo The information about the receipt.
-- @return Enum.ProductPurchaseDecision The decision on whether to process the receipt or not.
local function processReceipt(receiptInfo)
	local player = Players:GetPlayerByUserId(receiptInfo.PlayerId)

	if not player then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	local profile = GetPlayerProfileAsync(player)

	if profile then
		return PurchaseIdCheckAsync(
			profile,
			receiptInfo.PurchaseId,
			function()
				GrantProduct(player, receiptInfo.ProductId)
			end
		)
	else
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
end


-- Set the processReceipt function as the handler for processing receipts
MarketplaceService.ProcessReceipt = processReceipt




function DataService:KnitStart()
	local function PlayerAdded(Player: Player)
		local profile = GameProfileStore:LoadProfileAsync("Player_"..Player.UserId)

		if profile then
			profile:AddUserId(Player.UserId)
			profile:Reconcile()
			profile:ListenToRelease(function()
				Profiles[Player] = nil
				Player:Kick("Profile was loaded elsewhere")
			end)

			if Player:IsDescendantOf(Players) then
				Profiles[Player] = profile
				self.Client.Profile:SetFor(Player, deepCopy(profile.Data))
			else
				profile:Release()
			end
		else
			Player:Kick("Profile failed to load")
		end
	end

	-- Spawn the PlayerAdded function for existing players
	for _, Player in ipairs(Players:GetPlayers()) do
		task.spawn(PlayerAdded, Player)
	end

	-- Connect the PlayerAdded function to the PlayerAdded event
	Players.PlayerAdded:Connect(PlayerAdded)

	-- Connect the profile release function to the PlayerRemoving event
	Players.PlayerRemoving:Connect(function(Player: Player)
		local profile = Profiles[Player]
		if profile then
			profile:Release()
		end
	end)
end


-- Function called when Knit starts the service

function DataService:GetKey(Player: Player, Key: string): any
	return Promise.new(function(resolve, reject)
		local Profile = GetPlayerProfileAsync(Player)
		local askedValue = Profile.Data[Key]

		if askedValue then
			resolve(askedValue)
		else
			reject()
		end
	end)
end

function DataService:SetKey(Player: Player, Key: string, Value: any)
	return Promise.new(function(resolve, reject)
		local Profile = GetPlayerProfileAsync(Player)
		local askedValue = Profile.Data[Key]

		if askedValue then
			Profile.Data[Key] = Value
			self.Client.Profile:SetFor(Player, deepCopy(Profile.Data))
			resolve()
		else
			reject()
		end
	end)
end

return DataService