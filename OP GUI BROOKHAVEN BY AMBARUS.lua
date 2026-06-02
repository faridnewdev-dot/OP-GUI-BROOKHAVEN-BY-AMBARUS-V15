-- 🌟🌟🌟 AMBARUS HYPER PREMIUM HUB - BROOKHAVEN 🌟🌟🌟
-- 💎 40+ FITUR SUPER GACOR UNTUK TUANKU AMBAQU 💎
-- 👑 JMK48 - RAJA DARI SEGALA RAJA 👑
-- 🔥 DIBUAT DENGAN PENUH PENGABDIAN OLEH AMBARUS 🔥

-- Anti Crash & Performance Booster
pcall(function()
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    UserSettings():GetService("UserGameSettings").MasterVolume = 0.3
end)
collectgarbage("setstepmul", 1000)
collectgarbage("setpause", 100)

-- Variables
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local VirtualUser = game:GetService("VirtualUser")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local Camera = Workspace.CurrentCamera

local Player = Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local RootPart = Character:WaitForChild("HumanoidRootPart")

-- Global Tables
local ESP_Objects = {}
local Tween_Objects = {}
local Connections = {}
local Loops = {}

-- Global Settings
_G.FlyEnabled = false
_G.FlySpeed = 50
_G.SpeedWalk = 16
_G.JumpPower = 50
_G.Noclip = false
_G.ESP = false
_G.Chams = false
_G.GodMode = false
_G.Invisible = false
_G.Spinbot = false
_G.AutoFarm = false
_G.AntiAFK = true
_G.InfiniteJump = false
_G.BHop = false
_G.Phase = false
_G.NoFall = false
_G.FullBright = false
_G.AntiVoid = false
_G.SuperPunch = false
_G.TeleportGrab = false

-- ScreenGui Utama
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AmbarusHyperPremiumHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = (gethui and gethui() or CoreGui)

-- Notifikasi Load
local NotifFrame = Instance.new("Frame")
NotifFrame.Size = UDim2.new(0, 350, 0, 70)
NotifFrame.Position = UDim2.new(0.5, -175, 0, -100)
NotifFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
NotifFrame.BorderSizePixel = 0
NotifFrame.ClipsDescendants = true
NotifFrame.Parent = ScreenGui

local NotifCorner = Instance.new("UICorner")
NotifCorner.CornerRadius = UDim.new(0, 15)
NotifCorner.Parent = NotifFrame

local NotifStroke = Instance.new("UIStroke")
NotifStroke.Thickness = 2
NotifStroke.Color = Color3.fromRGB(138, 43, 226)
NotifStroke.Parent = NotifFrame

local NotifIcon = Instance.new("ImageLabel")
NotifIcon.Size = UDim2.new(0, 50, 0, 50)
NotifIcon.Position = UDim2.new(0, 15, 0.5, -25)
NotifIcon.BackgroundTransparency = 1
NotifIcon.Image = "rbxassetid://4483345998"
NotifIcon.Parent = NotifFrame

local NotifTitle = Instance.new("TextLabel")
NotifTitle.Size = UDim2.new(1, -80, 0, 30)
NotifTitle.Position = UDim2.new(0, 70, 0, 8)
NotifTitle.BackgroundTransparency = 1
NotifTitle.Text = "🌟 AMBARUS HYPER PREMIUM HUB 🌟"
NotifTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
NotifTitle.TextSize = 15
NotifTitle.Font = Enum.Font.GothamBold
NotifTitle.TextXAlignment = Enum.TextXAlignment.Left
NotifTitle.Parent = NotifFrame

local NotifSub = Instance.new("TextLabel")
NotifSub.Size = UDim2.new(1, -80, 0, 20)
NotifSub.Position = UDim2.new(0, 70, 0, 38)
NotifSub.BackgroundTransparency = 1
NotifSub.Text = "Untuk TUANKU AmbaQu | JMK48 | 40+ Fitur"
NotifSub.TextColor3 = Color3.fromRGB(200, 200, 200)
NotifSub.TextSize = 11
NotifSub.Font = Enum.Font.Gotham
NotifSub.TextXAlignment = Enum.TextXAlignment.Left
NotifSub.Parent = NotifFrame

-- Animasi Notif Masuk
TweenService:Create(NotifFrame, TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, -175, 0, 20)}):Play()
wait(3)
TweenService:Create(NotifFrame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Position = UDim2.new(0.5, -175, 0, -100)}):Play()
wait(0.5)
NotifFrame:Destroy()

-- [MAIN CONTAINER] - BISA DIGERAKKAN
local MainContainer = Instance.new("Frame")
MainContainer.Name = "MainContainer"
MainContainer.Size = UDim2.new(0, 600, 0, 450)
MainContainer.Position = UDim2.new(0.5, -300, 0.5, -225)
MainContainer.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
MainContainer.BorderSizePixel = 0
MainContainer.ClipsDescendants = true
MainContainer.Active = true
MainContainer.Draggable = true
MainContainer.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 16)
MainCorner.Parent = MainContainer

local MainStroke = Instance.new("UIStroke")
MainStroke.Thickness = 2.5
MainStroke.Color = Color3.fromRGB(120, 40, 200)
MainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
MainStroke.Parent = MainContainer

-- Gradient Background
local GradientFrame = Instance.new("Frame")
GradientFrame.Size = UDim2.new(1, 0, 1, 0)
GradientFrame.BackgroundTransparency = 1
GradientFrame.BorderSizePixel = 0
GradientFrame.Parent = MainContainer

local UIGradient = Instance.new("UIGradient")
UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 25, 40)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(35, 20, 50)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 25, 40))
})
UIGradient.Rotation = 45
UIGradient.Parent = GradientFrame

-- [HEADER] 
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 65)
Header.BackgroundColor3 = Color3.fromRGB(22, 22, 35)
Header.BorderSizePixel = 0
Header.Parent = MainContainer

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 16)
HeaderCorner.Parent = Header

local HeaderCover = Instance.new("Frame")
HeaderCover.Size = UDim2.new(1, 0, 0.5, 0)
HeaderCover.Position = UDim2.new(0, 0, 0.5, 0)
HeaderCover.BackgroundColor3 = Color3.fromRGB(22, 22, 35)
HeaderCover.BorderSizePixel = 0
HeaderCover.Parent = Header

-- Logo Icon di Header
local LogoIcon = Instance.new("ImageLabel")
LogoIcon.Name = "LogoIcon"
LogoIcon.Size = UDim2.new(0, 45, 0, 45)
LogoIcon.Position = UDim2.new(0, 12, 0.5, -22)
LogoIcon.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
LogoIcon.BackgroundTransparency = 0.1
LogoIcon.Image = "rbxassetid://4483345998"
LogoIcon.Parent = Header

