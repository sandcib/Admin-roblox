-- GTA RP ADMIN PRO 2025 + LOADING SCREEN เท่สุดใน Roblox (มือถือ 100%)
-- รันด้วย Delta X / Arceus X / Fluxus Mobile ได้เลย | อัปเดต พ.ย. 2025

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local InsertService = game:GetService("InsertService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local TeleportService = game:GetService("TeleportService")

local player = Players.LocalPlayer
local mouse = player:GetMouse()
local char = player.Character or player.CharacterAdded:Wait()
local humanoid = char:WaitForChild("Humanoid")
local root = char:WaitForChild("HumanoidRootPart")

local flying = false
local noclip = false
local god = false
local esp = false
local walkspeed = 16
local flyspeed = 50
local esps = {}

-- ====================== LOADING SCREEN เท่สุด ======================
local LoadingGui = Instance.new("ScreenGui")
LoadingGui.Name = "GTARPLoading2025"
LoadingGui.Parent = game.CoreGui
LoadingGui.IgnoreGuiInset = true
LoadingGui.ZIndexBehavior = Enum.ZIndexBehavior.Global

local Bg = Instance.new("Frame")
Bg.Size = UDim2.new(1,0,1,0)
Bg.BackgroundColor3 = Color3.fromRGB(0,0,0)
Bg.Parent = LoadingGui

local Gradient = Instance.new("UIGradient")
Gradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0,0,30)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0,30,80)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0,0,30))
}
Gradient.Rotation = 45
Gradient.Parent = Bg

-- Logo + Glow
local Logo = Instance.new("TextLabel")
Logo.Size = UDim2.new(0,500,0,120)
Logo.Position = UDim2.new(0.5,-250,0.35,0)
Logo.BackgroundTransparency = 1
Logo.Text = "GTA RP ADMIN PRO"
Logo.TextColor3 = Color3.fromRGB(0,255,0)
Logo.TextScaled = true
Logo.Font = Enum.Font.GothamBlack
Logo.Parent = Bg

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.new(1,1,1)
Stroke.Thickness = 4
Stroke.Transparency = 0.3
Stroke.Parent = Logo

local LogoGrad = Instance.new("UIGradient")
LogoGrad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0,255,0)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255,0,100)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0,255,0))
}
LogoGrad.Rotation = 90
LogoGrad.Parent = Logo

-- Loading Text
local LoadTxt = Instance.new("TextLabel")
LoadTxt.Size = UDim2.new(0.8,0,0,50)
LoadTxt.Position = UDim2.new(0.1,0,0.55,0)
LoadTxt.BackgroundTransparency = 1
LoadTxt.Text = "Bypassing Anti-Cheat..."
LoadTxt.TextColor3 = Color3.new(1,1,1)
LoadTxt.TextScaled = true
LoadTxt.Font = Enum.Font.Gotham
LoadTxt.Parent = Bg

-- Progress Bar
local BarBG = Instance.new("Frame")
BarBG.Size = UDim2.new(0.7,0,0,25)
BarBG.Position = UDim2.new(0.15,0,0.65,0)
BarBG.BackgroundColor3 = Color3.fromRGB(40,40,40)
BarBG.Parent = Bg
Instance.new("UICorner", BarBG).CornerRadius = UDim.new(0,12)

local Bar = Instance.new("Frame")
Bar.Size = UDim2.new(0,0,1,0)
Bar.BackgroundColor3 = Color3.fromRGB(0,255,0)
Bar.Parent = BarBG
Instance.new("UICorner", Bar).CornerRadius = UDim.new(0,12)

local BarGrad = Instance.new("UIGradient")
BarGrad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0,255,0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0,180,0))
}
BarGrad.Parent = Bar

