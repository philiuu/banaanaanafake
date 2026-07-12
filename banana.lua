-- ============================================
-- BANANA CAT HUB - Blox Fruits GUI
-- ============================================

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- ============================================
-- GUI SETTINGS
-- ============================================
local UIConfig = {
    ["Border Color"] = Color3.fromRGB(255, 200, 0),
    ["Title Color"] = Color3.fromRGB(255, 200, 0),
    ["Text Color"] = Color3.fromRGB(230, 230, 230),
    ["Background Main"] = Color3.fromRGB(15, 15, 20),
    ["Background 1"] = Color3.fromRGB(28, 28, 35),
    ["Background 2"] = Color3.fromRGB(40, 40, 50),
    ["Highlight Color"] = Color3.fromRGB(255, 200, 0),
    ["Toggle Checked"] = Color3.fromRGB(255, 200, 0),
    ["Tween Speed"] = 0.25,
    ["Logo Image"] = "rbxassetid://136485684668174",
    ["Section Color"] = Color3.fromRGB(255, 200, 0),
}

-- ============================================
-- DRAG FUNCTION
-- ============================================
local function MakeDraggable(frame)
    local dragging = false
    local dragInput = nil
    local dragStart = nil
    local startPos = nil

    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
        end
    end)

    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
        
              local delta = input.Position - dragStart
            frame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- ============================================
-- CREATE SCREENGUI
-- ============================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BananaCatHub"
ScreenGui.Parent = LocalPlayer.PlayerGui
ScreenGui.ResetOnSpawn = false

-- ============================================
-- MAIN FRAME
-- ============================================
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.Size = UDim2.new(0, 680, 0, 470)
MainFrame.BackgroundColor3 = UIConfig.BackgroundMain
MainFrame.BackgroundTransparency = 0.15
MainFrame.ClipsDescendants = true
MakeDraggable(MainFrame)

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Thickness = 2
MainStroke.Color = UIConfig.Border Color
MainStroke.Transparency = 0.6
MainStroke.Parent = MainFrame

-- ============================================
-- TOP BAR
-- ============================================
local TopBar = Instance.new("Frame")
TopBar.Name = "TopBar"
TopBar.Parent = MainFrame
TopBar.Size = UDim2.new(1, 0, 0, 45)
TopBar.BackgroundColor3 = UIConfig.Background 1
TopBar.BackgroundTransparency = 0.3

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 10)
TopCorner.Parent = TopBar

-- Logo
local Logo = Instance.new("ImageLabel")
Logo.Name = "Logo"
Logo.Parent = TopBar
Logo.Size = UDim2.new(0, 32, 0, 32)
Logo.Position = UDim2.new(0, 10, 0.5, 0)
Logo.AnchorPoint = Vector2.new(0, 0.5)
Logo.BackgroundTransparency = 1
Logo.Image = UIConfig.Logo Image

-- Title
local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Parent = TopBar
Title.Size = UDim2.new(0, 200, 1, 0)
Title.Position = UDim2.new(0, 48, 0, 0)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.Text = "Banana Cat Hub"
Title.TextSize = 18
Title.TextColor3 = UIConfig.Title Color
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Subtitle
local SubTitle = Instance.new("TextLabel")
SubTitle.Name = "SubTitle"
SubTitle.Parent = TopBar
SubTitle.Size = UDim2.new(0, 150, 1, 0)
SubTitle.Position = UDim2.new(0, 210, 0, 0)
SubTitle.BackgroundTransparency = 1
SubTitle.Font = Enum.Font.Gotham
SubTitle.Text = "Blox Fruits"
SubTitle.TextSize = 14
SubTitle.TextColor3 = UIConfig.Text Color
SubTitle.TextXAlignment = Enum.TextXAlignment.Left      

