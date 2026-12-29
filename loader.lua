
--[[
    FTAP-hub-GPT6
    Loader - GPT-6
]]

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")

local HUB_NAME = "FTAP_GPT6"
local HUB_URL = "https://raw.githubusercontent.com/SEU-USUARIO/FTAP-hub-GPT6/main/hub.lua"

-- Anti-duplicação
local old = CoreGui:FindFirstChild(HUB_NAME)

if old then
    old:Destroy()
end

-- Splash screen
local gui = Instance.new("ScreenGui")
gui.Name = HUB_NAME
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false

local success = pcall(function()
    gui.Parent = CoreGui
end)

if not success then
    gui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui")
end

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(300, 130)
frame.Position = UDim2.fromScale(0.5, 0.5)
frame.AnchorPoint = Vector2.new(0.5, 0.5)
frame.BackgroundColor3 = Color3.fromRGB(15, 12, 24)
frame.Parent = gui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = frame

local made = Instance.new("TextLabel")
made.Size = UDim2.new(1, 0, 0, 35)
made.Position = UDim2.fromOffset(0, 22)
made.BackgroundTransparency = 1
made.Text = "made by"
made.TextColor3 = Color3.new(1, 1, 1)
made.TextSize = 19
made.Font = Enum.Font.GothamMedium
made.Parent = frame

local author = made:Clone()
author.Position = UDim2.fromOffset(0, 55)
author.Text = "giselecorreglian"
author.TextColor3 = Color3.fromRGB(180, 100, 255)
author.Font = Enum.Font.GothamBold
author.Parent = frame

task.wait(1.2)
made.Visible = false
author.Visible = false

task.wait(0.3)
made.Visible = true
author.Visible = true

task.wait(1.5)

gui:Destroy()

-- Carregamento do hub
local ok, err = pcall(function()
    loadstring(game:HttpGet(HUB_URL))()
end)

if not ok then
    warn("[FTAP-GPT6] Erro: " .. tostring(err))
end
