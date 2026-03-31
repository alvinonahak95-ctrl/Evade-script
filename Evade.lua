if getgenv().VerokiHub then
loadstring(game:HttpGet("https://darahub.pages.dev/Module/ToastNotification.lua"))()
NotifyToast({title = "WARNING!",content = "Script Is Already Loaded, rejoin of you want to re-execute.",duration = 8,icon = "triangle-exclamation",iconColor = "#FFFF00"})
return end
getgenv().VerokiHub = true 

local checkcaller = checkcaller or function() return true end
local hookmetamethod = hookmetamethod or function(self, idx, func)
    local old = debug and debug.getmetatable and debug.getmetatable(self) and debug.getmetatable(self)[idx]
    if debug and debug.setmetatable then
        local mt = debug.getmetatable(self) or {}
        mt[idx] = function(...)
            if checkcaller() then return func(...) else return old and old(...) end
        end
        debug.setmetatable(self, mt)
    end
    return old
end
local firesignal = firesignal or function(signal, ...)
    if signal and signal:IsA("RBXScriptSignal") then
        local args = {...}
        task.spawn(function() signal:Fire(unpack(args)) end)
    end
end
local setfpscap = setfpscap or function(fps)
    if type(fps) == "number" then
        setfpscap = fps
        local RunService = game:GetService("RunService")
        local Stepped = RunService.Stepped:Connect(function() task.wait() end)
    end
end

local Fluent = loadstring(game:HttpGet("https://github.com/Vraigos/Fluent-Modded/releases/download/Test/main.lua"))()
local InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/Vraigos/Fluent-Modded/refs/heads/master/Addons/InterfaceManager.lua"))()
local SaveManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/Vraigos/Fluent-Modded/refs/heads/master/Addons/SaveManager.lua"))()

loadstring(game:HttpGet("https://raw.githubusercontent.com/BaiSoku1/Veroki/refs/heads/main/Module/DraconicLibBtn.lua"))()

if not getgenv().Fluent then getgenv().Fluent = Fluent end

if not workspace:FindFirstChild("SecurityPart") then
    local SecurityPart = Instance.new("Part")
    SecurityPart.Name = "SecurityPart"
    SecurityPart.Size = Vector3.new(10, 1, 10)
    SecurityPart.Position = Vector3.new(5000, 5000, 5000)
    SecurityPart.Anchored = true
    SecurityPart.CanCollide = true
    SecurityPart.Transparency = 1
    SecurityPart.CanTouch = false
    SecurityPart.Parent = workspace
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local camera = workspace.CurrentCamera
local Lighting = game:GetService("Lighting")


local function levenshtein(a, b)
    a, b = a:lower(), b:lower()
    local m, n = #a, #b
    if m == 0 then return n end
    if n == 0 then return m end
    local matrix = {}
    for i = 0, m do matrix[i] = {[0] = i} end
    for j = 0, n do matrix[0][j] = j end
    for i = 1, m do
        for j = 1, n do
            local cost = (a:sub(i,i) == b:sub(j,j)) and 0 or 1
            matrix[i][j] = math.min(matrix[i-1][j] + 1, matrix[i][j-1] + 1, matrix[i-1][j-1] + cost)
        end
    end
    return matrix[m][n]
end

local Window = Fluent:CreateWindow({Title = "Veroki Hub",SubTitle = "Overhaul by Baisoku/Syfta and Dara",TabWidth = 160,Size = UDim2.fromOffset(580, 460),Acrylic = true,Theme = "Dark",MinimizeKey = Enum.KeyCode.LeftControl})
local FloatingButton = loadstring(game:HttpGet("https://raw.githubusercontent.com/BaiSoku1/Veroki/refs/heads/main/Evade/flot",true))() FloatingButton.init(Window)

local executor = identifyexecutor()
if type(executor) == "table" then for key, value in pairs(executor) do print(key .. ": " .. tostring(value)) end elseif type(executor) == "string" then print("Executor: " .. executor) end

