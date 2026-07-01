-- yougetfuckebymyd58 - MODERN VERSION
print("LOADING MODERN SCRIPT...")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Camera = workspace.CurrentCamera

-- Wait for player
repeat task.wait() until Players.LocalPlayer
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

print("Player found:", LocalPlayer.Name)

-- Configuration
local Config = {
    Aimbot = {
        Enabled = false,
        FOV = 150,
        FOVVisible = true,
        AimPart = "Head",
        Smoothness = 5,
        Key = Enum.KeyCode.Q,
        SilentAim = false
    },
    ESP = {
        Enabled = false,
        Name = true,
        Skeleton = true,
        Tracker = true,
        Box = true,
        Distance = true
    },
    Menu = {
        ToggleKey = Enum.KeyCode.P,
        Open = false
    }
}

-- Modern UI Library
local ModernUI = {}
ModernUI.__index = ModernUI

function ModernUI:Create(title)
    local self = setmetatable({}, ModernUI)
    self.Title = title or "yougetfuckebymyd58"
    
    -- Main Window
    self.Window = Instance.new("ScreenGui")
    self.Window.Name = "yougetfuckebymyd58"
    self.Window.ResetOnSpawn = false
    self.Window.Parent = game:GetService("CoreGui")
    
    -- Background Blur Effect
    local Blur = Instance.new("ImageLabel")
    Blur.Name = "Blur"
    Blur.Size = UDim2.new(1, 0, 1, 0)
    Blur.BackgroundColor3 = Color3.new(0, 0, 0)
    Blur.BackgroundTransparency = 0.7
    Blur.Visible = false
    Blur.Parent = self.Window
    
    -- Main Frame
    self.MainFrame = Instance.new("Frame")
    self.MainFrame.Name = "MainFrame"
    self.MainFrame.Size = UDim2.new(0, 580, 0, 450)
    self.MainFrame.Position = UDim2.new(0.5, -290, 0.5, -225)
    self.MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
    self.MainFrame.BorderSizePixel = 0
    self.MainFrame.Parent = self.Window
    self.MainFrame.Visible = false
    
    -- Main Corner
    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 16)
    UICorner.Parent = self.MainFrame
    
    -- Glow Effect
    local Glow = Instance.new("ImageLabel")
    Glow.Name = "Glow"
    Glow.Size = UDim2.new(1, 40, 1, 40)
    Glow.Position = UDim2.new(0, -20, 0, -20)
    Glow.BackgroundTransparency = 1
    Glow.Image = "rbxassetid://12875347095"
    Glow.ImageColor3 = Color3.fromRGB(80, 100, 255)
    Glow.ImageTransparency = 0.6
    Glow.Parent = self.MainFrame
    
    -- Title Bar
    local TitleBar = Instance.new("Frame")
    TitleBar.Name = "TitleBar"
    TitleBar.Size = UDim2.new(1, 0, 0, 50)
    TitleBar.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    TitleBar.Parent = self.MainFrame
    
    local TitleCorner = Instance.new("UICorner")
    TitleCorner.CornerRadius = UDim.new(0, 16)
    TitleCorner.Parent = TitleBar
    
    -- Fix corners
    local TitleCornerFix = Instance.new("Frame")
    TitleCornerFix.Name = "CornerFix"
    TitleCornerFix.Size = UDim2.new(1, 0, 0, 8)
    TitleCornerFix.Position = UDim2.new(0, 0, 1, -8)
    TitleCornerFix.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    TitleCornerFix.Parent = TitleBar
    
    -- Title Text with Icon
    local TitleIcon = Instance.new("TextLabel")
    TitleIcon.Name = "TitleIcon"
    TitleIcon.Size = UDim2.new(0, 30, 0, 30)
    TitleIcon.Position = UDim2.new(0, 15, 0.5, -15)
    TitleIcon.Text = "🎮"
    TitleIcon.TextSize = 20
    TitleIcon.BackgroundTransparency = 1
    TitleIcon.Parent = TitleBar
    
    local TitleText = Instance.new("TextLabel")
    TitleText.Name = "TitleText"
    TitleText.Size = UDim2.new(1, -110, 1, 0)
    TitleText.Position = UDim2.new(0, 55, 0, 0)
    TitleText.Text = self.Title
    TitleText.TextColor3 = Color3.new(1, 1, 1)
    TitleText.TextSize = 18
    TitleText.Font = Enum.Font.GothamBold
    TitleText.BackgroundTransparency = 1
    TitleText.TextXAlignment = Enum.TextXAlignment.Left
    TitleText.Parent = TitleBar
    
    -- Close Button
    local CloseBtn = Instance.new("TextButton")
    CloseBtn.Name = "CloseBtn"
    CloseBtn.Size = UDim2.new(0, 35, 0, 35)
    CloseBtn.Position = UDim2.new(1, -50, 0.5, -17)
    CloseBtn.Text = "✕"
    CloseBtn.TextColor3 = Color3.new(1, 1, 1)
    CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
    CloseBtn.Parent = TitleBar
    
    local CloseCorner = Instance.new("UICorner")
    CloseCorner.CornerRadius = UDim.new(0, 10)
    CloseCorner.Parent = CloseBtn
    
    -- Tab Buttons Container
    local TabContainer = Instance.new("Frame")
    TabContainer.Name = "TabContainer"
    TabContainer.Size = UDim2.new(0, 140, 1, -70)
    TabContainer.Position = UDim2.new(0, 15, 0, 55)
    TabContainer.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
    TabContainer.Parent = self.MainFrame
    
    local TabCorner = Instance.new("UICorner")
    TabCorner.CornerRadius = UDim.new(0, 12)
    TabCorner.Parent = TabContainer
    
    -- Content Container
    local ContentContainer = Instance.new("Frame")
    ContentContainer.Name = "ContentContainer"
    ContentContainer.Size = UDim2.new(1, -170, 1, -70)
    ContentContainer.Position = UDim2.new(0, 155, 0, 55)
    ContentContainer.BackgroundColor3 = Color3.fromRGB(20, 20, 35)
    ContentContainer.Parent = self.MainFrame
    
    local ContentCorner = Instance.new("UICorner")
    ContentCorner.CornerRadius = UDim.new(0, 12)
    ContentCorner.Parent = ContentContainer
    
    -- ESP Preview Area
    local PreviewContainer = Instance.new("Frame")
    PreviewContainer.Name = "PreviewContainer"
    PreviewContainer.Size = UDim2.new(0, 150, 0, 130)
    PreviewContainer.Position = UDim2.new(1, -165, 0, 15)
    PreviewContainer.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
    PreviewContainer.Parent = ContentContainer
    
    local PreviewCorner = Instance.new("UICorner")
    PreviewCorner.CornerRadius = UDim.new(0, 8)
    PreviewCorner.Parent = PreviewContainer
    
    local PreviewTitle = Instance.new("TextLabel")
    PreviewTitle.Size = UDim2.new(1, -10, 0, 25)
    PreviewTitle.Position = UDim2.new(0, 5, 0, 5)
    PreviewTitle.Text = "ESP Preview"
    PreviewTitle.TextColor3 = Color3.new(1, 1, 1)
    PreviewTitle.TextSize = 12
    PreviewTitle.Font = Enum.Font.GothamBold
    PreviewTitle.BackgroundTransparency = 1
    PreviewTitle.TextXAlignment = Enum.TextXAlignment.Left
    PreviewTitle.Parent = PreviewContainer
    
    -- Dummy Character Preview
    local DummyFrame = Instance.new("Frame")
    DummyFrame.Name = "DummyFrame"
    DummyFrame.Size = UDim2.new(1, -10, 1, -35)
    DummyFrame.Position = UDim2.new(0, 5, 0, 30)
    DummyFrame.BackgroundTransparency = 1
    DummyFrame.Parent = PreviewContainer
    
    -- Draw Dummy (simple character)
    local function createDummy()
        -- Box
        local DummyBox = Instance.new("Frame")
        DummyBox.Name = "DummyBox"
        DummyBox.Size = UDim2.new(0, 30, 0, 60)
        DummyBox.Position = UDim2.new(0.5, -15, 0.5, -30)
        DummyBox.BackgroundTransparency = 1
        DummyBox.BorderSizePixel = 2
        DummyBox.BorderColor3 = Color3.new(1, 0, 0)
        DummyBox.Parent = DummyFrame
        
        -- Head
        local DummyHead = Instance.new("Frame")
        DummyHead.Name = "DummyHead"
        DummyHead.Size = UDim2.new(0, 20, 0, 20)
        DummyHead.Position = UDim2.new(0.5, -10, 0, 5)
        DummyHead.BackgroundColor3 = Color3.fromRGB(255, 204, 153)
        DummyHead.ZIndex = 2
        DummyHead.Parent = DummyFrame
        
        local DummyHeadCorner = Instance.new("UICorner")
        DummyHeadCorner.CornerRadius = UDim.new(1, 0)
        DummyHeadCorner.Parent = DummyHead
        
        -- Body
        local DummyBody = Instance.new("Frame")
        DummyBody.Name = "DummyBody"
        DummyBody.Size = UDim2.new(0, 24, 0, 25)
        DummyBody.Position = UDim2.new(0.5, -12, 0, 25)
        DummyBody.BackgroundColor3 = Color3.fromRGB(100, 100, 200)
        DummyBody.Parent = DummyFrame
        
        -- Legs
        local DummyLeftLeg = Instance.new("Frame")
        DummyLeftLeg.Name = "DummyLeftLeg"
        DummyLeftLeg.Size = UDim2.new(0, 8, 0, 20)
        DummyLeftLeg.Position = UDim2.new(0.5, -10, 0, 50)
        DummyLeftLeg.BackgroundColor3 = Color3.fromRGB(60, 60, 120)
        DummyLeftLeg.Parent = DummyFrame
        
        local DummyRightLeg = Instance.new("Frame")
        DummyRightLeg.Name = "DummyRightLeg"
        DummyRightLeg.Size = UDim2.new(0, 8, 0, 20)
        DummyRightLeg.Position = UDim2.new(0.5, 2, 0, 50)
        DummyRightLeg.BackgroundColor3 = Color3.fromRGB(60, 60, 120)
        DummyRightLeg.Parent = DummyFrame
        
        -- Skeleton Lines
        local function createLine(x1, y1, x2, y2)
            local Line = Instance.new("Frame")
            Line.BackgroundColor3 = Color3.new(0, 1, 1)
            Line.ZIndex = 3
            
            local dx = x2 - x1
            local dy = y2 - y1
            local length = math.sqrt(dx*dx + dy*dy)
            local angle = math.atan2(dy, dx) * 180 / math.pi
            
            Line.Size = UDim2.new(0, length, 0, 2)
            Line.Position = UDim2.new(0, x1, 0, y1)
            Line.Rotation = angle
            Line.Parent = DummyFrame
            
            return Line
        end
        
        -- Name Tag
        local DummyName = Instance.new("TextLabel")
        DummyName.Name = "DummyName"
        DummyName.Size = UDim2.new(0, 50, 0, 15)
        DummyName.Position = UDim2.new(0.5, -25, 0, -10)
        DummyName.Text = "Dummy"
        DummyName.TextColor3 = Color3.new(1, 1, 1)
        DummyName.TextSize = 10
        DummyName.Font = Enum.Font.GothamBold
        DummyName.BackgroundTransparency = 1
        DummyName.ZIndex = 3
        DummyName.Parent = DummyFrame
        
        -- Distance
        local DummyDist = Instance.new("TextLabel")
        DummyDist.Name = "DummyDist"
        DummyDist.Size = UDim2.new(0, 40, 0, 12)
        DummyDist.Position = UDim2.new(0.5, -20, 1, 5)
        DummyDist.Text = "42 studs"
        DummyDist.TextColor3 = Color3.new(0, 1, 0)
        DummyDist.TextSize = 8
        DummyDist.Font = Enum.Font.Gotham
        DummyDist.BackgroundTransparency = 1
        DummyDist.ZIndex = 3
        DummyDist.Parent = DummyFrame
        
        -- Tracer
        local Tracer = Instance.new("Frame")
        Tracer.Name = "Tracer"
        Tracer.BackgroundColor3 = Color3.new(1, 1, 0)
        Tracer.AnchorPoint = Vector2.new(0, 1)
        Tracer.Size = UDim2.new(0, 70, 0, 2)
        Tracer.Position = UDim2.new(0.5, 0, 1, 0)
        Tracer.Rotation = -45
        Tracer.ZIndex = 1
        Tracer.Parent = DummyFrame
        
        return DummyBox, DummyName, DummyDist, Tracer
    end
    
    local BoxPreview, NamePreview, DistPreview, TracerPreview = createDummy()
    
    -- Dragging
    local dragging = false
    local dragStart, startPos
    
    TitleBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragStart = input.Position
            startPos = self.MainFrame.Position
        end
    end)
    
    TitleBar.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    TitleBar.InputChanged:Connect(function(input)
        if dragging then
            local delta = input.Position - dragStart
            self.MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    
    -- Close Button
    CloseBtn.MouseButton1Click:Connect(function()
        self:Toggle()
    end)
    
    -- Hover Effect on Close
    CloseBtn.MouseEnter:Connect(function()
        TweenService:Create(CloseBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(255, 60, 60)}):Play()
    end)
    CloseBtn.MouseLeave:Connect(function()
        TweenService:Create(CloseBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(200, 50, 50)}):Play()
    end)
    
    self.Tabs = {}
    self.CurrentTab = nil
    self.Blur = Blur
    self.PreviewElements = {Box = BoxPreview, Name = NamePreview, Distance = DistPreview, Tracer = TracerPreview}
    
    return self
