-- Xeno Injector Script: Fly + Teleport + Hitbox+ + NPC Teleport + NoClip
-- Вставь в Xeno и нажми EXECUTE

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")

-- Настройки
local Settings = {
    Fly = {Enabled = false, Speed = 50},
    Hitbox = {Enabled = false, Size = 5},
    Teleport = {Target = nil},
    NoClip = {Enabled = false},
    MenuVisible = true
}

-- Хранилище хитбоксов
local Hitboxes = {}

-- Основной GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "IS1_Menu"
ScreenGui.Parent = CoreGui

-- Главный фрейм
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 350, 0, 550)
MainFrame.Position = UDim2.new(0, 20, 0.5, -275)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
MainFrame.BackgroundTransparency = 0.1
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

-- Закругление
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

-- Тень
local DropShadow = Instance.new("ImageLabel")
DropShadow.Name = "DropShadow"
DropShadow.Size = UDim2.new(1, 6, 1, 6)
DropShadow.Position = UDim2.new(0, -3, 0, -3)
DropShadow.BackgroundTransparency = 1
DropShadow.Image = "rbxassetid://6014261993"
DropShadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
DropShadow.ImageTransparency = 0.5
DropShadow.ScaleType = Enum.ScaleType.Slice
DropShadow.SliceCenter = Rect.new(49, 49, 450, 450)
DropShadow.Parent = MainFrame

-- Заголовок
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 40)
TitleBar.Position = UDim2.new(0, 0, 0, 0)
TitleBar.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = TitleBar

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Name = "TitleLabel"
TitleLabel.Size = UDim2.new(1, -80, 1, 0)
TitleLabel.Position = UDim2.new(0, 10, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "I.S.-1 MENU"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 18
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 30, 0, 30)
CloseButton.Position = UDim2.new(1, -35, 0.5, -15)
CloseButton.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 16
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Parent = TitleBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

-- Контейнер для элементов
local Container = Instance.new("Frame")
Container.Name = "Container"
Container.Size = UDim2.new(1, -20, 1, -60)
Container.Position = UDim2.new(0, 10, 0, 50)
Container.BackgroundTransparency = 1
Container.Parent = MainFrame

local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Name = "ScrollFrame"
ScrollFrame.Size = UDim2.new(1, 0, 1, 0)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 4
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 100)
ScrollFrame.Parent = Container

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 15)
UIListLayout.Parent = ScrollFrame

-- Функция FLY
local FlySection = Instance.new("Frame")
FlySection.Name = "FlySection"
FlySection.Size = UDim2.new(1, 0, 0, 130)
FlySection.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
FlySection.BackgroundTransparency = 0.2
FlySection.Parent = ScrollFrame

local FlyCorner = Instance.new("UICorner")
FlyCorner.CornerRadius = UDim.new(0, 8)
FlyCorner.Parent = FlySection

local FlyLabel = Instance.new("TextLabel")
FlyLabel.Name = "FlyLabel"
FlyLabel.Size = UDim2.new(1, -20, 0, 30)
FlyLabel.Position = UDim2.new(0, 10, 0, 5)
FlyLabel.BackgroundTransparency = 1
FlyLabel.Text = "FLY"
FlyLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
FlyLabel.TextSize = 16
FlyLabel.Font = Enum.Font.GothamSemibold
FlyLabel.TextXAlignment = Enum.TextXAlignment.Left
FlyLabel.Parent = FlySection

local FlyToggle = Instance.new("TextButton")
FlyToggle.Name = "FlyToggle"
FlyToggle.Size = UDim2.new(0, 50, 0, 25)
FlyToggle.Position = UDim2.new(1, -60, 0, 5)
FlyToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
FlyToggle.Text = ""
FlyToggle.Parent = FlySection

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 12)
ToggleCorner.Parent = FlyToggle

local ToggleIndicator = Instance.new("Frame")
ToggleIndicator.Name = "ToggleIndicator"
ToggleIndicator.Size = UDim2.new(0.5, 0, 1, -4)
ToggleIndicator.Position = UDim2.new(0, 2, 0, 2)
ToggleIndicator.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
ToggleIndicator.Parent = FlyToggle

local IndicatorCorner = Instance.new("UICorner")
IndicatorCorner.CornerRadius = UDim.new(0, 10)
IndicatorCorner.Parent = ToggleIndicator