local MainTab = Window:AddTab({Title = "Main",Icon = "home"})
local AutoFarmsTab = Window:AddTab({Title = "Auto Farms",Icon = "coins"})
local CombatTab = Window:AddTab({Title = "Combat",Icon = "sword"})
local MiscTab = Window:AddTab({Title = "Misc",Icon = "star"})
local VisualTab = Window:AddTab({Title = "Visual",Icon = "diamond"})
local InfoTab = Window:AddTab({Title = "Info",Icon = "info"})
local ConfigTab = Window:AddTab({Title = "Configuration",Icon = "save"})
local ExtensionTab = Window:AddTab({Title = "Extension",Icon = "puzzle"})

if not getgenv().featureStates then getgenv().featureStates = {} end
getgenv().featureStates.AntiNextbot = false
getgenv().featureStates.AntiNextbotTeleportType = "Distance"
getgenv().featureStates.AntiNextbotDistance = 50
getgenv().featureStates.DistanceTeleport = 20
getgenv().featureStates.AntiNextbotSpawn = false
getgenv().featureStates.AntiNextbotSpawnType = "Spawn"
getgenv().featureStates.AntiNextbotSpawnDistance = 40
getgenv().featureStates.AntiNextbotTeleportDistance = 20

if not getgenv().espObjects then getgenv().espObjects = {} end
if not getgenv().espThreads then getgenv().espThreads = {} end
if not getgenv().tracerLines then getgenv().tracerLines = {} end

getgenv().DiscordInfo = getgenv().DiscordInfo or {ServerLink = "https://discord.gg/kzy6cAUVJ",ServerID = 1450681153680969874,NotificationShown = false}

InfoTab:AddParagraph({Title = "Veroki Hub Discord! :]",Content = "Join our Discord server for updates, support, and community!"})
InfoTab:AddButton({Title = "Copy Discord Link",Description = "Click to copy Discord invite link",Callback = function() setclipboard(getgenv().DiscordInfo.ServerLink) Fluent:Notify({Title = "Discord",Content = "Discord link copied to clipboard!",Duration = 3}) getgenv().DiscordInfo.NotificationShown = true end})
InfoTab:AddButton({Title = "Join Server",Description = "Teleport to Discord server",Callback = function() pcall(function() game:GetService("TeleportService"):Teleport(getgenv().DiscordInfo.ServerID, LocalPlayer) end) end})
InfoTab:AddParagraph({Title = "Credits",Content = "Script created by SYFTA\nUI Library: Fluent Modded\nSpecial thanks to all testers and supporters!"})

local function createESP(part, name, baseColor)
    if getgenv().espObjects[part] then return getgenv().espObjects[part] end
    local billboard = Instance.new("BillboardGui")
    billboard.Name = name .. "ESP"
    billboard.Adornee = part
    billboard.Size = UDim2.new(0, 180, 0, 40)
    billboard.StudsOffset = Vector3.new(0, 3.5, 0)
    billboard.AlwaysOnTop = true
    billboard.LightInfluence = 0
    billboard.MaxDistance = 500
    billboard.Parent = PlayerGui
    local label = Instance.new("TextLabel")
    label.Name = "Label"
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextStrokeTransparency = 0.25
    label.TextSize = 14
    label.Font = Enum.Font.GothamSemibold
    label.Text = ""
    label.TextColor3 = baseColor or Color3.fromRGB(255, 255, 255)
    label.Parent = billboard
    getgenv().espObjects[part] = {billboard = billboard, label = label, type = name}
    return getgenv().espObjects[part]
end

local function removeESP(part)
    if getgenv().espObjects[part] then
        getgenv().espObjects[part].billboard:Destroy()
        getgenv().espObjects[part] = nil
    end
end

