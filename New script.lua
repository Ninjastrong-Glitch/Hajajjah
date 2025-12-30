-- Ninja Hub 2026 by Ninjastrong
-- Pure Roblox GUI + Draggable + Minimize FIXED

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

-- Splash Screen (sama seperti sebelumnya)
local Splash = Instance.new("ScreenGui")
Splash.Parent = game.CoreGui
Splash.ResetOnSpawn = false

local SplashFrame = Instance.new("Frame")
SplashFrame.Size = UDim2.new(0, 400, 0, 200)
SplashFrame.Position = UDim2.new(0.5, -200, 0.5, -100)
SplashFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
SplashFrame.BackgroundTransparency = 0.4
SplashFrame.BorderSizePixel = 0
SplashFrame.Parent = Splash

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 12)
Corner.Parent = SplashFrame

local Happy = Instance.new("TextLabel")
Happy.Size = UDim2.new(1, 0, 0.6, 0)
Happy.BackgroundTransparency = 1
Happy.Text = "Happy New Year"
Happy.TextColor3 = Color3.fromRGB(255, 255, 255)
Happy.TextScaled = true
Happy.Font = Enum.Font.GothamBold
Happy.Parent = SplashFrame

local By = Instance.new("TextLabel")
By.Size = UDim2.new(1, 0, 0.4, 0)
By.Position = UDim2.new(0, 0, 0.6, 0)
By.BackgroundTransparency = 1
By.Text = "By Ninjastrong"
By.TextColor3 = Color3.fromRGB(0, 255, 100)
By.TextScaled = true
By.Font = Enum.Font.Gotham
By.Parent = SplashFrame

wait(2)
Splash:Destroy()

-- GUI Utama
local Gui = Instance.new("ScreenGui")
Gui.Parent = game.CoreGui
Gui.ResetOnSpawn = false

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 500, 0, 400)
MainFrame.Position = UDim2.new(0.5, -250, 0.5, -200)
MainFrame.BackgroundColor3 = Color3.fromRGB(0, 120, 0)
MainFrame.BorderSizePixel = 0
MainFrame.Parent = Gui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 15)
MainCorner.Parent = MainFrame

-- Title Bar (selalu keliatan)
local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 50)
TitleBar.BackgroundTransparency = 1
TitleBar.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -60, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "ninja hub 2026!"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextScaled = true
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold
Title.Parent = TitleBar

-- Tombol Minimize (selalu di title bar)
local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 40, 0, 40)
MinimizeBtn.Position = UDim2.new(1, -50, 0, 5)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
MinimizeBtn.Text = "−"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.TextScaled = true
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.Parent = TitleBar

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 10)
MinCorner.Parent = MinimizeBtn

-- Konten Utama (yang akan di hide saat minimize)
local ContentFrame = Instance.new("Frame")
ContentFrame.Size = UDim2.new(1, 0, 1, -50)
ContentFrame.Position = UDim2.new(0, 0, 0, 50)
ContentFrame.BackgroundTransparency = 1
ContentFrame.Parent = MainFrame
ContentFrame.ClipsDescendants = true

-- Drag dari TitleBar
local dragging = false
local dragInput, dragStart, startPos

TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

TitleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Minimize Function (DIPERBAIKI)
local minimized = false

MinimizeBtn.MouseButton1Click:Connect(function()
    if minimized then
        -- Maximize
        TweenService:Create(MainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 500, 0, 400)
        }):Play()
        ContentFrame.Visible = true
        MinimizeBtn.Text = "−"
        minimized = false
    else
        -- Minimize
        TweenService:Create(MainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 500, 0, 50)
        }):Play()
        ContentFrame.Visible = false
        MinimizeBtn.Text = "+"
        minimized = true
    end
end)

-- Tab Buttons & Konten (pindah ke dalam ContentFrame)
local TabFrame = Instance.new("Frame")
TabFrame.Size = UDim2.new(1, 0, 0, 40)
TabFrame.Position = UDim2.new(0, 0, 0, 0)
TabFrame.BackgroundColor3 = Color3.fromRGB(0, 90, 0)
TabFrame.BorderSizePixel = 0
TabFrame.Parent = ContentFrame

local TabCorner = Instance.new("UICorner")
TabCorner.CornerRadius = UDim.new(0, 10)
TabCorner.Parent = TabFrame

-- (Sisanya sama seperti sebelumnya: CreateTab, Execute tab, Script tab, Setting tab)
-- Aku copy paste bagian tab dari script sebelumnya ke dalam ContentFrame

local CurrentTab = nil

local function CreateTab(name, pos)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0, 120, 1, 0)
    Btn.Position = UDim2.new(0, pos * 130 + 20, 0, 0)
    Btn.BackgroundColor3 = Color3.fromRGB(0, 140, 0)
    Btn.Text = name
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.TextScaled = true
    Btn.Font = Enum.Font.GothamBold
    Btn.Parent = TabFrame
    
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 8)
    BtnCorner.Parent = Btn
    
    local Content = Instance.new("Frame")
    Content.Size = UDim2.new(1, -20, 1, -50)
    Content.Position = UDim2.new(0, 10, 0, 50)
    Content.BackgroundTransparency = 1
    Content.Parent = ContentFrame
    Content.Visible = false
    
    local Scroll = Instance.new("ScrollingFrame")
    Scroll.Size = UDim2.new(1, 0, 1, 0)
    Scroll.BackgroundTransparency = 1
    Scroll.ScrollBarThickness = 8
    Scroll.Parent = Content
    
    Btn.MouseButton1Click:Connect(function()
        if CurrentTab then CurrentTab.Visible = false end
        Content.Visible = true
        CurrentTab = Content
    end)
    
    return Scroll