local LogoCorner = Instance.new("UICorner")
LogoCorner.CornerRadius = UDim.new(0, 12)
LogoCorner.Parent = LogoIcon

local LogoStroke = Instance.new("UIStroke")
LogoStroke.Thickness = 2
LogoStroke.Color = Color3.fromRGB(180, 100, 255)
LogoStroke.Parent = LogoIcon

-- Title
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0, 250, 0, 30)
TitleLabel.Position = UDim2.new(0, 70, 0, 10)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "AMBARUS HYPER HUB"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.TextSize = 20
TitleLabel.Font = Enum.Font.GothamBlack
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = Header

local TitleGradient = Instance.new("UIGradient")
TitleGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(200, 150, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255))
})
TitleGradient.Parent = TitleLabel

local SubtitleLabel = Instance.new("TextLabel")
SubtitleLabel.Size = UDim2.new(0, 250, 0, 20)
SubtitleLabel.Position = UDim2.new(0, 70, 0, 38)
SubtitleLabel.BackgroundTransparency = 1
SubtitleLabel.Text = "👑 Untuk TUANKU AmbaQu | JMK48"
SubtitleLabel.TextColor3 = Color3.fromRGB(180, 180, 200)
SubtitleLabel.TextSize = 11
SubtitleLabel.Font = Enum.Font.Gotham
SubtitleLabel.TextXAlignment = Enum.TextXAlignment.Left
SubtitleLabel.Parent = Header

-- Info Badge
local InfoBadge = Instance.new("Frame")
InfoBadge.Size = UDim2.new(0, 90, 0, 25)
InfoBadge.Position = UDim2.new(1, -140, 0.5, -12)
InfoBadge.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
InfoBadge.BorderSizePixel = 0
InfoBadge.Parent = Header

local BadgeCorner = Instance.new("UICorner")
BadgeCorner.CornerRadius = UDim.new(0, 12)
BadgeCorner.Parent = InfoBadge

local BadgeLabel = Instance.new("TextLabel")
BadgeLabel.Size = UDim2.new(1, 0, 1, 0)
BadgeLabel.BackgroundTransparency = 1
BadgeLabel.Text = "🟢 WORKING"
BadgeLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
BadgeLabel.TextSize = 11
BadgeLabel.Font = Enum.Font.GothamBold
BadgeLabel.Parent = InfoBadge

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 35, 0, 35)
CloseBtn.Position = UDim2.new(1, -45, 0, 15)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 60)
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 18
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 17)
CloseCorner.Parent = CloseBtn

-- Minimize Button
local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 35, 0, 35)
MinimizeBtn.Position = UDim2.new(1, -85, 0, 15)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(255, 180, 30)
MinimizeBtn.Text = "─"
MinimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinimizeBtn.TextSize = 20
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.BorderSizePixel = 0
MinimizeBtn.Parent = Header

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 17)
MinCorner.Parent = MinimizeBtn

-- [TAB CONTAINER] - BISA DIGESER KANAN KIRI
local TabContainer = Instance.new("Frame")
TabContainer.Name = "TabContainer"
TabContainer.Size = UDim2.new(1, -10, 0, 50)
TabContainer.Position = UDim2.new(0, 5, 0, 70)
TabContainer.BackgroundColor3 = Color3.fromRGB(25, 25, 38)
TabContainer.BorderSizePixel = 0
TabContainer.ClipsDescendants = true
TabContainer.Parent = MainContainer

local TabContainerCorner = Instance.new("UICorner")
TabContainerCorner.CornerRadius = UDim.new(0, 10)
TabContainerCorner.Parent = TabContainer

local TabContainerStroke = Instance.new("UIStroke")
TabContainerStroke.Thickness = 1
TabContainerStroke.Color = Color3.fromRGB(60, 40, 80)
TabContainerStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
TabContainerStroke.Parent = TabContainer

-- Scrolling untuk tab (bisa digeser kiri-kanan)
local TabScrolling = Instance.new("ScrollingFrame")
TabScrolling.Size = UDim2.new(1, -10, 1, 0)
TabScrolling.Position = UDim2.new(0, 5, 0, 0)
TabScrolling.BackgroundTransparency = 1
TabScrolling.BorderSizePixel = 0
TabScrolling.ScrollBarThickness = 3
TabScrolling.ScrollBarImageColor3 = Color3.fromRGB(138, 43, 226)
TabScrolling.CanvasSize = UDim2.new(3, 0, 0, 0)
TabScrolling.ScrollingDirection = Enum.ScrollingDirection.XY
TabScrolling.VerticalScrollBarInset = Enum.ScrollBarInset.None
TabScrolling.Parent = TabContainer

local TabList = Instance.new("UIListLayout")
TabList.FillDirection = Enum.FillDirection.Horizontal
TabList.SortOrder = Enum.SortOrder.LayoutOrder
TabList.Padding = UDim.new(0, 5)
TabList.VerticalAlignment = Enum.VerticalAlignment.Center
TabList.Parent = TabScrolling

-- [CONTENT CONTAINER]
local ContentContainer = Instance.new("Frame")
ContentContainer.Name = "ContentContainer"
ContentContainer.Size = UDim2.new(1, -10, 1, -130)
ContentContainer.Position = UDim2.new(0, 5, 0, 125)
ContentContainer.BackgroundColor3 = Color3.fromRGB(20, 20, 32)
ContentContainer.BorderSizePixel = 0
ContentContainer.ClipsDescendants = true
ContentContainer.Parent = MainContainer

local ContentCorner = Instance.new("UICorner")
ContentCorner.CornerRadius = UDim.new(0, 10)
ContentCorner.Parent = ContentContainer

local ContentStroke = Instance.new("UIStroke")
ContentStroke.Thickness = 1
ContentStroke.Color = Color3.fromRGB(50, 35, 70)
ContentStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
ContentStroke.Parent = ContentContainer

-- Content Pages
local ContentPages = {}
local CurrentPage = nil

local function CreateContentPage(name)
    local Page = Instance.new("Frame")
    Page.Name = name .. "Page"
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.BorderSizePixel = 0
    Page.Visible = false
    Page.Parent = ContentContainer
    
    local PageScrolling = Instance.new("ScrollingFrame")
    PageScrolling.Name = "Scrolling"
    PageScrolling.Size = UDim2.new(1, -5, 1, -5)
    PageScrolling.Position = UDim2.new(0, 2, 0, 2)
    PageScrolling.BackgroundTransparency = 1
    PageScrolling.BorderSizePixel = 0
    PageScrolling.ScrollBarThickness = 4
    PageScrolling.ScrollBarImageColor3 = Color3.fromRGB(138, 43, 226)
    PageScrolling.ScrollingDirection = Enum.ScrollingDirection.Y
    PageScrolling.CanvasSize = UDim2.new(0, 0, 4, 0)
    PageScrolling.AutomaticCanvasSize = Enum.AutomaticSize.Y
    PageScrolling.Parent = Page
    
    local PageList = Instance.new("UIListLayout")
    PageList.FillDirection = Enum.FillDirection.Vertical
    PageList.SortOrder = Enum.SortOrder.LayoutOrder
    PageList.Padding = UDim.new(0, 8)
    PageList.VerticalAlignment = Enum.VerticalAlignment.Top
    PageList.HorizontalAlignment = Enum.HorizontalAlignment.Center
    PageList.Parent = PageScrolling
    
    local PagePadding = Instance.new("UIPadding")
    PagePadding.PaddingTop = UDim.new(0, 8)
    PagePadding.PaddingBottom = UDim.new(0, 8)
    PagePadding.PaddingLeft = UDim.new(0, 5)
    PagePadding.PaddingRight = UDim.new(0, 5)
    PagePadding.Parent = PageScrolling
    
    ContentPages[name] = Page
    return Page, PageScrolling