-- Close Button
local CloseBtn = Instance.new("TextButton")
CloseBtn.Name = "CloseBtn"
CloseBtn.Parent = TopBar
CloseBtn.Size = UDim2.new(0, 30, 0, 30)
CloseBtn.Position = UDim2.new(1, -38, 0.5, 0)
CloseBtn.AnchorPoint = Vector2.new(0, 0.5)
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseBtn.BackgroundTransparency = 0.8
CloseBtn.Text = "✕"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 16
CloseBtn.Font = Enum.Font.GothamBold

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui.Enabled = false
end)

CloseBtn.MouseEnter:Connect(function()
    CloseBtn.BackgroundTransparency = 0.3
end)

CloseBtn.MouseLeave:Connect(function()
    CloseBtn.BackgroundTransparency = 0.8
end)

-- ============================================
-- BODY CONTAINER
-- ============================================
local Body = Instance.new("Frame")
Body.Name = "Body"
Body.Parent = MainFrame
Body.Size = UDim2.new(1, 0, 1, -45)
Body.Position = UDim2.new(0, 0, 0, 45)
Body.BackgroundTransparency = 1

-- ============================================
-- LEFT SIDEBAR (Tabs)
-- ============================================
local Sidebar = Instance.new("Frame")
Sidebar.Name = "Sidebar"
Sidebar.Parent = Body
Sidebar.Size = UDim2.new(0, 180, 1, -10)
Sidebar.Position = UDim2.new(0, 5, 0, 5)
Sidebar.BackgroundColor3 = UIConfig.Background 1
Sidebar.BackgroundTransparency = 0.2

local SidebarCorner = Instance.new("UICorner")
SidebarCorner.CornerRadius = UDim.new(0, 8)
SidebarCorner.Parent = Sidebar

-- Search Bar
local SearchFrame = Instance.new("Frame")
SearchFrame.Name = "SearchFrame"
SearchFrame.Parent = Sidebar
SearchFrame.Size = UDim2.new(1, -10, 0, 30)
SearchFrame.Position = UDim2.new(0, 5, 0, 5)
SearchFrame.BackgroundColor3 = UIConfig.Background 2
SearchFrame.BackgroundTransparency = 0.3

local SearchCorner = Instance.new("UICorner")
SearchCorner.CornerRadius = UDim.new(0, 6)
SearchCorner.Parent = SearchFrame

local SearchIcon = Instance.new("ImageLabel")
SearchIcon.Name = "SearchIcon"
SearchIcon.Parent = SearchFrame
SearchIcon.Size = UDim2.new(0, 16, 0, 16)
SearchIcon.Position = UDim2.new(0, 8, 0.5, 0)
SearchIcon.AnchorPoint = Vector2.new(0, 0.5)
SearchIcon.BackgroundTransparency = 1
SearchIcon.Image = "rbxassetid://8154282545"
SearchIcon.ImageColor3 = UIConfig.Text Color

local SearchBox = Instance.new("TextBox")
SearchBox.Name = "SearchBox"
SearchBox.Parent = SearchFrame
SearchBox.Size = UDim2.new(1, -30, 1, 0)
SearchBox.Position = UDim2.new(0, 30, 0, 0)
SearchBox.BackgroundTransparency = 1
SearchBox.Font = Enum.Font.Gotham
SearchBox.Text = ""
SearchBox.TextSize = 13
SearchBox.TextColor3 = UIConfig.Text Color
SearchBox.PlaceholderText = "Search section..."
SearchBox.PlaceholderColor3 = Color3.fromRGB(150, 150, 150)
SearchBox.TextXAlignment = Enum.TextXAlignment.Left

-- Tab List (Scrolling)
local TabList = Instance.new("ScrollingFrame")
TabList.Name = "TabList"
TabList.Parent = Sidebar
TabList.Size = UDim2.new(1, -10, 1, -45)
TabList.Position = UDim2.new(0, 5, 0, 40)
TabList.BackgroundTransparency = 1
TabList.BorderSizePixel = 0
TabList.ScrollBarThickness = 3
TabList.ScrollBarImageColor3 = UIConfig.Border Color

