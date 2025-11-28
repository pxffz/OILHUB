-- Load Fluent Library
local Fluent = loadstring(game:HttpGet("https://raw.githubusercontent.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()

-- Function to save/load theme locally
local function saveTheme(id, color)
    if pcall(function()
        writefile("OilHubTheme.txt", id .. "|" .. tostring(color))
    end) then
        print("Theme saved")
    else
        warn("Could not save theme")
    end
end

local function loadTheme()
    if pcall(function() readfile("OilHubTheme.txt") end) then
        local data = readfile("OilHubTheme.txt")
        local id, colorStr = data:match("([^|]+)|(.+)")
        local r, g, b = colorStr:match("Color3%.new%(([%d%.]+),([%d%.]+),([%d%.]+)%)")
        if r and g and b then
            return id, Color3.new(tonumber(r), tonumber(g), tonumber(b))
        end
    end
    return "DARKER", Color3.fromRGB(30, 30, 30)
end

-- Default theme
local ThemeID, ThemeColor = loadTheme()

-- Main Window
local Window = Fluent:CreateWindow({
    Title = "𝐎𝐢𝐥 𝐇𝐮𝐛 | 𝐔𝐧𝐢𝐯𝐞𝐫𝐬𝐚𝐥",
    SubTitle = "Universal Script Hub",
    Size = UDim2.fromOffset(600, 400),
    Theme = "Dark",
    MinimizeKey = Enum.KeyCode.LeftControl
})

-- Make the GUI visible immediately
Window.MainFrame.Visible = true
Window.MainFrame.BackgroundColor3 = ThemeColor
Window:SetThemeColor(ThemeColor)

-- Toggle button
local ToggleButton = Instance.new("ImageButton")
ToggleButton.Size = UDim2.new(0, 50, 0, 50)
ToggleButton.Position = UDim2.new(0, 10, 0, 10)
ToggleButton.BackgroundTransparency = 1
ToggleButton.Image = "rbxassetid://96778870185385"
ToggleButton.Parent = Window.MainFrame

-- Hover effect
ToggleButton.MouseEnter:Connect(function()
    ToggleButton.ImageTransparency = 0.5
end)
ToggleButton.MouseLeave:Connect(function()
    ToggleButton.ImageTransparency = 0
end)

-- Toggle visibility
local visible = true
ToggleButton.MouseButton1Click:Connect(function()
    visible = not visible
    Window.MainFrame.Visible = visible
end)

-- -------------------------
-- Main Tab
-- -------------------------
local MainTab = Window:AddTab({
    Title = "𝐌𝐚𝐢𝐧",
    Icon = "house"
})
MainTab:AddLabel("𝐖𝐞𝐥𝐜𝐨𝐦𝐞 𝐓𝐨 𝐎𝐢𝐥 𝐇𝐮𝐛 | 𝐔𝐧𝐢𝐯𝐞𝐫𝐬𝐚𝐥! 𝐈𝐧 𝐇𝐞𝐫𝐞 𝐖𝐞 𝐆𝐨𝐭 𝐎𝐏 𝐒𝐜𝐫𝐢𝐩𝐭𝐬 𝐀𝐧𝐝 𝐀𝐥𝐨𝐭 𝐌𝐨𝐫𝐞!")
MainTab:AddLabel("𝐌𝐚𝐝𝐞 𝐁𝐲 𝐁𝐢𝐭𝐳𝐲4𝐄𝐯𝐚 𝐎𝐧 𝐑𝐨𝐛𝐥𝐨𝐱.")

-- -------------------------
-- Scripts Tab
-- -------------------------
local ScriptsTab = Window:AddTab({
    Title = "𝐒𝐜𝐫𝐢𝐩𝐭𝐬",
    Icon = "code-xml"
})

-- Infinite Yield button
ScriptsTab:AddButton("𝐈𝐧𝐟𝐢𝐧𝐢𝐭𝐞 𝐘𝐢𝐞𝐥𝐝", function()
    loadstring(game:HttpGet(('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'), true))()
end)

-- Remote Spy button
ScriptsTab:AddButton("𝐑𝐞𝐦𝐨𝐭𝐞 𝐒𝐩𝐲", function()
    loadstring(game:HttpGetAsync("https://raw.githubusercontent.com/p0e1/Gg/refs/heads/main/RemoteSpy.lua"))()
end)

-- -------------------------
-- Settings Tab
-- -------------------------
local SettingsTab = Window:AddTab({
    Title = "𝐒𝐞𝐭𝐭𝐢𝐧𝐠𝐬",
    Icon = "sliders"
})

-- Preset themes
local Presets = {
    DARKER = Color3.fromRGB(30, 30, 30),
    GOLD = Color3.fromRGB(255, 200, 0),
    BLUE = Color3.fromRGB(0, 150, 255),
    PURPLE = Color3.fromRGB(150, 0, 255)
}

for name, color in pairs(Presets) do
    SettingsTab:AddButton(name, function()
        ThemeColor = color
        Window.MainFrame.BackgroundColor3 = ThemeColor
        Window:SetThemeColor(ThemeColor)
        saveTheme(name, ThemeColor)
    end)
end

-- Custom theme by decal ID (manual color selection)
SettingsTab:AddTextbox("Custom Theme (Decal ID)", "Enter decal ID here...", true, function(input)
    local id = tonumber(input)
    if id then
        local color = Color3.fromRGB(255, 200, 0) -- placeholder for manual selection
        ThemeColor = color
        Window.MainFrame.BackgroundColor3 = ThemeColor
        Window:SetThemeColor(ThemeColor)
        saveTheme(id, ThemeColor)
    end
end)