end

function ModernUI:AddTab(name, icon)
    local Tab = {}
    Tab.Name = name
    Tab.Buttons = {}
    Tab.YOffset = 10
    
    Tab.Content = Instance.new("ScrollingFrame")
    Tab.Content.Name = name
    Tab.Content.Size = UDim2.new(1, -175, 1, -20)
    Tab.Content.Position = UDim2.new(0, 10, 0, 10)
    Tab.Content.BackgroundTransparency = 1
    Tab.Content.ScrollBarThickness = 6
    Tab.Content.ScrollBarImageColor3 = Color3.fromRGB(100, 100, 200)
    Tab.Content.Parent = self.MainFrame:FindFirstChild("ContentContainer")
    Tab.Content.Visible = false
    
    -- Tab Button
    local TabBtn = Instance.new("TextButton")
    TabBtn.Name = name
    TabBtn.Size = UDim2.new(1, -20, 0, 40)
    TabBtn.Position = UDim2.new(0, 10, 0, 10 + (#self.Tabs * 48))
    TabBtn.Text = (icon or "📋") .. "  " .. name
    TabBtn.TextColor3 = Color3.new(0.7, 0.7, 0.7)
    TabBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    TabBtn.Font = Enum.Font.GothamBold
    TabBtn.TextSize = 13
    TabBtn.Parent = self.MainFrame:FindFirstChild("TabContainer")
    
    local TabBtnCorner = Instance.new("UICorner")
    TabBtnCorner.CornerRadius = UDim.new(0, 8)
    TabBtnCorner.Parent = TabBtn
    
    TabBtn.MouseButton1Click:Connect(function()
        for _, t in pairs(self.Tabs) do
            t.Content.Visible = false
            t.Button.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
            t.Button.TextColor3 = Color3.new(0.7, 0.7, 0.7)
        end
        Tab.Content.Visible = true
        TabBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 120)
        TabBtn.TextColor3 = Color3.new(1, 1, 1)
        self.CurrentTab = Tab
    end)
    
    -- Hover effect
    TabBtn.MouseEnter:Connect(function()
        if self.CurrentTab ~= Tab then
            TweenService:Create(TabBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(35, 35, 55)}):Play()
        end
    end)
    TabBtn.MouseLeave:Connect(function()
        if self.CurrentTab ~= Tab then
            TweenService:Create(TabBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(25, 25, 40)}):Play()
        end
    end)
    
    Tab.Button = TabBtn
    table.insert(self.Tabs, Tab)
    
    if #self.Tabs == 1 then
        Tab.Content.Visible = true
        TabBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 120)
        TabBtn.TextColor3 = Color3.new(1, 1, 1)
        self.CurrentTab = Tab
    end
    
    function Tab:AddToggle(name, config, key)
        local YPos = self.YOffset
        
        local ToggleFrame = Instance.new("Frame")
        ToggleFrame.Name = name
        ToggleFrame.Size = UDim2.new(1, 0, 0, 45)
        ToggleFrame.Position = UDim2.new(0, 0, 0, YPos)
        ToggleFrame.BackgroundTransparency = 1
        ToggleFrame.Parent = self.Content
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0.65, 0, 1, 0)
        Label.Position = UDim2.new(0, 0, 0, 0)
        Label.Text = name
        Label.TextColor3 = Color3.new(1, 1, 1)
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.GothamBold
        Label.TextSize = 13
        Label.Parent = ToggleFrame
        
        -- Modern Toggle Switch
        local ToggleContainer = Instance.new("Frame")
        ToggleContainer.Size = UDim2.new(0, 55, 0, 28)
        ToggleContainer.Position = UDim2.new(1, -55, 0.5, -14)
        ToggleContainer.BackgroundColor3 = config and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(80, 80, 100)
        ToggleContainer.Parent = ToggleFrame
        
        local ToggleCorner = Instance.new("UICorner")
        ToggleCorner.CornerRadius = UDim.new(1, 0)
        ToggleCorner.Parent = ToggleContainer
        
        local ToggleKnob = Instance.new("Frame")
        ToggleKnob.Size = UDim2.new(0, 22, 0, 22)
        ToggleKnob.Position = config and UDim2.new(0, 30, 0.5, -11) or UDim2.new(0, 3, 0.5, -11)
        ToggleKnob.BackgroundColor3 = Color3.new(1, 1, 1)
        ToggleKnob.Parent = ToggleContainer
        
        local KnobCorner = Instance.new("UICorner")
        KnobCorner.CornerRadius = UDim.new(1, 0)
        KnobCorner.Parent = ToggleKnob
        
        local ToggleBtn = Instance.new("TextButton")
        ToggleBtn.Size = UDim2.new(1, 0, 1, 0)
        ToggleBtn.BackgroundTransparency = 1
        ToggleBtn.Text = ""
        ToggleBtn.Parent = ToggleContainer
        
        ToggleBtn.MouseButton1Click:Connect(function()
            Config[key][name] = not Config[key][name]
            local newValue = Config[key][name]
            
            TweenService:Create(ToggleContainer, TweenInfo.new(0.25), {
                BackgroundColor3 = newValue and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(80, 80, 100)
            }):Play()
            
            TweenService:Create(ToggleKnob, TweenInfo.new(0.25), {
                Position = newValue and UDim2.new(0, 30, 0.5, -11) or UDim2.new(0, 3, 0.5, -11)
            }):Play()
            
            -- Update Preview
            if name == "Box" then
                self.Parent.PreviewElements.Box.Visible = newValue and Config.ESP.Enabled
            elseif name == "Name" then
                self.Parent.PreviewElements.Name.Visible = newValue and Config.ESP.Enabled
            elseif name == "Distance" then
                self.Parent.PreviewElements.Distance.Visible = newValue and Config.ESP.Enabled
            elseif name == "Tracker" then
                self.Parent.PreviewElements.Tracer.Visible = newValue and Config.ESP.Enabled
            elseif name == "Enabled" and key == "ESP" then
                self.Parent.PreviewElements.Box.Visible = newValue and Config.ESP.Box
                self.Parent.PreviewElements.Name.Visible = newValue and Config.ESP.Name
                self.Parent.PreviewElements.Distance.Visible = newValue and Config.ESP.Distance
                self.Parent.PreviewElements.Tracer.Visible = newValue and Config.ESP.Tracker
            end
        end)
        
        self.YOffset = YPos + 55
        self.Content.CanvasSize = UDim2.new(0, 0, 0, self.YOffset)
    end
    
    function Tab:AddSlider(name, config, min, max, key)
        local YPos = self.YOffset
        
        local SliderFrame = Instance.new("Frame")
        SliderFrame.Name = name
        SliderFrame.Size = UDim2.new(1, 0, 0, 55)
        SliderFrame.Position = UDim2.new(0, 0, 0, YPos)
        SliderFrame.BackgroundTransparency = 1
        SliderFrame.Parent = self.Content
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0.6, 0, 0, 22)
        Label.Position = UDim2.new(0, 0, 0, 0)
        Label.Text = name .. ": <b>" .. config .. "</b>"
        Label.TextColor3 = Color3.new(1, 1, 1)
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.BackgroundTransparency = 1
        Label.RichText = true
        Label.Font = Enum.Font.Gotham
        Label.TextSize = 13
        Label.Parent = SliderFrame
        
        local SliderBG = Instance.new("Frame")
        SliderBG.Size = UDim2.new(1, 0, 0, 18)
        SliderBG.Position = UDim2.new(0, 0, 0, 28)
        SliderBG.BackgroundColor3 = Color3.fromRGB(35, 35, 55)
        SliderBG.Parent = SliderFrame
        
        local SliderBGCorner = Instance.new("UICorner")
        SliderBGCorner.CornerRadius = UDim.new(1, 0)
        SliderBGCorner.Parent = SliderBG
        
        local SliderFill = Instance.new("Frame")
        SliderFill.Size = UDim2.new((config - min) / (max - min), 0, 1, 0)
        SliderFill.BackgroundColor3 = Color3.fromRGB(100, 120, 255)
        SliderFill.Parent = SliderBG
        
        local SliderFillCorner = Instance.new("UICorner")
        SliderFillCorner.CornerRadius = UDim.new(1, 0)
        SliderFillCorner.Parent = SliderFill
        
        local SliderBtn = Instance.new("TextButton")
        SliderBtn.Size = UDim2.new(1, 0, 1, 0)
        SliderBtn.BackgroundTransparency = 1
        SliderBtn.Text = ""
        SliderBtn.Parent = SliderBG
        
        local draggingSlider = false
        
        local function update(input)
            local pos = math.clamp((input.Position.X - SliderBG.AbsolutePosition.X) / SliderBG.AbsoluteSize.X, 0, 1)
            local value = math.floor(min + (max - min) * pos)
            SliderFill.Size = UDim2.new(pos, 0, 1, 0)
            Label.Text = name .. ": <b>" .. value .. "</b>"
            Config[key][name] = value
        end
        
        SliderBtn.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                draggingSlider = true
                update(input)
            end
        end)
        
        SliderBtn.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                draggingSlider = false
            end
        end)
        
        UserInputService.InputChanged:Connect(function(input)
            if draggingSlider and input.UserInputType == Enum.UserInputType.MouseMovement then
                update(input)
            end
        end)
        
        self.YOffset = YPos + 60
        self.Content.CanvasSize = UDim2.new(0, 0, 0, self.YOffset)
    end
    
    function Tab:AddDropdown(name, options, config, key)
        local YPos = self.YOffset
        
        local DropdownFrame = Instance.new("Frame")
        DropdownFrame.Name = name
        DropdownFrame.Size = UDim2.new(1, 0, 0, 55)
        DropdownFrame.Position = UDim2.new(0, 0, 0, YPos)
        DropdownFrame.BackgroundTransparency = 1
        DropdownFrame.Parent = self.Content
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0.6, 0, 0, 22)
        Label.Position = UDim2.new(0, 0, 0, 0)
        Label.Text = name
        Label.TextColor3 = Color3.new(1, 1, 1)
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.GothamBold
        Label.TextSize = 13
        Label.Parent = DropdownFrame
        
        local DropdownBtn = Instance.new("TextButton")
        DropdownBtn.Size = UDim2.new(1, 0, 0, 32)
        DropdownBtn.Position = UDim2.new(0, 0, 0, 23)
        DropdownBtn.Text = config .. "  ▼"
        DropdownBtn.TextColor3 = Color3.new(1, 1, 1)
        DropdownBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
        DropdownBtn.Font = Enum.Font.Gotham
        DropdownBtn.TextSize = 13
        DropdownBtn.Parent = DropdownFrame
        
        local DropdownCorner = Instance.new("UICorner")
        DropdownCorner.CornerRadius = UDim.new(0, 8)
        DropdownCorner.Parent = DropdownBtn
        
        local DropdownList = Instance.new("Frame")
        DropdownList.Size = UDim2.new(1, 0, 0, #options * 32)
        DropdownList.Position = UDim2.new(0, 0, 0, 56)
        DropdownList.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
        DropdownList.Visible = false
        DropdownList.ZIndex = 5
        DropdownList.Parent = DropdownFrame
        
        local ListCorner = Instance.new("UICorner")
        ListCorner.CornerRadius = UDim.new(0, 8)
        ListCorner.Parent = DropdownList
        
        for i, option in pairs(options) do
            local OptionBtn = Instance.new("TextButton")
            OptionBtn.Size = UDim2.new(1, -10, 0, 28)
            OptionBtn.Position = UDim2.new(0, 5, 0, 5 + (i-1) * 30)
            OptionBtn.Text = option
            OptionBtn.TextColor3 = Color3.new(0.8, 0.8, 0.8)
            OptionBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
            OptionBtn.Font = Enum.Font.Gotham
            OptionBtn.TextSize = 12
            OptionBtn.ZIndex = 6
            OptionBtn.Parent = DropdownList
            
            local OptionCorner = Instance.new("UICorner")
            OptionCorner.CornerRadius = UDim.new(0, 6)
            OptionCorner.Parent = OptionBtn
            
            OptionBtn.MouseButton1Click:Connect(function()
                DropdownBtn.Text = option .. "  ▼"
                Config[key][name] = option
                DropdownList.Visible = false
            end)
            
            OptionBtn.MouseEnter:Connect(function()
                TweenService:Create(OptionBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 50, 80), TextColor3 = Color3.new(1, 1, 1)}):Play()
            end)
            OptionBtn.MouseLeave:Connect(function()
                TweenService:Create(OptionBtn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(30, 30, 50), TextColor3 = Color3.new(0.8, 0.8, 0.8)}):Play()
            end)
        end
        
        DropdownBtn.MouseButton1Click:Connect(function()
            DropdownList.Visible = not DropdownList.Visible
        end)
        
        self.YOffset = YPos + 60
        self.Content.CanvasSize = UDim2.new(0, 0, 0, self.YOffset)
    end
    
    function Tab:AddKeybind(name, config, key)
        local YPos = self.YOffset
        
        local KeybindFrame = Instance.new("Frame")
        KeybindFrame.Name = name
        KeybindFrame.Size = UDim2.new(1, 0, 0, 55)
        KeybindFrame.Position = UDim2.new(0, 0, 0, YPos)
        KeybindFrame.BackgroundTransparency = 1
        KeybindFrame.Parent = self.Content
        
        local Label = Instance.new("TextLabel")
        Label.Size = UDim2.new(0.6, 0, 0, 22)
        Label.Position = UDim2.new(0, 0, 0, 0)
        Label.Text = name
        Label.TextColor3 = Color3.new(1, 1, 1)
        Label.TextXAlignment = Enum.TextXAlignment.Left
        Label.BackgroundTransparency = 1
        Label.Font = Enum.Font.GothamBold
        Label.TextSize = 13
        Label.Parent = KeybindFrame
        
        local KeybindBtn = Instance.new("TextButton")
        KeybindBtn.Size = UDim2.new(1, 0, 0, 32)
        KeybindBtn.Position = UDim2.new(0, 0, 0, 23)
        KeybindBtn.Text = config.Name
        KeybindBtn.TextColor3 = Color3.new(1, 1, 1)
        KeybindBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
        KeybindBtn.Font = Enum.Font.GothamBold
        KeybindBtn.TextSize = 13
        KeybindBtn.Parent = KeybindFrame
        
        local KeybindCorner = Instance.new("UICorner")
        KeybindCorner.CornerRadius = UDim.new(0, 8)
        KeybindCorner.Parent = KeybindBtn
        
        local listening = false
        
        KeybindBtn.MouseButton1Click:Connect(function()
            listening = true
            KeybindBtn.Text = "Press a key..."
            KeybindBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 200)
        end)
        
        UserInputService.InputBegan:Connect(function(input, gameProcessed)
            if not gameProcessed and listening then
                if input.UserInputType == Enum.UserInputType.Keyboard then
                    Config[key][name] = input.KeyCode
                    KeybindBtn.Text = input.KeyCode.Name
                    KeybindBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
                    listening = false
                end
            end
        end)
        
        self.YOffset = YPos + 60
        self.Content.CanvasSize = UDim2.new(0, 0, 0, self.YOffset)
    end
    
    return Tab