local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Name = "SpeedLabel"
SpeedLabel.Size = UDim2.new(1, -20, 0, 20)
SpeedLabel.Position = UDim2.new(0, 10, 0, 40)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Text = "Speed: " .. Settings.Fly.Speed
SpeedLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
SpeedLabel.TextSize = 14
SpeedLabel.Font = Enum.Font.Gotham
SpeedLabel.TextXAlignment = Enum.TextXAlignment.Left
SpeedLabel.Parent = FlySection

local SpeedSlider = Instance.new("Frame")
SpeedSlider.Name = "SpeedSlider"
SpeedSlider.Size = UDim2.new(1, -20, 0, 20)
SpeedSlider.Position = UDim2.new(0, 10, 0, 65)
SpeedSlider.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
SpeedSlider.Parent = FlySection

local SpeedSliderCorner = Instance.new("UICorner")
SpeedSliderCorner.CornerRadius = UDim.new(0, 4)
SpeedSliderCorner.Parent = SpeedSlider

local SpeedFill = Instance.new("Frame")
SpeedFill.Name = "SpeedFill"
SpeedFill.Size = UDim2.new((Settings.Fly.Speed - 10) / 100, 0, 1, 0)
SpeedFill.BackgroundColor3 = Color3.fromRGB(100, 150, 255)
SpeedFill.Parent = SpeedSlider

local SpeedFillCorner = Instance.new("UICorner")
SpeedFillCorner.CornerRadius = UDim.new(0, 4)
SpeedFillCorner.Parent = SpeedFill

local SpeedButton = Instance.new("TextButton")
SpeedButton.Name = "SpeedButton"
SpeedButton.Size = UDim2.new(1, 0, 1, 0)
SpeedButton.BackgroundTransparency = 1
SpeedButton.Text = ""
SpeedButton.Parent = SpeedSlider

local FlyInstructions = Instance.new("TextLabel")
FlyInstructions.Name = "FlyInstructions"
FlyInstructions.Size = UDim2.new(1, -20, 0, 30)
FlyInstructions.Position = UDim2.new(0, 10, 0, 90)
FlyInstructions.BackgroundTransparency = 1
FlyInstructions.Text = "Controls: W/S/A/D/Space/LCtrl"
FlyInstructions.TextColor3 = Color3.fromRGB(150, 150, 150)
FlyInstructions.TextSize = 12
FlyInstructions.Font = Enum.Font.Gotham
FlyInstructions.TextXAlignment = Enum.TextXAlignment.Left
FlyInstructions.Parent = FlySection

-- Функция TELEPORT TO PLAYER
local TeleportSection = Instance.new("Frame")
TeleportSection.Name = "TeleportSection"
TeleportSection.Size = UDim2.new(1, 0, 0, 150)
TeleportSection.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
TeleportSection.BackgroundTransparency = 0.2
TeleportSection.Parent = ScrollFrame

local TeleportCorner = Instance.new("UICorner")
TeleportCorner.CornerRadius = UDim.new(0, 8)
TeleportCorner.Parent = TeleportSection

local TeleportLabel = Instance.new("TextLabel")
TeleportLabel.Name = "TeleportLabel"
TeleportLabel.Size = UDim2.new(1, -20, 0, 30)
TeleportLabel.Position = UDim2.new(0, 10, 0, 5)
TeleportLabel.BackgroundTransparency = 1
TeleportLabel.Text = "TELEPORT TO PLAYER"
TeleportLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TeleportLabel.TextSize = 16
TeleportLabel.Font = Enum.Font.GothamSemibold
TeleportLabel.TextXAlignment = Enum.TextXAlignment.Left
TeleportLabel.Parent = TeleportSection

local PlayersScroll = Instance.new("ScrollingFrame")
PlayersScroll.Name = "PlayersScroll"
PlayersScroll.Size = UDim2.new(1, -20, 0, 100)
PlayersScroll.Position = UDim2.new(0, 10, 0, 40)
PlayersScroll.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
PlayersScroll.BorderSizePixel = 0
PlayersScroll.ScrollBarThickness = 4
PlayersScroll.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 100)
PlayersScroll.Parent = TeleportSection

local PlayersListLayout = Instance.new("UIListLayout")
PlayersListLayout.Padding = UDim.new(0, 5)
PlayersListLayout.Parent = PlayersScroll

