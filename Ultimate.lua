--[[
    BLOX FRUIT SCRIPT
    Hosted on GitHub
    Author: chuong123456789701
]]

print("Loading Blox Fruit Script...")

-- Auto Farm
local Players = game:GetService("Players")
local LP = Players.LocalPlayer
local RS = game:GetService("ReplicatedStorage")

local function GetNearest()
    local nearest = nil
    local minDist = math.huge
    for _, v in pairs(workspace:GetChildren()) do
        if v:IsA("Model") and v:FindFirstChild("Humanoid") and v.Name ~= LP.Name then
            if v.Humanoid.Health > 0 and v:FindFirstChild("HumanoidRootPart") then
                local dist = (LP.Character.HumanoidRootPart.Position - v.HumanoidRootPart.Position).magnitude
                if dist < minDist then
                    minDist = dist
                    nearest = v
                end
            end
        end
    end
    return nearest
end

-- UI
local Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/Sirius-User/sirius/main/Rayfield"))()
local Window = Rayfield:CreateWindow({
    Name = "Blox Fruit",
    LoadingTitle = "Loading...",
    LoadingSubtitle = "by chuong123456789701"
})

local FarmTab = Window:CreateTab("Farm", 4483362458)

FarmTab:CreateToggle({
    Name = "Auto Farm",
    CurrentValue = false,
    Callback = function(Value)
        if Value then
            game:GetService("RunService").Stepped:Connect(function()
                local target = GetNearest()
                if target then
                    LP.Character.HumanoidRootPart.CFrame = target.HumanoidRootPart.CFrame * CFrame.new(0, 0, 5)
                    RS.Remotes.Attack:FireServer(target.HumanoidRootPart, Vector3.new(0,0,0))
                end
            end)
        end
    end
})

local TeleTab = Window:CreateTab("Teleport", 4483362459)

TeleTab:CreateButton({
    Name = "To Jungle",
    Callback = function()
        LP.Character.HumanoidRootPart.CFrame = CFrame.new(-1250, 20, 3500)
    end
})

TeleTab:CreateButton({
    Name = "To Kingdom",
    Callback = function()
        LP.Character.HumanoidRootPart.CFrame = CFrame.new(2500, 50, -3500)
    end
})

local SpeedTab = Window:CreateTab("Speed", 4483362460)

SpeedTab:CreateSlider({
    Name = "Walk Speed",
    Range = {16, 250},
    Increment = 1,
    CurrentValue = 16,
    Callback = function(Value)
        LP.Character.Humanoid.WalkSpeed = Value
    end
})

print("[OK] Script loaded!")
