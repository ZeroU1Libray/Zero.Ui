--[[ 
    CustomUI Library
    Features:
    - Draggable square-ish main frame
    - Key system for unlocking
    - Animated buttons
    - Supports Tabs, Buttons, Toggles, Sliders (expandable)
--]]

local CustomUI = {}
CustomUI.__index = CustomUI

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Create a new UI instance
function CustomUI.new(titleText, key)
    local self = setmetatable({}, CustomUI)

    self.Key = key or "1234"
    self.Tabs = {}
    
    -- ScreenGui
    self.ScreenGui = Instance.new("ScreenGui")
    self.ScreenGui.Name = "CustomUILibrary"
    self.ScreenGui.Parent = playerGui

    -- Main Frame
    self.MainFrame = Instance.new("Frame")
    self.MainFrame.Size = UDim2.fromOffset(400, 400)
    self.MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    self.MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    self.MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    self.MainFrame.BorderSizePixel = 0
    self.MainFrame.Active = true
    self.MainFrame.Draggable = true
    self.MainFrame.Parent = self.ScreenGui
    self.MainFrame.Visible = false -- Hidden until key entered

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = self.MainFrame

    -- Fade-in Animation
    self.MainFrame.Position = UDim2.new(0.5, 0, 0.5, -50)
    self.MainFrame.BackgroundTransparency = 1
    TweenService:Create(self.MainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundTransparency = 0
    }):Play()

    -- Title
    self.Title = Instance.new("TextLabel")
    self.Title.Size = UDim2.new(1, 0, 0, 50)
    self.Title.BackgroundTransparency = 1
    self.Title.Text = titleText or "✨ Custom UI"
    self.Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    self.Title.Font = Enum.Font.GothamBold
    self.Title.TextSize = 28
    self.Title.Parent = self.MainFrame

    -- Prompt Key System
    self:PromptKey(self.Key)

    return self
end

-- Key system function
function CustomUI:PromptKey(key)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(300, 150)
    frame.Position = UDim2.new(0.5, -150, 0.5, -75)
    frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    frame.BorderSizePixel = 0
    frame.Parent = self.ScreenGui

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = frame

    local txtLabel = Instance.new("TextLabel")
    txtLabel.Size = UDim2.new(1, -20, 0, 50)
    txtLabel.Position = UDim2.new(0, 10, 0, 10)
    txtLabel.BackgroundTransparency = 1
    txtLabel.Text = "Enter Key:"
    txtLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    txtLabel.Font = Enum.Font.Gotham
    txtLabel.TextSize = 20
    txtLabel.Parent = frame

    local textBox = Instance.new("TextBox")
    textBox.Size = UDim2.new(1, -20, 0, 40)
    textBox.Position = UDim2.new(0, 10, 0, 70)
    textBox.ClearTextOnFocus = false
    textBox.Text = ""
    textBox.TextColor3 = Color3.fromRGB(0, 0, 0)
    textBox.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    textBox.Font = Enum.Font.Gotham
    textBox.TextSize = 20
    textBox.Parent = frame

    textBox.FocusLost:Connect(function(enterPressed)
        if enterPressed then
            if textBox.Text == key then
                frame:Destroy()
                self.MainFrame.Visible = true
                print("Key Accepted!")
            else
                textBox.Text = ""
                print("Wrong Key!")
            end
        end
    end)
end

-- Function to create buttons inside main frame
function CustomUI:CreateButton(text, position, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.fromOffset(180, 40)
    btn.Position = position
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 20
    btn.Text = text
    btn.Parent = self.MainFrame

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = btn

    -- Hover animation
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(80, 80, 80)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 60, 60)}):Play()
    end)

    btn.MouseButton1Click:Connect(callback)
    return btn
end

return CustomUI
