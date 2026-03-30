-- Murder Mystery 2 ScriptStar Menu v2
-- discord.gg/sibersube.com

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")

-- Gelişmiş GUI Kütüphanesi
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Robojini/Tuturial/main/UI"))()
local Window = Library:Window("ScriptStar MM2", "discord.gg/sibersube.com")

-- Değişkenler
local ESPEnabled = false
local AutofarmEnabled = false
local AutoKillEnabled = false
local GodModeEnabled = false
local NoclipEnabled = false
local SheriffESPEnabled = false
local WeaponESPEnabled = false
local AutoGunEnabled = false

local ESPFolder = Instance.new("Folder", Workspace)
ESPFolder.Name = "ESP_Folder"

-- Renk Tanımları
local Colors = {
    Innocent = Color3.fromRGB(0, 255, 0),
    Murderer = Color3.fromRGB(255, 0, 0),
    Sheriff = Color3.fromRGB(0, 0, 255),
    Weapon = Color3.fromRGB(255, 255, 0)
}

-- Gelişmiş ESP Fonksiyonu
local function CreateESP(player)
    if not player.Character then return end
    
    local character = player.Character
    local highlight = Instance.new("Highlight")
    highlight.Name = player.Name .. "_ESP"
    highlight.Parent = ESPFolder
    highlight.Adornee = character
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    
    -- Rol kontrolü
    if player.Backpack:FindFirstChild("Gun") or character:FindFirstChild("Gun") then
        highlight.FillColor = Colors.Sheriff
        highlight.OutlineColor = Colors.Sheriff
    elseif player:GetAttribute("Murderer") or player.Backpack:FindFirstChild("Knife") or character:FindFirstChild("Knife") then
        highlight.FillColor = Colors.Murderer
        highlight.OutlineColor = Colors.Murderer
    else
        highlight.FillColor = Colors.Innocent
        highlight.OutlineColor = Colors.Innocent
    end
    
    -- İsim etiketi
    local BillboardGui = Instance.new("BillboardGui")
    local TextLabel = Instance.new("TextLabel")
    
    BillboardGui.Parent = character:WaitForChild("Head")
    BillboardGui.Adornee = character.Head
    BillboardGui.Size = UDim2.new(0, 200, 0, 50)
    BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
    BillboardGui.AlwaysOnTop = true
    
    TextLabel.Parent = BillboardGui
    TextLabel.BackgroundTransparency = 1
    TextLabel.Size = UDim2.new(1, 0, 1, 0)
    TextLabel.Text = player.Name
    TextLabel.TextColor3 = highlight.FillColor
    TextLabel.TextScaled = true
    TextLabel.Font = Enum.Font.GothamBold
end

-- Silah ESP Fonksiyonu
local function CreateWeaponESP()
    for _, obj in pairs(Workspace:GetChildren()) do
        if obj.Name == "GunDrop" or obj.Name == "Knife" then
            if not obj:FindFirstChild("WeaponESP") then
                local highlight = Instance.new("Highlight")
                highlight.Name = "WeaponESP"
                highlight.Parent = obj
                highlight.FillColor = Colors.Weapon
                highlight.OutlineColor = Colors.Weapon
                highlight.FillTransparency = 0.3
                highlight.OutlineTransparency = 0
                
                -- Mesafe etiketi
                local BillboardGui = Instance.new("BillboardGui")
                local TextLabel = Instance.new("TextLabel")
                
                BillboardGui.Parent = obj
                BillboardGui.Size = UDim2.new(0, 150, 0, 40)
                BillboardGui.StudsOffset = Vector3.new(0, 2, 0)
                BillboardGui.AlwaysOnTop = true
                
                TextLabel.Parent = BillboardGui
                TextLabel.BackgroundTransparency = 1
                TextLabel.Size = UDim2.new(1, 0, 1, 0)
                TextLabel.Text = obj.Name
                TextLabel.TextColor3 = Colors.Weapon
                TextLabel.TextScaled = true
            end
        end
    end
end

