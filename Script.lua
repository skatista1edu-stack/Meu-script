local OrionLib = loadstring(game:HttpGet(('https://raw.githubusercontent.com/shlexware/Orion/main/source')))()

local Window = OrionLib:MakeWindow({Name = "Blox Fruits HUB 2026 | No Key | All-In-One", HidePremium = false, SaveConfig = true, ConfigFolder = "ReplitHub"})

-- SERVICES
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local VirtualUser = game:GetService("VirtualUser")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

-- GLOBAL VARIABLES
_G.AutoFarm = false
_G.AutoAttack = false
_G.AutoSeaEvents = false
_G.FruitSniper = false
_G.AutoCollectAzure = false
_G.AutoLeviathan = false
_G.InfiniteJump = false
_G.NoClip = false
_G.WalkSpeed = 16
_G.SelectWeapon = "Melee"

-- TABS
local MainTab = Window:MakeTab({Name = "Main Farm", Icon = "rbxassetid://4483345998", PremiumOnly = false})
local SeaTab = Window:MakeTab({Name = "Sea Events", Icon = "rbxassetid://4483345998", PremiumOnly = false})
local FruitsTab = Window:MakeTab({Name = "Fruits & Items", Icon = "rbxassetid://4483345998", PremiumOnly = false})
local MiscTab = Window:MakeTab({Name = "Misc & Movement", Icon = "rbxassetid://4483345998", PremiumOnly = false})

-- NOTIFICATIONS
local function Notify(Title, Content)
    OrionLib:MakeNotification({
        Name = Title,
        Content = Content,
        Image = "rbxassetid://4483345998",
        Time = 5
    })
end

-- TWEEN FUNCTION
local function TweenTo(CFrameTarget)
    if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
    local HumanoidRootPart = LocalPlayer.Character.HumanoidRootPart
    local Distance = (HumanoidRootPart.Position - CFrameTarget.Position).Magnitude
    local Speed = 300
    local Time = Distance / Speed
    local Tween = TweenService:Create(HumanoidRootPart, TweenInfo.new(Time, Enum.EasingStyle.Linear), {CFrame = CFrameTarget})
    Tween:Play()
    return Tween
end

-- MAIN FARM TAB
MainTab:AddSection({Name = "Leveling"})

MainTab:AddToggle({
	Name = "Auto Farm Level",
	Default = false,
	Callback = function(Value)
		_G.AutoFarm = Value
        if Value then Notify("Auto Farm", "Iniciado!") end
	end    
})

MainTab:AddDropdown({
	Name = "Select Weapon",
	Default = "Melee",
	Options = {"Melee", "Sword", "Blox Fruit"},
	Callback = function(Value)
		_G.SelectWeapon = Value
	end    
})

MainTab:AddToggle({
	Name = "Fast Attack",
	Default = false,
	Callback = function(Value)
		_G.AutoAttack = Value
	end    
})

-- SEA EVENTS TAB
SeaTab:AddSection({Name = "Sea Automation"})

SeaTab:AddToggle({
	Name = "Auto Sea Events (SB/Terror/Shark)",
	Default = false,
	Callback = function(Value)
		_G.AutoSeaEvents = Value
	end    
})

SeaTab:AddToggle({
	Name = "Auto Collect Azure Ember",
	Default = false,
	Callback = function(Value)
		_G.AutoCollectAzure = Value
	end    
})

SeaTab:AddToggle({
	Name = "Auto Leviathan (Target Segments)",
	Default = false,
	Callback = function(Value)
		_G.AutoLeviathan = Value
	end    
})

-- FRUITS TAB
FruitsTab:AddSection({Name = "Fruit Sniper"})

FruitsTab:AddToggle({
	Name = "Auto Sniper Fruits",
	Default = false,
	Callback = function(Value)
		_G.FruitSniper = Value
	end    
})

FruitsTab:AddButton({
	Name = "Store All Fruits",
	Callback = function()
        -- Lógica para guardar frutas (Placeholder)
	end    
})

-- MISC TAB
MiscTab:AddSection({Name = "Player Settings"})

MiscTab:AddSlider({
	Name = "WalkSpeed",
	Min = 16,
	Max = 500,
	Default = 16,
	Increment = 1,
	ValueName = "Speed",
	Callback = function(Value)
		_G.WalkSpeed = Value
	end    
})

MiscTab:AddToggle({
	Name = "Infinite Jump",
	Default = false,
	Callback = function(Value)
		_G.InfiniteJump = Value
	end    
})

MiscTab:AddToggle({
	Name = "Noclip",
	Default = false,
	Callback = function(Value)
		_G.NoClip = Value
	end    
})

-- MAIN LOOPS
task.spawn(function()
    while task.wait() do
        pcall(function()
            -- Auto Farm & Attack Logic
            if _G.AutoFarm or _G.AutoSeaEvents or _G.AutoLeviathan then
                if _G.AutoAttack then
                    local Tool = LocalPlayer.Backpack:FindFirstChild(_G.SelectWeapon) or LocalPlayer.Character:FindFirstChild(_G.SelectWeapon)
                    if Tool then
                        LocalPlayer.Character.Humanoid:EquipTool(Tool)
                        VirtualUser:CaptureController()
                        VirtualUser:ClickButton1(Vector2.new(800, 600))
                    end
                end
            end
            
            -- Movement Settings
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                LocalPlayer.Character.Humanoid.WalkSpeed = _G.WalkSpeed
                if _G.NoClip then
                    for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
                        if v:IsA("BasePart") then v.CanCollide = false end
                    end
                end
            end
        end)
    end
end)

-- Sea Events Detection
task.spawn(function()
    while task.wait(1) do
        if _G.AutoSeaEvents then
            pcall(function()
                for _, v in pairs(Workspace.Enemies:GetChildren()) do
                    if v.Name:find("Sea Beast") or v.Name:find("Terror") or v.Name:find("Shark") then
                        TweenTo(v.HumanoidRootPart.CFrame * CFrame.new(0, 40, 0))
                    end
                end
            end)
        end
        if _G.AutoCollectAzure then
             for _, v in pairs(Workspace:GetChildren()) do
                if v.Name == "Azure Ember" then
                    LocalPlayer.Character.HumanoidRootPart.CFrame = v.CFrame
                end
            end
        end
    end
end)

-- Fruit Sniper Logic
task.spawn(function()
    while task.wait(1) do
        if _G.FruitSniper then
            for _, v in pairs(Workspace:GetDescendants()) do
                if v:IsA("Tool") and (v.Name:find("Fruit") or v:FindFirstChild("Handle")) then
                    LocalPlayer.Character.HumanoidRootPart.CFrame = v.Handle.CFrame
                end
            end
        end
    end
end)

-- Infinite Jump Request
game:GetService("UserInputService").JumpRequest:Connect(function()
	if _G.InfiniteJump then
		LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState("Jumping")
	end
end)

-- Anti-AFK Logic
LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

OrionLib:Init()
Notify("HUB PRONTO", "Aproveite o script 2026!")
