-- BrainrotSpawner.lua

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local player = Players.LocalPlayer
local mouse = player:GetMouse()

-- Créer une interface utilisateur pour entrer les noms des brainrots
local screenGui = Instance.new("ScreenGui")
local frame = Instance.new("Frame")
local textBox = Instance.new("TextBox")
local spawnButton = Instance.new("TextButton")

screenGui.Parent = player:WaitForChild("PlayerGui")
frame.Size = UDim2.new(0, 200, 0, 100)
frame.Position = UDim2.new(0.5, -100, 0.5, -50)
frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
frame.Parent = screenGui

textBox.Size = UDim2.new(0, 180, 0, 30)
textBox.Position = UDim2.new(0.5, -90, 0, 10)
textBox.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
textBox.Text = "Entrez le nom du brainrot"
textBox.Parent = frame

spawnButton.Size = UDim2.new(0, 180, 0, 30)
spawnButton.Position = UDim2.new(0.5, -90, 0, 50)
spawnButton.BackgroundColor3 = Color3.fromRGB(0, 128, 0)
spawnButton.Text = "Spawner le brainrot"
spawnButton.TextColor3 = Color3.fromRGB(255, 255, 255)
spawnButton.Parent = frame

-- Fonction pour spawner un brainrot
local function spawnBrainrot(name)
    local brainrot = Instance.new("Model")
    brainrot.Name = name

    -- Ajouter les parties du brainrot (ajustez selon le modèle réel du brainrot)
    local part = Instance.new("Part")
    part.Size = Vector3.new(4, 1, 2)
    part.Position = Vector3.new(0, 1, 0)
    part.Anchored = true
    part.Parent = brainrot

    brainrot.Parent = workspace
end

-- Connecter le bouton à la fonction de spawner
spawnButton.MouseButton1Click:Connect(function()
    local name = textBox.Text
    if name ~= "" then
        spawnBrainrot(name)
    end
end)