-- Otomatik Çiftçilik (DÜZGÜN ÇALIŞAN)
local function AutoFarm()
    while AutofarmEnabled and wait(1) do
        -- Para kasalarını ara
        for _, obj in pairs(Workspace:GetChildren()) do
            if obj.Name == "Crate" or obj.Name == "MoneyBag" then
                if obj:IsA("BasePart") then
                    local distance = (LocalPlayer.Character.HumanoidRootPart.Position - obj.Position).Magnitude
                    if distance < 50 then
                        -- Kasaya git
                        LocalPlayer.Character.HumanoidRootPart.CFrame = obj.CFrame + Vector3.new(0, 3, 0)
                        wait(0.5)
                        -- Kasa ile etkileşim (touch)
                        firetouchinterest(LocalPlayer.Character.HumanoidRootPart, obj, 0)
                        firetouchinterest(LocalPlayer.Character.HumanoidRootPart, obj, 1)
                    end
                end
            end
        end
        
        -- Görevleri kontrol et
        for _, obj in pairs(Workspace:GetChildren()) do
            if obj.Name == "Button" or obj.Name == "Lever" then
                local distance = (LocalPlayer.Character.HumanoidRootPart.Position - obj.Position).Magnitude
                if distance < 20 then
                    LocalPlayer.Character.HumanoidRootPart.CFrame = obj.CFrame + Vector3.new(0, 0, 2)
                    wait(0.3)
                    fireclickdetector(obj:FindFirstChildOfClass("ClickDetector"))
                end
            end
        end
    end
end

-- God Mod (ÇALIŞAN)
local function EnableGodMode()
    LocalPlayer.CharacterAdded:Connect(function(character)
        wait(1)
        if GodModeEnabled then
            local humanoid = character:WaitForChild("Humanoid")
            humanoid.MaxHealth = math.huge
            humanoid.Health = math.huge
            
            -- Hasar almama
            humanoid:GetPropertyChangedSignal("Health"):Connect(function()
                if humanoid.Health < math.huge then
                    humanoid.Health = math.huge
                end
            end)
        end
    end)
    
    if LocalPlayer.Character then
        local humanoid = LocalPlayer.Character:WaitForChild("Humanoid")
        humanoid.MaxHealth = math.huge
        humanoid.Health = math.huge
    end
end

-- Noclip Fonksiyonu
local function NoclipLoop()
    if NoclipEnabled and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                part.CanCollide = false
            end
        end
    end
end

-- Otomatik Silah Alma
local function AutoGetGun()
    while AutoGunEnabled and wait(0.5) do
        for _, obj in pairs(Workspace:GetChildren()) do
            if obj.Name == "GunDrop" then
                local distance = (LocalPlayer.Character.HumanoidRootPart.Position - obj.Position).Magnitude
                if distance < 30 then
                    LocalPlayer.Character.HumanoidRootPart.CFrame = obj.CFrame
                    wait(0.2)
                    firetouchinterest(LocalPlayer.Character.HumanoidRootPart, obj, 0)
                    firetouchinterest(LocalPlayer.Character.HumanoidRootPart, obj, 1)
                end
            end
        end
    end
end

-- GUI BÖLÜMLERİ --
local MainTab = Window:Tab("Ana Menü", "http://www.roblox.com/asset/?id=6023426915")
local VisualTab = Window:Tab("Görsel", "http://www.roblox.com/asset/?id=6023426915")
local AutoTab = Window:Tab("Otomatik", "http://www.roblox.com/asset/?id=6023426915")
local PlayerTab = Window:Tab("Oyuncu", "http://www.roblox.com/asset/?id=6023426915")
local MiscTab = Window:Tab("Ekstra", "http://www.roblox.com/asset/?id=6023426915")

-- ANA MENÜ --
MainTab:Toggle("God Mod", function(state)
    GodModeEnabled = state
    if GodModeEnabled then
        EnableGodMode()
        Library:Notification("God Mod Aktif", "Artık ölemezsiniz!")
    end
end)

MainTab:Toggle("Noclip", function(state)
    NoclipEnabled = state
    Library:Notification("Noclip " .. (state and "Aktif" or "Deaktif"), "")
end)

MainTab:Toggle("Hızlı Koşu", function(state)
    if LocalPlayer.Character then
        LocalPlayer.Character.Humanoid.WalkSpeed = state and 50 or 16
    end
end)

MainTab:Toggle("Yüksek Zıplama", function(state)
    if LocalPlayer.Character then
        LocalPlayer.Character.Humanoid.JumpPower = state and 100 or 50
    end
end)

MainTab:Button("TP Harita Ortası", function()
    local center = Workspace.Map:FindFirstChild("Center")
    if center then
        LocalPlayer.Character.HumanoidRootPart.CFrame = center.CFrame
    else
        LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(0, 10, 0)
    end
end)

