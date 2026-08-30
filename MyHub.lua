-- ========================================
-- MY HUB - BLOX FRUIT
-- Tác giả: chuong123456789701
-- ========================================

print("[START] Loading My Hub...")

local OrionLib = loadstring(game:HttpGet('https://raw.githubusercontent.com/vinh12eqweaws/zingmods/refs/heads/main/zingpro'))()

local Window = OrionLib:MakeWindow({
    Name = "My Hub",
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = "MyHub"
})

local FarmTab = Window:MakeTab({
    Name = "Farm",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

FarmTab:AddButton({
    Name = "Farm Nhanh",
    Callback = function()
        loadstring(game:HttpGet("https://api.realaya.xyz/v1/files/l/73mkp0aqyfo4ypy8hvl0nz10lq49fey5.lua"))()
    end
})

local farmEnabled = false
local farmConnection = nil
FarmTab:AddToggle({
    Name = "Auto Farm (của tôi)",
    Default = false,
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

local TeleTab = Window:MakeTab({
    Name = "Teleport",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

TeleTab:AddButton({
    Name = "To Jungle",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-1250, 20, 3500)
    end
})

TeleTab:AddButton({
    Name = "To Kingdom",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(2500, 50, -3500)
    end
})

TeleTab:AddButton({
    Name = "To Castle",
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-4500, 100, 6000)
    end
})

local UtilTab = Window:MakeTab({
    Name = "Utility",
    Icon = "rbxassetid://4483345998",
    PremiumOnly = false
})

UtilTab:AddSlider({
    Name = "Walk Speed",
    Min = 16,
    Max = 250,
    Increment = 1,
    Default = 16,
    Callback = function(Value)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
    end
})

UtilTab:AddButton({
    Name = "God Mode (Client)",
    Callback = function()
        local Hum = game.Players.LocalPlayer.Character.Humanoid
        hookfunction(Hum.TakeDamage, function(self, dmg)
            return
        end)
        print("[GODMODE] ON")
    end
})

OrionLib:MakeNotification({
    Name = "Success!",
    Content = "My Hub đã tải thành công!",
    Image = "rbxassetid://4483345998",
    Time = 5
})

print("[SUCCESS] My Hub loaded!")