-- Функция TELEPORT TO NPC
local NPCTeleportSection = Instance.new("Frame")
NPCTeleportSection.Name = "NPCTeleportSection"
NPCTeleportSection.Size = UDim2.new(1, 0, 0, 150)
NPCTeleportSection.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
NPCTeleportSection.BackgroundTransparency = 0.2
NPCTeleportSection.Parent = ScrollFrame

local NPCTeleportCorner = Instance.new("UICorner")
NPCTeleportCorner.CornerRadius = UDim.new(0, 8)
NPCTeleportCorner.Parent = NPCTeleportSection

local NPCTeleportLabel = Instance.new("TextLabel")
NPCTeleportLabel.Name = "NPCTeleportLabel"
NPCTeleportLabel.Size = UDim2.new(1, -20, 0, 30)
NPCTeleportLabel.Position = UDim2.new(0, 10, 0, 5)
NPCTeleportLabel.BackgroundTransparency = 1
NPCTeleportLabel.Text = "TELEPORT TO NPC"
NPCTeleportLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
NPCTeleportLabel.TextSize = 16
NPCTeleportLabel.Font = Enum.Font.GothamSemibold
NPCTeleportLabel.TextXAlignment = Enum.TextXAlignment.Left
NPCTeleportLabel.Parent = NPCTeleportSection

local NPCRefreshButton = Instance.new("TextButton")
NPCRefreshButton.Name = "NPCRefreshButton"
NPCRefreshButton.Size = UDim2.new(0, 30, 0, 30)
NPCRefreshButton.Position = UDim2.new(1, -35, 0, 5)
NPCRefreshButton.BackgroundColor3 = Color3.fromRGB(80, 120, 255)
NPCRefreshButton.Text = "↻"
NPCRefreshButton.TextColor3 = Color3.fromRGB(255, 255, 255)
NPCRefreshButton.TextSize = 18
NPCRefreshButton.Font = Enum.Font.GothamBold
NPCRefreshButton.Parent = NPCTeleportSection

local RefreshCorner = Instance.new("UICorner")
RefreshCorner.CornerRadius = UDim.new(0, 6)
RefreshCorner.Parent = NPCRefreshButton

local NPCScroll = Instance.new("ScrollingFrame")
NPCScroll.Name = "NPCScroll"
NPCScroll.Size = UDim2.new(1, -20, 0, 100)
NPCScroll.Position = UDim2.new(0, 10, 0, 40)
NPCScroll.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
NPCScroll.BorderSizePixel = 0
NPCScroll.ScrollBarThickness = 4
NPCScroll.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 100)
NPCScroll.Parent = NPCTeleportSection

local NPCListLayout = Instance.new("UIListLayout")
NPCListLayout.Padding = UDim.new(0, 5)
NPCListLayout.Parent = NPCScroll

-- Функция HITBOX+
local HitboxSection = Instance.new("Frame")
HitboxSection.Name = "HitboxSection"
HitboxSection.Size = UDim2.new(1, 0, 0, 130)
HitboxSection.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
HitboxSection.BackgroundTransparency = 0.2
HitboxSection.Parent = ScrollFrame

local HitboxCorner = Instance.new("UICorner")
HitboxCorner.CornerRadius = UDim.new(0, 8)
HitboxCorner.Parent = HitboxSection

local HitboxLabel = Instance.new("TextLabel")
HitboxLabel.Name = "HitboxLabel"
HitboxLabel.Size = UDim2.new(1, -20, 0, 30)
HitboxLabel.Position = UDim2.new(0, 10, 0, 5)
HitboxLabel.BackgroundTransparency = 1
HitboxLabel.Text = "HITBOX+"
HitboxLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
HitboxLabel.TextSize = 16
HitboxLabel.Font = Enum.Font.GothamSemibold
HitboxLabel.TextXAlignment = Enum.TextXAlignment.Left
HitboxLabel.Parent = HitboxSection

local HitboxToggle = Instance.new("TextButton")
HitboxToggle.Name = "HitboxToggle"
HitboxToggle.Size = UDim2.new(0, 50, 0, 25)
HitboxToggle.Position = UDim2.new(1, -60, 0, 5)
HitboxToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
HitboxToggle.Text = ""
HitboxToggle.Parent = HitboxSection

local HitboxToggleCorner = Instance.new("UICorner")
HitboxToggleCorner.CornerRadius = UDim.new(0, 12)
HitboxToggleCorner.Parent = HitboxToggle

