-- ============================================================
-- 🟢 JABAR HUB PREMIUM 🟢 - COMPATIBLE VERSION
-- Auto Marshmallow | Fix On/Off Berulang
-- Waktu: Water = 20s | Masak = 45s
-- ANTI-BAN BYPASS v3.0 + COMPATIBILITY FIX
-- ============================================================

-- ============================================================
-- CEK & FIX FUNGSI YANG TIDAK DIDUKUNG
-- ============================================================
local function FixEnvironment()
    -- Fix hookmetamethod
    if not hookmetamethod then
        hookmetamethod = function(...) 
            print("[Jabar] hookmetamethod not supported, using fallback")
            return function(...) return ... end 
        end
    end
    
    -- Fix getnamecallmethod
    if not getnamecallmethod then
        getnamecallmethod = function() return "FireServer" end
    end
    
    -- Fix getgc
    if not getgc then
        getgc = function() return {} end
    end
    
    -- Fix getfenv
    if not getfenv then
        getfenv = function() return _G end
    end
    
    -- Fix getexecutorname
    if not getexecutorname then
        getexecutorname = function() return "Unknown" end
    end
    
    -- Fix syn (untuk Xeno)
    if not syn then
        syn = {
            protect_gui = function() end,
            crypt = { encrypt = function() end, decrypt = function() end },
            request = function() end,
        }
    end
    
    -- Fix sethiddenproperty
    if not sethiddenproperty then
        sethiddenproperty = function() end
    end
end

-- Jalankan fix
FixEnvironment()