local TabLayout = Instance.new("UIListLayout")
TabLayout.Name = "TabLayout"
TabLayout.Parent = TabList
TabLayout.SortOrder = Enum.SortOrder.LayoutOrder
TabLayout.Padding = UDim.new(0, 3)

TabLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    TabList.CanvasSize = UDim2.new(0, 0, 0, TabLayout.AbsoluteContentSize.Y + 10)
end)

-- ============================================
-- TAB BUTTONS
-- ============================================
local TabData = {
    {Name = "Farming", Icon = "rbxassetid://1234567890"},
    {Name = "Stack Farming", Icon = "rbxassetid://1234567891"},
    {Name = "Farming Other", Icon = "rbxassetid://1234567892"},
    {Name = "Fruit and Raid", Icon = "rbxassetid://1234567893"},
    {Name = "Sea Event", Icon = "rbxassetid://1234567894"},
    {Name = "Upgrade Race", Icon = "rbxassetid://1234567895"},
    {Name = "Get and Upgrade Items", Icon = "rbxassetid://1234567896"},
}

local TabButtons = {}
local SelectedTab = nil

for i, data in ipairs(TabData) do
    local btn = Instance.new("TextButton")
    btn.Name = data.Name
    btn.Parent = TabList
    btn.Size = UDim2.new(1, 0, 0, 32)
    btn.BackgroundColor3 = UIConfig.Background 1
    btn.BackgroundTransparency = 0.5
    btn.Text = "   " .. data.Name
    btn.TextColor3 = UIConfig.Text Color
    btn.TextSize = 13
    btn.Font = Enum.Font.Gotham
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.LayoutOrder = i

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 6)
    btnCorner.Parent = btn

    -- Highlight line
    local line = Instance.new("Frame")
    line.Name = "Line"
    line.Parent = btn
    line.Size = UDim2.new(0, 3, 0, 20)
    line.Position = UDim2.new(0, 0, 0.5, 0)
    line.AnchorPoint = Vector2.new(0, 0.5)
    line.BackgroundColor3 = UIConfig.Highlight Color
    line.BackgroundTransparency = 1

    TabButtons[data.Name] = btn

    btn.MouseEnter:Connect(function()
        btn.BackgroundTransparency = 0.2
    end)

    btn.MouseLeave:Connect(function()
        if SelectedTab ~= data.Name then
            btn.BackgroundTransparency = 0.5
        end
    end)

    btn.MouseButton1Click:Connect(function()
        SelectTab(data.Name)
    end)
end

-- ============================================
-- TAB SELECTION FUNCTION
-- ============================================
function SelectTab(tabName)
    SelectedTab = tabName
    
    for name, btn in pairs(TabButtons) do
        btn.BackgroundTransparency = 0.5
        btn.TextColor3 = UIConfig.Text Color
        btn.Line.BackgroundTransparency = 1
    end
    
    if TabButtons[tabName] then
        TabButtons[tabName].BackgroundTransparency = 0.1
        TabButtons[tabName].TextColor3 = UIConfig.Highlight Color
        TabButtons[tabName].Line.BackgroundTransparency = 0
    end
    
    -- Show/Hide pages
    for _, page in pairs(PageFrames) do
        page.Visible = false
    end
    if PageFrames[tabName] then
        PageFrames[tabName].Visible = true
    end
end

-- ============================================
-- RIGHT CONTENT AREA
-- ============================================
local ContentArea = Instance.new("Frame")
ContentArea.Name = "ContentArea"
ContentArea.Parent = Body
ContentArea.Size = UDim2.new(1, -195, 1, -10)
ContentArea.Position = UDim2.new(0, 190, 0, 5)
ContentArea.BackgroundColor3 = UIConfig.Background 1
ContentArea.BackgroundTransparency = 0.15
ContentArea.ClipsDescendants = true

