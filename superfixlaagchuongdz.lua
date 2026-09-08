-- =============================================
-- SUPER BOOST FPS BY CHUONGDZ
-- Version 7.0 (Simple Toggle Switch Version)
-- =============================================

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

-- =============================================
-- DANH SÁCH BẢO VỆ CHIÊU VÀ MAP
-- =============================================
local IGNORE_NAMES = {
    "Humanoid", "HumanoidRootPart", "Head", "Torso", "UpperTorso", "LowerTorso",
    "LeftArm", "RightArm", "LeftLeg", "RightLeg", "LeftHand", "RightHand",
    "LeftFoot", "RightFoot", "Handle", "Tool", "Animation", "Animator", "Camera", "Terrain"
}

local function IsMyCharacterOrTool(part)
    local char = LocalPlayer.Character
    if char and part:IsDescendantOf(char) then return true end
    
    local name = part.Name
    for _, ignoreName in ipairs(IGNORE_NAMES) do
        if name == ignoreName then return true end
    end
    
    local parent = part.Parent
    local depth = 0
    while parent and depth < 5 do
        if parent:IsA("Tool") or (parent:IsA("Model") and parent:FindFirstChildOfClass("Humanoid")) then
            return true
        end
        parent = parent.Parent
        depth = depth + 1
    end
    return false
end