local HitboxIndicator = Instance.new("Frame")
HitboxIndicator.Name = "HitboxIndicator"
HitboxIndicator.Size = UDim2.new(0.5, 0, 1, -4)
HitboxIndicator.Position = UDim2.new(0, 2, 0, 2)
HitboxIndicator.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
HitboxIndicator.Parent = HitboxToggle

local HitboxIndicatorCorner = Instance.new("UICorner")
HitboxIndicatorCorner.CornerRadius = UDim.new(0, 10)
HitboxIndicatorCorner.Parent = HitboxIndicator

local HitboxSizeLabel = Instance.new("TextLabel")
HitboxSizeLabel.Name = "HitboxSizeLabel"
HitboxSizeLabel.Size = UDim2.new(1, -20, 0, 20)
HitboxSizeLabel.Position = UDim2.new(0, 10, 0, 40)
HitboxSizeLabel.BackgroundTransparency = 1
HitboxSizeLabel.Text = "Size: " .. Settings.Hitbox.Size
HitboxSizeLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
HitboxSizeLabel.TextSize = 14
HitboxSizeLabel.Font = Enum.Font.Gotham
HitboxSizeLabel.TextXAlignment = Enum.TextXAlignment.Left
HitboxSizeLabel.Parent = HitboxSection

local HitboxSlider = Instance.new("Frame")
HitboxSlider.Name = "HitboxSlider"
HitboxSlider.Size = UDim2.new(1, -20, 0, 20)
HitboxSlider.Position = UDim2.new(0, 10, 0, 65)
HitboxSlider.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
HitboxSlider.Parent = HitboxSection

local HitboxSliderCorner = Instance.new("UICorner")
HitboxSliderCorner.CornerRadius = UDim.new(0, 4)
HitboxSliderCorner.Parent = HitboxSlider

local HitboxFill = Instance.new("Frame")
HitboxFill.Name = "HitboxFill"
HitboxFill.Size = UDim2.new((Settings.Hitbox.Size - 1) / 19, 0, 1, 0)
HitboxFill.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
HitboxFill.Parent = HitboxSlider

local HitboxFillCorner = Instance.new("UICorner")
HitboxFillCorner.CornerRadius = UDim.new(0, 4)
HitboxFillCorner.Parent = HitboxFill

local HitboxButton = Instance.new("TextButton")
HitboxButton.Name = "HitboxButton"
HitboxButton.Size = UDim2.new(1, 0, 1, 0)
HitboxButton.BackgroundTransparency = 1
HitboxButton.Text = ""
HitboxButton.Parent = HitboxSlider

-- Функция NOCLIP
local NoClipSection = Instance.new("Frame")
NoClipSection.Name = "NoClipSection"
NoClipSection.Size = UDim2.new(1, 0, 0, 80)
NoClipSection.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
NoClipSection.BackgroundTransparency = 0.2
NoClipSection.Parent = ScrollFrame

local NoClipCorner = Instance.new("UICorner")
NoClipCorner.CornerRadius = UDim.new(0, 8)
NoClipCorner.Parent = NoClipSection

local NoClipLabel = Instance.new("TextLabel")
NoClipLabel.Name = "NoClipLabel"
NoClipLabel.Size = UDim2.new(1, -20, 0, 30)
NoClipLabel.Position = UDim2.new(0, 10, 0, 5)
NoClipLabel.BackgroundTransparency = 1
NoClipLabel.Text = "NOCLIP"
NoClipLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
NoClipLabel.TextSize = 16
NoClipLabel.Font = Enum.Font.GothamSemibold
NoClipLabel.TextXAlignment = Enum.TextXAlignment.Left
NoClipLabel.Parent = NoClipSection

local NoClipToggle = Instance.new("TextButton")
NoClipToggle.Name = "NoClipToggle"
NoClipToggle.Size = UDim2.new(0, 50, 0, 25)
NoClipToggle.Position = UDim2.new(1, -60, 0, 5)
NoClipToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
NoClipToggle.Text = ""
NoClipToggle.Parent = NoClipSection

local NoClipToggleCorner = Instance.new("UICorner")
NoClipToggleCorner.CornerRadius = UDim.new(0, 12)
NoClipToggleCorner.Parent = NoClipToggle

