-- FreezeHub UI - LocalScript en StarterGui

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local TOTAL_SECONDS = 24 * 60 * 60
local timeLeft = TOTAL_SECONDS

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "FreezeHub"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = playerGui

-- Frame principal
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 320, 0, 265)
mainFrame.Position = UDim2.new(0, 40, 0.25, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(18, 16, 28)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Parent = screenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 14)
mainCorner.Parent = mainFrame

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 42)
topBar.Position = UDim2.new(0, 0, 0, 0)
topBar.BackgroundColor3 = Color3.fromRGB(28, 20, 48)
topBar.BorderSizePixel = 0
topBar.ZIndex = 2
topBar.Parent = mainFrame

local topCorner = Instance.new("UICorner")
topCorner.CornerRadius = UDim.new(0, 14)
topCorner.Parent = topBar

local topPatch = Instance.new("Frame")
topPatch.Size = UDim2.new(1, 0, 0, 14)
topPatch.Position = UDim2.new(0, 0, 1, -14)
topPatch.BackgroundColor3 = Color3.fromRGB(28, 20, 48)
topPatch.BorderSizePixel = 0
topPatch.ZIndex = 2
topPatch.Parent = topBar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -16, 1, 0)
title.Position = UDim2.new(0, 14, 0, 0)
title.BackgroundTransparency = 1
title.Text = "● FreezeHub"
title.TextColor3 = Color3.fromRGB(150, 70, 255)
title.TextSize = 22
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.ZIndex = 3
title.Parent = topBar

local function crearBoton(texto, posY)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -24, 0, 52)
    btn.Position = UDim2.new(0, 12, 0, posY)
    btn.BackgroundColor3 = Color3.fromRGB(30, 24, 50)
    btn.BorderSizePixel = 0
    btn.Text = texto
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.TextSize = 20
    btn.Font = Enum.Font.GothamBold
    btn.ZIndex = 2
    btn.Parent = mainFrame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = btn

    btn.MouseEnter:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(90, 40, 180)
    end)
    btn.MouseLeave:Connect(function()
        btn.BackgroundColor3 = Color3.fromRGB(30, 24, 50)
    end)

    return btn
end

local btnForce  = crearBoton("Force Accept", 52)
local btnFreeze = crearBoton("Freeze Trade", 116)

local vipLabel = Instance.new("TextLabel")
vipLabel.Size = UDim2.new(1, -24, 0, 36)
vipLabel.Position = UDim2.new(0, 14, 0, 182)
vipLabel.BackgroundTransparency = 1
vipLabel.Text = "Vip time remain.. 24:00:00"
vipLabel.TextColor3 = Color3.fromRGB(150, 70, 255)
vipLabel.TextSize = 18
vipLabel.Font = Enum.Font.GothamBold
vipLabel.TextXAlignment = Enum.TextXAlignment.Left
vipLabel.ZIndex = 2
vipLabel.Parent = mainFrame

local credits = Instance.new("TextLabel")
credits.Size = UDim2.new(1, -24, 0, 26)
credits.Position = UDim2.new(0, 14, 0, 232)
credits.BackgroundTransparency = 1
credits.Text = "By CacaoDev"
credits.TextColor3 = Color3.fromRGB(100, 50, 180)
credits.TextSize = 14
credits.Font = Enum.Font.GothamBold
credits.TextXAlignment = Enum.TextXAlignment.Left
credits.ZIndex = 2
credits.Parent = mainFrame

