-- Configurações iniciais
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Configurações ajustadas para mobile
local settings = {
    Enabled = true,
    TeamCheck = true,
    Smoothness = 0.2,
    FOV = 120,
    ShowFOV = true,
    FOVVisible = true,
    TargetPart = "Head",
    TriggerKey = Enum.KeyCode.ButtonR2,
    LockedTarget = nil,
    AutoLock = false,
    KeybindEnabled = false,
    CurrentKeybind = Enum.KeyCode.E
}

-- Lista de teclas disponíveis para keybind
local availableKeys = {
    "E", "Q", "R", "T", "Y", "U", "F", "G", "H", "J", "K", "L",
    "Z", "X", "C", "V", "B", "N", "M", "LeftShift", "LeftControl",
    "LeftAlt", "Tab", "CapsLock"
}
local currentKeyIndex = 1

-- Cria a interface mobile
local AimGui = Instance.new("ScreenGui")
AimGui.Name = "MobileAimBotPro"
AimGui.ResetOnSpawn = false
AimGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
AimGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Função para criar animações suaves
local function CreateTween(object, properties, duration, style, direction)
    local tweenInfo = TweenInfo.new(
        duration or 0.3,
        style or Enum.EasingStyle.Quad,
        direction or Enum.EasingDirection.Out
    )
    return TweenService:Create(object, tweenInfo, properties)
end

-- Função para criar botões móveis modernos
local function CreateModernButton(name, text, position, size, color, parent)
    local button = Instance.new("TextButton")
    button.Name = name
    button.Text = text
    button.Size = size
    button.Position = position
    button.BackgroundColor3 = color
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Active = true
    button.Draggable = true
    button.BorderSizePixel = 0
    button.Parent = parent or AimGui
    
    -- Adiciona efeito de gradiente
    local gradient = Instance.new("UIGradient")
    gradient.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 200, 200))
    }
    gradient.Rotation = 45
    gradient.Parent = button
    
    -- Adiciona bordas arredondadas
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = button
    
    -- Adiciona sombra
    local shadow = Instance.new("Frame")
    shadow.Name = "Shadow"
    shadow.Size = UDim2.new(1, 4, 1, 4)
    shadow.Position = UDim2.new(0, -2, 0, -2)
    shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    shadow.BackgroundTransparency = 0.7
    shadow.ZIndex = button.ZIndex - 1
    shadow.Parent = button
    
    local shadowCorner = Instance.new("UICorner")
    shadowCorner.CornerRadius = UDim.new(0, 12)
    shadowCorner.Parent = shadow
    
    -- Efeitos de hover
    button.MouseEnter:Connect(function()
        CreateTween(button, {BackgroundTransparency = 0.1}):Play()
        CreateTween(shadow, {BackgroundTransparency = 0.5}):Play()
    end)
    
    button.MouseLeave:Connect(function()
        CreateTween(button, {BackgroundTransparency = 0}):Play()
        CreateTween(shadow, {BackgroundTransparency = 0.7}):Play()
    end)
    
    return button
end

-- Botão principal para ativar/desativar AIMBOT (fora da GUI)
local ToggleBtn = CreateModernButton(
    "AimbotToggle",
    "AIMBOT: ON",
    UDim2.new(0, 10, 0, 10),
    UDim2.new(0, 140, 0, 55),
    Color3.fromRGB(0, 150, 255)
)

-- Botão para abrir GUI principal
local OpenGuiBtn = CreateModernButton(
    "OpenGUI",
    "⚙️ SETTINGS",
    UDim2.new(0, 10, 0, 75),
    UDim2.new(0, 140, 0, 55),
    Color3.fromRGB(80, 80, 80)
)

-- Interface principal moderna
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 450, 0, 650)
MainFrame.Position = UDim2.new(0.5, -225, 0.5, -325)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false
MainFrame.ZIndex = 10
MainFrame.Parent = AimGui

-- Gradiente para o frame principal
local mainGradient = Instance.new("UIGradient")
mainGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 25, 35)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(35, 35, 50))
}
mainGradient.Rotation = 135
mainGradient.Parent = MainFrame

-- Bordas arredondadas para o frame principal
local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 20)
mainCorner.Parent = MainFrame

-- Sombra para o frame principal
local mainShadow = Instance.new("Frame")
mainShadow.Name = "MainShadow"
mainShadow.Size = UDim2.new(1, 20, 1, 20)
mainShadow.Position = UDim2.new(0, -10, 0, -10)
mainShadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
mainShadow.BackgroundTransparency = 0.8
mainShadow.ZIndex = MainFrame.ZIndex - 1
mainShadow.Parent = MainFrame