-- Animate Loading
spawn(function()
    local stages = {"Bypassing Anti-Cheat...","Loading GTA Features...","Injecting Admin Tools...","Ready to Dominate!"}
    for i = 1,100 do
        TweenService:Create(Bar, TweenInfo.new(0.05), {Size = UDim2.new(i/100,0,1,0)}):Play()
        wait(0.05)
    end
    for _,txt in ipairs(stages) do
        LoadTxt.Text = txt
        for i=1,3 do
            TweenService:Create(LoadTxt, TweenInfo.new(0.3), {TextTransparency = 0.5}):Play()
            wait(0.3)
            TweenService:Create(LoadTxt, TweenInfo.new(0.3), {TextTransparency = 0}):Play()
            wait(0.3)
        end
        wait(0.5)
    end
    -- Fade Out
    TweenService:Create(Bg, TweenInfo.new(1.5), {BackgroundTransparency = 1}):Play()
    TweenService:Create(Logo, TweenInfo.new(1.5), {TextTransparency = 1}):Play()
    TweenService:Create(LoadTxt, TweenInfo.new(1.5), {TextTransparency = 1}):Play()
    TweenService:Create(BarBG, TweenInfo.new(1.5), {BackgroundTransparency = 1}):Play()
    wait(1.6)
    LoadingGui:Destroy()
end)

-- ====================== MAIN MENU (หลัง Loading) ======================
wait(6)  -- รอ Loading สวย ๆ

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GTARPAdmin"
ScreenGui.Parent = game.CoreGui

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0,390,0,520)
Main.Position = UDim2.new(0.5,-195,0.5,-260)
Main.BackgroundColor3 = Color3.fromRGB(10,10,25)
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0,15)
Corner.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,0,0,50)
Title.BackgroundTransparency = 1
Title.Text = "GTA RP ADMIN 2025"
Title.TextColor3 = Color3.fromRGB(0,255,100)
Title.TextScaled = true
Title.Font = Enum.Font.GothamBlack
Title.Parent = Main

local Close = Instance.new("TextButton")
Close.Size = UDim2.new(0,35,0,35)
Close.Position = UDim2.new(1,-40,0,8)
Close.BackgroundColor3 = Color3.fromRGB(255,0,0)
Close.Text = "X"
Close.TextColor3 = Color3.new(1,1,1)
Close.Parent = Main
Instance.new("UICorner", Close).CornerRadius = UDim.new(0,8)
Close.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

local Scroll = Instance.new("ScrollingFrame")
Scroll.Size = UDim2.new(1,-20,1,-70)
Scroll.Position = UDim2.new(0,10,0,60)
Scroll.BackgroundTransparency = 1
Scroll.ScrollBarThickness = 6
Scroll.Parent = Main
local Layout = Instance.new("UIListLayout")
Layout.Padding = UDim.new(0,6)
Layout.Parent = Scroll

local function Btn(name, callback)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1,-10,0,50)
    b.BackgroundColor3 = Color3.fromRGB(0,40,90)
    b.Text = name
    b.TextColor3 = Color3.new(1,1,1)
    b.TextScaled = true
    b.Font = Enum.Font.GothamBold
    b.Parent = Scroll
    Instance.new("UICorner", b).CornerRadius = UDim.new(0,10)
    b.MouseButton1Click:Connect(callback)
    b.TouchTap:Connect(callback)
end

local function notify(t) 
    game.StarterGui:SetCore("SendNotification",{Title="GTA RP Admin",Text=t,Duration=3})
end

-- === ฟีเจอร์หลัก ===
Btn("บิน (เปิด/ปิด)", function()
    flying = not flying
    notify(flying and "บินเปิด!" or "บินปิด")
    if flying then
        local bv = Instance.new("BodyVelocity", root)
        bv.MaxForce = Vector3.new(1e5,1e5,1e5)
        local bg = Instance.new("BodyGyro", root)
        bg.MaxTorque = Vector3.new(1e5,1e5,1e5)
        spawn(function()
            while flying do
                local dir = workspace.CurrentCamera.CFrame.LookVector
                bv.Velocity = dir * flyspeed
                bg.CFrame = workspace.CurrentCamera.CFrame
                wait()
            end
            bv:Destroy() bg:Destroy()
        end)
    end
end)

