-- ========================================
-- MY HUB - BLOX FRUIT
-- Tác giả: chuong123456789701
-- Dùng Rayfield (không ZingMod)
-- ========================================

print("[START] Loading My Hub...")

-- Tải Rayfield Library
local Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/Sirius-User/sirius/main/Rayfield.lua"))()

-- Tạo cửa sổ
local Window = Rayfield:CreateWindow({
    Name = "My Hub",
    LoadingTitle = "Loading...",
    LoadingSubtitle = "by chuong123456789701",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "MyHub",
        FileName = "Config"
    }
})

-- ===== TAB 1: FARM =====
local FarmTab = Window:CreateTab("Farm", 4483362458)

-- Nút Farm Nhanh
FarmTab:CreateButton({
    Name = "Farm Nhanh",
    Callback = function()
        loadstring(game:HttpGet("https://api.realaya.xyz/v1/files/l/73mkp0aqyfo4ypy8hvl0nz10lq49fey5.lua"))()
    end
})

-- Toggle Auto Farm (tự viết)
local farmEnabled = false
local farmConnection = nil
FarmTab:CreateToggle({
    Name = "Auto Farm (của tôi)",
    CurrentValue = false,
    Callback = function(Value)
        farmEnabled = Value
        if Value then
            farmConnection = game:GetService("RunService").Stepped:Connect(function()
                local Players = game:GetService("Players")
                local LP = Players.LocalPlayer
                local Char = LP.Character
                local Root = Char:FindFirstChild("HumanoidRootPart")
                local target = nil
                local minDist = math.huge
                for _, v in pairs(workspace:GetChildren()) do
                    if v:IsA("Model") and v:FindFirstChild("Humanoid") and v.Name ~= LP.Name then
                        local hrp = v:FindFirstChild("HumanoidRootPart")
                        if hrp and v.Humanoid.Health > 0 then
                            local dist = (Root.Position - hrp.Position).magnitude
                            if dist < minDist then
                                minDist = dist
                                target = v
                            end
                        end
                    end
                end
                if target then
                    Root.CFrame = target.HumanoidRootPart.CFrame * CFrame.new(0, 0, 5)
                    pcall(function()
                        game:GetService("ReplicatedStorage").Remotes.Attack:FireServer(target.HumanoidRootPart, Vector3.new(0,0,0))
                    end)
                end
            end)
        else
            if farmConnection then
                farmConnection:Disconnect()
                farmConnection = nil
            end
        end
    end
})

-- ===== TAB 2: TELEPORT =====
local TeleTab = Window:CreateTab("Teleport", 4483362459)

TeleTab:CreateButton({
    Name = "To Jungle",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1250, 20, 3500)
    end
})

TeleTab:CreateButton({
    Name = "To Kingdom",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(2500, 50, -3500)
    end
})

TeleTab:CreateButton({
    Name = "To Castle",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-4500, 100, 6000)
    end
})

-- ===== TAB 3: UTILITY =====
local UtilTab = Window:CreateTab("Utility", 4483362460)

UtilTab:CreateSlider({
    Name = "Walk Speed",
    Range = {16, 250},
    Increment = 1,
    CurrentValue = 16,
    Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
    end
})

UtilTab:CreateButton({
    Name = "God Mode (Client)",
    Callback = function()
        local Hum = game.Players.LocalPlayer.Character.Humanoid
        hookfunction(Hum.TakeDamage, function(self, dmg)
            return
        end)
        print("[GODMODE] ON")
    end
})

print("[SUCCESS] My Hub loaded (Rayfield)!")