local mainShadowCorner = Instance.new("UICorner")
mainShadowCorner.CornerRadius = UDim.new(0, 20)
mainShadowCorner.Parent = mainShadow

-- Header da interface
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 80)
Header.Position = UDim2.new(0, 0, 0, 0)
Header.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 20)
headerCorner.Parent = Header

-- Título principal
local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(0.7, 0, 1, 0)
Title.Position = UDim2.new(0.05, 0, 0, 0)
Title.Text = "🎯 Dkkkj HUB Auge"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.TextSize = 24
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

-- Subtítulo
local Subtitle = Instance.new("TextLabel")
Subtitle.Name = "Subtitle"
Subtitle.Size = UDim2.new(0.7, 0, 0.4, 0)
Subtitle.Position = UDim2.new(0.05, 0, 0.6, 0)
Subtitle.Text = "Advanced Aimbot System"
Subtitle.TextColor3 = Color3.fromRGB(150, 150, 150)
Subtitle.BackgroundTransparency = 1
Subtitle.Font = Enum.Font.Gotham
Subtitle.TextSize = 12
Subtitle.TextXAlignment = Enum.TextXAlignment.Left
Subtitle.Parent = Header

-- Botão de fechar
local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseBtn"
CloseBtn.Size = UDim2.new(0, 50, 0, 50)
CloseBtn.Position = UDim2.new(1, -60, 0, 15)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
CloseBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 18
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = Header

local closeBtnCorner = Instance.new("UICorner")
closeBtnCorner.CornerRadius = UDim.new(0, 12)
closeBtnCorner.Parent = CloseBtn

-- Container principal de conteúdo
local ContentFrame = Instance.new("ScrollingFrame")
ContentFrame.Name = "ContentFrame"
ContentFrame.Size = UDim2.new(1, -20, 1, -100)
ContentFrame.Position = UDim2.new(0, 10, 0, 90)
ContentFrame.BackgroundTransparency = 1
ContentFrame.ScrollBarThickness = 8
ContentFrame.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 120)
ContentFrame.CanvasSize = UDim2.new(0, 0, 0, 800)
ContentFrame.Parent = MainFrame

-- Função para criar seções
local function CreateSection(name, yPos)
    local section = Instance.new("Frame")
    section.Name = name .. "Section"
    section.Size = UDim2.new(1, -20, 0, 160)
    section.Position = UDim2.new(0, 10, 0, yPos)
    section.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    section.BorderSizePixel = 0
    section.Parent = ContentFrame
    
    local sectionCorner = Instance.new("UICorner")
    sectionCorner.CornerRadius = UDim.new(0, 15)
    sectionCorner.Parent = section
    
    local sectionTitle = Instance.new("TextLabel")
    sectionTitle.Name = "SectionTitle"
    sectionTitle.Size = UDim2.new(1, -20, 0, 40)
    sectionTitle.Position = UDim2.new(0, 10, 0, 10)
    sectionTitle.Text = name
    sectionTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    sectionTitle.BackgroundTransparency = 1
    sectionTitle.Font = Enum.Font.GothamBold
    sectionTitle.TextSize = 16
    sectionTitle.TextXAlignment = Enum.TextXAlignment.Left
    sectionTitle.Parent = section
    
    return section
end

-- Seção de Controles
local ControlsSection = CreateSection("🎮 CONTROLS", 10)

-- Keybind Section
local KeybindFrame = Instance.new("Frame")
KeybindFrame.Name = "KeybindFrame"
KeybindFrame.Size = UDim2.new(1, -20, 0, 50)
KeybindFrame.Position = UDim2.new(0, 10, 0, 50)
KeybindFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
KeybindFrame.BorderSizePixel = 0
KeybindFrame.Parent = ControlsSection

local keybindCorner = Instance.new("UICorner")
keybindCorner.CornerRadius = UDim.new(0, 10)
keybindCorner.Parent = KeybindFrame

local KeybindLabel = Instance.new("TextLabel")
KeybindLabel.Name = "KeybindLabel"
KeybindLabel.Size = UDim2.new(0.4, 0, 1, 0)
KeybindLabel.Position = UDim2.new(0, 15, 0, 0)
KeybindLabel.Text = "Keybind Toggle:"
KeybindLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
KeybindLabel.BackgroundTransparency = 1
KeybindLabel.Font = Enum.Font.Gotham
KeybindLabel.TextSize = 14
KeybindLabel.TextXAlignment = Enum.TextXAlignment.Left
KeybindLabel.Parent = KeybindFrame

