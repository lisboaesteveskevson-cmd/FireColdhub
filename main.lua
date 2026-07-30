-- FireCold HUB V2 Script (Com Buraco Negro Ajustado e Bring Corrigido)
local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TextChatService = game:GetService("TextChatService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LocalPlayer = Players.LocalPlayer

-- Criação da ScreenGui Principal
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FireColdHubV3"
ScreenGui.ResetOnSpawn = false

if gethui then
    ScreenGui.Parent = gethui()
elseif syn and syn.protect_gui then
    syn.protect_gui(ScreenGui)
    ScreenGui.Parent = CoreGui
else
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

-- Variáveis Globais do Hub
local RainbowActive = false
local SpinActive = false
local SpinSpeed = 50
local FlyActive = false
local NoclipActive = false
local SpamActive = false
local ESPActive = false
local BlackholeActive = false
local TargetPlayerName = ""
local SpamText = "FireCold HUB V2"

local RainbowConnection, SpinConnection, NoclipConnection, FlyConnection, SpamThread, BlackholeConnection = nil, nil, nil, nil, nil, nil

-- Frame Principal
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 520, 0, 360)
MainFrame.Position = UDim2.new(0.5, -260, 0.5, -180)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 8)
MainCorner.Parent = MainFrame

-- Topbar
local Topbar = Instance.new("Frame")
Topbar.Name = "Topbar"
Topbar.Size = UDim2.new(1, 0, 0, 35)
Topbar.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
Topbar.BorderSizePixel = 0
Topbar.Parent = MainFrame

local TopbarCorner = Instance.new("UICorner")
TopbarCorner.CornerRadius = UDim.new(0, 8)
TopbarCorner.Parent = Topbar

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 200, 1, 0)
Title.Position = UDim2.new(0, 12, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "FireCold HUB V2"
Title.TextColor3 = Color3.fromRGB(255, 85, 85)
Title.TextSize = 16
Title.Font = Enum.Font.GothamBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Topbar

-- Botão Fechar
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 25, 0, 25)
CloseBtn.Position = UDim2.new(1, -30, 0, 5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.Parent = Topbar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

-- Botão Abre/Fecha Flutuante
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Name = "ToggleHubBtn"
ToggleBtn.Size = UDim2.new(0, 120, 0, 35)
ToggleBtn.Position = UDim2.new(0, 10, 0.85, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
ToggleBtn.Text = "FireCold HUB"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 85, 85)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 14
ToggleBtn.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 8)
ToggleCorner.Parent = ToggleBtn

CloseBtn.MouseButton1Click:Connect(function() MainFrame.Visible = false end)
ToggleBtn.MouseButton1Click:Connect(function() MainFrame.Visible = not MainFrame.Visible end)

-- Sistema Draggable
local dragging, dragInput, dragStart, startPos
Topbar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)

Topbar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Redimensionador
local ResizeGrip = Instance.new("Frame")
ResizeGrip.Size = UDim2.new(0, 15, 0, 15)
ResizeGrip.Position = UDim2.new(1, -15, 1, -15)
ResizeGrip.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
ResizeGrip.Parent = MainFrame

local GripCorner = Instance.new("UICorner")
GripCorner.CornerRadius = UDim.new(0, 4)
GripCorner.Parent = ResizeGrip

local resizing = false
local resizeStart, startSize
ResizeGrip.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        resizing = true
        resizeStart = input.Position
        startSize = MainFrame.Size
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then resizing = false end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if resizing and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - resizeStart
        MainFrame.Size = UDim2.new(0, math.max(380, startSize.X.Offset + delta.X), 0, math.max(260, startSize.Y.Offset + delta.Y))
    end
end)

-- Navegação Esquerda
local TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(0, 130, 1, -40)
TabBar.Position = UDim2.new(0, 5, 0, 40)
TabBar.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
TabBar.BorderSizePixel = 0
TabBar.Parent = MainFrame

local TabCorner = Instance.new("UICorner")
TabCorner.CornerRadius = UDim.new(0, 6)
TabCorner.Parent = TabBar