local function cleanupESP()
    for part, data in pairs(getgenv().espObjects) do
        if data and data.billboard then data.billboard:Destroy() end
    end
    getgenv().espObjects = {}
    for name, thread in pairs(getgenv().espThreads) do
        if thread then coroutine.close(thread) getgenv().espThreads[name] = nil end
    end
end

MainTab:AddToggle("ESPPlayer", {Title = "ESP Player",Description = "Show player ESP",Default = false,Callback = function(state)
    getgenv().featureStates.EspPlayer = state
    if getgenv().espThreads["player"] then coroutine.close(getgenv().espThreads["player"]) getgenv().espThreads["player"] = nil end
    for part, data in pairs(getgenv().espObjects) do if data and data.type == "Player" then removeESP(part) end end
    if not state then return end
    getgenv().espThreads["player"] = coroutine.create(function()
        local function getDistance(pos)
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            return hrp and (pos - hrp.Position).Magnitude or 0
        end
        while getgenv().featureStates.EspPlayer do
            local folder = workspace:FindFirstChild("Game") and workspace.Game:FindFirstChild("Players")
            if folder then
                for _, char in ipairs(folder:GetChildren()) do
                    if not char:IsA("Model") then continue end
                    if char:GetAttribute("Team") == "Nextbot" then continue end
                    if char.Name == LocalPlayer.Name then continue end
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    if not hrp then continue end
                    local espData = getgenv().espObjects[hrp]
                    if not espData then espData = createESP(hrp, "Player", Color3.fromRGB(100, 180, 255)) end
                    if not espData or not espData.billboard or not espData.billboard.Parent then getgenv().espObjects[hrp] = nil continue end
                    local dist = getDistance(hrp.Position)
                    local downed = char:GetAttribute("Downed")
                    local downedTime = tonumber(char:GetAttribute("DownedTimeLeft")) or 0
                    local displayText, color
                    if downed == true then
                        color = Color3.fromRGB(255, 60, 60)
                        displayText = string.format('%s (Downed %.0f)', char.Name, downedTime)
                    elseif downed == false then
                        color = Color3.fromRGB(100, 255, 100)
                        displayText = string.format('%s\n%.0f studs', char.Name, dist)
                    else
                        color = Color3.fromRGB(100, 180, 255)
                        displayText = string.format('%s\n%.0f studs', char.Name, dist)
                    end
                    espData.label.Text = displayText
                    espData.label.TextColor3 = color
                end
            end
            task.wait(0.3)
        end
    end)
    coroutine.resume(getgenv().espThreads["player"])
end})

MainTab:AddToggle("ESPTicket", {Title = "ESP Ticket",Description = "Show ticket ESP",Default = false,Callback = function(state)
    getgenv().featureStates.EspTicket = state
    if getgenv().espThreads["ticket"] then coroutine.close(getgenv().espThreads["ticket"]) getgenv().espThreads["ticket"] = nil end
    for part, data in pairs(getgenv().espObjects) do if data and data.type == "Ticket" then removeESP(part) end end
    if not state then return end
    getgenv().espThreads["ticket"] = coroutine.create(function()
        local function getDistance(pos)
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            return hrp and (pos - hrp.Position).Magnitude or 0
        end
        while getgenv().featureStates.EspTicket do
            local ticketFolder = workspace:FindFirstChild("Game") and workspace.Game:FindFirstChild("Effects") and workspace.Game.Effects:FindFirstChild("Tickets")
            if ticketFolder then
                for _, ticketModel in ipairs(ticketFolder:GetChildren()) do
                    if not ticketModel:IsA("Model") then continue end
                    local part = ticketModel:FindFirstChildWhichIsA("BasePart")
                    if not part then continue end
                    local espData = getgenv().espObjects[part]
                    if not espData then espData = createESP(part, "Ticket", Color3.fromRGB(255, 255, 100)) end
                    if not espData or not espData.billboard or not espData.billboard.Parent then getgenv().espObjects[part] = nil continue end
                    local dist = getDistance(part.Position)
                    espData.label.Text = string.format("%s\n%.0f studs", ticketModel.Name, dist)
                end
            end
            task.wait(0.3)
        end
    end)
    coroutine.resume(getgenv().espThreads["ticket"])
end})