local NoClipIndicator = Instance.new("Frame")
NoClipIndicator.Name = "NoClipIndicator"
NoClipIndicator.Size = UDim2.new(0.5, 0, 1, -4)
NoClipIndicator.Position = UDim2.new(0, 2, 0, 2)
NoClipIndicator.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
NoClipIndicator.Parent = NoClipToggle

local NoClipIndicatorCorner = Instance.new("UICorner")
NoClipIndicatorCorner.CornerRadius = UDim.new(0, 10)
NoClipIndicatorCorner.Parent = NoClipIndicator

local NoClipInstructions = Instance.new("TextLabel")
NoClipInstructions.Name = "NoClipInstructions"
NoClipInstructions.Size = UDim2.new(1, -20, 0, 30)
NoClipInstructions.Position = UDim2.new(0, 10, 0, 40)
NoClipInstructions.BackgroundTransparency = 1
NoClipInstructions.Text = "Walk through walls"
NoClipInstructions.TextColor3 = Color3.fromRGB(150, 150, 150)
NoClipInstructions.TextSize = 12
NoClipInstructions.Font = Enum.Font.Gotham
NoClipInstructions.TextXAlignment = Enum.TextXAlignment.Left
NoClipInstructions.Parent = NoClipSection

-- Флай логика
local FlyConnection
local function ToggleFly(state)
    Settings.Fly.Enabled = state
    
    if state then
        ToggleIndicator.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
        ToggleIndicator.Position = UDim2.new(0.5, -2, 0, 2)
        
        local character = LocalPlayer.Character
        if not character then return end
        
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not humanoid then return end
        
        humanoid.PlatformStand = true
        
        local bodyVelocity = Instance.new("BodyVelocity")
        bodyVelocity.Name = "IS1_FlyVelocity"
        bodyVelocity.MaxForce = Vector3.new(40000, 40000, 40000)
        bodyVelocity.Velocity = Vector3.new(0, 0, 0)
        
        local bodyGyro = Instance.new("BodyGyro")
        bodyGyro.Name = "IS1_FlyGyro"
        bodyGyro.MaxTorque = Vector3.new(50000, 50000, 50000)
        bodyGyro.P = 1000
        
        local rootPart = character:FindFirstChild("HumanoidRootPart")
        if rootPart then
            bodyVelocity.Parent = rootPart
            bodyGyro.Parent = rootPart
            bodyGyro.CFrame = rootPart.CFrame
        end
        
        FlyConnection = RunService.Heartbeat:Connect(function(delta)
            if not Settings.Fly.Enabled or not character or not rootPart then
                ToggleFly(false)
                return
            end
            
            local velocity = Vector3.new(0, 0, 0)
            
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then
                velocity = velocity + (rootPart.CFrame.LookVector * Settings.Fly.Speed)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then
                velocity = velocity - (rootPart.CFrame.LookVector * Settings.Fly.Speed)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then
                velocity = velocity - (rootPart.CFrame.RightVector * Settings.Fly.Speed)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then
                velocity = velocity + (rootPart.CFrame.RightVector * Settings.Fly.Speed)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                velocity = velocity + Vector3.new(0, Settings.Fly.Speed, 0)
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                velocity = velocity - Vector3.new(0, Settings.Fly.Speed, 0)
            end
            
            bodyVelocity.Velocity = velocity
            
            if bodyGyro then
                bodyGyro.CFrame = Workspace.CurrentCamera.CFrame
            end
        end)
    else
        ToggleIndicator.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
        ToggleIndicator.Position = UDim2.new(0, 2, 0, 2)
        
        if FlyConnection then
            FlyConnection:Disconnect()
            FlyConnection = nil
        end
        
        local character = LocalPlayer.Character
        if character then
            local humanoid = character:FindFirstChildOfClass("Humanoid")
            if humanoid then
                humanoid.PlatformStand = false
            end
            
            local rootPart = character:FindFirstChild("HumanoidRootPart")
            if rootPart then
                local bv = rootPart:FindFirstChild("IS1_FlyVelocity")
                local bg = rootPart:FindFirstChild("IS1_FlyGyro")
                
                if bv then bv:Destroy() end
                if bg then bg:Destroy() end
            end
        end
    end
end