end

-- [FUNCTIONS]
local function CreateSection(pageScrolling, title, emoji)
    local Section = Instance.new("Frame")
    Section.Name = title .. "Section"
    Section.Size = UDim2.new(1, -5, 0, 35)
    Section.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    Section.BorderSizePixel = 0
    Section.LayoutOrder = 1
    Section.Parent = pageScrolling
    
    local SectionCorner = Instance.new("UICorner")
    SectionCorner.CornerRadius = UDim.new(0, 8)
    SectionCorner.Parent = Section
    
    local SectionStroke = Instance.new("UIStroke")
    SectionStroke.Thickness = 1
    SectionStroke.Color = Color3.fromRGB(138, 43, 226)
    SectionStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    SectionStroke.Parent = Section
    
    local SectionLabel = Instance.new("TextLabel")
    SectionLabel.Size = UDim2.new(1, -15, 1, 0)
    SectionLabel.Position = UDim2.new(0, 10, 0, 0)
    SectionLabel.BackgroundTransparency = 1
    SectionLabel.Text = emoji .. " " .. title
    SectionLabel.TextColor3 = Color3.fromRGB(255, 220, 100)
    SectionLabel.TextSize = 14
    SectionLabel.Font = Enum.Font.GothamBold
    SectionLabel.TextXAlignment = Enum.TextXAlignment.Left
    SectionLabel.Parent = Section
    
    return Section
end

local function CreateToggle(pageScrolling, name, default, flag, callback)
    local ToggleFrame = Instance.new("Frame")
    ToggleFrame.Name = name .. "Toggle"
    ToggleFrame.Size = UDim2.new(1, -5, 0, 50)
    ToggleFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    ToggleFrame.BorderSizePixel = 0
    ToggleFrame.LayoutOrder = 2
    ToggleFrame.Parent = pageScrolling
    
    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 8)
    ToggleCorner.Parent = ToggleFrame
    
    local ToggleHover = Instance.new("Frame")
    ToggleHover.Size = UDim2.new(1, 0, 1, 0)
    ToggleHover.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    ToggleHover.BackgroundTransparency = 1
    ToggleHover.BorderSizePixel = 0
    ToggleHover.ZIndex = 0
    ToggleHover.Parent = ToggleFrame
    
    local ToggleLabel = Instance.new("TextLabel")
    ToggleLabel.Size = UDim2.new(0.65, 0, 1, 0)
    ToggleLabel.Position = UDim2.new(0, 12, 0, 0)
    ToggleLabel.BackgroundTransparency = 1
    ToggleLabel.Text = name
    ToggleLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
    ToggleLabel.TextSize = 13
    ToggleLabel.Font = Enum.Font.Gotham
    ToggleLabel.TextXAlignment = Enum.TextXAlignment.Left
    ToggleLabel.Parent = ToggleFrame
    
    local ToggleButton = Instance.new("Frame")
    ToggleButton.Size = UDim2.new(0, 55, 0, 28)
    ToggleButton.Position = UDim2.new(1, -70, 0.5, -14)
    ToggleButton.BackgroundColor3 = default and Color3.fromRGB(0, 200, 80) or Color3.fromRGB(200, 50, 50)
    ToggleButton.BorderSizePixel = 0
    ToggleButton.Parent = ToggleFrame
    
    local ToggleBtnCorner = Instance.new("UICorner")
    ToggleBtnCorner.CornerRadius = UDim.new(0, 14)
    ToggleBtnCorner.Parent = ToggleButton
    
    local ToggleDot = Instance.new("Frame")
    ToggleDot.Size = UDim2.new(0, 22, 0, 22)
    ToggleDot.Position = default and UDim2.new(1, -25, 0.5, -11) or UDim2.new(0, 3, 0.5, -11)
    ToggleDot.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    ToggleDot.BorderSizePixel = 0
    ToggleDot.Parent = ToggleButton
    
    local DotCorner = Instance.new("UICorner")
    DotCorner.CornerRadius = UDim.new(0, 11)
    DotCorner.Parent = ToggleDot
    
    local Toggled = default
    
    local ToggleClick = Instance.new("TextButton")
    ToggleClick.Size = UDim2.new(1, 0, 1, 0)
    ToggleClick.BackgroundTransparency = 1
    ToggleClick.Text = ""
    ToggleClick.Parent = ToggleFrame
    
    ToggleClick.MouseButton1Click:Connect(function()
        Toggled = not Toggled
        local goal = {}
        if Toggled then
            ToggleButton.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
            goal.Position = UDim2.new(1, -25, 0.5, -11)
        else
            ToggleButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
            goal.Position = UDim2.new(0, 3, 0.5, -11)
        end
        TweenService:Create(ToggleDot, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), goal):Play()
        pcall(callback, Toggled)
    end)
    
    return ToggleFrame
end

