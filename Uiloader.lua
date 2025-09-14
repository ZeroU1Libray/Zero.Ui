local CustomUI = {}
CustomUI.__index = CustomUI

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

function CustomUI.new(titleText)
    local self = setmetatable({}, CustomUI)
    self.Tabs = {}
    self.ScreenGui = Instance.new("ScreenGui")
    self.ScreenGui.Name = "CustomUILibrary"
    self.ScreenGui.Parent = playerGui
    self.MainFrame = Instance.new("Frame")
    self.MainFrame.Size = UDim2.fromOffset(510, 430)
    self.MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
    self.MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    self.MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    self.MainFrame.BorderSizePixel = 0
    self.MainFrame.Active = true
    self.MainFrame.Draggable = true
    self.MainFrame.Parent = self.ScreenGui
    self.MainFrame.Visible = true
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 12)
    corner.Parent = self.MainFrame
    self.MainFrame.Position = UDim2.new(0.5, 0, 0.5, -50)
    self.MainFrame.BackgroundTransparency = 1
    TweenService:Create(self.MainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, 0, 0.5, 0),
        BackgroundTransparency = 0
    }):Play()
    self.Title = Instance.new("TextLabel")
    self.Title.Size = UDim2.new(1, 0, 0, 50)
    self.Title.BackgroundTransparency = 1
    self.Title.Text = titleText or "✨ Custom UI"
    self.Title.TextColor3 = Color3.fromRGB(255, 255, 255)
    self.Title.Font = Enum.Font.GothamBold
    self.Title.TextSize = 28
    self.Title.Parent = self.MainFrame
    return self
end

function CustomUI:CreateTab(name)
    local tabFrame = Instance.new("Frame")
    tabFrame.Size = UDim2.fromOffset(380, 330)
    tabFrame.Position = UDim2.fromOffset(10, 60)
    tabFrame.BackgroundTransparency = 1
    tabFrame.Parent = self.MainFrame
    tabFrame.Visible = false
    self.Tabs[name] = tabFrame
    if not self.CurrentTab then
        tabFrame.Visible = true
        self.CurrentTab = tabFrame
    end
    return tabFrame
end

function CustomUI:SwitchTab(name)
    if self.CurrentTab then
        self.CurrentTab.Visible = false
    end
    local tab = self.Tabs[name]
    if tab then
        tab.Visible = true
        self.CurrentTab = tab
    end
end

function CustomUI:CreateButton(tab, text, position, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.fromOffset(160, 35)
    btn.Position = position
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.Gotham
    btn.TextSize = 18
    btn.Text = text
    btn.Parent = tab
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = btn
    btn.MouseEnter:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(80, 80, 80)}):Play()
    end)
    btn.MouseLeave:Connect(function()
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(60, 60, 60)}):Play()
    end)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

function CustomUI:CreateToggle(tab, text, position, default, callback)
    local toggleState = default or false
    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(160, 35)
    frame.Position = position
    frame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    frame.Parent = tab
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -40, 1, 0)
    label.Position = UDim2.new(0, 5, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.Gotham
    label.TextSize = 18
    label.Parent = frame
    local toggle = Instance.new("TextButton")
    toggle.Size = UDim2.fromOffset(30, 30)
    toggle.Position = UDim2.new(1, -35, 0.5, -15)
    toggle.BackgroundColor3 = toggleState and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(200, 0, 0)
    toggle.Text = ""
    toggle.Parent = frame
    local corner2 = Instance.new("UICorner")
    corner2.CornerRadius = UDim.new(0, 5)
    corner2.Parent = toggle
    toggle.MouseButton1Click:Connect(function()
        toggleState = not toggleState
        toggle.BackgroundColor3 = toggleState and Color3.fromRGB(0, 200, 0) or Color3.fromRGB(200, 0, 0)
        if callback then callback(toggleState) end
    end)
    return toggle
end

function CustomUI:CreateSlider(tab, text, position, min, max, default, callback)
    local value = default or min
    local frame = Instance.new("Frame")
    frame.Size = UDim2.fromOffset(180, 35)
    frame.Position = position
    frame.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    frame.Parent = tab
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 8)
    corner.Parent = frame
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.Text = text .. ": " .. value
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.Gotham
    label.TextSize = 18
    label.Parent = frame
    local slider = Instance.new("Frame")
    slider.Size = UDim2.new((value - min) / (max - min), 0, 1, 0)
    slider.BackgroundColor3 = Color3.fromRGB(0, 200, 200)
    slider.Parent = frame
    local dragging = false
    slider.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
        end
    end)
    slider.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    frame.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local pos = math.clamp(input.Position.X - frame.AbsolutePosition.X, 0, frame.AbsoluteSize.X)
            value = min + (max - min) * (pos / frame.AbsoluteSize.X)
            slider.Size = UDim2.new((value - min) / (max - min), 0, 1, 0)
            label.Text = text .. ": " .. math.floor(value)
            if callback then callback(value) end
        end
    end)
    return frame
end

return CustomUI    self.MainFrame.Active = true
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
