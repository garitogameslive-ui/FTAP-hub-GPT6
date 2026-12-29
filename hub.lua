
--[[
    FTAP-hub-GPT6
    Created by GPT-6
    UI Framework
]]

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

local CONFIG_NAME = "FTAP_GPT6_Config"
local PURPLE = Color3.fromRGB(164, 91, 255)
local BG = Color3.fromRGB(16, 13, 24)
local PANEL = Color3.fromRGB(27, 22, 38)
local WHITE = Color3.fromRGB(245, 240, 255)

-- Anti duplicação
local old = PlayerGui:FindFirstChild("FTAP_GPT6_UI")
if old then old:Destroy() end

-- Configurações
local Config = {
    Scale = 1,
    Theme = "Purple",
    Notifications = true,
    Compact = false
}

local function notify(title, message)
    if not Config.Notifications then return end

    local toast = Instance.new("TextLabel")
    toast.Size = UDim2.fromOffset(260, 55)
    toast.Position = UDim2.new(1, 280, 0, 25)
    toast.BackgroundColor3 = PANEL
    toast.TextColor3 = WHITE
    toast.TextSize = 13
    toast.Font = Enum.Font.Gotham
    toast.Text = "  " .. title .. "\n  " .. message
    toast.TextXAlignment = Enum.TextXAlignment.Left
    toast.Parent = Screen

    Instance.new("UICorner", toast).CornerRadius =
        UDim.new(0, 10)

    TweenService:Create(toast,
        TweenInfo.new(0.3),
        {Position = UDim2.new(1, -280, 0, 25)}
    ):Play()

    task.delay(2.5, function()
        if toast.Parent then
            toast:Destroy()
        end
    end)
end

-- Interface principal
local Screen = Instance.new("ScreenGui")
Screen.Name = "FTAP_GPT6_UI"
Screen.ResetOnSpawn = false
Screen.DisplayOrder = 999
Screen.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(570, 370)
Main.Position = UDim2.fromScale(0.5, 0.5)
Main.AnchorPoint = Vector2.new(0.5, 0.5)
Main.BackgroundColor3 = BG
Main.Parent = Screen

Instance.new("UICorner", Main).CornerRadius =
    UDim.new(0, 15)

local Stroke = Instance.new("UIStroke")
Stroke.Color = PURPLE
Stroke.Thickness = 1.5
Stroke.Parent = Main

-- Escala adaptável
local Scale = Instance.new("UIScale")
Scale.Parent = Main

local function updateScale()
    local camera = workspace.CurrentCamera
    if not camera then return end

    local viewport = camera.ViewportSize
    Scale.Scale = math.clamp(
        math.min(viewport.X / 650, viewport.Y / 440),
        0.65, 1
    )
end

updateScale()

if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal(
        "ViewportSize"
    ):Connect(updateScale)
end

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 55)
Header.BackgroundColor3 = PANEL
Header.Parent = Main

Instance.new("UICorner", Header).CornerRadius =
    UDim.new(0, 15)

local Logo = Instance.new("ImageLabel")
Logo.Size = UDim2.fromOffset(36, 36)
Logo.Position = UDim2.fromOffset(12, 9)
Logo.BackgroundTransparency = 1
Logo.Image = "rbxassetid://12434169015"
Logo.Parent = Header

local Title = Instance.new("TextLabel")
Title.Position = UDim2.fromOffset(57, 0)
Title.Size = UDim2.new(0.6, 0, 1, 0)
Title.BackgroundTransparency = 1
Title.Text = "FTAP HUB"
Title.TextColor3 = WHITE
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local Version = Instance.new("TextLabel")
Version.Position = UDim2.new(1, -110, 0, 0)
Version.Size = UDim2.fromOffset(65, 55)
Version.BackgroundTransparency = 1
Version.Text = "GPT-6"
Version.TextColor3 = PURPLE
Version.Font = Enum.Font.GothamBold
Version.TextSize = 13
Version.Parent = Header

