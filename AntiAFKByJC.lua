-- Anti AFK By JC
-- Low-profile | UI | Timer | RightShift Hide/Show

local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

-- STATE
local enabled = false
local seconds = 0
local uiVisible = true
local idleConn, hbConn

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "AntiAFKByJC"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame", gui)
main.Size = UDim2.new(0,220,0,110)
main.Position = UDim2.new(0.5,-110,0.5,-55)
main.BackgroundColor3 = Color3.fromRGB(20,20,20)
main.BorderSizePixel = 0
Instance.new("UICorner", main).CornerRadius = UDim.new(0,12)

local title = Instance.new("TextLabel", main)
title.Size = UDim2.new(1,0,0,35)
title.BackgroundTransparency = 1
title.Text = "Anti AFK By JC"
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.TextColor3 = Color3.new(1,1,1)

local toggle = Instance.new("TextButton", main)
toggle.Size = UDim2.new(0.8,0,0,35)
toggle.Position = UDim2.new(0.1,0,0.45,0)
toggle.Text = "OFF"
toggle.Font = Enum.Font.GothamBold
toggle.TextSize = 14
toggle.BackgroundColor3 = Color3.fromRGB(170,50,50)
toggle.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", toggle).CornerRadius = UDim.new(0,10)

local timer = Instance.new("TextLabel", gui)
timer.Size = UDim2.new(0,200,0,40)
timer.Position = UDim2.new(0.5,-100,0.1,0)
timer.BackgroundColor3 = Color3.fromRGB(15,15,15)
timer.Font = Enum.Font.GothamBold
timer.TextSize = 14
timer.TextColor3 = Color3.fromRGB(0,255,140)
timer.Text = "AFK Time: 00:00"
timer.Visible = false
Instance.new("UICorner", timer).CornerRadius = UDim.new(0,10)

-- FUNCTIONS
local function start()
    seconds = 0
    timer.Visible = true

    idleConn = player.Idled:Connect(function()
        VirtualUser:MoveMouseRelative(1,0)
        task.wait(0.25)
        VirtualUser:MoveMouseRelative(-1,0)
    end)

    hbConn = RunService.Heartbeat:Connect(function(dt)
        seconds += dt
        timer.Text = string.format(
            "AFK Time: %02d:%02d",
            math.floor(seconds/60),
            math.floor(seconds%60)
        )
    end)
end

local function stop()
    if idleConn then idleConn:Disconnect() end
    if hbConn then hbConn:Disconnect() end
    timer.Visible = false
end

-- TOGGLE
toggle.MouseButton1Click:Connect(function()
    enabled = not enabled
    if enabled then
        toggle.Text = "ON"
        toggle.BackgroundColor3 = Color3.fromRGB(50,170,90)
        start()
    else
        toggle.Text = "OFF"
        toggle.BackgroundColor3 = Color3.fromRGB(170,50,50)
        stop()
    end
end)

-- KEYBIND: RightShift
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if input.KeyCode == Enum.KeyCode.RightShift then
        uiVisible = not uiVisible
        main.Visible = uiVisible
        timer.Visible = uiVisible and enabled
    end
end)