local TabListLayout = Instance.new("UIListLayout")
TabListLayout.Parent = TabBar
TabListLayout.SortOrder = Enum.SortOrder.LayoutOrder
TabListLayout.Padding = UDim.new(0, 5)

local ContainerFrame = Instance.new("Frame")
ContainerFrame.Size = UDim2.new(1, -145, 1, -45)
ContainerFrame.Position = UDim2.new(0, 140, 0, 40)
ContainerFrame.BackgroundTransparency = 1
ContainerFrame.Parent = MainFrame

local Tabs = {}
local TabButtons = {}

local function CreateTab(name, order)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, 0, 0, 32)
    Button.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
    Button.Text = name
    Button.TextColor3 = Color3.fromRGB(200, 200, 200)
    Button.Font = Enum.Font.GothamMedium
    Button.TextSize = 12
    Button.LayoutOrder = order
    Button.Parent = TabBar
    
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 6)
    BtnCorner.Parent = Button

    local Page = Instance.new("ScrollingFrame")
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.Visible = false
    Page.ScrollBarThickness = 4
    Page.Parent = ContainerFrame

    local PageLayout = Instance.new("UIListLayout")
    PageLayout.Parent = Page
    PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
    PageLayout.Padding = UDim.new(0, 8)

    Tabs[name] = Page
    TabButtons[name] = Button

    Button.MouseButton1Click:Connect(function()
        for _, tab in pairs(Tabs) do tab.Visible = false end
        for _, btn in pairs(TabButtons) do btn.BackgroundColor3 = Color3.fromRGB(40, 40, 48) end
        Page.Visible = true
        Button.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
    end)

    return Page
end

-- Criando as Abas
local Page1 = CreateTab("Ajustes Player", 1)
local Page2 = CreateTab("Características", 2)
local PageTroll = CreateTab("Troll", 3)
local Page3 = CreateTab("Configuração", 4)
local Page4 = CreateTab("Créditos", 5)

Page1.Visible = true
TabButtons["Ajustes Player"].BackgroundColor3 = Color3.fromRGB(255, 85, 85)

-- Helpers
local function CreateSlider(parent, text, min, max, default, callback)
    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, -10, 0, 45)
    Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
    Frame.Parent = parent

    local FrameCorner = Instance.new("UICorner")
    FrameCorner.CornerRadius = UDim.new(0, 6)
    FrameCorner.Parent = Frame

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -10, 0, 20)
    Label.Position = UDim2.new(0, 5, 0, 2)
    Label.BackgroundTransparency = 1
    Label.Text = text .. ": " .. tostring(default)
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Frame

    local SliderBack = Instance.new("Frame")
    SliderBack.Size = UDim2.new(1, -10, 0, 8)
    SliderBack.Position = UDim2.new(0, 5, 0, 28)
    SliderBack.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    SliderBack.Parent = Frame

    local SliderFill = Instance.new("Frame")
    SliderFill.Size = UDim2.new((default - min)/(max - min), 0, 1, 0)
    SliderFill.BackgroundColor3 = Color3.fromRGB(255, 85, 85)
    SliderFill.Parent = SliderBack

    local isSliding = false
    local function Update(input)
        local pos = math.clamp((input.Position.X - SliderBack.AbsolutePosition.X) / SliderBack.AbsoluteSize.X, 0, 1)
        local value = math.floor(min + ((max - min) * pos))
        SliderFill.Size = UDim2.new(pos, 0, 1, 0)
        Label.Text = text .. ": " .. tostring(value)
        callback(value)
    end

    SliderBack.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isSliding = true
            Update(input)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if isSliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            Update(input)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isSliding = false
        end
    end)
end

local function CreateButton(parent, text, callback)
    local Btn = Instance.new("TextButton")
    Btn.Size = UDim2.new(1, -10, 0, 32)
    Btn.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
    Btn.Text = text
    Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    Btn.Font = Enum.Font.GothamBold
    Btn.TextSize = 12
    Btn.Parent = parent

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 6)
    Corner.Parent = Btn

    Btn.MouseButton1Click:Connect(function() callback(Btn) end)
    return Btn
