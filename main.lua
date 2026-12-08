-- MM2 HUB v3.1 | GUI ONLY
-- Local interface demo. Visual toggles do not alter public-game mechanics.

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Remove old GUI
local old = playerGui:FindFirstChild("MM2_HUB")
if old then
    old:Destroy()
end

local PURPLE = Color3.fromRGB(145, 75, 255)
local DARK = Color3.fromRGB(20, 16, 30)
local PANEL = Color3.fromRGB(34, 27, 48)
local WHITE = Color3.fromRGB(245, 240, 255)

local gui = Instance.new("ScreenGui")
gui.Name = "MM2_HUB"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local function corner(obj, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius or 8)
    c.Parent = obj
end

local function makeLabel(parent, text, size, position)
    local label = Instance.new("TextLabel")
    label.Size = size
    label.Position = position
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = WHITE
    label.TextSize = 15
    label.Font = Enum.Font.GothamBold
    label.Parent = parent
    return label
end

-- Loading screen
local loading = Instance.new("Frame")
loading.Size = UDim2.fromOffset(280, 100)
loading.Position = UDim2.new(0.5, -140, 0.5, -50)
loading.BackgroundColor3 = DARK
loading.Parent = gui
corner(loading, 12)

makeLabel(loading, "MM2 HUB\nLoading...", UDim2.fromScale(1, 1), UDim2.new())

task.wait(1)
loading:Destroy()

-- Main window
local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(520, 350)
main.Position = UDim2.new(0.5, -260, 0.5, -175)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.Parent = gui
corner(main, 14)

local outline = Instance.new("UIStroke")
outline.Color = PURPLE
outline.Thickness = 2
outline.Parent = main

-- Header
local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 45)
header.BackgroundColor3 = PANEL
header.BorderSizePixel = 0
header.Parent = main
corner(header, 12)

local title = makeLabel(
    header,
    "MM2 HUB  |  v3.1",
    UDim2.new(1, -100, 1, 0),
    UDim2.fromOffset(14, 0)
)
title.TextXAlignment = Enum.TextXAlignment.Left

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(34, 30)
minimize.Position = UDim2.new(1, -42, 0, 7)
minimize.Text = "—"
minimize.TextColor3 = WHITE
minimize.TextSize = 20
minimize.Font = Enum.Font.GothamBold
minimize.BackgroundColor3 = PURPLE
minimize.Parent = header
corner(minimize, 7)

-- Drag window
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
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

-- Main body
local body = Instance.new("Frame")
body.Size = UDim2.new(1, 0, 1, -45)
body.Position = UDim2.fromOffset(0, 45)
body.BackgroundTransparency = 1
body.Parent = main

local minimized = false
minimize.Activated:Connect(function()
    minimized = not minimized
    body.Visible = not minimized
    main.Size = minimized
        and UDim2.fromOffset(520, 45)
        or UDim2.fromOffset(520, 350)
end)

-- Sidebar
local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 130, 1, -12)
sidebar.Position = UDim2.fromOffset(7, 6)
sidebar.BackgroundColor3 = PANEL
sidebar.Parent = body
corner(sidebar, 10)

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 8)
sideLayout.SortOrder = Enum.SortOrder.LayoutOrder
sideLayout.Parent = sidebar

local sidePadding = Instance.new("UIPadding")
sidePadding.PaddingTop = UDim.new(0, 10)
sidePadding.PaddingLeft = UDim.new(0, 8)
sidePadding.PaddingRight = UDim.new(0, 8)
sidePadding.Parent = sidebar

-- Content area
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -150, 1, -12)
content.Position = UDim2.fromOffset(143, 6)
content.BackgroundColor3 = PANEL
content.Parent = body
corner(content, 10)

local pages = {}

local function createPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name
    page.Size = UDim2.new(1, -16, 1, -16)
    page.Position = UDim2.fromOffset(8, 8)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 4
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.Visible = false
    page.Parent = content

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 8)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    pages[name] = page
    return page
end

local function showPage(name)
    for pageName, page in pairs(pages) do
        page.Visible = pageName == name
    end
end

local function addTab(name)
    local button = Instance.new("TextButton")
    button.Name = name .. "Tab"
    button.Size = UDim2.new(1, 0, 0, 38)
    button.BackgroundColor3 = PURPLE
    button.Text = name
    button.TextColor3 = WHITE
    button.TextSize = 14
    button.Font = Enum.Font.GothamBold
    button.Parent = sidebar
    corner(button, 8)

    button.Activated:Connect(function()
        showPage(name)
    end)
end

local function addLabel(page, text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -4, 0, 36)
    label.BackgroundColor3 = DARK
    label.Text = text
    label.TextColor3 = WHITE
    label.TextSize = 14
    label.Font = Enum.Font.Gotham
    label.Parent = page
    corner(label, 7)
end

local function addToggle(page, name)
    local enabled = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -4, 0, 38)
    button.BackgroundColor3 = DARK
    button.TextColor3 = WHITE
    button.TextSize = 14
    button.Font = Enum.Font.Gotham
    button.Parent = page
    corner(button, 7)

    local function update()
        button.Text = name .. " : " .. (enabled and "ON" or "OFF")
        button.BackgroundColor3 = enabled and PURPLE or DARK
    end

    button.Activated:Connect(function()
        enabled = not enabled
        update()
    end)

    update()
end

-- Create pages and tabs
local tabNames = {"ESP", "AIM", "PLAYER", "TROLLING", "SETTINGS"}

for _, name in ipairs(tabNames) do
    createPage(name)
    addTab(name)
end

-- ESP page: visual placeholders only
addLabel(pages.ESP, "ESP - Interface preview")
addToggle(pages.ESP, "ESP preview")
addToggle(pages.ESP, "Name preview")
addToggle(pages.ESP, "Distance preview")

-- AIM page: visual placeholders only
addLabel(pages.AIM, "AIM - Interface preview")
addToggle(pages.AIM, "Aim panel preview")
addToggle(pages.AIM, "Crosshair preview")

-- PLAYER page: visual placeholders only
addLabel(pages.PLAYER, "PLAYER - Visual settings")
addToggle(pages.PLAYER, "Player panel preview")
addToggle(pages.PLAYER, "Status preview")

-- TROLLING page: harmless visual placeholders only
addLabel(pages.TROLLING, "TROLLING - Harmless effects")
addToggle(pages.TROLLING, "Spin visual preview")
addToggle(pages.TROLLING, "Fake AFK indicator")
addToggle(pages.TROLLING, "Emote preview")

-- SETTINGS page
addLabel(pages.SETTINGS, "SETTINGS")
addToggle(pages.SETTINGS, "Purple theme preview")
addToggle(pages.SETTINGS, "Interface effects")
addLabel(pages.SETTINGS, "MM2 HUB GUI Edition")

showPage("ESP")

print("MM2 HUB GUI loaded!")
