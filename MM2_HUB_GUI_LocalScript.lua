-- MM2 HUB GUI | Safe interface demo
-- Intended for a LocalScript in your own Roblox Studio experience.
-- The toggles below are visual placeholders only; they do not modify gameplay.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local previous = playerGui:FindFirstChild("MM2_HUB")
if previous then
    previous:Destroy()
end

local COLORS = {
    background = Color3.fromRGB(20, 16, 30),
    panel = Color3.fromRGB(34, 27, 48),
    purple = Color3.fromRGB(145, 75, 255),
    white = Color3.fromRGB(245, 240, 255),
}

local gui = Instance.new("ScreenGui")
gui.Name = "MM2_HUB"
gui.ResetOnSpawn = false
gui.Parent = playerGui

local function round(instance, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 8)
    corner.Parent = instance
end

local loading = Instance.new("Frame")
loading.Size = UDim2.fromOffset(270, 90)
loading.Position = UDim2.new(0.5, -135, 0.5, -45)
loading.BackgroundColor3 = COLORS.background
loading.Parent = gui
round(loading, 12)

local loadingText = Instance.new("TextLabel")
loadingText.Size = UDim2.fromScale(1, 1)
loadingText.BackgroundTransparency = 1
loadingText.Text = "MM2 HUB\nLoading..."
loadingText.TextColor3 = COLORS.white
loadingText.TextSize = 20
loadingText.Font = Enum.Font.GothamBold
loadingText.Parent = loading

task.wait(0.8)
loading:Destroy()

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(510, 340)
main.Position = UDim2.new(0.5, -255, 0.5, -170)
main.BackgroundColor3 = COLORS.background
main.BorderSizePixel = 0
main.Parent = gui
round(main, 14)

local outline = Instance.new("UIStroke")
outline.Color = COLORS.purple
outline.Thickness = 2
outline.Parent = main

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 44)
header.BackgroundColor3 = COLORS.panel
header.BorderSizePixel = 0
header.Parent = main
round(header, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -100, 1, 0)
title.Position = UDim2.fromOffset(14, 0)
title.BackgroundTransparency = 1
title.Text = "MM2 HUB | GUI"
title.TextColor3 = COLORS.white
title.TextSize = 17
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold
title.Parent = header

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(34, 30)
minimize.Position = UDim2.new(1, -42, 0, 7)
minimize.BackgroundColor3 = COLORS.purple
minimize.Text = "—"
minimize.TextColor3 = COLORS.white
minimize.TextSize = 20
minimize.Font = Enum.Font.GothamBold
minimize.Parent = header
round(minimize, 7)

local body = Instance.new("Frame")
body.Size = UDim2.new(1, 0, 1, -44)
body.Position = UDim2.fromOffset(0, 44)
body.BackgroundTransparency = 1
body.Parent = main

local minimized = false
minimize.Activated:Connect(function()
    minimized = not minimized
    body.Visible = not minimized
    main.Size = minimized and UDim2.fromOffset(510, 44)
        or UDim2.fromOffset(510, 340)
end)

-- Dragging support for mouse and touch.
local dragging = false
local dragInput
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
        dragInput = input
    end
end)

header.InputEnded:Connect(function(input)
    if input == dragInput then
        dragging = false
        dragInput = nil
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale, startPosition.X.Offset + delta.X,
            startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
        )
    end
end)

local sidebar = Instance.new("Frame")
sidebar.Size = UDim2.new(0, 128, 1, -12)
sidebar.Position = UDim2.fromOffset(7, 6)
sidebar.BackgroundColor3 = COLORS.panel
sidebar.Parent = body
round(sidebar, 10)

local sidePadding = Instance.new("UIPadding")
sidePadding.PaddingTop = UDim.new(0, 9)
sidePadding.PaddingLeft = UDim.new(0, 8)
sidePadding.PaddingRight = UDim.new(0, 8)
sidePadding.Parent = sidebar

local sideLayout = Instance.new("UIListLayout")
sideLayout.Padding = UDim.new(0, 7)
sideLayout.SortOrder = Enum.SortOrder.LayoutOrder
sideLayout.Parent = sidebar

local content = Instance.new("Frame")
content.Size = UDim2.new(1, -146, 1, -12)
content.Position = UDim2.fromOffset(139, 6)
content.BackgroundColor3 = COLORS.panel
content.Parent = body
round(content, 10)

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
end

local function showPage(selected)
    for name, page in pairs(pages) do
        page.Visible = (name == selected)
    end
end

local function addTab(name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 36)
    button.BackgroundColor3 = COLORS.purple
    button.Text = name
    button.TextColor3 = COLORS.white
    button.TextSize = 13
    button.Font = Enum.Font.GothamBold
    button.Parent = sidebar
    round(button, 8)
    button.Activated:Connect(function()
        showPage(name)
    end)
end

local function addInfo(page, text)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -4, 0, 36)
    label.BackgroundColor3 = COLORS.background
    label.Text = text
    label.TextColor3 = COLORS.white
    label.TextSize = 13
    label.Font = Enum.Font.Gotham
    label.Parent = page
    round(label, 7)
end

local function addVisualToggle(page, text)
    local enabled = false
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -4, 0, 38)
    button.BackgroundColor3 = COLORS.background
    button.TextColor3 = COLORS.white
    button.TextSize = 13
    button.Font = Enum.Font.Gotham
    button.Parent = page
    round(button, 7)

    local function refresh()
        button.Text = text .. " : " .. (enabled and "ON" or "OFF")
        button.BackgroundColor3 = enabled and COLORS.purple or COLORS.background
    end

    button.Activated:Connect(function()
        enabled = not enabled
        refresh()
    end)
    refresh()
end

local tabs = { "ESP", "AIM", "PLAYER", "TROLLING", "SETTINGS" }
for _, name in ipairs(tabs) do
    createPage(name)
    addTab(name)
end

addInfo(pages.ESP, "ESP - UI preview only")
addVisualToggle(pages.ESP, "ESP preview")
addVisualToggle(pages.ESP, "Name label preview")
addVisualToggle(pages.ESP, "Distance label preview")

addInfo(pages.AIM, "AIM - UI preview only")
addVisualToggle(pages.AIM, "Aim panel preview")
addVisualToggle(pages.AIM, "Crosshair preview")

addInfo(pages.PLAYER, "PLAYER - UI preview only")
addVisualToggle(pages.PLAYER, "Player panel preview")
addVisualToggle(pages.PLAYER, "Status preview")

addInfo(pages.TROLLING, "TROLLING - harmless UI previews")
addVisualToggle(pages.TROLLING, "Spin effect preview")
addVisualToggle(pages.TROLLING, "Fake AFK indicator")
addVisualToggle(pages.TROLLING, "Emote preview")

addInfo(pages.SETTINGS, "SETTINGS")
addVisualToggle(pages.SETTINGS, "Purple theme preview")
addVisualToggle(pages.SETTINGS, "Interface effects preview")
addInfo(pages.SETTINGS, "GUI demo - no gameplay modifications")

showPage("ESP")
print("MM2 HUB GUI loaded")