local KeybindBtn = Instance.new("TextButton")
KeybindBtn.Name = "KeybindBtn"
KeybindBtn.Size = UDim2.new(0.2, 0, 0.7, 0)
KeybindBtn.Position = UDim2.new(0.45, 0, 0.15, 0)
KeybindBtn.Text = availableKeys[currentKeyIndex]
KeybindBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
KeybindBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
KeybindBtn.Font = Enum.Font.GothamBold
KeybindBtn.TextSize = 12
KeybindBtn.BorderSizePixel = 0
KeybindBtn.Parent = KeybindFrame

local keybindBtnCorner = Instance.new("UICorner")
keybindBtnCorner.CornerRadius = UDim.new(0, 8)
keybindBtnCorner.Parent = KeybindBtn

local KeybindToggle = Instance.new("TextButton")
KeybindToggle.Name = "KeybindToggle"
KeybindToggle.Size = UDim2.new(0.25, 0, 0.7, 0)
KeybindToggle.Position = UDim2.new(0.7, 0, 0.15, 0)
KeybindToggle.Text = "ENABLED: OFF"
KeybindToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
KeybindToggle.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
KeybindToggle.Font = Enum.Font.Gotham
KeybindToggle.TextSize = 10
KeybindToggle.BorderSizePixel = 0
KeybindToggle.Parent = KeybindFrame

local keybindToggleCorner = Instance.new("UICorner")
keybindToggleCorner.CornerRadius = UDim.new(0, 8)
keybindToggleCorner.Parent = KeybindToggle

-- Seção de Configurações
local SettingsSection = CreateSection("⚙️ SETTINGS", 180)

-- Smoothness Slider
local SmoothnessFrame = Instance.new("Frame")
SmoothnessFrame.Name = "SmoothnessFrame"
SmoothnessFrame.Size = UDim2.new(1, -20, 0, 50)
SmoothnessFrame.Position = UDim2.new(0, 10, 0, 50)
SmoothnessFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
SmoothnessFrame.BorderSizePixel = 0
SmoothnessFrame.Parent = SettingsSection

local smoothnessFrameCorner = Instance.new("UICorner")
smoothnessFrameCorner.CornerRadius = UDim.new(0, 10)
smoothnessFrameCorner.Parent = SmoothnessFrame

local SmoothnessLabel = Instance.new("TextLabel")
SmoothnessLabel.Name = "SmoothnessLabel"
SmoothnessLabel.Size = UDim2.new(0.5, 0, 0.5, 0)
SmoothnessLabel.Position = UDim2.new(0, 15, 0, 5)
SmoothnessLabel.Text = "Smoothness: " .. settings.Smoothness
SmoothnessLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
SmoothnessLabel.BackgroundTransparency = 1
SmoothnessLabel.Font = Enum.Font.Gotham
SmoothnessLabel.TextSize = 14
SmoothnessLabel.TextXAlignment = Enum.TextXAlignment.Left
SmoothnessLabel.Parent = SmoothnessFrame

local SmoothnessSlider = Instance.new("Frame")
SmoothnessSlider.Name = "SmoothnessSlider"
SmoothnessSlider.Size = UDim2.new(0.8, 0, 0, 8)
SmoothnessSlider.Position = UDim2.new(0.1, 0, 0.7, 0)
SmoothnessSlider.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
SmoothnessSlider.BorderSizePixel = 0
SmoothnessSlider.Parent = SmoothnessFrame

local smoothnessSliderCorner = Instance.new("UICorner")
smoothnessSliderCorner.CornerRadius = UDim.new(0, 4)
smoothnessSliderCorner.Parent = SmoothnessSlider

local SmoothnessFill = Instance.new("Frame")
SmoothnessFill.Name = "SmoothnessFill"
SmoothnessFill.Size = UDim2.new(settings.Smoothness, 0, 1, 0)
SmoothnessFill.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
SmoothnessFill.BorderSizePixel = 0
SmoothnessFill.Parent = SmoothnessSlider

local smoothnessFillCorner = Instance.new("UICorner")
smoothnessFillCorner.CornerRadius = UDim.new(0, 4)
smoothnessFillCorner.Parent = SmoothnessFill