local ContentCorner = Instance.new("UICorner")
ContentCorner.CornerRadius = UDim.new(0, 8)
ContentCorner.Parent = ContentArea

-- ============================================
-- PAGE CONTAINER
-- ============================================
local PageContainer = Instance.new("Frame")
PageContainer.Name = "PageContainer"
PageContainer.Parent = ContentArea
PageContainer.Size = UDim2.new(1, -10, 1, -10)
PageContainer.Position = UDim2.new(0, 5, 0, 5)
PageContainer.BackgroundTransparency = 1
PageContainer.ClipsDescendants = true

-- Scrolling Frame for pages
local PageScroller = Instance.new("ScrollingFrame")
PageScroller.Name = "PageScroller"
PageScroller.Parent = PageContainer
PageScroller.Size = UDim2.new(1, 0, 1, 0)
PageScroller.BackgroundTransparency = 1
PageScroller.BorderSizePixel = 0
PageScroller.ScrollBarThickness = 4
PageScroller.ScrollBarImageColor3 = UIConfig.Border Color

local PageLayout = Instance.new("UIListLayout")
PageLayout.Name = "PageLayout"
PageLayout.Parent = PageScroller
PageLayout.SortOrder = Enum.SortOrder.LayoutOrder
PageLayout.Padding = UDim.new(0, 5)

PageLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    PageScroller.CanvasSize = UDim2.new(0, 0, 0, PageLayout.AbsoluteContentSize.Y + 10)
end)

-- ============================================
-- PAGE FRAMES STORAGE
-- ============================================
local PageFrames = {}

-- ============================================
-- CREATE PAGE FUNCTION
-- ============================================
function CreatePage(tabName, title)
    local page = Instance.new("Frame")
    page.Name = tabName .. "Page"
    page.Parent = PageScroller
    page.Size = UDim2.new(1, 0, 0, 0)
    page.BackgroundTransparency = 1
    page.AutomaticSize = Enum.AutomaticSize.Y
    page.Visible = false
    page.LayoutOrder = #PageFrames + 1
    
    -- Page Title
    local pageTitle = Instance.new("TextLabel")
    pageTitle.Name = "PageTitle"
    pageTitle.Parent = page
    pageTitle.Size = UDim2.new(1, 0, 0, 30)
    pageTitle.BackgroundTransparency = 1
    pageTitle.Font = Enum.Font.GothamBold
    pageTitle.Text = title
    pageTitle.TextSize = 16
    pageTitle.TextColor3 = UIConfig.Highlight Color
    pageTitle.TextXAlignment = Enum.TextXAlignment.Left
    
    -- Underline
    local underline = Instance.new("Frame")
    underline.Name = "Underline"
    underline.Parent = page
    underline.Size = UDim2.new(1, 0, 0, 2)
    underline.Position = UDim2.new(0, 0, 0, 35)
    underline.BackgroundColor3 = UIConfig.Highlight Color
    underline.BackgroundTransparency = 0.5
    
    -- Content container
    local content = Instance.new("Frame")
    content.Name = "Content"
    content.Parent = page
    content.Size = UDim2.new(1, 0, 0, 0)
    content.Position = UDim2.new(0, 0, 0, 42)
    content.BackgroundTransparency = 1
    content.AutomaticSize = Enum.AutomaticSize.Y
    
    local contentLayout = Instance.new("UIListLayout")
    contentLayout.Name = "ContentLayout"
    contentLayout.Parent = content
    contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
    contentLayout.Padding = UDim.new(0, 5)
    
    contentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        page.Size = UDim2.new(1, 0, 0, contentLayout.AbsoluteContentSize.Y + 50)
    end)
    
    PageFrames[tabName] = page
    return content
end