end

-- Tab 1: Execute
local ExecuteScroll = CreateTab("Execute", 0)
ExecuteScroll.CanvasSize = UDim2.new(0, 0, 0, 230)

local ScriptBox = Instance.new("TextBox")
ScriptBox.Size = UDim2.new(1, -20, 0, 150)
ScriptBox.Position = UDim2.new(0, 10, 0, 10)
ScriptBox.BackgroundColor3 = Color3.fromRGB(0, 80, 0)
ScriptBox.TextColor3 = Color3.fromRGB(255, 255, 255)
ScriptBox.PlaceholderText = "Masukkan script di sini..."
ScriptBox.Text = ""
ScriptBox.MultiLine = true
ScriptBox.TextScaled = true
ScriptBox.ClearTextOnFocus = false
ScriptBox.Font = Enum.Font.Code
ScriptBox.Parent = ExecuteScroll

local BoxCorner = Instance.new("UICorner")
BoxCorner.CornerRadius = UDim.new(0, 10)
BoxCorner.Parent = ScriptBox

local PlayBtn = Instance.new("TextButton")
PlayBtn.Size = UDim2.new(0.5, -15, 0, 50)
PlayBtn.Position = UDim2.new(0, 10, 0, 170)
PlayBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
PlayBtn.Text = "Play"
PlayBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
PlayBtn.TextScaled = true
PlayBtn.Font = Enum.Font.GothamBold
PlayBtn.Parent = ExecuteScroll

local PlayCorner = Instance.new("UICorner")
PlayCorner.CornerRadius = UDim.new(0, 10)
PlayCorner.Parent = PlayBtn

PlayBtn.MouseButton1Click:Connect(function()
    if ScriptBox.Text ~= "" then
        loadstring(ScriptBox.Text)()
    end
end)

local ClearBtn = Instance.new("TextButton")
ClearBtn.Size = UDim2.new(0.5, -15, 0, 50)
ClearBtn.Position = UDim2.new(0.5, 5, 0, 170)
ClearBtn.BackgroundColor3 = Color3.fromRGB(180, 0, 0)
ClearBtn.Text = "Clear"
ClearBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ClearBtn.TextScaled = true
ClearBtn.Font = Enum.Font.GothamBold
ClearBtn.Parent = ExecuteScroll

local ClearCorner = Instance.new("UICorner")
ClearCorner.CornerRadius = UDim.new(0, 10)
ClearCorner.Parent = ClearBtn

ClearBtn.MouseButton1Click:Connect(function()
    ScriptBox.Text = ""
end)

-- Tab 2: Script (sama seperti sebelumnya)
local ScriptScroll = CreateTab("Script", 1)
ScriptScroll.CanvasSize = UDim2.new(0, 0, 0, 420)

local function AddScript(label, url, y)
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -130, 0, 40)
    Label.Position = UDim2.new(0, 10, 0, y)
    Label.BackgroundTransparency = 1
    Label.Text = label
    Label.TextColor3 = Color3.fromRGB(200, 255, 200)
    Label.TextScaled = true
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Font = Enum.Font.GothamBold
    Label.Parent = ScriptScroll
    
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(0, 100, 0, 40)
    Btn.Position = UDim2.new(1, -110, 0, y)
    Btn.BackgroundColor3 = Color3.fromRGB(0, 180, 0)
    Btn.Text = "Play"
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.TextScaled = true
    Btn.Font = Enum.Font.GothamBold
    Btn.Parent = ScriptScroll
    
    local BtnC = Instance.new("UICorner")
    BtnC.CornerRadius = UDim.new(0, 10)
    BtnC.Parent = Btn
    
    Btn.MouseButton1Click:Connect(function()
        loadstring(game:HttpGet(url))()
    end)
end

AddScript("God mode ninja", "https://pastebin.com/raw/6vJSVEKD", 10)
AddScript("Respawn script", "https://pastebin.com/raw/hFD9d5xx", 60)
AddScript("Kill all", "https://pastebin.com/raw/k3VghXyG", 110)
AddScript("Anti fall", "https://pastebin.com/raw/fcweiyxh", 160)
AddScript("Fake lag", "https://pastebin.com/raw/TvDfqBQf", 210)
AddScript("Spam slap!", "https://pastebin.com/raw/sWM6JDMB", 260)
AddScript("Ninja wallhop", "https://pastebin.com/raw/Ump1WjT2", 310)

local UpdateLabel = Instance.new("TextLabel")
UpdateLabel.Size = UDim2.new(1, -20, 0, 50)
UpdateLabel.Position = UDim2.new(0, 10, 0, 370)
UpdateLabel.BackgroundTransparency = 1
UpdateLabel.Text = "I Will update the script"
UpdateLabel.TextColor3 = Color3.fromRGB(150, 255, 150)
UpdateLabel.TextScaled = true
UpdateLabel.Font = Enum.Font.Gotham
UpdateLabel.Parent = ScriptScroll

-- Tab 3: Setting
local SettingScroll = CreateTab("Setting", 2)

local Warning = Instance.new("TextLabel")
Warning.Size = UDim2.new(1, -20, 1, 0)
Warning.Position = UDim2.new(0, 10, 0, 10)
Warning.BackgroundTransparency = 1
Warning.Text = "This script by ninja don't skid if there is can deobf if you skid i will make junkie script⚠️☢️☣️"
Warning.TextColor3 = Color3.fromRGB(255, 200, 200)
Warning.TextScaled = true
Warning.TextWrapped = true
Warning.Font = Enum.Font.GothamBold
Warning.Parent = SettingScroll

-- Buka tab Execute secara default
ExecuteScroll.Parent.Visible = true
CurrentTab = ExecuteScroll.Parent
