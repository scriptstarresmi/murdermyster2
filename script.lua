-- Murder Mystery 2 ScriptStar Menu
-- by [Your Alias]

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

-- GUI Oluşturma
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("ScriptStar - MM2", "DarkTheme")

-- Ana Sekmeler
local MainTab = Window:NewTab("Ana")
local VisualTab = Window:NewTab("Görsel")
local AutoTab = Window:NewTab("Otomatik")
local MiscTab = Window:NewTab("Ekstra")

-- Ana Bölümleri
local MainSection = MainTab:NewSection("Temel Hileler")
local VisualSection = VisualTab:NewSection("ESP ve Görseller")
local AutoSection = AutoTab:NewSection("Otomatik İşlemler")
local MiscSection = MiscTab:NewSection("Diğer")

-- Değişkenler
local ESPEnabled = false
local AutofarmEnabled = false
local AutoKillEnabled = false
local GodModeEnabled = false
local ESPFolder = Instance.new("Folder", Workspace)
ESPFolder.Name = "ESP_Folder"

-- ESP Fonksiyonu
local function CreateESP(player)
    local character = player.Character or player.CharacterAdded:Wait()
    local highlight = Instance.new("Highlight")
    highlight.Parent = ESPFolder
    highlight.Adornee = character
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.FillColor = player.TeamColor.Color
    highlight.OutlineColor = Color3.new(1, 1, 1)
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
end

-- ESP Aç/Kapa
VisualSection:NewToggle("ESP (Herkesi Gör)", "Oyuncuları vurgular", function(state)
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
    else
        for _, child in pairs(ESPFolder:GetChildren()) do
            child:Destroy()
        end
    end
end)

-- God Mod (Deneysel)
MainSection:NewToggle("God Mod", "Ölümsüzlük", function(state)
    GodModeEnabled = state
    if GodModeEnabled then
        LocalPlayer.Character.Humanoid.MaxHealth = math.huge
        LocalPlayer.Character.Humanoid.Health = math.huge
    else
        LocalPlayer.Character.Humanoid.MaxHealth = 100
        LocalPlayer.Character.Humanoid.Health = 100
    end
end)

-- Otomatik Çiftçilik (Autofarm)
AutoSection:NewToggle("Otomatik Çiftçilik", "Sürekli para kazanır", function(state)
    AutofarmEnabled = state
    while AutofarmEnabled do
        -- Bu kısım oyun mekaniklerine göre güncellenmeli
        -- Örnek: Para drop'larını toplama, görev tamamlama
        wait(1)
    end
end)

-- Herkesi Otomatik Öldürme
AutoSection:NewToggle("Otomatik Öldürme", "Yakındaki herkesi öldür", function(state)
    AutoKillEnabled = state
    while AutoKillEnabled do
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Humanoid") then
                local tool = LocalPlayer.Character:FindFirstChildOfClass("Tool")
                if tool then
                    -- Saldırı simulasyonu (oyun mekaniğine bağlı)
                    firetouchinterest(tool.Handle, player.Character.HumanoidRootPart, 0)
                    firetouchinterest(tool.Handle, player.Character.HumanoidRootPart, 1)
                end
            end
        end
        wait(0.5)
    end
end)

-- Hızlı Koşu
MainSection:NewToggle("Hızlı Koşu", "Koşu hızını artırır", function(state)
    if state then
        LocalPlayer.Character.Humanoid.WalkSpeed = 50
    else
        LocalPlayer.Character.Humanoid.WalkSpeed = 16
    end
end)

-- Yüksek Zıplama
MainSection:NewToggle("Yüksek Zıplama", "Zıplama gücünü artırır", function(state)
    if state then
        LocalPlayer.Character.Humanoid.JumpPower = 100
    else
        LocalPlayer.Character.Humanoid.JumpPower = 50
    end
end)

-- Oyun Bilgileri
MiscSection:NewLabel("Sunucu ID: " .. game.JobId)
MiscSection:NewButton("Sunucuyu Kopyala", "Sunucu linkini kopyala", function()
    setclipboard("https://www.roblox.com/games/" .. game.PlaceId .. "/?jobId=" .. game.JobId)
end)

-- GUI Kapatma
MiscSection:NewButton("GUI'yi Kapat", "Menüyü gizle", function()
    Library:Destroy()
end)

print("ScriptStar MM2 Menu yüklendi!")
