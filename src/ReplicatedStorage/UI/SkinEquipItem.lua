local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Packages = ReplicatedStorage.Packages
local Roact = require(Packages.roact)
local Knit = require(Packages.knit)

local Rats = require(ReplicatedStorage.Shared.Rats)

local SkinEquipItem = Roact.PureComponent:extend("SkinEquipItem")

local Create = Roact.createElement
local Ref = Roact.createRef

local NotificationController = Knit.GetController("NotificationController")

SkinEquipItem.defaultProps = {
    RatName = "Basic",
    RatModel = ReplicatedStorage.Assets.Rats.BasicRat,
    EquippedRat = "Basic",
}


function SkinEquipItem:init(props)
    self:setState{
        object = props.RatModel:Clone(),
    }
    self.CamRef = Ref()
    self.ViewportRef = Ref()
    self.ViewportFrameRef = Ref()
    self.Checkmark = Ref()
    self.rotation = 0
end

function SkinEquipItem:didMount()
    if self.state.object then
        self.state.object.Parent = self.ViewportRef:getValue()
        self.state.object:PivotTo(CFrame.new(0, 0, 0))
        self.CFrameValue = Instance.new("CFrameValue")

        self.connect = RunService.RenderStepped:Connect(function(dt)
            self.rotation += 0.0025
            self.CFrameValue.Value = CFrame.new(0, 0, 0)*CFrame.fromEulerAnglesXYZ(0, self.rotation, 0)
        end)

        self.CFrameValue.Changed:Connect(function()
            self.state.object:PivotTo(self.CFrameValue.Value)
        end)
    end
end

function SkinEquipItem:willUnmount()
    self.CFrameValue:Destroy()
    self.connect:Disconnect()
end

function SkinEquipItem:willUpdate(nextProps, nextState)
    if nextProps.EquippedRat == self.props.RatName then
        TweenService:Create(self.Checkmark:getValue(), TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.fromScale(0.2, 0.2)
        }):Play()
    else
        TweenService:Create(self.Checkmark:getValue(), TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Size = UDim2.fromScale(0, 0)
        }):Play()
    end
end

function SkinEquipItem:render()
    return Create("Frame", {
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    }, {
        Corner = Create("UICorner", {
            CornerRadius = UDim.new(0.25, 0),
        }),
        Stroke = Create("UIStroke", {
            Thickness = 2,
            Color = Color3.fromRGB(0, 0, 0),
        }),
        SkinName = Create("TextLabel", {
            Size = UDim2.fromScale(0.7, 0.2),
            Position = UDim2.fromScale(0.15, 0.8),
            FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            TextScaled = true,
            TextColor3 = Color3.fromRGB(0, 0, 0),
            Text = self.props.RatName,
            BackgroundTransparency = 1,
        }),
        GrowthAccelerator = Create("TextLabel", {
            Size = UDim2.fromScale(0.7, 0.2),
            Position = UDim2.fromScale(0.15, -0.05),
            FontFace = Font.new("rbxasset://fonts/families/FredokaOne.json"),
            TextScaled = true,
            TextColor3 = Color3.fromRGB(0, 0, 0),
            Text = `x{Rats[self.props.RatName].GrowthAccelerator} Size`,
            BackgroundTransparency = 1,
        }),
        Camera = Create("Camera", {
            [Roact.Ref] = self.CamRef,
            CFrame = CFrame.new(Vector3.new(0, 1.5, -6), Vector3.new(0, 1, 0)),
        }),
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
        Checkmark = Create("ImageLabel", {
            Size = UDim2.fromScale(0, 0),
            SizeConstraint = Enum.SizeConstraint.RelativeXX,
            Position = UDim2.fromScale(0.725, 0.65),
            Image = "rbxassetid://103296504743844",
            ImageTransparency = 0,
            BackgroundTransparency = 1,
            [Roact.Ref] = self.Checkmark,
            ZIndex = 2,
        }),
        Button = Create("TextButton", {
            Size = UDim2.fromScale(1, 1),
            ZIndex = 5,
            BackgroundTransparency = 1,
            Text = "",
            [Roact.Event.Activated] = function()
                Knit.GetService("InventoryService"):Equip(self.props.RatName):andThen(function(Result, Message)
                    if Result then
                        NotificationController:Notify(Message, `Positive`)
                        SoundService.EquipSound:Play()
                    else
                        NotificationController:Notify(Message, `Negative`)
                    end
                end)
            end,
            [Roact.Event.MouseEnter] = function()
                self.ViewportFrameRef:getValue():TweenSize(UDim2.fromScale(0.9, 0.9), Enum.EasingDirection.Out, Enum.EasingStyle.Back, 0.25, true)
            end,
            [Roact.Event.MouseLeave] = function()
                self.ViewportFrameRef:getValue():TweenSize(UDim2.fromScale(0.75, 0.75), Enum.EasingDirection.Out, Enum.EasingStyle.Back, 0.25, true)
            end,
        })
    })
end

return SkinEquipItem