end

local function GetTargetPlayer(name)
    name = name:lower()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            if p.Name:lower():sub(1, #name) == name or p.DisplayName:lower():sub(1, #name) == name then
                return p
            end
        end
    end
    return nil
end

-- Enviar mensagem no Chat
local function SendChatMessage(msg)
    if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
        local generalChannel = TextChatService.TextChannels:FindFirstChild("RBXGeneral")
        if generalChannel then
            generalChannel:SendAsync(msg)
        end
    else
        ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents")
            :FindFirstChild("SayMessageRequest"):FireServer(msg, "All")
    end
end

--------------------------------------------------------------------------------
-- ABA 1: AJUSTES DO PLAYER
--------------------------------------------------------------------------------
CreateSlider(Page1, "Velocidade", 1, 10000, 16, function(val)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = val
    end
end)

CreateSlider(Page1, "Pulo", 1, 10000, 50, function(val)
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.UseJumpPower = true
        LocalPlayer.Character.Humanoid.JumpPower = val
    end
end)

CreateSlider(Page1, "Gravidade", 1, 1000, 192, function(val)
    workspace.Gravity = val
end)

CreateButton(Page1, "Fly (Voar): OFF", function(btn)
    FlyActive = not FlyActive
    if FlyActive then
        btn.Text = "Fly (Voar): ON"
        btn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
        local char = LocalPlayer.Character
        if char and char:FindFirstChild("HumanoidRootPart") then
            local hrp = char.HumanoidRootPart
            local bodyVelocity = Instance.new("BodyVelocity")
            bodyVelocity.Name = "FlyVelocity"
            bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            bodyVelocity.Velocity = Vector3.new(0, 0, 0)
            bodyVelocity.Parent = hrp

            local bodyGyro = Instance.new("BodyGyro")
            bodyGyro.Name = "FlyGyro"
            bodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            bodyGyro.CFrame = hrp.CFrame
            bodyGyro.Parent = hrp

            FlyConnection = RunService.RenderStepped:Connect(function()
                if not FlyActive or not char or not char:FindFirstChild("HumanoidRootPart") then return end
                local camera = workspace.CurrentCamera
                local moveDir = char.Humanoid.MoveDirection
                bodyGyro.CFrame = camera.CFrame
                if moveDir.Magnitude > 0 then
                    bodyVelocity.Velocity = camera.CFrame.LookVector * 50
                else
                    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
                end
            end)
        end
    else
        btn.Text = "Fly (Voar): OFF"
        btn.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
        if FlyConnection then FlyConnection:Disconnect() end
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = LocalPlayer.Character.HumanoidRootPart
            if hrp:FindFirstChild("FlyVelocity") then hrp.FlyVelocity:Destroy() end
            if hrp:FindFirstChild("FlyGyro") then hrp.FlyGyro:Destroy() end
        end
    end
end)

CreateButton(Page1, "Wallhack (Noclip): OFF", function(btn)
    NoclipActive = not NoclipActive
    if NoclipActive then
        btn.Text = "Wallhack (Noclip): ON"
        btn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
        NoclipConnection = RunService.Stepped:Connect(function()
            if LocalPlayer.Character then
                for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") then part.CanCollide = false end
                end
            end
        end)
    else
        btn.Text = "Wallhack (Noclip): OFF"
        btn.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
        if NoclipConnection then NoclipConnection:Disconnect() end
    end
end)

--------------------------------------------------------------------------------
-- ABA 2: CARACTERÍSTICAS DO PLAYER
--------------------------------------------------------------------------------
CreateButton(Page2, "Player Colorido: OFF", function(btn)
    RainbowActive = not RainbowActive
    if RainbowActive then
        btn.Text = "Player Colorido: ON"
        btn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
        RainbowConnection = RunService.RenderStepped:Connect(function()
            if LocalPlayer.Character then
                local hue = (tick() % 5) / 5
                local color = Color3.fromHSV(hue, 1, 1)
                for _, part in pairs(LocalPlayer.Character:GetChildren()) do
                    if part:IsA("BasePart") then part.Color = color end
                end
            end
        end)
    else
        btn.Text = "Player Colorido: OFF"
        btn.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
        if RainbowConnection then RainbowConnection:Disconnect() end
    end
end)

CreateButton(Page2, "Girar Player: OFF", function(btn)
    SpinActive = not SpinActive
    if SpinActive then
        btn.Text = "Girar Player: ON"
        btn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
        SpinConnection = RunService.RenderStepped:Connect(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                LocalPlayer.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(SpinSpeed), 0)
            end
        end)
    else
        btn.Text = "Girar Player: OFF"
        btn.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
        if SpinConnection then SpinConnection:Disconnect() end
    end
end)

