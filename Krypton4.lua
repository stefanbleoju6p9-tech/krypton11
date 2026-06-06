-- Krypton V2.1 - Rivals Hub: Ultimate Edition (Final Build)
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

-- Backup pentru texturi
local OriginalTextures = {}

-- UI Setup
local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "KryptonHub"

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 600, 0, 400)
MainFrame.Position = UDim2.new(0.5, -300, 0.5, -200)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.Visible = false
Instance.new("UICorner", MainFrame)
Instance.new("UIStroke", MainFrame).Color = Color3.fromRGB(0, 255, 60)

-- Login Frame
local LoginFrame = Instance.new("Frame", ScreenGui)
LoginFrame.Size = UDim2.new(0, 300, 0, 160)
LoginFrame.Position = UDim2.new(0.5, -150, 0.5, -80)
LoginFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Instance.new("UICorner", LoginFrame)
Instance.new("UIStroke", LoginFrame).Color = Color3.fromRGB(0, 255, 60)

local KeyInput = Instance.new("TextBox", LoginFrame)
KeyInput.Size = UDim2.new(0.8, 0, 0, 40)
KeyInput.Position = UDim2.new(0.1, 0, 0.2, 0)
KeyInput.PlaceholderText = "Cod 25 caractere..."
KeyInput.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
KeyInput.TextColor3 = Color3.new(1, 1, 1)

local VerifyBtn = Instance.new("TextButton", LoginFrame)
VerifyBtn.Size = UDim2.new(0.8, 0, 0, 40)
VerifyBtn.Position = UDim2.new(0.1, 0, 0.6, 0)
VerifyBtn.Text = "LOGIN"
VerifyBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
VerifyBtn.TextColor3 = Color3.new(1, 1, 1)

-- Logica Autentificare
VerifyBtn.MouseButton1Click:Connect(function()
    if #KeyInput.Text == 25 then
        LoginFrame.Visible = false
        MainFrame.Visible = true
    else
        VerifyBtn.Text = "EROARE"
        task.wait(1)
        VerifyBtn.Text = "LOGIN"
    end
end)

-- Funcții Joc
local function ApplyWeaponSkin(enabled)
    local char = LocalPlayer.Character
    if not char then return end
    local tool = char:FindFirstChildOfClass("Tool")
    if not tool then return end
    
    for _, obj in pairs(tool:GetDescendants()) do
        if obj:IsA("Texture") or obj:IsA("Decal") then
            if enabled then
                if not OriginalTextures[obj] then OriginalTextures[obj] = obj.Texture end
                obj.Texture = "rbxassetid://7344933928"
            else
                if OriginalTextures[obj] then obj.Texture = OriginalTextures[obj] end
            end
        end
    end
end

local function ChangeSky(enabled)
    local sky = Lighting:FindFirstChild("Sky")
    if enabled then
        if not sky then sky = Instance.new("Sky", Lighting); sky.Name = "Sky" end
        sky.SkyboxBk = "rbxassetid://600834743"
        sky.SkyboxUp = "rbxassetid://600834743"
        sky.SkyboxDn = "rbxassetid://600834743"
        sky.SkyboxFt = "rbxassetid://600834743"
        sky.SkyboxLf = "rbxassetid://600834743"
        sky.SkyboxRt = "rbxassetid://600834743"
        Lighting.Ambient = Color3.fromRGB(0, 150, 255)
    else
        if sky then sky:Destroy() end
        Lighting.Ambient = Color3.fromRGB(127, 127, 127)
    end
end

-- UI Controale
local ContentArea = Instance.new("Frame", MainFrame)
ContentArea.Size = UDim2.new(1, -20, 1, -120)
ContentArea.Position = UDim2.new(0, 10, 0, 110)
ContentArea.BackgroundTransparency = 1

local function CreateToggle(name, callback)
    local btn = Instance.new("TextButton", ContentArea)
    btn.Size = UDim2.new(0, 180, 0, 40)
    btn.Text = name
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", btn)
    local active = false
    btn.MouseButton1Click:Connect(function()
        active = not active
        btn.BackgroundColor3 = active and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(40, 40, 40)
        callback(active)
    end)
end

CreateToggle("Aimbot (Info)", function(s) print("Aimbot: " .. tostring(s)) end)
CreateToggle("Skin Changer", function(s) ApplyWeaponSkin(s) end)
CreateToggle("Blue Sky Theme", function(s) ChangeSky(s) end)

-- Toggle UI
UserInputService.InputBegan:Connect(function(input, gpe)
    if not gpe and input.KeyCode == Enum.KeyCode.X then 
        MainFrame.Visible = not MainFrame.Visible 
    end
end)