-- ── Notificación grande y bonita ─────────────────────────────
local function mostrarActivado(nombre)

    -- Contenedor principal
    local notif = Instance.new("Frame")
    notif.Size = UDim2.new(0, 280, 0, 90)
    notif.Position = UDim2.new(1, 10, 1, -105)
    notif.BackgroundColor3 = Color3.fromRGB(20, 15, 35)
    notif.BorderSizePixel = 0
    notif.ClipsDescendants = true
    notif.ZIndex = 10
    notif.Parent = screenGui

    local nc = Instance.new("UICorner")
    nc.CornerRadius = UDim.new(0, 14)
    nc.Parent = notif

    -- Borde exterior morado (stroke)
    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(120, 50, 220)
    stroke.Thickness = 1.5
    stroke.Transparency = 0.4
    stroke.Parent = notif

    -- Acento izquierdo (barra gruesa morada)
    local accent = Instance.new("Frame")
    accent.Size = UDim2.new(0, 4, 1, 0)
    accent.Position = UDim2.new(0, 0, 0, 0)
    accent.BackgroundColor3 = Color3.fromRGB(150, 70, 255)
    accent.BorderSizePixel = 0
    accent.ZIndex = 12
    accent.Parent = notif

    -- Icono de check (círculo con ✔)
    local iconBg = Instance.new("Frame")
    iconBg.Size = UDim2.new(0, 38, 0, 38)
    iconBg.Position = UDim2.new(0, 16, 0.5, -19)
    iconBg.BackgroundColor3 = Color3.fromRGB(90, 35, 180)
    iconBg.BorderSizePixel = 0
    iconBg.ZIndex = 12
    iconBg.Parent = notif

    local iconCorner = Instance.new("UICorner")
    iconCorner.CornerRadius = UDim.new(1, 0)
    iconCorner.Parent = iconBg

    local iconTxt = Instance.new("TextLabel")
    iconTxt.Size = UDim2.new(1, 0, 1, 0)
    iconTxt.BackgroundTransparency = 1
    iconTxt.Text = "✔"
    iconTxt.TextColor3 = Color3.fromRGB(255, 255, 255)
    iconTxt.TextSize = 18
    iconTxt.Font = Enum.Font.GothamBold
    iconTxt.TextXAlignment = Enum.TextXAlignment.Center
    iconTxt.ZIndex = 13
    iconTxt.Parent = iconBg

    -- Título del botón
    local ntxt = Instance.new("TextLabel")
    ntxt.Size = UDim2.new(1, -75, 0, 28)
    ntxt.Position = UDim2.new(0, 65, 0, 14)
    ntxt.BackgroundTransparency = 1
    ntxt.Text = nombre
    ntxt.TextColor3 = Color3.fromRGB(255, 255, 255)
    ntxt.TextSize = 17
    ntxt.Font = Enum.Font.GothamBold
    ntxt.TextXAlignment = Enum.TextXAlignment.Left
    ntxt.ZIndex = 11
    ntxt.Parent = notif

    -- Subtítulo "Activado"
    local subtxt = Instance.new("TextLabel")
    subtxt.Size = UDim2.new(1, -75, 0, 20)
    subtxt.Position = UDim2.new(0, 65, 0, 42)
    subtxt.BackgroundTransparency = 1
    subtxt.Text = "Activado exitosamente"
    subtxt.TextColor3 = Color3.fromRGB(160, 100, 255)
    subtxt.TextSize = 13
    subtxt.Font = Enum.Font.Gotham
    subtxt.TextXAlignment = Enum.TextXAlignment.Left
    subtxt.ZIndex = 11
    subtxt.Parent = notif

    -- Barra de progreso fondo
    local barBg = Instance.new("Frame")
    barBg.Size = UDim2.new(1, 0, 0, 4)
    barBg.Position = UDim2.new(0, 0, 1, -4)
    barBg.BackgroundColor3 = Color3.fromRGB(40, 28, 65)
    barBg.BorderSizePixel = 0
    barBg.ZIndex = 12
    barBg.Parent = notif

    -- Barra de progreso relleno
    local barFill = Instance.new("Frame")
    barFill.Size = UDim2.new(1, 0, 1, 0)
    barFill.BackgroundColor3 = Color3.fromRGB(150, 70, 255)
    barFill.BorderSizePixel = 0
    barFill.ZIndex = 13
    barFill.Parent = barBg

    local barCorner = Instance.new("UICorner")
    barCorner.CornerRadius = UDim.new(1, 0)
    barCorner.Parent = barFill

    -- ── Entrada: barrido desde la derecha ────────────────────
    local tweenIn = TweenService:Create(notif,
        TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
        { Position = UDim2.new(1, -295, 1, -105) }
    )
    tweenIn:Play()

    -- ── Barra vaciándose en 3s ────────────────────────────────
    local tweenBar = TweenService:Create(barFill,
        TweenInfo.new(3, Enum.EasingStyle.Linear),
        { Size = UDim2.new(0, 0, 1, 0) }
    )

    tweenIn.Completed:Connect(function()
        tweenBar:Play()
    end)

    -- ── Salida: barrido + fade ────────────────────────────────
    tweenBar.Completed:Connect(function()
        local tweenOut = TweenService:Create(notif,
            TweenInfo.new(0.35, Enum.EasingStyle.Quint, Enum.EasingDirection.In),
            { Position = UDim2.new(1, 10, 1, -105) }
        )
        local tweenFadeBg = TweenService:Create(notif,
            TweenInfo.new(0.35, Enum.EasingStyle.Linear),
            { BackgroundTransparency = 1 }
        )
        local tweenFade1 = TweenService:Create(ntxt,
            TweenInfo.new(0.2, Enum.EasingStyle.Linear),
            { TextTransparency = 1 }
        )
        local tweenFade2 = TweenService:Create(subtxt,
            TweenInfo.new(0.2, Enum.EasingStyle.Linear),
            { TextTransparency = 1 }
        )
        local tweenFade3 = TweenService:Create(iconTxt,
            TweenInfo.new(0.2, Enum.EasingStyle.Linear),
            { TextTransparency = 1 }
        )
        local tweenFade4 = TweenService:Create(iconBg,
            TweenInfo.new(0.2, Enum.EasingStyle.Linear),
            { BackgroundTransparency = 1 }
        )
        local tweenStroke = TweenService:Create(stroke,
            TweenInfo.new(0.2, Enum.EasingStyle.Linear),
            { Transparency = 1 }
        )
        tweenOut:Play()
        tweenFadeBg:Play()
        tweenFade1:Play()
        tweenFade2:Play()
        tweenFade3:Play()
        tweenFade4:Play()
        tweenStroke:Play()
        tweenOut.Completed:Connect(function()
            notif:Destroy()
        end)
    end)
end

btnForce.MouseButton1Click:Connect(function()
    mostrarActivado("Force Accept")
end)

btnFreeze.MouseButton1Click:Connect(function()
    mostrarActivado("Freeze Trade")
end)

-- ── Arrastre ─────────────────────────────────────────────────
local dragging = false
local dragStart, startPos

topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or
       input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or
                     input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or
       input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

-- ── Countdown ────────────────────────────────────────────────
local function formatTime(seconds)
    local h = math.floor(seconds / 3600)
    local m = math.floor((seconds % 3600) / 60)
    local s = seconds % 60
    return string.format("%02d:%02d:%02d", h, m, s)
end

while timeLeft > 0 do
    timeLeft = timeLeft - 1
    vipLabel.Text = "Vip time remain.. " .. formatTime(timeLeft)
    task.wait(1)
end

vipLabel.Text = "Vip time remain.. 00:00:00 ✗"
vipLabel.TextColor3 = Color3.fromRGB(255, 60, 60)