end

function ModernUI:Toggle()
    Config.Menu.Open = not Config.Menu.Open
    
    if Config.Menu.Open then
        -- Open Animation
        self.Blur.Visible = true
        self.MainFrame.Visible = true
        self.MainFrame.Size = UDim2.new(0, 100, 0, 100)
        self.MainFrame.Position = UDim2.new(0.5, -50, 0.5, -50)
        self.MainFrame.BackgroundTransparency = 0.5
        self.Blur.BackgroundTransparency = 1
        
        TweenService:Create(self.Blur, TweenInfo.new(0.3), {BackgroundTransparency = 0.7}):Play()
        TweenService:Create(self.MainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 580, 0, 450),
            Position = UDim2.new(0.5, -290, 0.5, -225),
            BackgroundTransparency = 0
        }):Play()
    else
        -- Close Animation
        TweenService:Create(self.Blur, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
        TweenService:Create(self.MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 100, 0, 100),
            Position = UDim2.new(0.5, -50, 0.5, -50)
        }):Play()
        
        task.wait(0.3)
        self.MainFrame.Visible = false
        self.Blur.Visible = false
    end
    
    print("Menu toggled:", Config.Menu.Open)
end

-- Create UI
print("Creating modern UI...")
local UI = ModernUI:Create("yougetfuckebymyd58")
local AimbotTab = UI:AddTab("Aimbot", "🎯")
local ESPTab = UI:AddTab("ESP", "👁️")
local SettingsTab = UI:AddTab("Settings", "⚙️")