-- ============================================
-- CREATE TOGGLE FUNCTION
-- ============================================
function CreateToggle(parent, data)
    local title = data.Title or "Toggle"
    local desc = data.Description or ""
    local default = data.Default or false
    local callback = data.Callback or function() end
    
    local frame = Instance.new("Frame")
    frame.Name = title .. "Toggle"
    frame.Parent = parent
    frame.Size = UDim2.new(1, 0, 0, 0)
    frame.BackgroundTransparency = 1
    frame.AutomaticSize = Enum.AutomaticSize.Y
    frame.LayoutOrder = parent.ContentLayout and parent.ContentLayout.ChildCount + 1 or 0
    
    local bg = Instance.new("Frame")
    bg.Name = "BG"
    bg.Parent = frame
    bg.Size = UDim2.new(1, 0, 0, 0)
    bg.BackgroundColor3 = UIConfig.Background 2
    bg.BackgroundTransparency = 0.2
    bg.AutomaticSize = Enum.AutomaticSize.Y
    
    local bgCorner = Instance.new("UICorner")
    bgCorner.CornerRadius = UDim.new(0, 6)
    bgCorner.Parent = bg
    
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Name = "ToggleBtn"
    toggleBtn.Parent = bg
    toggleBtn.Size = UDim2.new(1, 0, 1, 0)
    toggleBtn.BackgroundTransparency = 1
    toggleBtn.Text = ""
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Name = "Title"
    titleLabel.Parent = bg
    titleLabel.Size = UDim2.new(1, -60, 0, 25)
    titleLabel.Position = UDim2.new(0, 10, 0, 5)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Font = Enum.Font.Gotham
    titleLabel.Text = title
    titleLabel.TextSize = 14
    titleLabel.TextColor3 = UIConfig.Text Color
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    
    local descLabel = nil
    if desc ~= "" then
        descLabel = Instance.new("TextLabel")
        descLabel.Name = "Desc"
        descLabel.Parent = bg
        descLabel.Size = UDim2.new(1, -60, 0, 18)
        descLabel.Position = UDim2.new(0, 10, 0, 30)
        descLabel.BackgroundTransparency = 1
        descLabel.Font = Enum.Font.Gotham
        descLabel.Text = desc
        descLabel.TextSize = 12
        descLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
        descLabel.TextXAlignment = Enum.TextXAlignment.Left
    end
    
    local checkFrame = Instance.new("Frame")
    checkFrame.Name = "CheckFrame"
    checkFrame.Parent = bg
    checkFrame.Size = UDim2.new(0, 24, 0, 24)
    checkFrame.Position = UDim2.new(1, -34, 0, desc ~= "" and 12 or 8)
    checkFrame.AnchorPoint = Vector2.new(0, 0)
    checkFrame.BackgroundColor3 = UIConfig.Background 1
    checkFrame.BackgroundTransparency = 0.3
    
    local checkCorner = Instance.new("UICorner")
    checkCorner.CornerRadius = UDim.new(0, 4)
    checkCorner.Parent = checkFrame
    
    local check = Instance.new("Frame")
    check.Name = "Check"
    check.Parent = checkFrame
    check.Size = UDim2.new(0, 0, 0, 0)
    check.Position = UDim2.new(0.5, 0, 0.5, 0)
    check.AnchorPoint = Vector2.new(0.5, 0.5)
    check.BackgroundColor3 = UIConfig.Highlight Color
    check.BackgroundTransparency = 1
    
    local checkCorner2 = Instance.new("UICorner")
    checkCorner2.CornerRadius = UDim.new(0, 2)
    checkCorner2.Parent = check
    
    local state = default
    
    local function UpdateToggle()
        if state then
            check.Size = UDim2.new(0, 16, 0, 16)
            check.BackgroundTransparency = 0
            checkFrame.BackgroundColor3 = UIConfig.Highlight Color
            checkFrame.BackgroundTransparency = 0.2
        else
            check.Size = UDim2.new(0, 0, 0, 0)
            check.BackgroundTransparency = 1
            checkFrame.BackgroundColor3 = UIConfig.Background 1
            checkFrame.BackgroundTransparency = 0.3
        end
    end
    
    UpdateToggle()
    
    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        UpdateToggle()
        callback(state)
    end)
    
    -- Fix size
    local function UpdateSize()
        local height = 45
        if desc ~= "" then height = 55 end
        bg.Size = UDim2.new(1, 0, 0, height)
    end
    UpdateSize()
    
    return {
        Set = function(_, newState)
            state = newState
            UpdateToggle()
            callback(state)
        end,
        Get = function()
            return state
        end
    }