-- FOV Slider
local FOVFrame = Instance.new("Frame")
FOVFrame.Name = "FOVFrame"
FOVFrame.Size = UDim2.new(1, -20, 0, 50)
FOVFrame.Position = UDim2.new(0, 10, 0, 110)
FOVFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 60)
FOVFrame.BorderSizePixel = 0
FOVFrame.Parent = SettingsSection

local fovFrameCorner = Instance.new("UICorner")
fovFrameCorner.CornerRadius = UDim.new(0, 10)
fovFrameCorner.Parent = FOVFrame

local FOVLabel = Instance.new("TextLabel")
FOVLabel.Name = "FOVLabel"
FOVLabel.Size = UDim2.new(0.5, 0, 0.5, 0)
FOVLabel.Position = UDim2.new(0, 15, 0, 5)
FOVLabel.Text = "FOV Radius: " .. settings.FOV
FOVLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
FOVLabel.BackgroundTransparency = 1
FOVLabel.Font = Enum.Font.Gotham
FOVLabel.TextSize = 14
FOVLabel.TextXAlignment = Enum.TextXAlignment.Left
FOVLabel.Parent = FOVFrame

local FOVSlider = Instance.new("Frame")
FOVSlider.Name = "FOVSlider"
FOVSlider.Size = UDim2.new(0.8, 0, 0, 8)
FOVSlider.Position = UDim2.new(0.1, 0, 0.7, 0)
FOVSlider.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
FOVSlider.BorderSizePixel = 0
FOVSlider.Parent = FOVFrame

local fovSliderCorner = Instance.new("UICorner")
fovSliderCorner.CornerRadius = UDim.new(0, 4)
fovSliderCorner.Parent = FOVSlider

local FOVFill = Instance.new("Frame")
FOVFill.Name = "FOVFill"
FOVFill.Size = UDim2.new(settings.FOV / 200, 0, 1, 0)
FOVFill.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
FOVFill.BorderSizePixel = 0
FOVFill.Parent = FOVSlider

local fovFillCorner = Instance.new("UICorner")
fovFillCorner.CornerRadius = UDim.new(0, 4)
fovFillCorner.Parent = FOVFill

-- Seção de Opções
local OptionsSection = CreateSection("🎯 OPTIONS", 350)

-- Container para botões de opções
local OptionsContainer = Instance.new("Frame")
OptionsContainer.Name = "OptionsContainer"
OptionsContainer.Size = UDim2.new(1, -20, 0, 100)
OptionsContainer.Position = UDim2.new(0, 10, 0, 50)
OptionsContainer.BackgroundTransparency = 1
OptionsContainer.Parent = OptionsSection

-- Auto Lock Button
local AutoLockBtn = Instance.new("TextButton")
AutoLockBtn.Name = "AutoLockBtn"
AutoLockBtn.Size = UDim2.new(0.48, 0, 0, 40)
AutoLockBtn.Position = UDim2.new(0.01, 0, 0, 0)
AutoLockBtn.Text = "AUTO LOCK: OFF"
AutoLockBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoLockBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
AutoLockBtn.Font = Enum.Font.Gotham
AutoLockBtn.TextSize = 12
AutoLockBtn.BorderSizePixel = 0
AutoLockBtn.Parent = OptionsContainer

local autoLockCorner = Instance.new("UICorner")
autoLockCorner.CornerRadius = UDim.new(0, 10)
autoLockCorner.Parent = AutoLockBtn

-- Team Check Button
local TeamCheckBtn = Instance.new("TextButton")
TeamCheckBtn.Name = "TeamCheckBtn"
TeamCheckBtn.Size = UDim2.new(0.48, 0, 0, 40)
TeamCheckBtn.Position = UDim2.new(0.51, 0, 0, 0)
TeamCheckBtn.Text = "TEAM CHECK: ON"
TeamCheckBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
TeamCheckBtn.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
TeamCheckBtn.Font = Enum.Font.Gotham
TeamCheckBtn.TextSize = 12
TeamCheckBtn.BorderSizePixel = 0
TeamCheckBtn.Parent = OptionsContainer

local teamCheckCorner = Instance.new("UICorner")
teamCheckCorner.CornerRadius = UDim.new(0, 10)
teamCheckCorner.Parent = TeamCheckBtn

