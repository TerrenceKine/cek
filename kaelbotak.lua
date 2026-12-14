-- KaelBotak Hub (Private Visual & Utility Hub)
-- Safe Client-Side Build

----------------------------------------------------
-- LOADING SCREEN
----------------------------------------------------
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(1,0,1,0)
Frame.BackgroundColor3 = Color3.fromRGB(0,0,0)
Frame.Parent = ScreenGui

local Text = Instance.new("TextLabel")
Text.Size = UDim2.new(1,0,1,0)
Text.Text = "KaelBotak Hub Loading..."
Text.TextColor3 = Color3.fromRGB(255,255,255)
Text.TextScaled = true
Text.Font = Enum.Font.GothamBold
Text.Parent = Frame

-- Fade Out Animation
task.spawn(function()
    for i = 1, 50 do
        Frame.BackgroundTransparency = i/50
        Text.TextTransparency = i/50
        task.wait(0.03)
    end
    Frame:Destroy()
end)

----------------------------------------------------
-- WATERMARK
----------------------------------------------------
local Watermark = Instance.new("TextLabel")
Watermark.Parent = ScreenGui
Watermark.Size = UDim2.new(0, 250, 0, 40)
Watermark.Position = UDim2.new(1, -260, 0, 10)
Watermark.BackgroundTransparency = 1
Watermark.Text = "KaelBotak Hub"
Watermark.TextColor3 = Color3.fromRGB(255, 255, 255)
Watermark.Font = Enum.Font.GothamBold
Watermark.TextSize = 24

----------------------------------------------------
-- MAIN UI LIBRARY
----------------------------------------------------
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("KaelBotak Hub", "DarkTheme")

----------------------------------------------------
-- VISUAL TAB
----------------------------------------------------
local VisualTab = Window:NewTab("Visual")
local VisualSection = VisualTab:NewSection("Display Settings")

VisualSection:NewButton("Full Bright", "Max brightness", function()
    local L = game.Lighting
    L.Brightness = 2
    L.ClockTime = 14
    L.FogEnd = 100000
end)

VisualSection:NewSlider("FOV", "Adjust camera FOV", 120, 70, function(v)
    workspace.CurrentCamera.FieldOfView = v
end)

----------------------------------------------------
-- MOVEMENT TAB
----------------------------------------------------
local MoveTab = Window:NewTab("Movement")
local MoveSection = MoveTab:NewSection("Player Movement")

MoveSection:NewSlider("Walkspeed", "Local walkspeed", 50, 16, function(v)
    pcall(function()
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = v
    end)
end)

MoveSection:NewSlider("JumpPower", "Local jump power", 100, 50, function(v)
    pcall(function()
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = v
    end)
end)

----------------------------------------------------
-- AUTO TAP TAB (CLIENT-SIDE)
----------------------------------------------------
local AutoTab = Window:NewTab("Auto Tap")
local AutoSection = AutoTab:NewSection("Tap Meter")

_G.AutoTap = false

AutoSection:NewToggle("Auto Tap Meter", "Auto-click meter locally", function(v)
    _G.AutoTap = v
end)

task.spawn(function()
    local UIS = game:GetService("UserInputService")
    while task.wait() do
        if _G.AutoTap then
            pcall(function()
                UIS:InputBegan({UserInputType = Enum.UserInputType.MouseButton1}, true)
            end)
        end
    end
end)