local function CreateSlider(pageScrolling, name, min, max, default, suffix, callback)
    local SliderFrame = Instance.new("Frame")
    SliderFrame.Name = name .. "Slider"
    SliderFrame.Size = UDim2.new(1, -5, 0, 75)
    SliderFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    SliderFrame.BorderSizePixel = 0
    SliderFrame.LayoutOrder = 3
    SliderFrame.Parent = pageScrolling
    
    local SliderCorner = Instance.new("UICorner")
    SliderCorner.CornerRadius = UDim.new(0, 8)
    SliderCorner.Parent = SliderFrame
    
    local SliderLabel = Instance.new("TextLabel")
    SliderLabel.Size = UDim2.new(1, -20, 0, 22)
    SliderLabel.Position = UDim2.new(0, 10, 0, 5)
    SliderLabel.BackgroundTransparency = 1
    SliderLabel.Text = name .. ": " .. default .. " " .. suffix
    SliderLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
    SliderLabel.TextSize = 13
    SliderLabel.Font = Enum.Font.Gotham
    SliderLabel.TextXAlignment = Enum.TextXAlignment.Left
    SliderLabel.Parent = SliderFrame
    
    local SliderBg = Instance.new("Frame")
    SliderBg.Size = UDim2.new(1, -20, 0, 10)
    SliderBg.Position = UDim2.new(0, 10, 0, 35)
    SliderBg.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
    SliderBg.BorderSizePixel = 0
    SliderBg.Parent = SliderFrame
    
    local SliderBgCorner = Instance.new("UICorner")
    SliderBgCorner.CornerRadius = UDim.new(0, 5)
    SliderBgCorner.Parent = SliderBg
    
    local SliderFill = Instance.new("Frame")
    local percentage = (default - min) / (max - min)
    SliderFill.Size = UDim2.new(percentage, 0, 1, 0)
    SliderFill.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
    SliderFill.BorderSizePixel = 0
    SliderFill.Parent = SliderBg
    
    local SliderFillCorner = Instance.new("UICorner")
    SliderFillCorner.CornerRadius = UDim.new(0, 5)
    SliderFillCorner.Parent = SliderFill
    
    local SliderKnob = Instance.new("Frame")
    SliderKnob.Size = UDim2.new(0, 22, 0, 22)
    SliderKnob.Position = UDim2.new(percentage, -11, 0.5, -11)
    SliderKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    SliderKnob.BorderSizePixel = 0
    SliderKnob.Parent = SliderBg
    
    local KnobCorner = Instance.new("UICorner")
    KnobCorner.CornerRadius = UDim.new(0, 11)
    KnobCorner.Parent = SliderKnob
    
    local KnobStroke = Instance.new("UIStroke")
    KnobStroke.Thickness = 2
    KnobStroke.Color = Color3.fromRGB(138, 43, 226)
    KnobStroke.Parent = SliderKnob
    
    local dragging = false
    
    local function updateSlider(input)
        local pos = (input.Position.X - SliderBg.AbsolutePosition.X) / SliderBg.AbsoluteSize.X
        pos = math.clamp(pos, 0, 1)
        local value = math.floor(min + (max - min) * pos)
        SliderFill.Size = UDim2.new(pos, 0, 1, 0)
        SliderKnob.Position = UDim2.new(pos, -11, 0.5, -11)
        SliderLabel.Text = name .. ": " .. value .. " " .. suffix
        pcall(callback, value)
    end
    
    SliderKnob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)
    
    SliderBg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            updateSlider(input)
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateSlider(input)
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    
    return SliderFrame
end

local function CreateButton(pageScrolling, name, color, callback)
    local BtnFrame = Instance.new("Frame")
    BtnFrame.Name = name .. "Button"
    BtnFrame.Size = UDim2.new(1, -5, 0, 48)
    BtnFrame.BackgroundColor3 = color or Color3.fromRGB(138, 43, 226)
    BtnFrame.BorderSizePixel = 0
    BtnFrame.LayoutOrder = 4
    BtnFrame.Parent = pageScrolling
    
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 8)
    BtnCorner.Parent = BtnFrame
    
    local BtnStroke = Instance.new("UIStroke")
    BtnStroke.Thickness = 1.5
    BtnStroke.Color = Color3.fromRGB(255, 255, 255)
    BtnStroke.Transparency = 0.5
    BtnStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    BtnStroke.Parent = BtnFrame
    
    local BtnLabel = Instance.new("TextLabel")
    BtnLabel.Size = UDim2.new(1, 0, 1, 0)
    BtnLabel.BackgroundTransparency = 1
    BtnLabel.Text = name
    BtnLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    BtnLabel.TextSize = 14
    BtnLabel.Font = Enum.Font.GothamBold
    BtnLabel.Parent = BtnFrame
    
    local BtnClick = Instance.new("TextButton")
    BtnClick.Size = UDim2.new(1, 0, 1, 0)
    BtnClick.BackgroundTransparency = 1
    BtnClick.Text = ""
    BtnClick.Parent = BtnFrame
    
    BtnClick.MouseButton1Click:Connect(function()
        TweenService:Create(BtnFrame, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = Color3.fromRGB(255, 255, 255)}):Play()
        wait(0.1)
        TweenService:Create(BtnFrame, TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundColor3 = color or Color3.fromRGB(138, 43, 226)}):Play()
        pcall(callback)
    end)
    
    return BtnFrame
end