MainTab:AddToggle("ESPNextbot", {Title = "ESP Nextbot",Description = "Show nextbot ESP",Default = false,Callback = function(state)
    getgenv().featureStates.EspNextbot = state
    if getgenv().espThreads["nextbot"] then coroutine.close(getgenv().espThreads["nextbot"]) getgenv().espThreads["nextbot"] = nil end
    for part, data in pairs(getgenv().espObjects) do if data and data.type == "Nextbot" then removeESP(part) end end
    if not state then return end
    getgenv().espThreads["nextbot"] = coroutine.create(function()
        local function getDistance(pos)
            local char = LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            return hrp and (pos - hrp.Position).Magnitude or 0
        end
        while getgenv().featureStates.EspNextbot do
            local folder = workspace:FindFirstChild("Game") and workspace.Game:FindFirstChild("Players")
            if folder then
                for _, npc in ipairs(folder:GetChildren()) do
                    if not npc:IsA("Model") then continue end
                    if npc:GetAttribute("Team") ~= "Nextbot" then continue end
                    local part = npc:FindFirstChild("Root") or npc:FindFirstChild("Head") or npc:FindFirstChild("HumanoidRootPart") or npc:FindFirstChildWhichIsA("BasePart")
                    if not part then continue end
                    local espData = getgenv().espObjects[part]
                    if not espData then espData = createESP(part, "Nextbot", Color3.fromRGB(200, 100, 255)) end
                    if not espData or not espData.billboard or not espData.billboard.Parent then getgenv().espObjects[part] = nil continue end
                    local dist = getDistance(part.Position)
                    local color = Color3.fromRGB(200, 100, 255)
                    if dist <= 60 then
                        local t = math.max(0, math.min(1, (dist - 12) / 48))
                        color = Color3.new(1, 0.235 + 0.765 * t, 0.235)
                    end
                    espData.label.Text = string.format("%s\n%.0f studs", npc.Name, dist)
                    espData.label.TextColor3 = color
                end
            end
            task.wait(0.3)
        end
    end)
    coroutine.resume(getgenv().espThreads["nextbot"])
end})

getgenv().tracerThread = nil

local function cleanupTracers()
    for _, line in pairs(getgenv().tracerLines) do if line then pcall(function() line:Remove() end) end end
    getgenv().tracerLines = {}
end

MainTab:AddToggle("TracerDowned", {Title = "Tracer Downed Players",Description = "Show tracers to downed players",Default = false,Callback = function(state)
    getgenv().featureStates.TracerDowned = state
    if getgenv().tracerThread then coroutine.close(getgenv().tracerThread) getgenv().tracerThread = nil end
    cleanupTracers()
    if not state then return end
    getgenv().tracerThread = coroutine.create(function()
        while getgenv().featureStates.TracerDowned do
            cleanupTracers()
            local folder = workspace:FindFirstChild("Game") and workspace.Game:FindFirstChild("Players")
            if folder and camera then
                for _, char in ipairs(folder:GetChildren()) do
                    if not char:IsA("Model") then continue end
                    if char:GetAttribute("Team") == "Nextbot" then continue end
                    if char.Name == LocalPlayer.Name then continue end
                    if char:GetAttribute("Downed") ~= true then continue end
                    local hrp = char:FindFirstChild("HumanoidRootPart")
                    if not hrp then continue end
                    local pos, onScreen = camera:WorldToViewportPoint(hrp.Position)
                    if onScreen then
                        local tracer = Drawing.new("Line")
                        tracer.Color = Color3.fromRGB(255, 60, 60)
                        tracer.Thickness = 1.5
                        tracer.From = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y)
                        tracer.To = Vector2.new(pos.X, pos.Y)
                        tracer.Visible = true
                        table.insert(getgenv().tracerLines, tracer)
                    end
                end
            end
            task.wait(0.1)
        end
    end)
    coroutine.resume(getgenv().tracerThread)
end})

