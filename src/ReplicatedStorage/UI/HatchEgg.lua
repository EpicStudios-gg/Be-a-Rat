local Lighting = game:GetService("Lighting")
local ProximityPromptService = game:GetService("ProximityPromptService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)
local Shake = require(Packages.shake)

local HudRodux = require(ReplicatedStorage.Client.Rodux.HUD)

local Egg = Roact.Component:extend("Egg")

local Create = Roact.createElement
local Ref = Roact.createRef
local Binding = Roact.createBinding

local function ShakeEgg(model, Magnitude)
    if not model or not model.PrimaryPart then
        warn("Model is nil or does not have a PrimaryPart set!")
        return
    end

    local primaryPart = model.PrimaryPart
    local originalCFrame = primaryPart.CFrame

    local shakeMagnitude = Magnitude -- The maximum distance the model moves during shaking
    local shakeDuration = 0.2 -- The duration of the shake
    local shakeSteps = 10 -- Number of shake steps

    local tweens = {}

    -- Create shake animation keyframes
    for i = 1, shakeSteps do
        local offsetX = math.random(-shakeMagnitude * 100, shakeMagnitude * 100) / 100
        local offsetY = math.random(-shakeMagnitude * 100, shakeMagnitude * 100) / 100
        local offsetZ = math.random(-shakeMagnitude * 100, shakeMagnitude * 100) / 100

        local targetCFrame = originalCFrame * CFrame.new(offsetX, offsetY, offsetZ)

        local tweenInfo = TweenInfo.new(shakeDuration / shakeSteps, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)
        local tween = TweenService:Create(primaryPart, tweenInfo, {CFrame = targetCFrame})

        table.insert(tweens, tween)
    end

    -- Add the final tween to return to the original position
    local finalTweenInfo = TweenInfo.new(shakeDuration / shakeSteps, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)
    local finalTween = TweenService:Create(primaryPart, finalTweenInfo, {CFrame = originalCFrame})
    table.insert(tweens, finalTween)

    -- Play the tweens sequentially
    local function playTween(index)
        if index > #tweens then return end
        local tween = tweens[index]
        tween:Play()
        tween.Completed:Connect(function()
            playTween(index + 1)
        end)
    end

    playTween(1)
end

local function SpinModel(model, duration)
    if not model or not model:FindFirstChild("HumanoidRootPart") then
        warn("Model is nil or does not have a HumanoidRootPart!")
        return
    end

    local rootPart = model.HumanoidRootPart
    local originalCFrame = rootPart.CFrame

    local spinInfo = TweenInfo.new(duration, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1) -- -1 repeats infinitely
    local spinGoal = {CFrame = originalCFrame * CFrame.Angles(0, math.rad(360), 0)}

    local spinTween = TweenService:Create(rootPart, spinInfo, spinGoal)
    spinTween:Play()

    -- Stop the spinning tween if needed (example usage):
    -- spinTween:Cancel()
end

function Egg:init(props)
    self:setState{
        object = props.Egg:Clone(),
        hatch = props.HatchedItem:Clone(),
        Cracks = 0,
        Opened = false,
    }
    self.CamRef = Ref()
    self.CamRef2 = Ref()
    self.ViewportRef = Ref()
    self.ViewportFrameRef = Ref()
    self.newViewportFrameRef = Ref()
    self.ViewportRef2 = Ref()
    self.WhiteScreen = Ref()
end

function Egg:didMount()
    if self.state.object then
        self.state.object.Parent = self.ViewportRef:getValue()
        self.state.object:PivotTo(CFrame.new(0, 0, 0))
        TweenService:Create(Lighting.Blur, TweenInfo.new(0.5), {
            Size = 15,
        }):Play()
        HudRodux:dispatch{
            Sidebar = false,
            PlayButton = false,
            BottomBar = false,
            type = "Update",
        }
        ProximityPromptService.Enabled = false
    end
    if self.state.hatch then
        self.state.hatch.Parent = self.ViewportRef2:getValue()
        self.state.hatch:PivotTo(CFrame.new(0, 0, 0)*CFrame.fromEulerAnglesXYZ(0, 180, 0) - Vector3.new(0, self.state.hatch.Humanoid.HipHeight/2, 0))
    end
end

function Egg:willUnmount()
    ProximityPromptService.Enabled = true
    TweenService:Create(Lighting.Blur, TweenInfo.new(0.5), {
        Size = 0,
    }):Play()
    HudRodux:dispatch{
        Sidebar = true,
        PlayButton = true,
        BottomBar = true,
        type = "Update",
    }
    TweenService:Create(self.newViewportFrameRef:getValue(), TweenInfo.new(0.25), {Size = UDim2.fromScale(0, 0)}):Play()
end

function Egg:willUpdate(nextProps, nextState)

end

function Egg:render()
    return Create("ScreenGui", {
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    }, {
        --> Children
        ViewportFrame = Create("ViewportFrame", {
            Size = UDim2.fromScale(0.75, 0.75),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            ZIndex = 1,
            CurrentCamera = self.CamRef,
            BackgroundTransparency = 1,
            [Roact.Ref] = self.ViewportFrameRef
        }, {
            WorldModel = Create("WorldModel", {
                [Roact.Ref] = self.ViewportRef,
            }, {

            })
        }),

        --> Children
        ViewportFrame2 = Create("ViewportFrame", {
            Size = UDim2.fromScale(0, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            ZIndex = 1,
            CurrentCamera = self.CamRef2,
            BackgroundTransparency = 1,
            [Roact.Ref] = self.newViewportFrameRef
        }, {
            WorldModel = Create("WorldModel", {
                [Roact.Ref] = self.ViewportRef2,
            }, {

            }),
            TextLabel = Create("TextLabel", {
              FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
              Text = `{self.props.HatchedItem.Name} hatched!`,
              TextColor3 = Color3.fromRGB(255, 255, 255),
              TextScaled = true,
              TextSize = 14,
              TextWrapped = true,
              AnchorPoint = Vector2.new(0.5, 0),
              BackgroundColor3 = Color3.fromRGB(255, 255, 255),
              BackgroundTransparency = 1,
              BorderColor3 = Color3.fromRGB(0, 0, 0),
              BorderSizePixel = 0,
              Position = UDim2.fromScale(0.5, 0.7),
              Size = UDim2.fromScale(0.8, 0.1),
            }, {
              UIStroke2 = Create("UIStroke", {
                Thickness = 2.5,
              }),
            }),
        }),

        WhiteScreen = Create("Frame", {
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            [Roact.Ref] = self.WhiteScreen,
            ZIndex = 5,
        }),

        Camera = Create("Camera", {
            [Roact.Ref] = self.CamRef,
            CFrame = CFrame.new(Vector3.new(0, 0, 10), Vector3.new(0, 0, 0)),
        }),
        Camera2 = Create("Camera", {
            [Roact.Ref] = self.CamRef2,
            CFrame = CFrame.new(Vector3.new(0, 0, 10), Vector3.new(0, 0, 0)),
        }),

        ReactButton = Create("TextButton", {
            Size = UDim2.fromScale(0.6, 0.6),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            BackgroundTransparency = 1,
            Text = "",
            ZIndex = 2,
            [Roact.Event.Activated] = function()
                if self.state.Opened then return end
                if self.state.Cracks < 2 then
                    if self.state.Cracks == 0 then
                        SoundService.EggCrack:Play()
                        ShakeEgg(self.state.object, 0.5)
                    else
                        SoundService.EggCrack2:Play()
                        ShakeEgg(self.state.object, 1)
                    end
                    self:setState(function(state)
                        return {
                            object = state.object,
                            hatch = state.hatch,
                            Cracks = state.Cracks + 1,
                        }
                    end)
                else
                    SoundService.EggOpened:Play()
                    --> Hatch Egg.
                    self:setState(function(state)
                        return {
                            object = state.object,
                            hatch = state.hatch,
                            Cracks = 2,
                            Opened = true
                        }
                    end)

                    TweenService:Create(self.WhiteScreen:getValue(), TweenInfo.new(0.25), {BackgroundTransparency = 0}):Play()
                    TweenService:Create(self.ViewportFrameRef:getValue(), TweenInfo.new(0.25), {Size = UDim2.fromScale(0, 0)}):Play()
                    task.wait(1)
                    TweenService:Create(self.newViewportFrameRef:getValue(), TweenInfo.new(0.25), {Size = UDim2.fromScale(0.75, 0.75)}):Play()
                    TweenService:Create(self.WhiteScreen:getValue(), TweenInfo.new(0.25), {BackgroundTransparency = 1}):Play()
                    task.wait(0.5)
                    SpinModel(self.state.hatch, 1)
                    task.wait(2)
                    self.props.Unmount()
                end
            end,
        }),
    })
end

return Egg