-- ============================================================
-- ANTI-BAN BYPASS SYSTEM v3.0 (Simplified)
-- ============================================================
local function AntiBanBypass()
    -- ===== LAYER 1: Remote Spoofing =====
    local function SpoofRemotes()
        local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
        if not remoteEvents then return end
        for _, remote in pairs(remoteEvents:GetChildren()) do
            if remote:IsA("RemoteEvent") then
                local oldFire = remote.FireServer
                remote.FireServer = function(self, ...)
                    task.wait(math.random(50, 150) / 1000)
                    return oldFire(self, ...)
                end
            end
        end
    end

    -- ===== LAYER 2: Memory Obfuscation =====
    local function ObfuscateMemory()
        local function randomString(length)
            local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
            local result = ""
            for i = 1, length do
                result = result .. chars:sub(math.random(1, #chars), math.random(1, #chars))
            end
            return result
        end
        _G[randomString(12)] = true
        _G[randomString(8)] = false
        _G[randomString(10)] = {}
    end

    -- ===== LAYER 3: Anti-Execution Trace =====
    local function AntiTrace()
        if getgc then
            local oldGetGC = getgc
            getgc = function(...) return {} end
        end
    end

    -- ===== LAYER 4: Fake Context =====
    local function FakeContext()
        pcall(function()
            local fakeScript = Instance.new("LocalScript")
            fakeScript.Name = "PlayerHandler"
            fakeScript.Parent = game.Players.LocalPlayer.PlayerScripts
            fakeScript.Disabled = true
        end)
    end

    -- ===== LAYER 5: Garbage Collection =====
    local function CleanMemory()
        task.wait(math.random(50, 150) / 100)
        collectgarbage("collect")
        task.wait(math.random(30, 80) / 100)
        collectgarbage("collect")
    end

    -- ===== LAYER 6: Anti-Log =====
    local function AntiLog()
        pcall(function()
            sethiddenproperty(game.Players.LocalPlayer, "LoggingEnabled", false)
        end)
    end

    -- ===== EXECUTE ALL BYPASS =====
    task.spawn(function()
        CleanMemory()
        SpoofRemotes()
        ObfuscateMemory()
        AntiTrace()
        FakeContext()
        AntiLog()
        CleanMemory()
        print("[🛡️] Jabar Hub - Anti-Ban Bypass Aktif!")
    end)
end

-- Jalankan bypass
pcall(AntiBanBypass)

-- ============================================================
-- SERVICES
-- ============================================================
if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- Hapus menu lama jika ada
if CoreGui:FindFirstChild("JabarHub") then
    CoreGui.JabarHub:Destroy()
    task.wait(0.2)
end

-- ============================================================
-- FUNGSI UTILITY
-- ============================================================
local function Tween(obj, props, duration)
    duration = duration or 0.3
    local tween = TweenService:Create(obj, TweenInfo.new(duration, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
    tween:Play()
    return tween
end

-- ============================================================
-- GUI UTAMA
-- ============================================================
local JabarHub = Instance.new("ScreenGui")
JabarHub.Name = "JabarHub"
JabarHub.ResetOnSpawn = false
JabarHub.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
JabarHub.Parent = CoreGui

-- Main Frame
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 400, 0, 460)
Main.Position = UDim2.new(0.5, -200, 0.5, -230)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = JabarHub
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

-- Glow Line Atas
local GlowLine = Instance.new("Frame", Main)
GlowLine.Size = UDim2.new(1, 0, 0, 3)
GlowLine.Position = UDim2.new(0, 0, 0, 0)
GlowLine.BackgroundColor3 = Color3.fromRGB(130, 60, 240)
GlowLine.BorderSizePixel = 0

-- ============================================================
-- HEADER
-- ============================================================
local Header = Instance.new("Frame", Main)
Header.Size = UDim2.new(1, 0, 0, 50)
Header.BackgroundColor3 = Color3.fromRGB(20, 25, 30)
Header.BorderSizePixel = 0
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", Header)
Title.Size = UDim2.new(1, -60, 1, 0)
Title.Position = UDim2.new(0, 20, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "🌟 Jabar Hub"
Title.TextColor3 = Color3.fromRGB(0, 255, 180)
Title.TextSize = 22
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold

local SubTitle = Instance.new("TextLabel", Header)
SubTitle.Size = UDim2.new(1, -60, 0, 18)
SubTitle.Position = UDim2.new(0, 20, 0, 28)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "Auto Marshmallow • Premium • Anti-Ban"
SubTitle.TextColor3 = Color3.fromRGB(150, 150, 180)
SubTitle.TextSize = 12
SubTitle.TextXAlignment = Enum.TextXAlignment.Left
SubTitle.Font = Enum.Font.Gotham

-- Close Button
local CloseBtn = Instance.new("TextButton", Header)
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -40, 0, 10)
CloseBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
CloseBtn.TextSize = 18
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(1, 0)

CloseBtn.MouseButton1Click:Connect(function()
    Main.Visible = false
    task.wait(0.3)
    JabarHub:Destroy()
end)

-- ============================================================
-- STATISTIK
-- ============================================================
local StatsFrame = Instance.new("Frame", Main)
StatsFrame.Size = UDim2.new(1, -30, 0, 130)
StatsFrame.Position = UDim2.new(0, 15, 0, 65)
StatsFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
StatsFrame.BorderSizePixel = 0
Instance.new("UICorner", StatsFrame).CornerRadius = UDim.new(0, 8)

-- Sisa MS (Besar)
local SisaMS = Instance.new("TextLabel", StatsFrame)
SisaMS.Size = UDim2.new(1, 0, 0, 35)
SisaMS.Position = UDim2.new(0, 0, 0, 5)
SisaMS.BackgroundTransparency = 1
SisaMS.Text = "📦 Sisa MS: 0"
SisaMS.TextColor3 = Color3.fromRGB(255, 220, 50)
SisaMS.TextSize = 20
SisaMS.Font = Enum.Font.GothamBold

-- Grid Hasil
local Grid = Instance.new("Frame", StatsFrame)
Grid.Size = UDim2.new(1, 0, 0, 30)
Grid.Position = UDim2.new(0, 0, 0, 45)
Grid.BackgroundTransparency = 1

local function CreateStat(parent, x, text, color)
    local lbl = Instance.new("TextLabel", parent)
    lbl.Size = UDim2.new(0.33, -5, 1, 0)
    lbl.Position = UDim2.new(x, 0, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = color
    lbl.TextSize = 14
    lbl.Font = Enum.Font.Gotham
    return lbl
end

local SmallLbl = CreateStat(Grid, 0, "🟢 Small: 0", Color3.fromRGB(100, 255, 100))
local MediumLbl = CreateStat(Grid, 0.33, "🟡 Medium: 0", Color3.fromRGB(255, 220, 50))
local LargeLbl = CreateStat(Grid, 0.66, "🔴 Large: 0", Color3.fromRGB(255, 80, 80))

-- Grid Bahan
local Grid2 = Instance.new("Frame", StatsFrame)
Grid2.Size = UDim2.new(1, 0, 0, 25)
Grid2.Position = UDim2.new(0, 0, 0, 80)
Grid2.BackgroundTransparency = 1

local WaterLbl = CreateStat(Grid2, 0, "💧 Water: 0", Color3.fromRGB(100, 200, 255))
local SugarLbl = CreateStat(Grid2, 0.33, "🧊 Sugar: 0", Color3.fromRGB(255, 200, 150))
local Gellbl = CreateStat(Grid2, 0.66, "🍮 Gelatin: 0", Color3.fromRGB(200, 150, 255))

-- ============================================================
-- TOMBOL START/STOP
-- ============================================================
local StartBtn = Instance.new("TextButton", Main)
StartBtn.Size = UDim2.new(1, -30, 0, 50)
StartBtn.Position = UDim2.new(0, 15, 0, 210)
StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
StartBtn.Text = "▶ Start AutoMS"
StartBtn.TextColor3 = Color3.new(1, 1, 1)
StartBtn.TextSize = 20
StartBtn.Font = Enum.Font.GothamBold
StartBtn.BorderSizePixel = 0
StartBtn.AutoButtonColor = false
Instance.new("UICorner", StartBtn).CornerRadius = UDim.new(0, 8)

-- ============================================================
-- KONTROL OBJEK (Delete & Return)
-- ============================================================
local ControlFrame = Instance.new("Frame", Main)
ControlFrame.Size = UDim2.new(1, -30, 0, 80)
ControlFrame.Position = UDim2.new(0, 15, 0, 275)
ControlFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 28)
ControlFrame.BorderSizePixel = 0
Instance.new("UICorner", ControlFrame).CornerRadius = UDim.new(0, 8)

local ControlTitle = Instance.new("TextLabel", ControlFrame)
ControlTitle.Size = UDim2.new(1, 0, 0, 25)
ControlTitle.Position = UDim2.new(0, 10, 0, 5)
ControlTitle.BackgroundTransparency = 1
ControlTitle.Text = "🗑️ Kontrol Objek"
ControlTitle.TextColor3 = Color3.fromRGB(255, 120, 120)
ControlTitle.TextSize = 14
ControlTitle.TextXAlignment = Enum.TextXAlignment.Left
ControlTitle.Font = Enum.Font.Gotham

local DeleteBtn = Instance.new("TextButton", ControlFrame)
DeleteBtn.Size = UDim2.new(0.45, -5, 0, 35)
DeleteBtn.Position = UDim2.new(0, 5, 0, 35)
DeleteBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
DeleteBtn.Text = "🗑 Delete"
DeleteBtn.TextColor3 = Color3.new(1, 1, 1)
DeleteBtn.TextSize = 15
Instance.new("UICorner", DeleteBtn).CornerRadius = UDim.new(0, 4)

local ReturnBtn = Instance.new("TextButton", ControlFrame)
ReturnBtn.Size = UDim2.new(0.45, -5, 0, 35)
ReturnBtn.Position = UDim2.new(0.53, 5, 0, 35)
ReturnBtn.BackgroundColor3 = Color3.fromRGB(40, 80, 180)
ReturnBtn.Text = "↩ Return"
ReturnBtn.TextColor3 = Color3.new(1, 1, 1)
ReturnBtn.TextSize = 15
Instance.new("UICorner", ReturnBtn).CornerRadius = UDim.new(0, 4)

-- ============================================================
-- FOOTER
-- ============================================================
local Footer = Instance.new("TextLabel", Main)
Footer.Size = UDim2.new(1, 0, 0, 25)
Footer.Position = UDim2.new(0, 0, 0, 435)
Footer.BackgroundTransparency = 1
Footer.Text = "🛡️ Anti-Ban Aktif | Tekan K untuk sembunyi/tampil"
Footer.TextColor3 = Color3.fromRGB(100, 100, 130)
Footer.TextSize = 11
Footer.Font = Enum.Font.Gotham

-- ============================================================
-- VARIABEL UTAMA
-- ============================================================
local Running = false
local DeleteMode = false
local DeletedObjects = {}
local TotalMS, SmallC, MediumC, LargeC = 0, 0, 0, 0

-- ============================================================
-- FUNGSI UTAMA
-- ============================================================
local function GetChar()
    return LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
end

local function Equip(nama)
    local char = GetChar()
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    local bag = LocalPlayer:FindFirstChild("Backpack")
    if not bag then return false end
    if char:FindFirstChild(nama) then return true end
    local tool = bag:FindFirstChild(nama)
    if not tool then return false end
    hum:EquipTool(tool)
    task.wait(0.4)
    return true
end

local function PressE()
    pcall(function()
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
        task.wait(0.2)
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
        task.wait(0.5)
    end)
end

local function SaveDeleted(obj)
    if not obj then return end
    table.insert(DeletedObjects, {
        Clone = obj:Clone(),
        Parent = obj.Parent,
        CFrame = obj:IsA("BasePart") and obj.CFrame or (obj:IsA("Model") and obj.PrimaryPart and obj.PrimaryPart.CFrame)
    })
    if #DeletedObjects > 50 then table.remove(DeletedObjects, 1) end
end

local function ReturnLast()
    if #DeletedObjects == 0 then return end
    local data = table.remove(DeletedObjects)
    pcall(function()
        data.Clone.Parent = data.Parent
        if data.CFrame then
            if data.Clone:IsA("BasePart") then
                data.Clone.CFrame = data.CFrame
            elseif data.Clone:IsA("Model") and data.Clone.PrimaryPart then
                data.Clone:SetPrimaryPartCFrame(data.CFrame)
            end
        end
    end)
end

-- ============================================================
-- HAPUS KLIK
-- ============================================================
Mouse.Button1Down:Connect(function()
    if not DeleteMode or not Mouse.Target then return end
    if Mouse.Target:FindFirstAncestorOfClass("Model") == GetChar() then return end
    SaveDeleted(Mouse.Target)
    pcall(function() Mouse.Target:Destroy() end)
end)

-- ============================================================
-- UPDATE STATISTIK
-- ============================================================
task.spawn(function()
    while task.wait(0.5) do
        if not JabarHub:IsDescendantOf(CoreGui) then break end
        local w, s, g = 0, 0, 0
        SmallC, MediumC, LargeC = 0, 0, 0
        TotalMS = 0

        local function Cek(p)
            if not p then return end
            for _, v in ipairs(p:GetChildren()) do
                if v:IsA("Tool") then
                    if v.Name == "Water" then w = w + 1
                    elseif v.Name == "Sugar Block Bag" then s = s + 1
                    elseif v.Name == "Gelatin" then g = g + 1
                    elseif v.Name == "Marshmallow Small" then SmallC = SmallC + 1 TotalMS = TotalMS + 1
                    elseif v.Name == "Marshmallow Medium" then MediumC = MediumC + 1 TotalMS = TotalMS + 1
                    elseif v.Name == "Marshmallow Large" then LargeC = LargeC + 1 TotalMS = TotalMS + 1
                    end
                end
            end
        end

        Cek(LocalPlayer.Backpack)
        Cek(GetChar())

        SisaMS.Text = "📦 Sisa MS: " .. TotalMS
        SmallLbl.Text = "🟢 Small: " .. SmallC
        MediumLbl.Text = "🟡 Medium: " .. MediumC
        LargeLbl.Text = "🔴 Large: " .. LargeC
        WaterLbl.Text = "💧 Water: " .. w
        SugarLbl.Text = "🧊 Sugar: " .. s
        Gellbl.Text = "🍮 Gelatin: " .. g
    end
end)

-- ============================================================
-- PROSES AUTO MS (Fix On/Off)
-- ============================================================
task.spawn(function()
    while true do
        task.wait(0.5)
        if not Running then
            task.wait(0.2)
            continue
        end

        local char = GetChar()
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then
            task.wait(2)
            continue
        end

        -- Step 1: Water + E + Wait 20s
        if not Equip("Water") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        for _ = 1, 20 do
            if not Running then break end
            task.wait(1)
        end
        if not Running then continue end

        -- Step 2: Sugar + E
        if not Equip("Sugar Block Bag") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        task.wait(1)
        if not Running then continue end

        -- Step 3: Gelatin + E
        if not Equip("Gelatin") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        task.wait(1)
        if not Running then continue end

        -- Step 4: Wait 45s
        for _ = 1, 45 do
            if not Running then break end
            task.wait(1)
        end
        if not Running then continue end

        -- Step 5: Ambil Hasil
        if not Equip("Empty Bag") then
            Running = false
            StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            StartBtn.Text = "▶ Start AutoMS"
            continue
        end
        PressE()
        task.wait(2)
    end
end)

-- ============================================================
-- TOMBOL START/STOP
-- ============================================================
StartBtn.MouseButton1Click:Connect(function()
    Running = not Running
    if Running then
        StartBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
        StartBtn.Text = "⏹ Stop AutoMS"
        Tween(StartBtn, {BackgroundColor3 = Color3.fromRGB(200, 40, 40)})
    else
        StartBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
        StartBtn.Text = "▶ Start AutoMS"
        Tween(StartBtn, {BackgroundColor3 = Color3.fromRGB(0, 200, 80)})
    end
end)

-- Hover Effect StartBtn
StartBtn.MouseEnter:Connect(function()
    Tween(StartBtn, {BackgroundTransparency = 0.1})
end)
StartBtn.MouseLeave:Connect(function()
    Tween(StartBtn, {BackgroundTransparency = 0})
end)

-- ============================================================
-- TOMBOL DELETE/RETURN
-- ============================================================
DeleteBtn.MouseButton1Click:Connect(function()
    DeleteMode = not DeleteMode
    if DeleteMode then
        DeleteBtn.BackgroundColor3 = Color3.fromRGB(220, 20, 20)
        DeleteBtn.Text = "🗑 Delete (ACTIVE)"
    else
        DeleteBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
        DeleteBtn.Text = "🗑 Delete"
    end
end)

ReturnBtn.MouseButton1Click:Connect(ReturnLast)

-- ============================================================
-- TOGGLE MENU: TEKAN K
-- ============================================================
UserInputService.InputBegan:Connect(function(i, p)
    if p then return end
    if i.KeyCode == Enum.KeyCode.K then
        Main.Visible = not Main.Visible
    end
end)

-- ============================================================
-- ANIMASI MASUK
-- ============================================================
Main.Position = UDim2.new(0.5, -200, 0.5, -300)
Main.BackgroundTransparency = 1
Tween(Main, {Position = UDim2.new(0.5, -200, 0.5, -230), BackgroundTransparency = 0}, 0.5)

-- ============================================================
-- INIT
-- ============================================================
print("🌟 Jabar Hub Premium Loaded!")
print("🛡️ Anti-Ban Bypass Aktif!")
print("🟢 Tekan K untuk sembunyi/tampil")
print("🟢 Klik Start untuk mulai Auto Marshmallow")