-- Target Part Button
local PartDropdown = Instance.new("TextButton")
PartDropdown.Name = "PartDropdown"
PartDropdown.Size = UDim2.new(0.48, 0, 0, 40)
PartDropdown.Position = UDim2.new(0.01, 0, 0, 50)
PartDropdown.Text = "TARGET: Head"
PartDropdown.TextColor3 = Color3.fromRGB(255, 255, 255)
PartDropdown.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
PartDropdown.Font = Enum.Font.Gotham
PartDropdown.TextSize = 12
PartDropdown.BorderSizePixel = 0
PartDropdown.Parent = OptionsContainer

local partDropdownCorner = Instance.new("UICorner")
partDropdownCorner.CornerRadius = UDim.new(0, 10)
partDropdownCorner.Parent = PartDropdown

-- Show FOV Button
local ToggleFOVBtn = Instance.new("TextButton")
ToggleFOVBtn.Name = "ToggleFOVBtn"
ToggleFOVBtn.Size = UDim2.new(0.48, 0, 0, 40)
ToggleFOVBtn.Position = UDim2.new(0.51, 0, 0, 50)
ToggleFOVBtn.Text = "SHOW FOV: ON"
ToggleFOVBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleFOVBtn.BackgroundColor3 = settings.ShowFOV and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(60, 60, 60)
ToggleFOVBtn.Font = Enum.Font.Gotham
ToggleFOVBtn.TextSize = 12
ToggleFOVBtn.BorderSizePixel = 0
ToggleFOVBtn.Parent = OptionsContainer

local toggleFOVCorner = Instance.new("UICorner")
toggleFOVCorner.CornerRadius = UDim.new(0, 10)
toggleFOVCorner.Parent = ToggleFOVBtn

-- Círculo de FOV (CENTRALIZADO)
local FOVCircle = Instance.new("Frame")
FOVCircle.Name = "FOVCircle"
FOVCircle.Size = UDim2.new(0, settings.FOV * 2, 0, settings.FOV * 2)
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.Position = UDim2.new(0.5, 0, 0.434, 0)
FOVCircle.BackgroundTransparency = 1
FOVCircle.BorderSizePixel = 0
FOVCircle.Visible = settings.ShowFOV and settings.FOVVisible
FOVCircle.Parent = AimGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(1, 0)
UICorner.Parent = FOVCircle

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(0, 200, 100)
UIStroke.Thickness = 2
UIStroke.Transparency = 0.3
UIStroke.Parent = FOVCircle

-- Função para verificar visibilidade (ANTI-WALLHACK)
local function IsTargetVisible(targetPart)
    if not targetPart then return false end
    
    local cameraPos = Camera.CFrame.Position
    local targetPos = targetPart.Position
    local direction = (targetPos - cameraPos).Unit
    
    local raycastParams = RaycastParams.new()
    raycastParams.FilterDescendantsInstances = {LocalPlayer.Character, targetPart.Parent}
    raycastParams.FilterType = Enum.RaycastFilterType.Blacklist
    
    local raycastResult = workspace:Raycast(cameraPos, direction * (targetPos - cameraPos).Magnitude, raycastParams)
    
    return not raycastResult
end

-- Função para encontrar o alvo mais próximo
local function FindClosestTarget()
    local closestPlayer = nil
    local shortestDistance = settings.FOV
    local viewportCenter = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)

    for _, player in pairs(Players:GetPlayers()) do
        if player == LocalPlayer then continue end
        if not player.Character then continue end
        
        local targetPart = player.Character:FindFirstChild(settings.TargetPart)
        if not targetPart then continue end
        
        if settings.TeamCheck and player.Team == LocalPlayer.Team then
            continue
        end

        local screenPoint, onScreen = Camera:WorldToViewportPoint(targetPart.Position)
        if not onScreen then continue end

        local screenPos = Vector2.new(screenPoint.X, screenPoint.Y)
        local distance = (screenPos - viewportCenter).Magnitude

        if distance < shortestDistance and IsTargetVisible(targetPart) then
            closestPlayer = player
            shortestDistance = distance
        end
    end

    return closestPlayer
end

-- Função de lock-on
local function LockOnTarget(target)
    if not target or not target.Character then return end
    
    local targetPart = target.Character:FindFirstChild(settings.TargetPart)
    if not targetPart then return end
    
    local cameraPos = Camera.CFrame.Position
    local targetPos = targetPart.Position
    local direction = (targetPos - cameraPos).Unit
    
    local currentLook = Camera.CFrame.LookVector
    local newLook = currentLook:Lerp(direction, settings.Smoothness)
    
    Camera.CFrame = CFrame.new(cameraPos, cameraPos + newLook)
end