-- Minimizar
local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(30, 30)
Minimize.Position = UDim2.new(1, -40, 0, 12)
Minimize.BackgroundColor3 = PURPLE
Minimize.Text = "−"
Minimize.TextColor3 = WHITE
Minimize.TextSize = 20
Minimize.Parent = Header

Instance.new("UICorner", Minimize).CornerRadius =
    UDim.new(1, 0)

-- Sidebar
local Sidebar = Instance.new("Frame")
Sidebar.Position = UDim2.fromOffset(10, 65)
Sidebar.Size = UDim2.fromOffset(145, 295)
Sidebar.BackgroundColor3 = PANEL
Sidebar.Parent = Main

Instance.new("UICorner", Sidebar).CornerRadius =
    UDim.new(0, 10)

local TabList = Instance.new("UIListLayout")
TabList.Padding = UDim.new(0, 7)
TabList.HorizontalAlignment = Enum.HorizontalAlignment.Center
TabList.SortOrder = Enum.SortOrder.LayoutOrder
TabList.Parent = Sidebar

local Padding = Instance.new("UIPadding")
Padding.PaddingTop = UDim.new(0, 10)
Padding.Parent = Sidebar

-- Conteúdo
local Content = Instance.new("Frame")
Content.Position = UDim2.fromOffset(165, 65)
Content.Size = UDim2.new(1, -175, 1, -75)
Content.BackgroundColor3 = PANEL
Content.Parent = Main

Instance.new("UICorner", Content).CornerRadius =
    UDim.new(0, 10)

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Padding = UDim.new(0, 8)
ContentLayout.Parent = Content

local ContentPadding = Instance.new("UIPadding")
ContentPadding.PaddingTop = UDim.new(0, 12)
ContentPadding.PaddingLeft = UDim.new(0, 12)
ContentPadding.PaddingRight = UDim.new(0, 12)
ContentPadding.Parent = Content

local CurrentTab

local function clearContent()
    for _, obj in ipairs(Content:GetChildren()) do
        if obj:IsA("GuiObject")
            and obj ~= ContentLayout
            and obj ~= ContentPadding then
            obj:Destroy()
        end
    end
end

local function addLabel(text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -5, 0, 30)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = WHITE
    label.TextSize = 14
    label.Font = Enum.Font.GothamMedium
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = Content
    return label
end

local function addButton(text, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 38)
    button.BackgroundColor3 = BG
    button.Text = text
    button.TextColor3 = WHITE
    button.TextSize = 13
    button.Font = Enum.Font.GothamMedium
    button.Parent = Content

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    button.MouseButton1Click:Connect(callback)
    return button
end

local function addToggle(text, default, callback)
    local value = default

    local button = addButton(
        text .. ": " .. (value and "ON" or "OFF"),
        function()
            value = not value
            button.Text = text .. ": " ..
                (value and "ON" or "OFF")
            callback(value)
        end
    )

    return button
end

local Tabs = {
    "Player",
    "Física / Grab",
    "ESP",
    "Teleporte",
    "Sistema"
}