CreateSlider(Page2, "Velocidade do Giro", 1, 200, 50, function(val) SpinSpeed = val end)

CreateButton(Page2, "Sentar (Sit)", function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.Sit = true
    end
end)

--------------------------------------------------------------------------------
-- ABA 3: TROLL
--------------------------------------------------------------------------------
-- Buraco Negro (Apenas Peças Desancoradas + Players)
CreateButton(PageTroll, "Buraco Negro: OFF", function(btn)
    BlackholeActive = not BlackholeActive
    if BlackholeActive then
        btn.Text = "Buraco Negro: ON"
        btn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
        
        local angle = 0
        BlackholeConnection = RunService.RenderStepped:Connect(function()
            if not BlackholeActive or not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
            
            local myHrp = LocalPlayer.Character.HumanoidRootPart
            angle = angle + 0.05
            
            -- Puxando APENAS peças desancoradas do mapa
            for _, v in pairs(workspace:GetDescendants()) do
                if v:IsA("BasePart") and not v.Anchored and not v:IsDescendantOf(LocalPlayer.Character) then
                    local offset = Vector3.new(math.cos(angle) * 12, math.sin(angle) * 3, math.sin(angle) * 12)
                    v.CFrame = myHrp.CFrame * CFrame.new(offset)
                    v.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                end
            end

            -- Puxando outros Players
            for _, plr in pairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    local targetHrp = plr.Character.HumanoidRootPart
                    local offset = Vector3.new(math.cos(angle + 1) * 10, math.sin(angle + 1) * 2, math.sin(angle + 1) * 10)
                    targetHrp.CFrame = myHrp.CFrame * CFrame.new(offset)
                    targetHrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                end
            end
        end)
    else
        btn.Text = "Buraco Negro: OFF"
        btn.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
        if BlackholeConnection then BlackholeConnection:Disconnect() end
    end
end)

-- ESP (Ver Players)
CreateButton(PageTroll, "ESP (Ver Players): OFF", function(btn)
    ESPActive = not ESPActive
    if ESPActive then
        btn.Text = "ESP (Ver Players): ON"
        btn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
        
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local highlight = Instance.new("Highlight")
                highlight.Name = "FireColdESP"
                highlight.FillColor = Color3.fromRGB(255, 85, 85)
                highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                highlight.FillTransparency = 0.5
                highlight.OutlineTransparency = 0
                highlight.Parent = plr.Character
            end
        end
    else
        btn.Text = "ESP (Ver Players): OFF"
        btn.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
        for _, plr in pairs(Players:GetPlayers()) do
            if plr.Character and plr.Character:FindFirstChild("FireColdESP") then
                plr.Character.FireColdESP:Destroy()
            end
        end
    end
end)

-- Pegar F3X
CreateButton(PageTroll, "Pegar F3X (Mover Peças)", function()
    local btools = Instance.new("HopperBin")
    btools.BinType = Enum.BinType.Grab
    btools.Parent = LocalPlayer:FindFirstChildOfClass("Backpack")

    local cloneTool = Instance.new("HopperBin")
    cloneTool.BinType = Enum.BinType.Clone
    cloneTool.Parent = LocalPlayer:FindFirstChildOfClass("Backpack")
    
    local hammerTool = Instance.new("HopperBin")
    hammerTool.BinType = Enum.BinType.Hammer
    hammerTool.Parent = LocalPlayer:FindFirstChildOfClass("Backpack")
end)