-- Хитбокс логика
local HitboxConnection
local function UpdateHitboxes()
    for player, hitbox in pairs(Hitboxes) do
        if hitbox and hitbox.Parent then
            hitbox:Destroy()
        end
    end
    Hitboxes = {}
    
    if not Settings.Hitbox.Enabled then return end
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local character = player.Character
            if character then
                local humanoid = character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    local hitbox = Instance.new("Part")
                    hitbox.Name = "IS1_Hitbox_" .. player.Name
                    hitbox.Size = Vector3.new(Settings.Hitbox.Size, Settings.Hitbox.Size, Settings.Hitbox.Size)
                    hitbox.Transparency = 0.7
                    hitbox.Color = Color3.fromRGB(255, 50, 50)
                    hitbox.Material = Enum.Material.Neon
                    hitbox.CanCollide = false
                    hitbox.Anchored = true
                    hitbox.Parent = Workspace
                    
                    Hitboxes[player] = hitbox
                    
                    spawn(function()
                        while Hitboxes[player] and character and character.Parent do
                            local rootPart = character:FindFirstChild("HumanoidRootPart")
                            if rootPart then
                                hitbox.CFrame = rootPart.CFrame
                            end
                            wait()
                        end
                        if hitbox then
                            hitbox:Destroy()
                        end
                    end)
                end
            end
        end
    end
end

local function ToggleHitbox(state)
    Settings.Hitbox.Enabled = state
    
    if state then
        HitboxIndicator.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
        HitboxIndicator.Position = UDim2.new(0.5, -2, 0, 2)
        UpdateHitboxes()
        
        HitboxConnection = Players.PlayerAdded:Connect(function(player)
            wait(2)
            UpdateHitboxes()
        end)
        
        local charAddedConnection
        charAddedConnection = LocalPlayer.CharacterAdded:Connect(function()
            wait(1)
            UpdateHitboxes()
        end)
    else
        HitboxIndicator.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
        HitboxIndicator.Position = UDim2.new(0, 2, 0, 2)
        
        if HitboxConnection then
            HitboxConnection:Disconnect()
            HitboxConnection = nil
        end
        
        for player, hitbox in pairs(Hitboxes) do
            if hitbox then
                hitbox:Destroy()
            end
        end
        Hitboxes = {}
    end
end