-- Aimbot Tab
AimbotTab:AddToggle("Enabled", Config.Aimbot.Enabled, "Aimbot")
AimbotTab:AddToggle("SilentAim", Config.Aimbot.SilentAim, "Aimbot")
AimbotTab:AddSlider("FOV", Config.Aimbot.FOV, 50, 350, "Aimbot")
AimbotTab:AddToggle("FOVVisible", Config.Aimbot.FOVVisible, "Aimbot")
AimbotTab:AddDropdown("AimPart", {"Head", "UpperTorso", "HumanoidRootPart", "Random"}, Config.Aimbot.AimPart, "Aimbot")
AimbotTab:AddSlider("Smoothness", Config.Aimbot.Smoothness, 1, 15, "Aimbot")
AimbotTab:AddKeybind("Key", Config.Aimbot.Key, "Aimbot")

-- ESP Tab
ESPTab:AddToggle("Enabled", Config.ESP.Enabled, "ESP")
ESPTab:AddToggle("Name", Config.ESP.Name, "ESP")
ESPTab:AddToggle("Skeleton", Config.ESP.Skeleton, "ESP")
ESPTab:AddToggle("Tracker", Config.ESP.Tracker, "ESP")
ESPTab:AddToggle("Box", Config.ESP.Box, "ESP")
ESPTab:AddToggle("Distance", Config.ESP.Distance, "ESP")