local function showTab(name)
    CurrentTab = name
    clearContent()

    addLabel("  " .. name)

    if name == "Player" then
        addLabel("Configurações do jogador")
        addButton("Resetar personagem", function()
            local character = Player.Character
            local humanoid = character and
                character:FindFirstChildOfClass("Humanoid")
            if humanoid then humanoid.Health = 0 end
        end)

        addToggle("Notificações", Config.Notifications,
            function(v)
                Config.Notifications = v
                notify("Sistema", "Notificações atualizadas")
            end)

    elseif name == "Física / Grab" then
        addLabel("Ferramentas de física do próprio projeto")
        addButton("Ver estado da gravidade", function()
            notify("Física", "Gravidade: " ..
                tostring(workspace.Gravity))
        end)

        addButton("Restaurar gravidade padrão", function()
            workspace.Gravity = 196.2
            notify("Física", "Gravidade restaurada")
        end)

    elseif name == "ESP" then
        addLabel("Ferramentas visuais de teste")
        addButton("Mostrar meu personagem", function()
            local char = Player.Character
            if char then
                notify("ESP", "Personagem encontrado")
            end
        end)

    elseif name == "Teleporte" then
        addLabel("Teleporte no próprio ambiente")
        addButton("Voltar ao spawn", function()
            local char = Player.Character
            local root = char and
                char:FindFirstChild("HumanoidRootPart")

            local spawn = workspace:FindFirstChildOfClass(
                "SpawnLocation"
            )

            if root and spawn then
                root.CFrame = spawn.CFrame +
                    Vector3.new(0, 4, 0)
                notify("Teleporte", "Spawn alcançado")
            else
                notify("Teleporte", "Spawn não encontrado")
            end
        end)

    elseif name == "Sistema" then
        addLabel("Configurações da FTAP Hub")

        addButton("Salvar configurações JSON", function()
            local json = HttpService:JSONEncode(Config)

            if writefile then
                local ok = pcall(function()
                    writefile(CONFIG_NAME .. ".json", json)
                end)
                notify("Configuração",
                    ok and "Salva" or "Falha ao salvar")
            else
                notify("JSON", json)
            end
        end)

        addButton("Carregar configurações JSON", function()
            if readfile and isfile and
                isfile(CONFIG_NAME .. ".json") then

                local ok, data = pcall(function()
                    return HttpService:JSONDecode(
                        readfile(CONFIG_NAME .. ".json")
                    )
                end)

                if ok and type(data) == "table" then
                    for key, value in pairs(data) do
                        if Config[key] ~= nil then
                            Config[key] = value
                        end
                    end
                    notify("Configuração", "Carregada")
                end
            else
                notify("Configuração", "Arquivo não encontrado")
            end
        end)

        addButton("Restaurar padrões", function()
            Config = {
                Scale = 1,
                Theme = "Purple",
                Notifications = true,
                Compact = false
            }
            notify("Sistema", "Padrões restaurados")
            showTab("Sistema")
        end)

        addButton("Versão da Hub", function()
            notify("FTAP Hub", "GPT-6 | Build 1.0")
        end)
    end
end

for index, name in ipairs(Tabs) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -12, 0, 42)
    button.BackgroundColor3 = BG
    button.Text = name
    button.TextColor3 = WHITE
    button.TextSize = 12
    button.Font = Enum.Font.GothamMedium
    button.LayoutOrder = index
    button.Parent = Sidebar

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 8)

    button.MouseButton1Click:Connect(function()
        showTab(name)
    end)
end

-- Botão minimizado
local Bubble = Instance.new("ImageButton")
Bubble.Size = UDim2.fromOffset(55, 55)
Bubble.Position = UDim2.new(0, 20, 0.5, 0)
Bubble.BackgroundColor3 = PANEL
Bubble.Image = "rbxassetid://12434169015"
Bubble.Visible = false
Bubble.Parent = Screen

Instance.new("UICorner", Bubble).CornerRadius =
    UDim.new(1, 0)

local function makeDraggable(object)
    local dragging = false
    local dragStart, startPosition

    object.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = object.Position
        end
    end)

    UIS.InputChanged:Connect(function(input)
        if dragging and (
            input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch
        ) then
            local delta = input.Position - dragStart
            object.Position = UDim2.new(
                startPosition.X.Scale,
                startPosition.X.Offset + delta.X,
                startPosition.Y.Scale,
                startPosition.Y.Offset + delta.Y
            )
        end
    end)

    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

makeDraggable(Main)
makeDraggable(Bubble)

Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
    Bubble.Visible = true
end)

Bubble.MouseButton1Click:Connect(function()
    Main.Visible = true
    Bubble.Visible = false
end)

-- F8 no PC
UIS.InputBegan:Connect(function(input, processed)
    if processed then return end

    if input.KeyCode == Enum.KeyCode.F8 then
        Main.Visible = not Main.Visible
        Bubble.Visible = not Main.Visible
    end
end)

showTab("Player")
notify("FTAP HUB", "GPT-6 carregada!")

print("[FTAP-hub-GPT6] Interface carregada.")