-- Телепорт к игрокам логика
local function CreatePlayerButton(player)
    local button = Instance.new("Frame")
    button.Name = player.Name
    button.Size = UDim2.new(1, 0, 0, 40)
    button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    button.Parent = PlayersScroll
    
    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 6)
    buttonCorner.Parent = button
    
    local avatar = Instance.new("ImageLabel")
    avatar.Name = "Avatar"
    avatar.Size = UDim2.new(0, 30, 0, 30)
    avatar.Position = UDim2.new(0, 5, 0.5, -15)
    avatar.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    avatar.Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. player.UserId .. "&width=150&height=150&format=png"
    avatar.Parent = button
    
    local avatarCorner = Instance.new("UICorner")
    avatarCorner.CornerRadius = UDim.new(0, 15)
    avatarCorner.Parent = avatar
    
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Name = "NameLabel"
    nameLabel.Size = UDim2.new(1, -90, 1, 0)
    nameLabel.Position = UDim2.new(0, 40, 0, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = player.Name
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextSize = 12
    nameLabel.Font = Enum.Font.Gotham
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.Parent = button
    
    local teleportButton = Instance.new("TextButton")
    teleportButton.Name = "TeleportButton"
    teleportButton.Size = UDim2.new(0, 40, 0, 25)
    teleportButton.Position = UDim2.new(1, -45, 0.5, -12)
    teleportButton.BackgroundColor3 = Color3.fromRGB(80, 120, 255)
    teleportButton.Text = "TP"
    teleportButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    teleportButton.TextSize = 12
    teleportButton.Font = Enum.Font.GothamBold
    teleportButton.Parent = button
    
    local teleportCorner = Instance.new("UICorner")
    teleportCorner.CornerRadius = UDim.new(0, 6)
    teleportCorner.Parent = teleportButton
    
    teleportButton.MouseButton1Click:Connect(function()
        local targetChar = player.Character
        local myChar = LocalPlayer.Character
        
        if targetChar and myChar then
            local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
            local myRoot = myChar:FindFirstChild("HumanoidRootPart")
            
            if targetRoot and myRoot then
                myRoot.CFrame = targetRoot.CFrame
            end
        end
    end)
    
    return button
end

local function UpdatePlayersList()
    for _, child in pairs(PlayersScroll:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            CreatePlayerButton(player)
        end
    end
    
    PlayersScroll.CanvasSize = UDim2.new(0, 0, 0, #PlayersScroll:GetChildren() * 45)
end

-- Телепорт к NPC логика
local function FindNPCs()
    local npcs = {}
    
    for _, obj in pairs(Workspace:GetDescendants()) do
        if obj:IsA("Model") then
            local humanoid = obj:FindFirstChildOfClass("Humanoid")
            local isPlayer = false
            
            for _, player in pairs(Players:GetPlayers()) do
                if player.Character == obj then
                    isPlayer = true
                    break
                end
            end
            
            if humanoid and not isPlayer then
                table.insert(npcs, obj)
            end
        end
    end
    
    return npcs
end

local function CreateNPCButton(npc)
    local button = Instance.new("Frame")
    button.Name = npc.Name
    button.Size = UDim2.new(1, 0, 0, 40)
    button.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    button.Parent = NPCScroll
    
    local buttonCorner = Instance.new("UICorner")
    buttonCorner.CornerRadius = UDim.new(0, 6)
    buttonCorner.Parent = button
    
    local npcIcon = Instance.new("TextLabel")
    npcIcon.Name = "NPCIcon"
    npcIcon.Size = UDim2.new(0, 30, 0, 30)
    npcIcon.Position = UDim2.new(0, 5, 0.5, -15)
    npcIcon.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    npcIcon.Text = "🤖"
    npcIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
    npcIcon.TextSize = 18
    npcIcon.Font = Enum.Font.GothamBold
    npcIcon.Parent = button
    
    local iconCorner = Instance.new("UICorner")
    iconCorner.CornerRadius = UDim.new(0, 15)
    iconCorner.Parent = npcIcon
    
    local nameLabel = Instance.new("TextLabel")
    nameLabel.Name = "NameLabel"
    nameLabel.Size = UDim2.new(1, -90, 1, 0)
    nameLabel.Position = UDim2.new(0, 40, 0, 0)
    nameLabel.BackgroundTransparency = 1
    nameLabel.Text = npc.Name
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextSize = 12
    nameLabel.Font = Enum.Font.Gotham
    nameLabel.TextXAlignment = Enum.TextXAlignment.Left
    nameLabel.Parent = button
    
    local teleportButton = Instance.new("TextButton")
    teleportButton.Name = "TeleportButton"
    teleportButton.Size = UDim2.new(0, 40, 0, 25)
    teleportButton.Position = UDim2.new(1, -45, 0.5, -12)
    teleportButton.BackgroundColor3 = Color3.fromRGB(120, 80, 255)
    teleportButton.Text = "TP"
    teleportButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    teleportButton.TextSize = 12
    teleportButton.Font = Enum.Font.GothamBold
    teleportButton.Parent = button
    
    local teleportCorner = Instance.new("UICorner")
    teleportCorner.CornerRadius = UDim.new(0, 6)
    teleportCorner.Parent = teleportButton
    
    teleportButton.MouseButton1Click:Connect(function()
        local myChar = LocalPlayer.Character
        if myChar then
            local myRoot = myChar:FindFirstChild("HumanoidRootPart")
            local npcRoot = npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChild("Head") or npc.PrimaryPart
            
            if myRoot and npcRoot then
                myRoot.CFrame = npcRoot.CFrame
            end
        end
    end)
    
    return button
end

local function UpdateNPCsList()
    for _, child in pairs(NPCScroll:GetChildren()) do
        if child:IsA("Frame") then
            child:Destroy()
        end
    end
    
    local npcs = FindNPCs()
    for _, npc in pairs(npcs) do
        CreateNPCButton(npc)
    end
    
    NPCScroll.CanvasSize = UDim2.new(0, 0, 0, #NPCScroll:GetChildren() * 45)
    NPCTeleportLabel.Text = "TELEPORT TO NPC (" .. #npcs .. " found)"
end

-- NOCLIP логика
local NoClipConnection
local function ToggleNoClip(state)
    Settings.NoClip.Enabled = state
    
    if state then
        NoClipIndicator.BackgroundColor3 = Color3.fromRGB(50, 255, 50)
        NoClipIndicator.Position = UDim2.new(0.5, -2, 0, 2)
        
        NoClipConnection = RunService.Stepped:Connect(function()
            if not Settings.NoClip.Enabled then return end
            
            local character = LocalPlayer.Character
            if character then
                for _, part in pairs(character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.CanCollide = false
                    end
                end
            end
        end)
    else
        NoClipIndicator.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
        NoClipIndicator.Position = UDim2.new(0, 2, 0, 2)
        
        if NoClipConnection then
            NoClipConnection:Disconnect()
            NoClipConnection = nil
        end
        
        local character = LocalPlayer.Character
        if character then
            for _, part in pairs(character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = true
                end
            end
        end
    end
end

-- Слайдеры
local draggingSpeed = false
local draggingHitbox = false

local function updateSpeedSlider(x)
    local relativeX = math.clamp(x - SpeedSlider.AbsolutePosition.X, 0, SpeedSlider.AbsoluteSize.X)
    local percentage = relativeX / SpeedSlider.AbsoluteSize.X
    local speed = math.floor(10 + percentage * 100)
    
    Settings.Fly.Speed = speed
    SpeedLabel.Text = "Speed: " .. speed
    SpeedFill.Size = UDim2.new((speed - 10) / 100, 0, 1, 0)
    
    if Settings.Fly.Enabled then
        ToggleFly(false)
        ToggleFly(true)
    end
end

local function updateHitboxSlider(x)
    local relativeX = math.clamp(x - HitboxSlider.AbsolutePosition.X, 0, HitboxSlider.AbsoluteSize.X)
    local percentage = relativeX / HitboxSlider.AbsoluteSize.X
    local size = math.floor(1 + percentage * 19)
    
    Settings.Hitbox.Size = size
    HitboxSizeLabel.Text = "Size: " .. size
    HitboxFill.Size = UDim2.new((size - 1) / 19, 0, 1, 0)
    
    if Settings.Hitbox.Enabled then
        UpdateHitboxes()
    end
end

-- Обработчики
SpeedButton.MouseButton1Down:Connect(function()
    draggingSpeed = true
    updateSpeedSlider(game:GetService("UserInputService"):GetMouseLocation().X)
end)

HitboxButton.MouseButton1Down:Connect(function()
    draggingHitbox = true
    updateHitboxSlider(game:GetService("UserInputService"):GetMouseLocation().X)
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        draggingSpeed = false
        draggingHitbox = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if draggingSpeed and input.UserInputType == Enum.UserInputType.MouseMovement then
        updateSpeedSlider(input.Position.X)
    end
    if draggingHitbox and input.UserInputType == Enum.UserInputType.MouseMovement then
        updateHitboxSlider(input.Position.X)
    end
end)

FlyToggle.MouseButton1Click:Connect(function()
    ToggleFly(not Settings.Fly.Enabled)
end)

HitboxToggle.MouseButton1Click:Connect(function()
    ToggleHitbox(not Settings.Hitbox.Enabled)
end)

NoClipToggle.MouseButton1Click:Connect(function()
    ToggleNoClip(not Settings.NoClip.Enabled)
end)

NPCRefreshButton.MouseButton1Click:Connect(function()
    UpdateNPCsList()
end)

CloseButton.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Перетаскивание окна
local draggingWindow = false
local dragStart, frameStart

TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        draggingWindow = true
        dragStart = input.Position
        frameStart = MainFrame.Position
    end
end)

TitleBar.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        draggingWindow = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if draggingWindow and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(frameStart.X.Scale, frameStart.X.Offset + delta.X,
                                       frameStart.Y.Scale, frameStart.Y.Offset + delta.Y)
    end
end)

-- Клавиша Delete для сворачивания
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Delete then
        Settings.MenuVisible = not Settings.MenuVisible
        MainFrame.Visible = Settings.MenuVisible
    end
end)

-- Инициализация
UpdatePlayersList()
UpdateNPCsList()
ToggleFly(false)
ToggleHitbox(false)
ToggleNoClip(false)

-- Обновление списка игроков
Players.PlayerAdded:Connect(function(player)
    wait(1)
    UpdatePlayersList()
end)

Players.PlayerRemoving:Connect(function(player)
    wait(0.5)
    UpdatePlayersList()
    
    if Hitboxes[player] then
        Hitboxes[player]:Destroy()
        Hitboxes[player] = nil
    end
end)

-- Автообновление NPC при смене персонажа
LocalPlayer.CharacterAdded:Connect(function()
    wait(2)
    UpdateNPCsList()
end)

-- Автообновление размера скролла
UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, UIListLayout.AbsoluteContentSize.Y + 10)
end)

print("I.S.-1 Menu loaded! Delete key to toggle menu.")