Btn("ทะลุกำแพง (เปิด/ปิด)", function()
    noclip = not noclip
    notify(noclip and "ทะลุเปิด!" or "ทะลุปิด")
end)
RunService.Stepped:Connect(function()
    if noclip then
        for _,v in pairs(char:GetDescendants()) do
            if v:IsA("BasePart") then v.CanCollide = false end
        end
    end
end)

Btn("โหมดเทพ", function()
    god = not god
    humanoid.MaxHealth = god and math.huge or 100
    humanoid.Health = god and math.huge or 100
    notify(god and "เทพเปิด!" or "เทพปิด")
end)

Btn("ESP ผู้เล่น", function()
    esp = not esp
    if esp then
        for _,p in pairs(Players:GetPlayers()) do
            if p ~= player and p.Character then
                local h = Instance.new("Highlight", p.Character)
                h.FillColor = Color3.fromRGB(255,0,0)
                h.OutlineColor = Color3.new(1,1,1)
                esps[p] = h
            end
        end
    else
        for _,h in pairs(esps) do h:Destroy() end
        esps = {}
    end
end)

-- เสกรถ
local carBox = Instance.new("TextBox")
carBox.PlaceholderText = "ID รถ (เช่น 270615366)"
carBox.Text = "270615366"
carBox.Size = UDim2.new(0.65,0,0,45)
carBox.Parent = Scroll
Btn("เสกรถ", function()
    local id = tonumber(carBox.Text)
    if id then
        local asset = InsertService:LoadAsset(id)
        for _,v in pairs(asset:GetChildren()) do
            if v:IsA("Model") then
                v:Clone().Parent = workspace
                v:SetPrimaryPartCFrame(root.CFrame * CFrame.new(0,5,-10))
            end
        end
        asset:Destroy()
        notify("เสกรถแล้ว!")
    end
end)

-- เสกปืน
local gunBox = Instance.new("TextBox")
gunBox.PlaceholderText = "ID ปืน (เช่น 270615343)"
gunBox.Text = "270615343"
gunBox.Size = UDim2.new(0.65,0,0,45)
gunBox.Parent = Scroll
Btn("เสกปืน", function()
    local id = tonumber(gunBox.Text)
    if id then
        local asset = InsertService:LoadAsset(id)
        for _,v in pairs(asset:GetChildren()) do
            if v:IsA("Tool") then v:Clone().Parent = player.Backpack end
        end
        asset:Destroy()
        notify("เสกปืนแล้ว!")
    end
end)

Btn("TP Bank", function() root.CFrame = CFrame.new(-350,21,90) notify("ไปธนาคาร!") end)
Btn("TP Jail", function() root.CFrame = CFrame.new(900,21,900) notify("ไปคุก!") end)
Btn("Fullbright", function()
    Lighting.Brightness = 5
    Lighting.GlobalShadows = false
    notify("แสงเต็ม!")
end)

-- แชทคำสั่ง
player.Chatted:Connect(function(msg)
    local args = msg:split(" ")
    local cmd = args[1]:lower()
    if cmd == ";บิน" then flying = not flying end
    if cmd == ";ทะลุ" then noclip = not noclip end
    if cmd == ";เงิน" then player.leaderstats.Cash.Value = tonumber(args[2]) or 999999 end
    if cmd == ";เร็ว" then walkspeed = tonumber(args[2]) or 100 humanoid.WalkSpeed = walkspeed end
end)

player.CharacterAdded:Connect(function(c)
    char = c humanoid = c:WaitForChild("Humanoid") root = c:WaitForChild("HumanoidRootPart")
end)

notify("GTA RP Admin Pro โหลดสำเร็จ! Loading เท่ ๆ พร้อมใช้งานแล้ว")