local LupenESPModule = loadstring(game:HttpGet("https://raw.githubusercontent.com/Ksjsowos/29401/refs/heads/main/Test%20Script/LupenESP.lua"))()
LupenESPModule:Init(Fluent, Options)

MainTab:AddToggle("LupenESPToggle", {Title = "ESP Lupen",Default = false,Callback = function(state) if state then LupenESPModule:Start() else LupenESPModule:Stop() end end})

-- auto vote
local AutoVoteConnection = nil
local AutoVoteModeConnection = nil

getgenv().featureStates.AutoVote = false
getgenv().featureStates.AutoVoteMode = false
getgenv().featureStates.SelectedMap = 1
getgenv().featureStates.SelectedVoteMode = 1

local function fireVoteServer(mapNumber)
    local stats = workspace:FindFirstChild("Game") and workspace.Game:FindFirstChild("Stats")
    if not stats or not stats:GetAttribute("Voting") then 
        return 
    end

    local eventsFolder = ReplicatedStorage:FindFirstChild("Events")
    if eventsFolder then
        local playerFolder = eventsFolder:FindFirstChild("Player")
        if playerFolder then
            local voteEvent = playerFolder:FindFirstChild("Vote")
            if voteEvent and voteEvent:IsA("RemoteEvent") then
                voteEvent:FireServer(mapNumber)
            end
        end
    end
end

local function startAutoVote()
    if AutoVoteConnection then AutoVoteConnection:Disconnect() end
    AutoVoteConnection = RunService.Heartbeat:Connect(function()
        fireVoteServer(getgenv().featureStates.SelectedMap)
    end)
end

local function stopAutoVote()
    if AutoVoteConnection then
        AutoVoteConnection:Disconnect()
        AutoVoteConnection = nil
    end
end

MainTab:AddDropdown("AutoVoteMap", {
    Title = "Auto Vote Map",
    Values = {"Map 1", "Map 2", "Map 3", "Map 4"},
    Default = "Map 1",
    Callback = function(value)
        if value == "Map 1" then
            getgenv().featureStates.SelectedMap = 1
        elseif value == "Map 2" then
            getgenv().featureStates.SelectedMap = 2
        elseif value == "Map 3" then
            getgenv().featureStates.SelectedMap = 3
        elseif value == "Map 4" then
            getgenv().featureStates.SelectedMap = 4
        end
    end
})

MainTab:AddToggle("AutoVoteToggle", {
    Title = "Auto Vote",
    Default = false,
    Callback = function(state)
        getgenv().featureStates.AutoVote = state
        if state then
            startAutoVote()
        else
            stopAutoVote()
        end
    end
})

MainTab:AddDropdown("AutoVoteMode", {
    Title = "Vote Mode",
    Values = {"Mode 1", "Mode 2", "Mode 3", "Mode 4"},
    Default = "Mode 1",
    Callback = function(value)
        if value == "Mode 1" then
            getgenv().featureStates.SelectedVoteMode = 1
        elseif value == "Mode 2" then
            getgenv().featureStates.SelectedVoteMode = 2
        elseif value == "Mode 3" then
            getgenv().featureStates.SelectedVoteMode = 3
        elseif value == "Mode 4" then
            getgenv().featureStates.SelectedVoteMode = 4
        end
    end
})

MainTab:AddToggle("AutoVoteModeToggle", {
    Title = "Auto Vote Game Mode",
    Default = false,
    Callback = function(state)
        getgenv().featureStates.AutoVoteMode = state
        if state then
            if AutoVoteModeConnection then AutoVoteModeConnection:Disconnect() end
            AutoVoteModeConnection = RunS