-- Input Player
local TextBoxFrame = Instance.new("Frame")
TextBoxFrame.Size = UDim2.new(1, -10, 0, 35)
TextBoxFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
TextBoxFrame.Parent = PageTroll

local TextBoxCorner = Instance.new("UICorner")
TextBoxCorner.CornerRadius = UDim.new(0, 6)
TextBoxCorner.Parent = TextBoxFrame

local NameInput = Instance.new("TextBox")
NameInput.Size = UDim2.new(1, -10, 1, 0)
NameInput.Position = UDim2.new(0, 5, 0, 0)
NameInput.BackgroundTransparency = 1
NameInput.PlaceholderText = "Digite o nome do player..."
NameInput.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
NameInput.Text = ""
NameInput.TextColor3 = Color3.fromRGB(255, 255, 255)
NameInput.Font = Enum.Font.Gotham
NameInput.TextSize = 12
NameInput.TextXAlignment = Enum.TextXAlignment.Left
NameInput.Parent = TextBoxFrame

NameInput.Changed:Connect(function() TargetPlayerName = NameInput.Text end)

-- View Player
CreateButton(PageTroll, "View (Visualizar Player)", function()
    local target = GetTargetPlayer(TargetPlayerName)
    if target and target.Character and target.Character:FindFirstChild("Humanoid") then
        workspace.CurrentCamera.CameraSubject = target.Character.Humanoid
    end
end)

-- Unview Player
CreateButton(PageTroll, "Unview (Voltar Câmera)", function()
    if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        workspace.CurrentCamera.CameraSubject = LocalPlayer.Character.Humanoid
    end
end)

-- TP
CreateButton(PageTroll, "TP (Teleportar)", function()
    local target = GetTargetPlayer(TargetPlayerName)
    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -3)
        end
    end
end)

-- Bring (Corrigido)
CreateButton(PageTroll, "Bring (Puxar)", function()
    local target = GetTargetPlayer(TargetPlayerName)
    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local myHrp = LocalPlayer.Character.HumanoidRootPart
            local targetHrp = target.Character.HumanoidRootPart
            
            task.spawn(function()
                for i = 1, 25 do
                    if targetHrp and myHrp then
                        targetHrp.CFrame = myHrp.CFrame * CFrame.new(0, 0, -3)
                        targetHrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                    end
                    task.wait(0.02)
                end
            end)
        end
    end
end)

-- Fling
CreateButton(PageTroll, "Fling (Bugar Player)", function()
    local target = GetTargetPlayer(TargetPlayerName)
    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            local myHrp = LocalPlayer.Character.HumanoidRootPart
            local targetHrp = target.Character.HumanoidRootPart
            
            local bV = Instance.new("BodyAngularVelocity")
            bV.MaxTorque = Vector3.new(1,1,1) * math.huge
            bV.AngularVelocity = Vector3.new(0, 99999, 0)
            bV.Parent = myHrp

            local oldPos = myHrp.CFrame
            local startTime = tick()
            while tick() - startTime < 1.5 do
                if targetHrp and myHrp then myHrp.CFrame = targetHrp.CFrame end
                task.wait()
            end
            bV:Destroy()
            myHrp.CFrame = oldPos
        end
    end
end)

-- Input Spam
local SpamBoxFrame = Instance.new("Frame")
SpamBoxFrame.Size = UDim2.new(1, -10, 0, 35)
SpamBoxFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
SpamBoxFrame.Parent = PageTroll

local SpamBoxCorner = Instance.new("UICorner")
SpamBoxCorner.CornerRadius = UDim.new(0, 6)
SpamBoxCorner.Parent = SpamBoxFrame