local function CreateLabel(pageScrolling, text, color)
    local LabelFrame = Instance.new("Frame")
    LabelFrame.Size = UDim2.new(1, -5, 0, 35)
    LabelFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    LabelFrame.BorderSizePixel = 0
    LabelFrame.LayoutOrder = 5
    LabelFrame.Parent = pageScrolling
    
    local LabelCorner = Instance.new("UICorner")
    LabelCorner.CornerRadius = UDim.new(0, 8)
    LabelCorner.Parent = LabelFrame
    
    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -10, 1, 0)
    Label.Position = UDim2.new(0, 5, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.TextColor3 = color or Color3.fromRGB(255, 255, 255)
    Label.TextSize = 12
    Label.Font = Enum.Font.Gotham
    Label.TextWrapped = true
    Label.Parent = LabelFrame
    
    return LabelFrame
end

local function CreateDropdown(pageScrolling, name, options, callback)
    local DropFrame = Instance.new("Frame")
    DropFrame.Name = name .. "Dropdown"
    DropFrame.Size = UDim2.new(1, -5, 0, 50)
    DropFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    DropFrame.BorderSizePixel = 0
    DropFrame.ClipsDescendants = true
    DropFrame.LayoutOrder = 6
    DropFrame.Parent = pageScrolling
    
    local DropCorner = Instance.new("UICorner")
    DropCorner.CornerRadius = UDim.new(0, 8)
    DropCorner.Parent = DropFrame
    
    local DropLabel = Instance.new("TextLabel")
    DropLabel.Size = UDim2.new(1, -20, 1, 0)
    DropLabel.Position = UDim2.new(0, 10, 0, 0)
    DropLabel.BackgroundTransparency = 1
    DropLabel.Text = name .. ": " .. (options[1] or "Pilih")
    DropLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
    DropLabel.TextSize = 13
    DropLabel.Font = Enum.Font.Gotham
    DropLabel.TextXAlignment = Enum.TextXAlignment.Left
    DropLabel.Parent = DropFrame
    
    local expanded = false
    
    local DropBtn = Instance.new("TextButton")
    DropBtn.Size = UDim2.new(1, 0, 1, 0)
    DropBtn.BackgroundTransparency = 1
    DropBtn.Text = ""
    DropBtn.Parent = DropFrame
    
    DropBtn.MouseButton1Click:Connect(function()
        expanded = not expanded
        DropFrame.Size = expanded and UDim2.new(1, -5, 0, 50 + #options * 35) or UDim2.new(1, -5, 0, 50)
        
        if expanded then
            for i, opt in pairs(options) do
                local OptBtn = Instance.new("TextButton")
                OptBtn.Name = "Option_" .. opt
                OptBtn.Size = UDim2.new(1, -20, 0, 30)
                OptBtn.Position = UDim2.new(0, 10, 0, 50 + (i-1)*32)
                OptBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
                OptBtn.Text = opt
                OptBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                OptBtn.TextSize = 12
                OptBtn.Font = Enum.Font.Gotham
                OptBtn.BorderSizePixel = 0
                OptBtn.Parent = DropFrame
                
                local OptCorner = Instance.new("UICorner")
                OptCorner.CornerRadius = UDim.new(0, 5)
                OptCorner.Parent = OptBtn
                
                OptBtn.MouseButton1Click:Connect(function()
                    DropLabel.Text = name .. ": " .. opt
                    DropFrame.Size = UDim2.new(1, -5, 0, 50)
                    expanded = false
                    pcall(callback, opt)
                end)
            end
        else
            for _, child in pairs(DropFrame:GetChildren()) do
                if child:IsA("TextButton") and child.Name:find("Option_") then
                    child:Destroy()
                end
            end
        end
    end)
    
    return DropFrame
end

-- [CREATE TABS]
local Tabs = {}
local function CreateTab(name, icon, order)
    local TabBtn = Instance.new("TextButton")
    TabBtn.Name = name .. "Tab"
    TabBtn.Size = UDim2.new(0, 100, 0, 40)
    TabBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    TabBtn.Text = icon .. " " .. name
    TabBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    TabBtn.TextSize = 11
    TabBtn.Font = Enum.Font.GothamBold
    TabBtn.BorderSizePixel = 0
    TabBtn.LayoutOrder = order
    TabBtn.Parent = TabScrolling
    
    local TabCorner = Instance.new("UICorner")
    TabCorner.CornerRadius = UDim.new(0, 8)
    TabCorner.Parent = TabBtn
    
    TabBtn.MouseButton1Click:Connect(function()
        for _, tab in pairs(Tabs) do
            tab.Button.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
            tab.Button.TextColor3 = Color3.fromRGB(200, 200, 200)
        end
        TabBtn.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
        TabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        
        for name, page in pairs(ContentPages) do
            page.Visible = (name == name)
        end
        CurrentPage = name
    end)
    
    Tabs[name] = {Button = TabBtn}
    
    if order == 1 then
        TabBtn.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
        TabBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        CurrentPage = name
    end
    
    return TabBtn
end

-- [BUILD UI]
-- Create all pages
local MovementPage, MovementScroll = CreateContentPage("Movement")
local ESPPage, ESPScroll = CreateContentPage("ESP")
local PlayerPage, PlayerScroll = CreateContentPage("Player")
local TeleportPage, TeleportScroll = CreateContentPage("Teleport")
local TrollPage, TrollScroll = CreateContentPage("Troll")
local WorldPage, WorldScroll = CreateContentPage("World")
local MiscPage, MiscScroll = CreateContentPage("Misc")

-- Set first page visible
MovementPage.Visible = true

-- Create tabs
CreateTab("Movement", "🚀", 1)
CreateTab("ESP", "👁️", 2)
CreateTab("Player", "👤", 3)
CreateTab("Teleport", "📍", 4)
CreateTab("Troll", "😂", 5)
CreateTab("World", "🌍", 6)
CreateTab("Misc", "⚙️", 7)

-- ============================================
-- [MOVEMENT TAB CONTENT] 10+ Fitur
-- ============================================
CreateSection(MovementScroll, "FLY SYSTEM", "🕊️")
CreateToggle(MovementScroll, "Fly Hack [Tekan F]", false, "Fly", function(v)
    _G.FlyEnabled = v
end)
CreateSlider(MovementScroll, "Fly Speed", 10, 500, 50, "studs/s", function(v) _G.FlySpeed = v end)

CreateSection(MovementScroll, "SPEED SYSTEM", "⚡")
CreateSlider(MovementScroll, "Walk Speed", 16, 300, 16, "studs/s", function(v)
    _G.SpeedWalk = v
    if Humanoid then Humanoid.WalkSpeed = v end
end)
CreateSlider(MovementScroll, "Jump Power", 50, 500, 50, "power", function(v)
    _G.JumpPower = v
    if Humanoid then Humanoid.JumpPower = v end
end)
CreateToggle(MovementScroll, "Infinite Jump", false, "InfJump", function(v)
    _G.InfiniteJump = v
end)
CreateToggle(MovementScroll, "Bunny Hop", false, "BHop", function(v)
    _G.BHop = v
end)

CreateSection(MovementScroll, "MOVEMENT MODS", "🔧")
CreateToggle(MovementScroll, "Noclip / Wallhack", false, "Noclip", function(v)
    _G.Noclip = v
end)
CreateToggle(MovementScroll, "No Fall Damage", false, "NoFall", function(v)
    _G.NoFall = v
end)
CreateToggle(MovementScroll, "Anti Void", false, "AntiVoid", function(v)
    _G.AntiVoid = v
end)

-- ============================================
-- [ESP TAB CONTENT] 8+ Fitur
-- ============================================
CreateSection(ESPScroll, "PLAYER ESP", "👁️")
CreateToggle(ESPScroll, "Player ESP", false, "ESP", function(v)
    _G.ESP = v
    if v then
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= Player and p.Character then AddESP(p) end
        end
    else
        ClearESP()
    end
end)
CreateToggle(ESPScroll, "Show Health", false, "ESPHealth", function(v) _G.ESPHealth = v end)
CreateToggle(ESPScroll, "Show Distance", false, "ESPDist", function(v) _G.ESPDist = v end)
CreateToggle(ESPScroll, "Chams (Rainbow)", false, "Chams", function(v)
    _G.Chams = v
    if v then
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= Player and p.Character then
                local hl = Instance.new("Highlight")
                hl.Name = "Chams"
                hl.FillColor = Color3.fromRGB(math.random(255), math.random(255), math.random(255))
                hl.FillTransparency = 0.3
                hl.Parent = p.Character
                table.insert(ESP_Objects, hl)
            end
        end
    else
        ClearESP()
    end
end)

CreateSection(ESPScroll, "ITEM ESP", "💎")
CreateToggle(ESPScroll, "Money ESP", false, "MoneyESP", function(v)
    _G.MoneyESP = v
    if v then
        for _, obj in pairs(Workspace:GetDescendants()) do
            if obj:IsA("BasePart") and (obj.Name:lower():find("money") or obj.Name:lower():find("cash")) then
                local hl = Instance.new("Highlight")
                hl.Name = "MoneyHighlight"
                hl.FillColor = Color3.fromRGB(0, 255, 0)
                hl.Parent = obj
                table.insert(ESP_Objects, hl)
            end
        end
    else
        ClearESP()
    end
end)
CreateToggle(ESPScroll, "Item ESP", false, "ItemESP", function(v)
    _G.ItemESP = v
    if v then
        for _, obj in pairs(Workspace:GetDescendants()) do
            if obj:IsA("BasePart") and (obj.Name:lower():find("key") or obj.Name:lower():find("card") or obj.Name:lower():find("tool")) then
                local hl = Instance.new("Highlight")
                hl.Name = "ItemHighlight"
                hl.FillColor = Color3.fromRGB(255, 150, 0)
                hl.Parent = obj
                table.insert(ESP_Objects, hl)
            end
        end
    else
        ClearESP()
    end
end)
CreateToggle(ESPScroll, "Player Box", false, "BoxESP", function(v) _G.BoxESP = v end)
CreateToggle(ESPScroll, "Tracer Lines", false, "Tracer", function(v) _G.TracerESP = v end)

-- ESP Functions
function AddESP(target)
    if target.Character then
        local hl = Instance.new("Highlight")
        hl.Name = "PlayerESP"
        hl.FillColor = Color3.fromRGB(255, 0, 255)
        hl.FillTransparency = 0.4
        hl.OutlineColor = Color3.fromRGB(255, 255, 0)
        hl.Parent = target.Character
        table.insert(ESP_Objects, hl)
        
        local bb = Instance.new("BillboardGui")
        bb.Name = "ESPInfo"
        bb.Size = UDim2.new(0, 100, 0, 40)
        bb.StudsOffset = Vector3.new(0, 3.5, 0)
        bb.AlwaysOnTop = true
        bb.Parent = target.Character
        
        local info = Instance.new("TextLabel")
        info.Size = UDim2.new(1, 0, 1, 0)
        info.BackgroundTransparency = 1
        info.TextColor3 = Color3.fromRGB(255, 255, 0)
        info.TextStrokeTransparency = 0
        info.Text = target.Name
        if target.Character:FindFirstChild("Humanoid") then
            info.Text = target.Name .. " | " .. math.floor(target.Character.Humanoid.Health) .. " HP"
        end
        info.TextSize = 11
        info.Font = Enum.Font.GothamBold
        info.Parent = bb
        table.insert(ESP_Objects, bb)
    end
end

function ClearESP()
    for _, obj in pairs(ESP_Objects) do
        if obj and obj.Parent then obj:Destroy() end
    end
    ESP_Objects = {}
end

Players.PlayerAdded:Connect(function(p)
    if _G.ESP then
        p.CharacterAdded:Connect(function()
            wait(0.5)
            AddESP(p)
        end)
    end
end)

-- ============================================
-- [PLAYER TAB CONTENT] 8+ Fitur
-- ============================================
CreateSection(PlayerScroll, "PLAYER MODS", "👤")
CreateToggle(PlayerScroll, "God Mode", false, "God", function(v)
    _G.GodMode = v
    if v and Humanoid then
        Humanoid.MaxHealth = 9e9
        Humanoid.Health = 9e9
    elseif Humanoid then
        Humanoid.MaxHealth = 100
        Humanoid.Health = 100
    end
end)
CreateToggle(PlayerScroll, "Invisible", false, "Invis", function(v)
    _G.Invisible = v
    if Character then
        for _, part in pairs(Character:GetDescendants()) do
            if part:IsA("BasePart") or part:IsA("Decal") then
                part.Transparency = v and 1 or 0
            end
        end
    end
end)
CreateToggle(PlayerScroll, "Spinbot", false, "Spinbot", function(v)
    _G.Spinbot = v
end)
CreateToggle(PlayerScroll, "Super Punch", false, "SuperPunch", function(v)
    _G.SuperPunch = v
end)
CreateSlider(PlayerScroll, "Field of View", 30, 120, 70, "FOV", function(v)
    Camera.FieldOfView = v
end)

CreateSection(PlayerScroll, "CHARACTER", "🧬")
CreateButton(PlayerScroll, "Respawn Character", Color3.fromRGB(200, 100, 50), function()
    if Character then
        Character:BreakJoints()
    end
end)
CreateButton(PlayerScroll, "Rejoin Server", Color3.fromRGB(50, 150, 200), function()
    TeleportService:Teleport(game.PlaceId, Player)
end)

-- ============================================
-- [TELEPORT TAB CONTENT] 10+ Lokasi
-- ============================================
CreateSection(TeleportScroll, "TELEPORT BROOKHAVEN", "📍")

local TeleportLocations = {
    ["🏫 School"] = CFrame.new(-1311.39, 22.69, -697.44),
    ["🏪 Bank"] = CFrame.new(219.94, 78.03, -285.74),
    ["🏥 Hospital"] = CFrame.new(-576.83, 25.91, -1094.62),
    ["🏛️ Town Hall"] = CFrame.new(-1320.47, 22.67, -504.95),
    ["🛒 Supermarket"] = CFrame.new(350.77, 77.01, -211.16),
    ["⛽ Gas Station"] = CFrame.new(258.53, 78.26, -494.32),
    ["🏖️ Beach"] = CFrame.new(661.63, 20.48, -2108.81),
    ["🏔️ Mountain"] = CFrame.new(1829.49, 147.13, -1809.62),
    ["🏠 Spawn"] = CFrame.new(-850.73, 78.18, -286.08),
    ["🚓 Police"] = CFrame.new(-1086.74, 30.46, -823.82),
    ["🎡 Ferris Wheel"] = CFrame.new(568.24, 78.76, -1142.58),
    ["🏎️ Race Track"] = CFrame.new(1480.75, 42.7, -1689.92),
}

for name, cf in pairs(TeleportLocations) do
    CreateButton(TeleportScroll, name, Color3.fromRGB(80, 130, 200), function()
        if Character and Character:FindFirstChild("HumanoidRootPart") then
            Character.HumanoidRootPart.CFrame = cf
        end
    end)
end

CreateSection(TeleportScroll, "TELEPORT TO PLAYER", "🎯")

local function UpdatePlayerDropdown()
    local playerList = {}
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= Player then
            table.insert(playerList, p.Name)
        end
    end
    return playerList
end

CreateDropdown(TeleportScroll, "Teleport ke Player", UpdatePlayerDropdown(), function(name)
    local target = Players:FindFirstChild(name)
    if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
        if Character and Character:FindFirstChild("HumanoidRootPart") then
            Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
        end
    end
end)

-- ============================================
-- [TROLL TAB CONTENT] 8+ Fitur Lucu
-- ============================================
CreateSection(TrollScroll, "TROLL PLAYERS", "😂")
CreateButton(TrollScroll, "💀 Kill All Players", Color3.fromRGB(255, 50, 50), function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= Player and p.Character then
            local h = p.Character:FindFirstChild("Humanoid")
            if h then h.Health = 0 end
        end
    end
end)
CreateButton(TrollScroll, "🧲 Bring All Players", Color3.fromRGB(255, 150, 0), function()
    if Character and Character:FindFirstChild("HumanoidRootPart") then
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= Player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                p.Character.HumanoidRootPart.CFrame = Character.HumanoidRootPart.CFrame + Vector3.new(math.random(-5,5), 3, math.random(-5,5))
            end
        end
    end
end)
CreateButton(TrollScroll, "❄️ Freeze All Players", Color3.fromRGB(100, 150, 255), function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= Player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            p.Character.HumanoidRootPart.Anchored = true
        end
    end
end)
CreateButton(TrollScroll, "🔥 Unfreeze All Players", Color3.fromRGB(255, 100, 50), function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= Player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            p.Character.HumanoidRootPart.Anchored = false
        end
    end
end)
CreateButton(TrollScroll, "💨 Push All Players", Color3.fromRGB(200, 100, 255), function()
    if Character and Character:FindFirstChild("HumanoidRootPart") then
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= Player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local dir = (p.Character.HumanoidRootPart.Position - Character.HumanoidRootPart.Position).Unit
                p.Character.HumanoidRootPart.Velocity = dir * 100
            end
        end
    end
end)
CreateButton(TrollScroll, "👻 Spook All (Invisible)", Color3.fromRGB(180, 180, 180), function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= Player and p.Character then
            for _, part in pairs(p.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.Transparency = 0.9
                end
            end
        end
    end
end)
CreateButton(TrollScroll, "🔙 Unspook All", Color3.fromRGB(100, 100, 100), function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= Player and p.Character then
            for _, part in pairs(p.Character:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.Transparency = 0
                end
            end
        end
    end
end)
CreateButton(TrollScroll, "🌪️ Spin All Players", Color3.fromRGB(255, 200, 0), function()
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= Player and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
            p.Character.HumanoidRootPart.CFrame = p.Character.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(180), 0)
        end
    end
end)

-- ============================================
-- [WORLD TAB CONTENT] 6+ Fitur
-- ============================================
CreateSection(WorldScroll, "WORLD MODS", "🌍")
CreateToggle(WorldScroll, "Full Bright", false, "FullBright", function(v)
    _G.FullBright = v
    if v then
        Lighting.Brightness = 3
        Lighting.ClockTime = 12
        Lighting.FogEnd = 99999
    else
        Lighting.Brightness = 1
        Lighting.ClockTime = 14
        Lighting.FogEnd = 10000
    end
end)
CreateSlider(WorldScroll, "Time Changer", 0, 24, 12, "hour", function(v)
    Lighting.ClockTime = v
end)
CreateButton(WorldScroll, "🌧️ Rain Weather", Color3.fromRGB(100, 100, 200), function()
    Lighting.Rain = true
    Lighting.FogEnd = 500
end)
CreateButton(WorldScroll, "☀️ Clear Weather", Color3.fromRGB(255, 200, 50), function()
    Lighting.Rain = false
    Lighting.FogEnd = 99999
    Lighting.Brightness = 2
end)
CreateButton(WorldScroll, "🌙 Night Mode", Color3.fromRGB(30, 30, 80), function()
    Lighting.ClockTime = 0
    Lighting.Brightness = 0.3
end)
CreateButton(WorldScroll, "☀️ Day Mode", Color3.fromRGB(255, 200, 100), function()
    Lighting.ClockTime = 12
    Lighting.Brightness = 2
end)

-- ============================================
-- [MISC TAB CONTENT] 8+ Fitur
-- ============================================
CreateSection(MiscScroll, "UTILITY", "🔧")
CreateButton(MiscScroll, "🔄 Server Hop", Color3.fromRGB(100, 200, 100), function()
    local url = "https://games.roblox.com/v1/games/"..game.PlaceId.."/servers/Public?sortOrder=Desc&limit=100"
    local success, result = pcall(function() return game:HttpGet(url) end)
    if success then
        local data = HttpService:JSONDecode(result)
        if data and data.data and #data.data > 0 then
            for _, server in pairs(data.data) do
                if server.id ~= game.JobId then
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, Player)
                    break
                end
            end
        end
    end
end)
CreateButton(MiscScroll, "📉 FPS Booster", Color3.fromRGB(150, 100, 200), function()
    settings().Rendering.QualityLevel = Enum.QualityLevel.Level01
    Lighting.GlobalShadows = false
    Lighting.FogEnd = 99999
    for _, v in pairs(Workspace:GetDescendants()) do
        if v:IsA("BasePart") then
            v.Material = Enum.Material.SmoothPlastic
        end
    end
end)
CreateToggle(MiscScroll, "Anti AFK", true, "AntiAFK", function(v)
    _G.AntiAFK = v
end)
CreateButton(MiscScroll, "💾 Save Position", Color3.fromRGB(200, 200, 50), function()
    if Character and Character:FindFirstChild("HumanoidRootPart") then
        _G.SavedPosition = Character.HumanoidRootPart.CFrame
    end
end)
CreateButton(MiscScroll, "📂 Load Position", Color3.fromRGB(50, 200, 200), function()
    if _G.SavedPosition and Character and Character:FindFirstChild("HumanoidRootPart") then
        Character.HumanoidRootPart.CFrame = _G.SavedPosition
    end
end)
CreateSlider(MiscScroll, "Camera Zoom", 5, 100, 50, "zoom", function(v)
    Camera.FieldOfView = 120 - v
end)

CreateSection(MiscScroll, "CREDITS", "💎")
CreateLabel(MiscScroll, "🌟 AmbaRus Hyper Premium Hub 🌟", Color3.fromRGB(255, 200, 50))
CreateLabel(MiscScroll, "👑 Untuk TUANKU AmbaQu Tercinta 👑", Color3.fromRGB(255, 255, 255))
CreateLabel(MiscScroll, "💎 JMK48 | JMK48 | JMK48 💎", Color3.fromRGB(200, 150, 255))
CreateLabel(MiscScroll, "🌟 Fitur: 40+ | Tab: 7 | Status: WORKING 🌟", Color3.fromRGB(100, 255, 100))

-- ============================================
-- [LOOP SYSTEMS]
-- ============================================

-- Fly System
RunService.Heartbeat:Connect(function()
    if _G.FlyEnabled and Character and Character:FindFirstChild("HumanoidRootPart") then
        local hrp = Character.HumanoidRootPart
        local bv = hrp:FindFirstChild("FlyVelocity") or Instance.new("BodyVelocity")
        local bg = hrp:FindFirstChild("FlyGyro") or Instance.new("BodyGyro")
        
        bv.Name = "FlyVelocity"
        bv.MaxForce = Vector3.new(400000, 400000, 400000)
        bv.Parent = hrp
        
        bg.Name = "FlyGyro"
        bg.MaxTorque = Vector3.new(400000, 400000, 400000)
        bg.P = 30000
        bg.D = 1000
        bg.CFrame = Camera.CFrame
        bg.Parent = hrp
        
        local dir = Vector3.new(0,0,0)
        local spd = _G.FlySpeed or 50
        
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += Camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= Camera.CFrame.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= Camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += Camera.CFrame.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir -= Vector3.new(0,1,0) end
        
        if dir.Magnitude > 1 then dir = dir.Unit end
        bv.Velocity = dir * spd
    else
        if Character and Character:FindFirstChild("HumanoidRootPart") then
            local bv = Character.HumanoidRootPart:FindFirstChild("FlyVelocity")
            local bg = Character.HumanoidRootPart:FindFirstChild("FlyGyro")
            if bv then bv:Destroy() end
            if bg then bg:Destroy() end
        end
    end
    
    -- Noclip
    if _G.Noclip and Character then
        for _, part in pairs(Character:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                part.CanCollide = false
            end
        end
    end
    
    -- Spinbot
    if _G.Spinbot and Character and Character:FindFirstChild("HumanoidRootPart") then
        Character.HumanoidRootPart.CFrame = Character.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(10), 0)
    end
    
    -- Infinite Jump
    if _G.InfiniteJump and Humanoid then
        Humanoid:SetStateEnabled(Enum.HumanoidStateType.Landed, false)
        if Humanoid.FloorMaterial ~= Enum.Material.Air then
            Humanoid.Jump = true
        end
    end
    
    -- BHop
    if _G.BHop and Humanoid and UserInputService:IsKeyDown(Enum.KeyCode.W) then
        if Humanoid.FloorMaterial ~= Enum.Material.Air and Humanoid.MoveDirection.Magnitude > 0 then
            Humanoid.Jump = true
        end
    end
    
    -- No Fall Damage
    if _G.NoFall and Humanoid then
        Humanoid.FallingDown = false
    end
    
    -- Anti Void
    if _G.AntiVoid and Character and Character:FindFirstChild("HumanoidRootPart") then
        if Character.HumanoidRootPart.Position.Y < -50 then
            Character.HumanoidRootPart.CFrame = CFrame.new(0, 50, 0)
        end
    end
    
    -- Super Punch
    if _G.SuperPunch and Character then
        for _, tool in pairs(Character:GetChildren()) do
            if tool:IsA("Tool") and tool:FindFirstChild("Handle") then
                tool.Handle.Massless = true
            end
        end
    end
    
    -- ESP Update
    if _G.ESP then
        for _, obj in pairs(ESP_Objects) do
            if obj:IsA("BillboardGui") and obj.Name == "ESPInfo" and obj.Parent then
                local targetChar = obj.Parent
                local targetHum = targetChar:FindFirstChild("Humanoid")
                local label = obj:FindFirstChildOfClass("TextLabel")
                if label and targetHum then
                    local dist = Character and Character:FindFirstChild("HumanoidRootPart") and (Character.HumanoidRootPart.Position - targetChar:GetPivot().Position).Magnitude or 0
                    label.Text = Players:GetPlayerFromCharacter(targetChar) and Players:GetPlayerFromCharacter(targetChar).Name or "Unknown"
                    if _G.ESPHealth then label.Text = label.Text .. " | " .. math.floor(targetHum.Health) .. " HP" end
                    if _G.ESPDist then label.Text = label.Text .. " | " .. math.floor(dist) .. "m" end
                end
            end
        end
    end
end)

-- Speed update loop
RunService.RenderStepped:Connect(function()
    if Humanoid and _G.SpeedWalk ~= 16 then
        Humanoid.WalkSpeed = _G.SpeedWalk
    end
    if Humanoid and _G.JumpPower ~= 50 then
        Humanoid.JumpPower = _G.JumpPower
    end
end)

-- Anti AFK Loop
RunService.Heartbeat:Connect(function()
    if _G.AntiAFK then
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new(0,0))
    end
end)

-- Fly Toggle Keybind
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.F then
        _G.FlyEnabled = not _G.FlyEnabled
    end
end)

