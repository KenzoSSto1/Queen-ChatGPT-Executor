--[[ 2025© Sirius Mode
    Executor Mode Sirius v1.0
    Creator: ChatGPT
    Features:
    - Name executor random + ChatGPT Executor
    - Animasi fade in/out GUI
    - Effect glow neon on Button and frame
    - Mode Sirius dark futuristic style
    - Notification lag (fps check)
    - Animation Click button Execute
    - Output log Fake
]]

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

-- Generate nama executor random
local function generateExecutorName()
    local names = {"Sirius", "Nebula", "Orion", "Quantum", "Eclipse", "Photon", "Zenith", "Vortex", "Celestial", "Astral"}
    local rand = names[math.random(1,#names)]
    return rand .. " ChatGPT Executor"
end
local executorName = generateExecutorName()

-- Helper function buat tween animasi
local function tweenObject(object, properties, duration, style, direction)
    style = style or Enum.EasingStyle.Quad
    direction = direction or Enum.EasingDirection.Out
    local tweenInfo = TweenInfo.new(duration, style, direction)
    local tween = TweenService:Create(object, tweenInfo, properties)
    tween:Play()
    return tween
end

-- Buat GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = executorName:gsub(" ","") .. "GUI"
ScreenGui.Parent = game.CoreGui
ScreenGui.ResetOnSpawn = false

-- Background Blur buat efek keren
local Blur = Instance.new("BlurEffect")
Blur.Size = 0
Blur.Parent = game.Lighting

-- Main Frame
local Frame = Instance.new("Frame")
Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 520, 0, 360)
Frame.Position = UDim2.new(0.5, -260, 0.5, -180)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 45)
Frame.BorderSizePixel = 0
Frame.AnchorPoint = Vector2.new(0.5,0.5)
Frame.ClipsDescendants = true
Frame.BackgroundTransparency = 1 -- start transparent for fade in

-- Neon Glow (UIStroke)
local Glow = Instance.new("UIStroke")
Glow.Parent = Frame
Glow.Thickness = 3
Glow.Color = Color3.fromRGB(0, 255, 255)
Glow.Transparency = 0.6
Glow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- Title Bar
local TitleBar = Instance.new("Frame")
TitleBar.Parent = Frame
TitleBar.Size = UDim2.new(1,0,0,50)
TitleBar.BackgroundColor3 = Color3.fromRGB(10, 10, 30)
TitleBar.BorderSizePixel = 0

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Parent = TitleBar
TitleLabel.Size = UDim2.new(1,0,1,0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = executorName
TitleLabel.TextColor3 = Color3.fromRGB(0, 255, 255)
TitleLabel.Font = Enum.Font.GothamBlack
TitleLabel.TextSize = 28
TitleLabel.TextStrokeTransparency = 0.5

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = TitleBar
CloseBtn.Size = UDim2.new(0, 40, 0, 40)
CloseBtn.Position = UDim2.new(1, -50, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(0, 100, 120)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 0, 0)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 24
CloseBtn.AutoButtonColor = false

-- Glow close button
local CloseGlow = Instance.new("UIStroke")
CloseGlow.Parent = CloseBtn
CloseGlow.Thickness = 2
CloseGlow.Color = Color3.fromRGB(255, 0, 0)
CloseGlow.Transparency = 0.7

-- TextBox Script Input
local ScriptBox = Instance.new("TextBox")
ScriptBox.Parent = Frame
ScriptBox.Size = UDim2.new(1, -40, 0, 220)
ScriptBox.Position = UDim2.new(0, 20, 0, 70)
ScriptBox.BackgroundColor3 = Color3.fromRGB(15, 15, 40)
ScriptBox.TextColor3 = Color3.fromRGB(180, 255, 255)
ScriptBox.Font = Enum.Font.Code
ScriptBox.TextSize = 18
ScriptBox.ClearTextOnFocus = false
ScriptBox.MultiLine = true
ScriptBox.TextWrapped = true
ScriptBox.Text = "-- Tulis script Lua kamu di sini...\n-- Executor palsu mode Sirius\n"

-- Execute Button
local ExecuteBtn = Instance.new("TextButton")
ExecuteBtn.Parent = Frame
ExecuteBtn.Size = UDim2.new(1, -40, 0, 45)
ExecuteBtn.Position = UDim2.new(0, 20, 0, 300)
ExecuteBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 180)
ExecuteBtn.Text = "Execute"
ExecuteBtn.TextColor3 = Color3.fromRGB(0, 0, 0)
ExecuteBtn.Font = Enum.Font.GothamBold
ExecuteBtn.TextSize = 22
ExecuteBtn.AutoButtonColor = false

local ExecuteGlow = Instance.new("UIStroke")
ExecuteGlow.Parent = ExecuteBtn
ExecuteGlow.Thickness = 3
ExecuteGlow.Color = Color3.fromRGB(0, 255, 255)
ExecuteGlow.Transparency = 0.5

-- Output Label
local OutputLabel = Instance.new("TextLabel")
OutputLabel.Parent = Frame
OutputLabel.Size = UDim2.new(1, -40, 0, 30)
OutputLabel.Position = UDim2.new(0, 20, 0, 350)
OutputLabel.BackgroundTransparency = 1
OutputLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
OutputLabel.Font = Enum.Font.GothamItalic
OutputLabel.TextSize = 18
OutputLabel.Text = "Ready."

-- Fungsi Fade In GUI dengan Blur
local function fadeIn()
    Blur.Size = 20
    tweenObject(Frame, {BackgroundTransparency = 0}, 0.7)
    tweenObject(Glow, {Transparency = 0}, 0.7)
    tweenObject(ExecuteGlow, {Transparency = 0.5}, 0.7)
end

-- Fungsi Fade Out GUI dengan Blur hilang
local function fadeOut()
    Blur.Size = 0
    tweenObject(Frame, {BackgroundTransparency = 1}, 0.7)
    tweenObject(Glow, {Transparency = 1}, 0.7)
    tweenObject(ExecuteGlow, {Transparency = 1}, 0.7)
end

-- Lag checker (FPS sederhana)
local lagThreshold = 28
local lastTick = tick()
local fps = 60

RunService.Heartbeat:Connect(function()
    local now = tick()
    local dt = now - lastTick
    lastTick = now
    fps = 1/dt
    if fps < lagThreshold then
        OutputLabel.TextColor3 = Color3.fromRGB(255, 80, 80)
        OutputLabel.Text = "[Warning] Lag terdeteksi! FPS: "..math.floor(fps)
    else
        OutputLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
        OutputLabel.Text = "Ready. FPS: "..math.floor(fps)
    end
end)

-- Animasi klik tombol execute
local function clickAnimate(button)
    local origColor = button.BackgroundColor3
    tweenObject(button, {BackgroundColor3 = Color3.fromRGB(0, 255, 255)}, 0.15)
    wait(0.15)
    tweenObject(button, {BackgroundColor3 = origColor}, 0.2)
end

-- Event tombol Execute
ExecuteBtn.MouseButton1Click:Connect(function()
    clickAnimate(ExecuteBtn)
    local code = ScriptBox.Text
    OutputLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
    OutputLabel.Text = "Script executed (fake): "..string.sub(code,1,50).."..."
    -- Bisa tambahkan suara atau efek lain kalau mau
end)

-- Event tombol Close
CloseBtn.MouseButton1Click:Connect(function()
    clickAnimate(CloseBtn)
    fadeOut()
    wait(0.8)
    Blur:Destroy()
    ScreenGui:Destroy()
end)

-- Fade in saat GUI muncul
fadeIn()