local SpamInput = Instance.new("TextBox")
SpamInput.Size = UDim2.new(1, -10, 1, 0)
SpamInput.Position = UDim2.new(0, 5, 0, 0)
SpamInput.BackgroundTransparency = 1
SpamInput.PlaceholderText = "Digite a mensagem para spamar..."
SpamInput.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
SpamInput.Text = ""
SpamInput.TextColor3 = Color3.fromRGB(255, 255, 255)
SpamInput.Font = Enum.Font.Gotham
SpamInput.TextSize = 12
SpamInput.TextXAlignment = Enum.TextXAlignment.Left
SpamInput.Parent = SpamBoxFrame

SpamInput.Changed:Connect(function()
    if SpamInput.Text ~= "" then SpamText = SpamInput.Text end
end)

-- Botão Spam Chat
CreateButton(PageTroll, "Spam Chat: OFF", function(btn)
    SpamActive = not SpamActive
    if SpamActive then
        btn.Text = "Spam Chat: ON"
        btn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
        SpamThread = task.spawn(function()
            while SpamActive do
                SendChatMessage(SpamText)
                task.wait(0.1)
            end
        end)
    else
        btn.Text = "Spam Chat: OFF"
        btn.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
        if SpamThread then task.cancel(SpamThread) end
    end
end)

--------------------------------------------------------------------------------
-- ABA 4: CONFIGURAÇÃO
--------------------------------------------------------------------------------
CreateButton(Page3, "Boost de FPS (Otimizar Jogo)", function(btn)
    btn.Text = "Otimizado com Sucesso!"
    btn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
    
    local Terrain = workspace:FindFirstChildOfClass("Terrain")
    if Terrain then
        Terrain.WaterWaveSize = 0
        Terrain.WaterWaveSpeed = 0
        Terrain.WaterReflectance = 0
        Terrain.WaterTransparency = 0
    end
    
    game:GetService("Lighting").GlobalShadows = false
    game:GetService("Lighting").FogEnd = 9e9

    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Material = Enum.Material.SmoothPlastic
            v.Reflectance = 0
        elseif v:IsA("Decal") or v:IsA("Texture") then
            v:Destroy()
        elseif v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Smoke") or v:IsA("Fire") then
            v.Enabled = false
        end
    end
end)

local ConfigLabel = Instance.new("TextLabel")
ConfigLabel.Size = UDim2.new(1, -10, 0, 20)
ConfigLabel.BackgroundTransparency = 1
ConfigLabel.Text = "Personalizar Cor do Tema:"
ConfigLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
ConfigLabel.Font = Enum.Font.Gotham
ConfigLabel.TextSize = 12
ConfigLabel.Parent = Page3

local Colors = {
    {"Vermelho (Padrão)", Color3.fromRGB(255, 85, 85)},
    {"Azul", Color3.fromRGB(85, 170, 255)},
    {"Verde", Color3.fromRGB(85, 255, 127)},
    {"Roxo", Color3.fromRGB(170, 85, 255)},
    {"Laranja", Color3.fromRGB(255, 170, 85)}
}

for _, colorData in ipairs(Colors) do
    CreateButton(Page3, colorData[1], function()
        Title.TextColor3 = colorData[2]
        ToggleBtn.TextColor3 = colorData[2]
        ResizeGrip.BackgroundColor3 = colorData[2]
        for name, btn in pairs(TabButtons) do
            if btn.BackgroundColor3 ~= Color3.fromRGB(40, 40, 48) then
                btn.BackgroundColor3 = colorData[2]
            end
        end
    end)
end

--------------------------------------------------------------------------------
-- ABA 5: CRÉDITOS
--------------------------------------------------------------------------------
local CreditsLabel = Instance.new("TextLabel")
CreditsLabel.Size = UDim2.new(1, -10, 1, 0)
CreditsLabel.BackgroundTransparency = 1
CreditsLabel.Text = "Este hub foi feito por\n\nKova (wilson_1936)\nKablox (wendel6670)"
CreditsLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
CreditsLabel.Font = Enum.Font.GothamBold
CreditsLabel.TextSize = 14
CreditsLabel.TextWrapped = true
CreditsLabel.Parent = Page4