end

-- ============================================
-- CREATE BUTTON FUNCTION
-- ============================================
function CreateButton(parent, data)
    local title = data.Title or "Button"
    local callback = data.Callback or function() end
    
    local frame = Instance.new("Frame")
    frame.Name = title .. "Button"
    frame.Parent = parent
    frame.Size = UDim2.new(1, 0, 0, 40)
    frame.BackgroundTransparency = 1
    frame.LayoutOrder = parent.ContentLayout and parent.ContentLayout.ChildCount + 1 or 0
    
    local bg = Instance.new("Frame")
    bg.Name = "BG"
    bg.Parent = frame
    bg.Size = UDim2.new(1, 0, 1, 0)
    bg.BackgroundColor3 = UIConfig.Background 2
    bg.BackgroundTransparency = 0.3
    
    local bgCorner = Instance.new("UICorner")
    bgCorner.CornerRadius = UDim.new(0, 6)
    bgCorner.Parent = bg
    
    local btn = Instance.new("TextButton")
    btn.Name = "Btn"
    btn.Parent = bg
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Font = Enum.Font.Gotham
    btn.Text = title
    btn.TextSize = 14
    btn.TextColor3 = UIConfig.Text Color
    
    btn.MouseEnter:Connect(function()
        bg.BackgroundTransparency = 0.1
    end)
    
    btn.MouseLeave:Connect(function()
        bg.BackgroundTransparency = 0.3
    end)
    
    btn.MouseButton1Click:Connect(callback)
end

-- ============================================
-- CREATE LABEL FUNCTION
-- ============================================
function CreateLabel(parent, data)
    local title = data.Title or ""
    local color = data.Color or UIConfig.Text Color
    
    local frame = Instance.new("Frame")
    frame.Name = title .. "Label"
    frame.Parent = parent
    frame.Size = UDim2.new(1, 0, 0, 0)
    frame.BackgroundTransparency = 1
    frame.AutomaticSize = Enum.AutomaticSize.Y
    frame.LayoutOrder = parent.ContentLayout and parent.ContentLayout.ChildCount + 1 or 0
    
    local bg = Instance.new("Frame")
    bg.Name = "BG"
    bg.Parent = frame
    bg.Size = UDim2.new(1, 0, 0, 0)
    bg.BackgroundColor3 = UIConfig.Background 2
    bg.BackgroundTransparency = 0.15
    bg.AutomaticSize = Enum.AutomaticSize.Y
    
    local bgCorner = Instance.new("UICorner")
    bgCorner.CornerRadius = UDim.new(0, 6)
    bgCorner.Parent = bg
    
    local label = Instance.new("TextLabel")
    label.Name = "Label"
    label.Parent = bg
    label.Size = UDim2.new(1, -20, 0, 0)
    label.Position = UDim2.new(0, 10, 0, 5)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.Gotham
    label.Text = title
    label.TextSize = 14
    label.TextColor3 = color
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.AutomaticSize = Enum.AutomaticSize.Y
    label.TextWrapped = true
    
    return {
        SetText = function(_, newText)
            label.Text = newText
        end,
        SetColor = function(_, newColor)
            label.TextColor3 = newColor
        end
    }
end

print("✅ Banana Cat Hub loaded!")

