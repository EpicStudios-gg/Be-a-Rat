local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Packages = ReplicatedStorage.Packages
local CmdR = require(ReplicatedStorage:WaitForChild("CmdrClient"))

CmdR:SetActivationKeys({ Enum.KeyCode.F2 })