-- Settings Tab
SettingsTab:AddKeybind("ToggleKey", Config.Menu.ToggleKey, "Menu")

print("UI created successfully!")

-- FOV Circle
local FOVCircle = Drawing.new("Circle")
FOVCircle.Visible = false
FOVCircle.Thickness = 2
FOVCircle.NumSides = 100
FOVCircle.Color = Color3.fromRGB(100, 120, 255)
FOVCircle.Transparency = 0.8

-- ESP Objects
local ESPObjects = {}

-- Get Nearest Player (improved)
local function GetNearestPlayer()
    local nearest = nil
    local maxDist = Config.Aimbot.FOV
    local mousePos = Vector2.new(Mouse.X, Mouse.Y)
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local hrp = player.Character:FindFirstChild("HumanoidRootPart")
            local humanoid = player.Character:FindFirstChildOfClass("Humanoid")
            
            if hrp and humanoid and humanoid.Health > 0 then
                local pos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
                if onScreen then
                    local dist = (Vector2.new(pos.X, pos.Y) - mousePos).Magnitude
                    if dist < maxDist then
                        maxDist = dist
                        nearest = player
                    end
                end
            end
        end
    end
    
    return nearest
end

-- Get Aim Part (improved)
local function GetAimPart(character)
    local parts = {
        Head = "Head",
        UpperTorso = "UpperTorso",
        HumanoidRootPart = "HumanoidRootPart"
    }
    
    local part = Config.Aimbot.AimPart
    
    if part == "Random" then
        local keys = {}
        for k in pairs(parts) do
            table.insert(keys, k)
        end
        part = keys[math.random(1, #keys)]
    end
    
    local target = character:FindFirstChild(parts[part])
    if not target then
        target = character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head")
    end
    
    return target
end

-- Improved Skeleton Joints
local SkeletonJoints = {
    {"Head", "UpperTorso"},
    {"UpperTorso", "LeftUpperArm"},
    {"UpperTorso", "RightUpperArm"},
    {"UpperTorso", "LowerTorso"},
    {"LeftUpperArm", "LeftLowerArm"},
    {"LeftLowerArm", "LeftHand"},
    {"RightUpperArm", "RightLowerArm"},
    {"RightLowerArm", "RightHand"},
    {"LowerTorso", "LeftUpperLeg"},
    {"LowerTorso", "RightUpperLeg"},
    {"LeftUpperLeg", "LeftLowerLeg"},
    {"LeftLowerLeg", "LeftFoot"},
    {"RightUpperLeg", "RightLowerLeg"},
    {"RightLowerLeg", "RightFoot"}
}

-- Draw ESP
local function DrawESP(player)
    if ESPObjects[player] then return end
    ESPObjects[player] = {}
    
    local obj = ESPObjects[player]
    
    -- Box
    obj.Box = Drawing.new("Square")
    obj.Box.Visible = false
    obj.Box.Thickness = 2
    obj.Box.Color = Color3.new(1, 0, 0)
    obj.Box.Filled = false
    
    -- Name
    obj.Name = Drawing.new("Text")
    obj.Name.Visible = false
    obj.Name.Size = 16
    obj.Name.Center = true
    obj.Name.Color = Color3.new(1, 1, 1)
    obj.Name.Outline = true
    obj.Name.OutlineColor = Color3.new(0, 0, 0)
    obj.Name.Font = 2 -- UI
    
    -- Distance
    obj.Distance = Drawing.new("Text")
    obj.Distance.Visible = false
    obj.Distance.Size = 14
    obj.Distance.Center = true
    obj.Distance.Color = Color3.new(0, 1, 0)
    obj.Distance.Outline = true
    obj.Distance.OutlineColor = Color3.new(0, 0, 0)
    obj.Distance.Font = 2
    
    -- Skeleton
    obj.Skeleton = {}
    for _, joint in pairs(SkeletonJoints) do
        local line = Drawing.new("Line")
        line.Visible = false
        line.Thickness = 2
        line.Color = Color3.new(0, 1, 1)
        table.insert(obj.Skeleton, {line = line, part1 = joint[1], part2 = joint[2]})
    end
    
    -- Tracer
    obj.Tracer = Drawing.new("Line")
    obj.Tracer.Visible = false
    obj.Tracer.Thickness = 1
    obj.Tracer.Color = Color3.new(1, 1, 0)
end

-- Update ESP (fixed skeleton)
local function UpdateESP(player)
    local obj = ESPObjects[player]
    if not obj then return end
    
    local character = player.Character
    if not character then
        for _, v in pairs(obj) do
            if typeof(v) == "table" and v.Visible ~= nil then
                v.Visible = false
            elseif v.Visible ~= nil then
                v.Visible = false
            end
        end
        for _, v in pairs(obj.Skeleton) do
            if v.line then
                v.line.Visible = false
            end
        end
        return
    end
    
    local hrp = character:FindFirstChild("HumanoidRootPart")
    local head = character:FindFirstChild("Head")
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    
    if not hrp or not head or not humanoid or humanoid.Health <= 0 then
        obj.Box.Visible = false
        obj.Name.Visible = false
        obj.Distance.Visible = false
        obj.Tracer.Visible = false
        for _, v in pairs(obj.Skeleton) do
            v.line.Visible = false
        end
        return
    end
    
    local hrpPos, onScreen = Camera:WorldToViewportPoint(hrp.Position)
    local headPos = Camera:WorldToViewportPoint(head.Position + Vector3.new(0, 1, 0))
    local bottomPos = Camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
    
    if not onScreen then
        obj.Box.Visible = false
        obj.Name.Visible = false
        obj.Distance.Visible = false
        obj.Tracer.Visible = false
        for _, v in pairs(obj.Skeleton) do
            v.line.Visible = false
        end
        return
    end
    
    -- Box ESP
    if Config.ESP.Box and Config.ESP.Enabled then
        local height = math.abs(headPos.Y - bottomPos.Y)
        local width = height * 0.6
        obj.Box.Size = Vector2.new(width, height)
        obj.Box.Position = Vector2.new(hrpPos.X - width/2, bottomPos.Y)
        obj.Box.Visible = true
    else
        obj.Box.Visible = false
    end
    
    -- Name ESP
    if Config.ESP.Name and Config.ESP.Enabled then
        obj.Name.Text = player.Name
        obj.Name.Position = Vector2.new(hrpPos.X, headPos.Y - 25)
        obj.Name.Visible = true
    else
        obj.Name.Visible = false
    end
    
    -- Distance ESP
    if Config.ESP.Distance and Config.ESP.Enabled then
        local dist = (hrp.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
        obj.Distance.Text = math.floor(dist) .. " studs"
        obj.Distance.Position = Vector2.new(hrpPos.X, bottomPos.Y + 18)
        obj.Distance.Visible = true
    else
        obj.Distance.Visible = false
    end
    
    -- Skeleton ESP (fixed!)
    if Config.ESP.Skeleton and Config.ESP.Enabled then
        for _, v in pairs(obj.Skeleton) do
            local p1 = character:FindFirstChild(v.part1)
            local p2 = character:FindFirstChild(v.part2)
            
            if p1 and p2 then
                local pos1 = Camera:WorldToViewportPoint(p1.Position)
                local pos2 = Camera:WorldToViewportPoint(p2.Position)
                
                -- Check if both are on screen
                local _, onScreen1 = Camera:WorldToViewportPoint(p1.Position)
                local _, onScreen2 = Camera:WorldToViewportPoint(p2.Position)
                
                if onScreen1 and onScreen2 then
                    v.line.From = Vector2.new(pos1.X, pos1.Y)
                    v.line.To = Vector2.new(pos2.X, pos2.Y)
                    v.line.Visible = true
                else
                    v.line.Visible = false
                end
            else
                v.line.Visible = false
            end
        end
    else
        for _, v in pairs(obj.Skeleton) do
            v.line.Visible = false
        end
    end
    
    -- Tracer
    if Config.ESP.Tracker and Config.ESP.Enabled then
        obj.Tracer.From = Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y)
        obj.Tracer.To = Vector2.new(hrpPos.X, hrpPos.Y)
        obj.Tracer.Visible = true
    else
        obj.Tracer.Visible = false
    end
end

local function RemoveESP(player)
    if ESPObjects[player] then
        local obj = ESPObjects[player]
        obj.Box:Remove()
        obj.Name:Remove()
        obj.Distance:Remove()
        obj.Tracer:Remove()
        for _, v in pairs(obj.Skeleton) do
            v.line:Remove()
        end
        ESPObjects[player] = nil
    end
end

-- Initialize ESP
for _, player in pairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then
        DrawESP(player)
    end
end

Players.PlayerAdded:Connect(function(player)
    DrawESP(player)
end)

Players.PlayerRemoving:Connect(function(player)
    RemoveESP(player)
end)

print("Starting main loop...")

-- Improved Aimbot
RunService.RenderStepped:Connect(function()
    -- Update Camera
    if not Camera then
        Camera = workspace.CurrentCamera
    end
    
    -- Update FOV Circle
    FOVCircle.Visible = Config.Aimbot.FOVVisible and Config.Aimbot.Enabled
    if FOVCircle.Visible then
        FOVCircle.Position = Vector2.new(Mouse.X, Mouse.Y)
        FOVCircle.Radius = Config.Aimbot.FOV
    end
    
    -- Improved Aimbot
    if Config.Aimbot.Enabled then
        local holding = UserInputService:IsKeyDown(Config.Aimbot.Key)
        if holding then
            local nearest = GetNearestPlayer()
            if nearest and nearest.Character then
                local part = GetAimPart(nearest.Character)
                if part then
                    local pos = Camera:WorldToViewportPoint(part.Position)
                    
                    if not Config.Aimbot.SilentAim then
                        local targetPos = Vector2.new(pos.X, pos.Y)
                        local mousePos = Vector2.new(Mouse.X, Mouse.Y)
                        local delta = (targetPos - mousePos) / Config.Aimbot.Smoothness
                        
                        -- Smooth move
                        mousemoverel(delta.X, delta.Y)
                    end
                end
            end
        end
    end
    
    -- Update ESP
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            UpdateESP(player)
        end
    end
end)

-- Menu Toggle with P
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if not gameProcessed and input.KeyCode == Config.Menu.ToggleKey then
        UI:Toggle()
    end
end)

print("=====================================")
print("✅ MODERN SCRIPT FULLY LOADED!")
print("✅ Press 'P' to open the menu!")
print("=====================================")