-- Controles de UI com animações
ToggleBtn.MouseButton1Click:Connect(function()
    settings.Enabled = not settings.Enabled
    ToggleBtn.Text = "AIMBOT: " .. (settings.Enabled and "ON" or "OFF")
    local targetColor = settings.Enabled and Color3.fromRGB(0, 150, 255) or Color3.fromRGB(80, 80, 80)
    CreateTween(ToggleBtn, {BackgroundColor3 = targetColor}):Play()
end)

-- Controle do GUI principal
OpenGuiBtn.MouseButton1Click:Connect(function()
    if MainFrame.Visible then
        -- Animação de saída
        CreateTween(MainFrame, {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0)
        }, 0.3):Play()
        CreateTween(MainFrame, {BackgroundTransparency = 1}, 0.3):Play()
        CreateTween(mainShadow, {BackgroundTransparency = 1}, 0.3):Play()
        
        wait(0.3)
        MainFrame.Visible = false
    else
        -- Animação de entrada
        MainFrame.Visible = true
        MainFrame.Size = UDim2.new(0, 0, 0, 0)
        MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
        MainFrame.BackgroundTransparency = 1
        mainShadow.BackgroundTransparency = 1
        
        CreateTween(MainFrame, {
            Size = UDim2.new(0, 450, 0, 650),
            Position = UDim2.new(0.5, -225, 0.5, -325)
        }, 0.4):Play()
        CreateTween(MainFrame, {BackgroundTransparency = 0}, 0.4):Play()
        CreateTween(mainShadow, {BackgroundTransparency = 0.8}, 0.4):Play()
    end
end)

-- Botão de fechar
CloseBtn.MouseButton1Click:Connect(function()
    CreateTween(MainFrame, {
        Size = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0)
    }, 0.3):Play()
    CreateTween(MainFrame, {BackgroundTransparency = 1}, 0.3):Play()
    CreateTween(mainShadow, {BackgroundTransparency = 1}, 0.3):Play()
    
    wait(0.3)
    MainFrame.Visible = false
end)

-- Sistema de Keybind
KeybindBtn.MouseButton1Click:Connect(function()
    currentKeyIndex = currentKeyIndex + 1
    if currentKeyIndex > #availableKeys then
        currentKeyIndex = 1
    end
    KeybindBtn.Text = availableKeys[currentKeyIndex]
    settings.CurrentKeybind = Enum.KeyCode[availableKeys[currentKeyIndex]]
    CreateTween(KeybindBtn, {BackgroundColor3 = Color3.fromRGB(0, 150, 255)}, 0.1):Play()
    CreateTween(KeybindBtn, {BackgroundColor3 = Color3.fromRGB(60, 60, 80)}, 0.2):Play()
end)

KeybindToggle.MouseButton1Click:Connect(function()
    settings.KeybindEnabled = not settings.KeybindEnabled
    KeybindToggle.Text = "ENABLED: " .. (settings.KeybindEnabled and "ON" or "OFF")
    local targetColor = settings.KeybindEnabled and Color3.fromRGB(0, 150, 255) or Color3.fromRGB(80, 80, 80)
    CreateTween(KeybindToggle, {BackgroundColor3 = targetColor}):Play()
end)

-- Sistema de detecção de teclas
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    if settings.KeybindEnabled and input.KeyCode == settings.CurrentKeybind then
        settings.Enabled = not settings.Enabled
        ToggleBtn.Text = "AIMBOT: " .. (settings.Enabled and "ON" or "OFF")
        local targetColor = settings.Enabled and Color3.fromRGB(0, 150, 255) or Color3.fromRGB(80, 80, 80)
        CreateTween(ToggleBtn, {BackgroundColor3 = targetColor}):Play()
    end
end)

-- Dropdown de partes do corpo
local validParts = {"Head", "HumanoidRootPart"}
local currentPartIndex = 1

PartDropdown.MouseButton1Click:Connect(function()
    currentPartIndex = currentPartIndex + 1
    if currentPartIndex > #validParts then
        currentPartIndex = 1
    end
    PartDropdown.Text = "TARGET: " .. validParts[currentPartIndex]
    settings.TargetPart = validParts[currentPartIndex]
    CreateTween(PartDropdown, {BackgroundColor3 = Color3.fromRGB(0, 150, 255)}, 0.1):Play()
    CreateTween(PartDropdown, {BackgroundColor3 = Color3.fromRGB(60, 60, 80)}, 0.2):Play()
end)

