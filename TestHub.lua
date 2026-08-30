-- ========================================
-- TEST HUB - Chỉ để kiểm tra Executor
-- Tác giả: chuong123456789701
-- ========================================

print("[START] Đang tải TestHub...")

-- Tải thư viện Rayfield (giao diện)
local Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/Sirius-User/sirius/main/Rayfield.lua"))()

-- Tạo cửa sổ chính
local Window = Rayfield:CreateWindow({
    Name = "TestHub",
    LoadingTitle = "Loading...",
    LoadingSubtitle = "by chuong123456789701",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "TestHub",
        FileName = "Config"
    }
})

-- Tạo tab duy nhất
local MainTab = Window:CreateTab("Main", 4483362458)

-- Tạo 1 nút bấm để test
MainTab:CreateButton({
    Name = "Click me to test!",
    Callback = function()
        print("[TEST] Bạn đã click nút thành công!")
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 50
        print("[TEST] Speed đã tăng lên 50")
    end
})

print("[SUCCESS] TestHub đã tải thành công!")
print("[HƯỚNG DẪN] Click nút trong UI để kiểm tra")