-- =============================================
-- TỐI ƯU HỆ THỐNG
-- =============================================
local function RemoveEffects(obj, ultra)
    if not obj then return end
    local descendants = obj:GetDescendants()
    local batchSize = 300
    
    for i = 1, #descendants, batchSize do
        for j = i, math.min(i + batchSize - 1, #descendants) do
            local v = descendants[j]
            pcall(function()
                if not v or not v.Parent then return end
                if IsMyCharacterOrTool(v) then return end
                
                local vName = v.Name:lower()
                if vName:find("skill") or vName:find("fx") or vName:find("fruit") or vName:find("ability") then
                    return
                end

                if v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Fire") or v:IsA("Smoke") or v:IsA("Sparkles") then
                    v.Enabled = false
                elseif v:IsA("SpotLight") or v:IsA("PointLight") or v:IsA("SurfaceLight") then
                    v.Enabled = false
                elseif ultra then
                    if v:IsA("BasePart") and not v:IsA("Terrain") then
                        v.Material = Enum.Material.SmoothPlastic
                        v.Reflectance = 0
                    elseif v:IsA("Decal") or v:IsA("Texture") then
                        if not v.Parent or not (v.Parent:IsA("BasePart") and v.Parent.Size.Y < 2) then
                            v:Destroy()
                        end
                    end
                end
            end)
        end
        task.wait()
    end
end

local function ApplyBoost(ultra)
    task.spawn(function()
        RemoveEffects(Workspace, ultra)
        RemoveEffects(ReplicatedStorage, ultra)
    end)

    Lighting.GlobalShadows = false
    Lighting.FogEnd = 1e10
    Lighting.FogStart = 1e10
    Lighting.Ambient = Color3.fromRGB(255, 255, 255)
    Lighting.Brightness = 2
    Lighting.ClockTime = 12
    Lighting.ShadowSoftness = 0
    
    local Terrain = Workspace:FindFirstChildOfClass("Terrain")
    if Terrain then
        Terrain.WaterWaveSize = 0
        Terrain.WaterWaveSpeed = 0
        Terrain.WaterReflectance = 0
        Terrain.WaterTransparency = 1
        if ultra then Terrain.Decorations = false end
    end

    pcall(function()
        settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
        settings().Rendering.EnableFRM = false
        settings().Rendering.EnableCSG = false
        settings().Rendering.EnableShadows = false
    end)
end

-- =============================================
-- KÉO THẢ UI
-- =============================================
local function MakeDraggable(guiObject)
    local dragging, dragInput, dragStart, startPos
    guiObject.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = guiObject.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    guiObject.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input == dragInput then
            local delta = input.Position - dragStart
            guiObject.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
end

-- =============================================
-- TẠO NÚT CÔNG TẮC TOGGLE SWITCH
-- =============================================
local function CreateToggle(parent, text, posY, callback)
    local rowFrame = Instance.new("Frame")
    rowFrame.Size = UDim2.new(0.9, 0, 0, 40)
    rowFrame.Position = UDim2.new(0.05, 0, posY, 0)
    rowFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    rowFrame.BorderSizePixel = 0
    rowFrame.Parent = parent

    local rowCorner = Instance.new("UICorner")
    rowCorner.CornerRadius = UDim.new(0, 8)
    rowCorner.Parent = rowFrame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.65, 0, 1, 0)
    label.Position = UDim2.new(0.05, 0, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextSize = 14
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = rowFrame

    -- Khung công tắc
    local switchBg = Instance.new("TextButton")
    switchBg.Size = UDim2.new(0, 50, 0, 24)
    switchBg.Position = UDim2.new(1, -60, 0.5, -12)
    switchBg.BackgroundColor3 = Color3.fromRGB(70, 70, 80)
    switchBg.Text = ""
    switchBg.AutoButtonColor = false
    switchBg.BorderSizePixel = 0
    switchBg.Parent = rowFrame

    local switchCorner = Instance.new("UICorner")
    switchCorner.CornerRadius = UDim.new(1, 0)
    switchCorner.Parent = switchBg

    local switchStroke = Instance.new("UIStroke", switchBg)
    switchStroke.Thickness = 1.5
    switchStroke.Color = Color3.fromRGB(120, 120, 130)

    -- Trái tròn công tắc
    local circle = Instance.new("Frame")
    circle.Size = UDim2.new(0, 18, 0, 18)
    circle.Position = UDim2.new(0, 3, 0.5, -9)
    circle.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    circle.BorderSizePixel = 0
    circle.Parent = switchBg

    local circleCorner = Instance.new("UICorner")
    circleCorner.CornerRadius = UDim.new(1, 0)
    circleCorner.Parent = circle

    local isOn = false
    switchBg.MouseButton1Click:Connect(function()
        isOn = not isOn
        local targetPos = isOn and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
        local targetBgColor = isOn and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(70, 70, 80)

        TweenService:Create(circle, TweenInfo.new(0.2), {Position = targetPos}):Play()
        TweenService:Create(switchBg, TweenInfo.new(0.2), {BackgroundColor3 = targetBgColor}):Play()

        callback(isOn)
    end)

    return function(state)
        isOn = state
        circle.Position = isOn and UDim2.new(1, -21, 0.5, -9) or UDim2.new(0, 3, 0.5, -9)
        switchBg.BackgroundColor3 = isOn and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(70, 70, 80)
    end
end

-- =============================================
-- KHỞI TẠO MENU VÀ NÚT BẬT
-- =============================================
local function CreateMenu()
    local screenGui = Instance.new("ScreenGui")
    screenGui.Name = "FPSBoostMenu"
    screenGui.ResetOnSpawn = false
    pcall(function() screenGui.Parent = game:GetService("CoreGui") end)
    if not screenGui.Parent then screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

    local toggleButton = Instance.new("TextButton")
    toggleButton.Size = UDim2.new(0, 60, 0, 60)
    toggleButton.Position = UDim2.new(0.85, 0, 0.50, 0)
    toggleButton.Text = "⚡"
    toggleButton.TextSize = 28
    toggleButton.TextColor3 = Color3.fromRGB(255, 215, 0)
    toggleButton.Font = Enum.Font.GothamBold
    toggleButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    toggleButton.BackgroundTransparency = 0.3
    toggleButton.BorderSizePixel = 0
    toggleButton.Parent = screenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(1, 0)
    corner.Parent = toggleButton

    local stroke = Instance.new("UIStroke", toggleButton)
    stroke.Thickness = 2
    stroke.Color = Color3.fromRGB(255, 215, 0)

    MakeDraggable(toggleButton)

    local menuFrame = Instance.new("Frame")
    menuFrame.Size = UDim2.new(0, 290, 0, 140)
    menuFrame.Position = UDim2.new(0.50, -145, 0.50, -70)
    menuFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    menuFrame.BackgroundTransparency = 0.1
    menuFrame.BorderSizePixel = 0
    menuFrame.Visible = false
    menuFrame.Parent = screenGui

    local menuCorner = Instance.new("UICorner")
    menuCorner.CornerRadius = UDim.new(0, 12)
    menuCorner.Parent = menuFrame

    local menuStroke = Instance.new("UIStroke", menuFrame)
    menuStroke.Thickness = 1.5
    menuStroke.Color = Color3.fromRGB(255, 215, 0)

    MakeDraggable(menuFrame)

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, 0, 0, 35)
    title.BackgroundTransparency = 1
    title.Text = "SUPER BOOST FPS BY CHUONGDZ"
    title.TextColor3 = Color3.fromRGB(255, 215, 0)
    title.TextSize = 13
    title.Font = Enum.Font.GothamBold
    title.Parent = menuFrame

    local setUltraToggle
    local setBoostToggle = CreateToggle(menuFrame, "⚡ Boost Lag", 0.28, function(state)
        if state then
            if setUltraToggle then setUltraToggle(false) end
            ApplyBoost(false)
        end
    end)

    setUltraToggle = CreateToggle(menuFrame, "🔥 Siêu Tối Ưu", 0.62, function(state)
        if state then
            if setBoostToggle then setBoostToggle(false) end
            ApplyBoost(true)
        end
    end)

    local menuVisible = false
    toggleButton.MouseButton1Click:Connect(function()
        menuVisible = not menuVisible
        menuFrame.Visible = menuVisible
        toggleButton.Text = menuVisible and "✕" or "⚡"
    end)
end

pcall(CreateMenu)
print("🚀 SUPER BOOST FPS V7.0 LOADED!")