-- Controle para mostrar/ocultar FOV
ToggleFOVBtn.MouseButton1Click:Connect(function()
    settings.ShowFOV = not settings.ShowFOV
    ToggleFOVBtn.Text = "SHOW FOV: " .. (settings.ShowFOV and "ON" or "OFF")
    local targetColor = settings.ShowFOV and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(60, 60, 60)
    CreateTween(ToggleFOVBtn, {BackgroundColor3 = targetColor}):Play()
    FOVCircle.Visible = settings.ShowFOV and settings.FOVVisible
end)

-- Auto Lock
AutoLockBtn.MouseButton1Click:Connect(function()
    settings.AutoLock = not settings.AutoLock
    AutoLockBtn.Text = "AUTO LOCK: " .. (settings.AutoLock and "ON" or "OFF")
    local targetColor = settings.AutoLock and Color3.fromRGB(0, 120, 255) or Color3.fromRGB(80, 80, 80)
    CreateTween(AutoLockBtn, {BackgroundColor3 = targetColor}):Play()
end)

-- Team Check
TeamCheckBtn.MouseButton1Click:Connect(function()
    settings.TeamCheck = not settings.TeamCheck
    TeamCheckBtn.Text = "TEAM CHECK: " .. (settings.TeamCheck and "ON" or "OFF")
    local targetColor = settings.TeamCheck and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(80, 80, 80)
    CreateTween(TeamCheckBtn, {BackgroundColor3 = targetColor}):Play()
end)

-- Sistema de Sliders com animação
local isSmoothnessDragging = false
SmoothnessSlider.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        isSmoothnessDragging = true
        CreateTween(SmoothnessFill, {BackgroundColor3 = Color3.fromRGB(0, 200, 255)}, 0.1):Play()
        
        local function updateSlider()
            local mousePos = UserInputService:GetMouseLocation()
            local sliderAbsolutePos = SmoothnessSlider.AbsolutePosition.X
            local sliderSize = SmoothnessSlider.AbsoluteSize.X
            local relativeX = math.clamp(mousePos.X - sliderAbsolutePos, 0, sliderSize)
            local ratio = relativeX / sliderSize
            local newValue = 0.1 + (ratio * 0.9)

            settings.Smoothness = math.floor(newValue * 100) / 100
            CreateTween(SmoothnessFill, {Size = UDim2.new(ratio, 0, 1, 0)}, 0.1):Play()
            SmoothnessLabel.Text = "Smoothness: " .. settings.Smoothness
        end
        
        updateSlider()
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if isSmoothnessDragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local mousePos = input.Position
        local sliderAbsolutePos = SmoothnessSlider.AbsolutePosition.X
        local sliderSize = SmoothnessSlider.AbsoluteSize.X
        local relativeX = math.clamp(mousePos.X - sliderAbsolutePos, 0, sliderSize)
        local ratio = relativeX / sliderSize
        local newValue = 0.1 + (ratio * 0.9)

        settings.Smoothness = math.floor(newValue * 100) / 100
        CreateTween(SmoothnessFill, {Size = UDim2.new(ratio, 0, 1, 0)}, 0.05):Play()
        SmoothnessLabel.Text = "Smoothness: " .. settings.Smoothness
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if isSmoothnessDragging then
            isSmoothnessDragging = false
            CreateTween(SmoothnessFill, {BackgroundColor3 = Color3.fromRGB(0, 150, 255)}, 0.2):Play()
        end
    end
end)

-- Slider de FOV com animação
local isFOVDragging = false
FOVSlider.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        isFOVDragging = true
        CreateTween(FOVFill, {BackgroundColor3 = Color3.fromRGB(0, 255, 150)}, 0.1):Play()
        
        local function updateFOVSlider()
            local mousePos = UserInputService:GetMouseLocation()
            local sliderAbsolutePos = FOVSlider.AbsolutePosition.X
            local sliderSize = FOVSlider.AbsoluteSize.X
            local relativeX = math.clamp(mousePos.X - sliderAbsolutePos, 0, sliderSize)
            local ratio = relativeX / sliderSize
            local newValue = 50 + (ratio * 150)

            settings.FOV = math.floor(newValue)
            CreateTween(FOVFill, {Size = UDim2.new(ratio, 0, 1, 0)}, 0.1):Play()
            FOVLabel.Text = "FOV Radius: " .. settings.FOV
            CreateTween(FOVCircle, {Size = UDim2.new(0, settings.FOV * 2, 0, settings.FOV * 2)}, 0.1):Play()
        end
        
        updateFOVSlider()
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if isFOVDragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local mousePos = input.Position
        local sliderAbsolutePos = FOVSlider.AbsolutePosition.X
        local sliderSize = FOVSlider.AbsoluteSize.X
        local relativeX = math.clamp(mousePos.X - sliderAbsolutePos, 0, sliderSize)
        local ratio = relativeX / sliderSize
        local newValue = 50 + (ratio * 150)

        settings.FOV = math.floor(newValue)
        CreateTween(FOVFill, {Size = UDim2.new(ratio, 0, 1, 0)}, 0.05):Play()
        FOVLabel.Text = "FOV Radius: " .. settings.FOV
        CreateTween(FOVCircle, {Size = UDim2.new(0, settings.FOV * 2, 0, settings.FOV * 2)}, 0.05):Play()
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        if isFOVDragging then
            isFOVDragging = false
            CreateTween(FOVFill, {BackgroundColor3 = Color3.fromRGB(0, 200, 100)}, 0.2):Play()
        end
    end
