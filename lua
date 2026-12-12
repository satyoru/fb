-- 7x1337 fe bypass exec
local CoreGui = game:GetService("CoreGui")

local gui = Instance.new("ScreenGui")
gui.Name = "7x1337"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = CoreGui

local main = Instance.new("Frame")
main.Size = UDim2.new(0, 420, 0, 260)
main.Position = UDim2.new(0.5, -210, 0.5, -130)
main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
main.BorderSizePixel = 1
main.BorderColor3 = Color3.fromRGB(60, 60, 60)
main.Active = true
main.Draggable = true
main.Parent = gui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -16, 0, 28)
title.Position = UDim2.new(0, 8, 0, 6)
title.BackgroundTransparency = 1
title.Text = "7x1337 fe bypass exec"
title.TextColor3 = Color3.fromRGB(235, 235, 235)
title.Font = Enum.Font.Code
title.TextSize = 15
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = main

local codeBox = Instance.new("TextBox")
codeBox.Size = UDim2.new(1, -16, 0, 150)
codeBox.Position = UDim2.new(0, 8, 0, 40)
codeBox.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
codeBox.BorderSizePixel = 1
codeBox.BorderColor3 = Color3.fromRGB(70, 70, 70)
codeBox.TextColor3 = Color3.fromRGB(220, 220, 220)
codeBox.PlaceholderText = "???CODE???"
codeBox.PlaceholderColor3 = Color3.fromRGB(110, 110, 110)
codeBox.Font = Enum.Font.Code
codeBox.TextSize = 12
codeBox.TextXAlignment = Enum.TextXAlignment.Left
codeBox.TextYAlignment = Enum.TextYAlignment.Top
codeBox.MultiLine = true
codeBox.ClearTextOnFocus = false
codeBox.Parent = main

local execBtn = Instance.new("TextButton")
execBtn.Size = UDim2.new(0.5, -12, 0, 34)
execBtn.Position = UDim2.new(0, 8, 1, -42)
execBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
execBtn.BorderSizePixel = 1
execBtn.BorderColor3 = Color3.fromRGB(100, 100, 100)
execBtn.Text = "execute"
execBtn.TextColor3 = Color3.fromRGB(235, 235, 235)
execBtn.Font = Enum.Font.Code
execBtn.TextSize = 13
execBtn.Parent = main

local clearBtn = Instance.new("TextButton")
clearBtn.Size = UDim2.new(0.5, -12, 0, 34)
clearBtn.Position = UDim2.new(0.5, 4, 1, -42)
clearBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
clearBtn.BorderSizePixel = 1
clearBtn.BorderColor3 = Color3.fromRGB(100, 100, 100)
clearBtn.Text = "clear"
clearBtn.TextColor3 = Color3.fromRGB(235, 235, 235)
clearBtn.Font = Enum.Font.Code
clearBtn.TextSize = 13
clearBtn.Parent = main

-- execute: загружает указанный скрипт
execBtn.MouseButton1Click:Connect(function()
    local ok, err = pcall(function()
        loadstring(game:HttpGet("https://scriptblox.com/raw/Universal-Script-c00lgui-Reborn-Rc7-by-v3rx-72951"))()
    end)
    if not ok then
        warn("[7x1337] execute error: " .. tostring(err))
    end
end)

-- clear: очищает textbox
clearBtn.MouseButton1Click:Connect(function()
    codeBox.Text = ""
end)