-- GÖRSEL --
VisualTab:Toggle("ESP (Tüm Oyuncular)", function(state)
    ESPEnabled = state
    if ESPEnabled then
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                CreateESP(player)
            end
        end
        
        Players.PlayerAdded:Connect(function(player)
            CreateESP(player)
        end)
        
        Library:Notification("ESP Aktif", "Oyuncular görünür!")
    else
        for _, child in pairs(ESPFolder:GetChildren()) do
            child:Destroy()
        end
    end
end)

VisualTab:Toggle("Silah ESP", function(state)
    WeaponESPEnabled = state
    if WeaponESPEnabled then
        spawn(function()
            while WeaponESPEnabled do
                CreateWeaponESP()
                wait(2)
            end
        end)
    else
        for _, obj in pairs(Workspace:GetChildren()) do
            if obj:FindFirstChild("WeaponESP") then
                obj.WeaponESP:Destroy()
            end
        end
    end
end)

VisualTab:Toggle("Full Bright", function(state)
    if state then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.FogEnd = 100000
    else
        Lighting.Brightness = 1
        Lighting.FogEnd = 10000
    end
end)

-- OTOMATİK --
AutoTab:Toggle("Otomatik Çiftçilik", function(state)
    AutofarmEnabled = state
    if AutofarmEnabled then
        spawn(AutoFarm)
        Library:Notification("Autofarm Başladı", "Para toplanıyor...")
    end
end)

AutoTab:Toggle("Otomatik Öldürme", function(state)
    AutoKillEnabled = state
    spawn(function()
        while AutoKillEnabled do
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") then
                    local tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")
                    if tool and (tool.Name == "Knife" or tool.Name == "Gun") then
                        local distance = (LocalPlayer.Character.HumanoidRootPart.Position - player.Character.HumanoidRootPart.Position).Magnitude
                        if distance < 20 then
                            LocalPlayer.Character.HumanoidRootPart.CFrame = player.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -2)
                            wait(0.1)
                            tool:Activate()
                        end
                    end
                end
            end
            wait(0.3)
        end
    end)
end)

AutoTab:Toggle("Otomatik Silah Al", function(state)
    AutoGunEnabled = state
    if AutoGunEnabled then
        spawn(AutoGetGun)
    end
end)

-- OYUNCU --
PlayerTab:Dropdown("Oyuncu Seç", function(selected)
    local target = Players[selected]
    if target and target.Character then
        LocalPlayer.Character.HumanoidRootPart.CFrame = target.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
    end
end)

PlayerTab:Button("Tüm İnnocent'leri Öldür", function()
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")
            if tool and tool.Name == "Knife" then
                LocalPlayer.Character.HumanoidRootPart.CFrame = player.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -1)
                wait(0.1)
                tool:Activate()
                wait(0.2)
            end
        end
    end
end)

-- EKSTRA --
MiscTab:Button("Sunucuyu Kopyala", function()
    setclipboard("https://www.roblox.com/games/" .. game.PlaceId .. "/?jobId=" .. game.JobId)
    Library:Notification("Başarılı", "Sunucu linki kopyalandı!")
end)

MiscTab:Button("Discord", function()
    setclipboard("discord.gg/sibersube.com")
    Library:Notification("Discord", "Link kopyalandı!")
end)

MiscTab:Button("Script'i Yenile", function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/your-repo/mm2-script/main/script.lua"))()
end)

-- GUI KONTROLLERİ --
MiscTab:Button("GUI'yi Küçült", function()
    Library:Minimize()
end)

MiscTab:Button("GUI'yi Kapat", function()
    Library:Close()
end)

-- DÖNGÜLER --
-- Noclip döngüsü
RunService.Stepped:Connect(NoclipLoop)

-- ESP güncelleme döngüsü
spawn(function()
    while wait(5) do
        if ESPEnabled then
            for _, child in pairs(ESPFolder:GetChildren()) do
                child:Destroy()
            end
            
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer then
                    CreateESP(player)
                end
            end
        end
        
        if WeaponESPEnabled then
            CreateWeaponESP()
        end
    end
end)

-- Başlangıç mesajı
Library:Notification("ScriptStar MM2 v2", "discord.gg/sibersube.com\nScript başarıyla yüklendi!")
print("ScriptStar MM2 Menu v2 aktif!")