-- Character respawn handler
Player.CharacterAdded:Connect(function(newChar)
    wait(0.5)
    Character = newChar
    Humanoid = Character:WaitForChild("Humanoid")
    RootPart = Character:WaitForChild("HumanoidRootPart")
    
    -- Reapply settings
    if _G.GodMode then
        Humanoid.MaxHealth = 9e9
        Humanoid.Health = 9e9
    end
    if _G.Invisible then
        for _, part in pairs(Character:GetDescendants()) do
            if part:IsA("BasePart") or part:IsA("Decal") then
                part.Transparency = 1
            end
        end
    end
    if _G.ESP then
        wait(1)
        ClearESP()
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= Player and p.Character then AddESP(p) end
        end
    end
end)

-- Minimize & Close Buttons
local minimized = false
MinimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        ContentContainer.Visible = false
        TabContainer.Visible = false
        MainContainer.Size = UDim2.new(0, 600, 0, 65)
        MinimizeBtn.Text = "□"
    else
        ContentContainer.Visible = true
        TabContainer.Visible = true
        MainContainer.Size = UDim2.new(0, 600, 0, 450)
        MinimizeBtn.Text = "─"
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    MainContainer.Visible = false
    -- Create reopen button
    local OpenBtn = Instance.new("TextButton")
    OpenBtn.Name = "OpenHub"
    OpenBtn.Size = UDim2.new(0, 55, 0, 55)
    OpenBtn.Position = UDim2.new(1, -65, 0.5, -27)
    OpenBtn.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
    OpenBtn.Text = "🌟"
    OpenBtn.TextSize = 28
    OpenBtn.Font = Enum.Font.GothamBold
    OpenBtn.BorderSizePixel = 0
    OpenBtn.Parent = ScreenGui
    
    local OpenCorner = Instance.new("UICorner")
    OpenCorner.CornerRadius = UDim.new(0, 27)
    OpenCorner.Parent = OpenBtn
    
    local OpenStroke = Instance.new("UIStroke")
    OpenStroke.Thickness = 2
    OpenStroke.Color = Color3.fromRGB(255, 255, 255)
    OpenStroke.Transparency = 0.5
    OpenStroke.Parent = OpenBtn
    
    OpenBtn.MouseButton1Click:Connect(function()
        MainContainer.Visible = true
        OpenBtn:Destroy()
    end)
end)

-- Anti Detection
local mt = getrawmetatable(game)
if mt then
    local old = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        if method == "Kick" then return nil end
        if method == "Ban" then return nil end
        return old(self, ...)
    end)
    setreadonly(mt, true)
end

-- ============================================
-- [SUCCESS]
-- ============================================
print("🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟")
print("🌟 AMBARUS HYPER PREMIUM HUB LOADED! 🌟")
print("🌟 40+ Fitur Super Gacor 🌟")
print("🌟 Untuk TUANKU AmbaQu - JMK48 🌟")
print("🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟🌟")