end)

-- Efeitos de hover nos botões
local function AddHoverEffects(button, normalColor, hoverColor)
    button.MouseEnter:Connect(function()
        CreateTween(button, {BackgroundColor3 = hoverColor}, 0.2):Play()
    end)
    
    button.MouseLeave:Connect(function()
        CreateTween(button, {BackgroundColor3 = normalColor}, 0.2):Play()
    end)
end

-- Loop principal com animações
RunService.RenderStepped:Connect(function()
    -- Atualiza UI
    FOVCircle.Visible = settings.ShowFOV and settings.FOVVisible
    
    -- Animação do círculo FOV baseada no status
    if settings.LockedTarget then
        UIStroke.Color = Color3.fromRGB(255, 50, 50)
        UIStroke.Transparency = 0.1
    else
        UIStroke.Color = Color3.fromRGB(0, 200, 100)
        UIStroke.Transparency = 0.3
    end
    
    -- Sistema de aimbot
    if settings.Enabled then
        if settings.AutoLock and not settings.LockedTarget then
            settings.LockedTarget = FindClosestTarget()
        end
        
        if settings.LockedTarget then
            local targetPart = settings.LockedTarget.Character:FindFirstChild(settings.TargetPart)
            if targetPart and IsTargetVisible(targetPart) then
                local screenPoint = Camera:WorldToViewportPoint(targetPart.Position)
                local viewportCenter = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)
                local screenPos = Vector2.new(screenPoint.X, screenPoint.Y)
                local distance = (screenPos - viewportCenter).Magnitude

                if distance <= settings.FOV then
                    LockOnTarget(settings.LockedTarget)
                else
                    settings.LockedTarget = nil
                end
            else
                settings.LockedTarget = nil
            end
        end
    end
end)

-- Prevenção de menu de contexto
GuiService.MenuOpened:Connect(function()
    GuiService:ClearError()
end)

-- Sistema de notificações (opcional)
local function ShowNotification(text, duration)
    local notification = Instance.new("Frame")
    notification.Size = UDim2.new(0, 300, 0, 60)
    notification.Position = UDim2.new(0.5, -150, 0, -70)
    notification.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    notification.BorderSizePixel = 0
    notification.Parent = AimGui
    
    local notifCorner = Instance.new("UICorner")
    notifCorner.CornerRadius = UDim.new(0, 15)
    notifCorner.Parent = notification
    
    local notifText = Instance.new("TextLabel")
    notifText.Size = UDim2.new(1, -20, 1, 0)
    notifText.Position = UDim2.new(0, 10, 0, 0)
    notifText.Text = text
    notifText.TextColor3 = Color3.fromRGB(255, 255, 255)
    notifText.BackgroundTransparency = 1
    notifText.Font = Enum.Font.Gotham
    notifText.TextSize = 14
    notifText.TextWrapped = true
    notifText.Parent = notification
    
    -- Animação de entrada
    CreateTween(notification, {Position = UDim2.new(0.5, -150, 0, 20)}, 0.5):Play()
    
    -- Animação de saída
    wait(duration or 3)
    CreateTween(notification, {
        Position = UDim2.new(0.5, -150, 0, -70),
        BackgroundTransparency = 1
    }, 0.5):Play()
    CreateTween(notifText, {TextTransparency = 1}, 0.5):Play()
    
    wait(0.5)
    notification:Destroy()
end

-- Inicialização com notificação
spawn(function()
    wait(1)
    ShowNotification("🎯 Dkkkj HUB Aimbot Loaded Successfully!", 3)
end)
