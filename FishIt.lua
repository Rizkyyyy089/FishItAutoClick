--🐟 Fish It Auto Click GUI by ChatGPT (Delta Compatible)
if getgenv().AutoClickGuiLoaded then
    game.StarterGui:SetCore("SendNotification", {
        Title = "Fish It GUI",
        Text = "UI sudah aktif!",
        Duration = 3
    })
    return
end
getgenv().AutoClickGuiLoaded = true

-- Variabel utama
getgenv().AutoClick = false
local vu = game:GetService("VirtualUser")

-- Fungsi auto click
function StartAutoClick()
    task.spawn(function()
        while getgenv().AutoClick do
            vu:Button1Down(Vector2.new(), workspace.CurrentCamera.CFrame)
            task.wait(0.05)
            vu:Button1Up(Vector2.new(), workspace.CurrentCamera.CFrame)
            task.wait(0.1)
        end
    end)
end

-- Buat GUI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "FishItAutoClickGui"

local Frame = Instance.new("Frame", ScreenGui)
Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Frame.BackgroundTransparency = 0.2
Frame.Position = UDim2.new(0.8, 0, 0.1, 0)
Frame.Size = UDim2.new(0, 160, 0, 80)
Frame.Active = true
Frame.Draggable = true
Frame.BorderSizePixel = 0
Frame.Visible = true
Instance.new("UICorner", Frame)

local Title = Instance.new("TextLabel", Frame)
Title.Text = "🎣 Fish It Clicker"
Title.Size = UDim2.new(1, 0, 0, 25)
Title.BackgroundTransparency = 1
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14

local ToggleBtn = Instance.new("TextButton", Frame)
ToggleBtn.Text = "Auto Click: OFF"
ToggleBtn.Size = UDim2.new(1, -20, 0, 40)
ToggleBtn.Position = UDim2.new(0, 10, 0, 30)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.TextSize = 14
Instance.new("UICorner", ToggleBtn)

-- Aksi tombol
ToggleBtn.MouseButton1Click:Connect(function()
    getgenv().AutoClick = not getgenv().AutoClick
    if getgenv().AutoClick then
        ToggleBtn.Text = "Auto Click: ON ✅"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
        StartAutoClick()
    else
        ToggleBtn.Text = "Auto Click: OFF ❌"
        ToggleBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
    end
end)

game.StarterGui:SetCore("SendNotification", {
    Title = "Fish It GUI",
    Text = "UI berhasil dimuat! 🎣",
    Duration = 4
})
