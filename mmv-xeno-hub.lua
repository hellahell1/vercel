local __XenoMMV = {}
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
if getgenv().__XenoAnimationsCleanup then
    pcall(getgenv().__XenoAnimationsCleanup)
end

if getgenv().BombJumpCleanup then
    pcall(getgenv().BombJumpCleanup)
end
if getgenv().__XenoSessionKill then
    pcall(getgenv().__XenoSessionKill)
end

for _, v1 in ipairs({CoreGui, LocalPlayer:WaitForChild("PlayerGui")}) do
    for _, v2 in
        ipairs(
            {"XenoHubMMVUtility", "XenoHubFloatingButtons", "XenoHubToasts", "XenoMM2Utility", "XenoFloatingButtons", "XenoToasts", "XenoFOVCircle"}
        )
    do
        local v3 = v1:FindFirstChild(v2)
        if v3 then
            v3:Destroy()
        end
    end
end

pcall(function()
    local WeaponService = require(game:GetService("ReplicatedStorage").ClientServices.WeaponService)
    if WeaponService and _G.__XenoOrigGMTCF then
        WeaponService.GetMouseTargetCFrame = _G.__XenoOrigGMTCF
        WeaponService.GetTargetPosition = _G.__XenoOrigGTP
    end
end)
_G.__XenoWeaponServicePatched = nil
_G.__XenoOrigGMTCF = nil
_G.__XenoOrigGTP = nil
local tbl = {}

__XenoMMV.__XenoTrackConn = function(arg1)
    if arg1 then
        table.insert(tbl, arg1)
    end
    return arg1
end

local flag = true

getgenv().__XenoSessionKill = function()
    flag = false

    for _, v1 in ipairs(tbl) do
        pcall(function()
            v1:Disconnect()
        end)
    end

    tbl = {}
end

getgenv().__XenoSessionAlive = function()
    return flag
end

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local VirtualUser = game:GetService("VirtualUser")
local CurrentRoundClient
local WeaponService
pcall(function()
    require(ReplicatedStorage.Modules.ProfileData)
end)
pcall(function()
    require(ReplicatedStorage.Modules.InventoryModule)
end)
pcall(function()
    require(ReplicatedStorage.Database.Sync)
end)
pcall(function()
    CurrentRoundClient = require(ReplicatedStorage.Modules.CurrentRoundClient)
end)
pcall(function()
    WeaponService = require(ReplicatedStorage.ClientServices.WeaponService)
end)

local tbl1 = {
    FlingMurderer = false,
    FlingSheriff = false,
    FlingSelected = false,
    
    AntiAFK = false,
    AutoGrabGun = false,
    AutoGrabGunDistance = 5000,
    AutoShoot = false,
    KnifeAura = false,
    Camlock = false,
    ESP = false,
    ESPNames = true,
    ESPDistance = false,
    GunESP = true,
    AutoSave = true,
    AntiFling = false,
    InfiniteJump = false,
    Noclip = false,
    AutoWalkSpeed = false,
    AutoJumpPower = false,
    SilentAim = false,
    SilentAimFOV = 2000,
    KnifeSilentAim = false,
    KnifeAimFOV = 360,
    KnifeAimDistance = 3000,
    KnifeAimSticky = true,
    GunAimWallCheck = true,
    ClickSounds = true,
    GunAimHead = false,
    GunAimPrediction = true,
    GunAimJump = true,
    GunAimProtect = true,
    RemoveCoins = false,
    DisableParticles = false,
    AntiLag = false,
    ShootAutoEquip = true,
    ShootWaitClear = true,
    
    
    
    GunAimLead = 100,
    KnifeRadius = 10,
    ShowKnifeAura = false,
    ESPInnocent = false,
    ShowRoleInstantly = false,
    ESPMurderer = false,
    ESPSheriff = false,
    WalkSpeed = 16,
    JumpPower = 50,
    AnimationSpeedPercent = 100,
    EmoteSpeedPercent = 100,
    AnimationAutoLoad = true,
    AnimationEmoteHold = false
}

local HttpService = game:GetService("HttpService")
local CONFIG_FOLDER = "XenoHub"
local CONFIG_FILE = CONFIG_FOLDER .. "/MMV_Config.json"
local configKeys = {
    "FlingMurderer", "FlingSheriff", "FlingSelected", "AntiAFK",
    "AutoGrabGun", "AutoGrabGunDistance", "AutoShoot", "KnifeAura", "Camlock", "ESP", "ESPNames", "ESPInnocent", "ShowRoleInstantly", "ESPMurderer", "ESPSheriff", "ShowKnifeAura",
    "ESPDistance", "GunESP", "AutoSave", "AntiFling", "InfiniteJump", "Noclip",
    "AutoWalkSpeed", "AutoJumpPower", "SilentAim", "KnifeSilentAim",
    
    "KnifeAimSticky", "GunAimWallCheck", "GunAimLead", "ClickSounds",
    "GunAimHead", "GunAimPrediction", "GunAimJump", "GunAimProtect", "ShootAutoEquip",
    "ShootWaitClear", 
    "KnifeRadius", "WalkSpeed", "JumpPower",
    "RemoveCoins", "AntiLag",
     "Notifications", "Animations", "AnimationSpeedPercent", "EmoteSpeedPercent",
    "AnimationAutoLoad", "AnimationEmoteHold", "FloatingEnabled", "FloatingLocked"
}

__XenoMMV.loadConfig = function()
    if type(readfile) ~= "function" or type(isfile) ~= "function" then return end
    local ok, data = pcall(function()
        if not isfile(CONFIG_FILE) then return nil end
        return HttpService:JSONDecode(readfile(CONFIG_FILE))
    end)
    if not ok or type(data) ~= "table" then return end
    for _, key in ipairs(configKeys) do
        local value = data[key]
        if value ~= nil and type(value) == type(tbl1[key]) then tbl1[key] = value end
    end
    if type(data.EnabledFloating) == "table" then tbl1.EnabledFloating = data.EnabledFloating end
    if type(data.FloatingButtonSettings) == "table" and data.Layout == 11 then tbl1.FloatingButtonSettings = data.FloatingButtonSettings end
    if type(data.Positions) == "table" and data.Layout == 11 then tbl1.Positions = data.Positions end
    if type(data.Hotkeys) == "table" then
        for key, name in pairs(data.Hotkeys) do
            if type(name) == "string" and Enum.KeyCode[name] then tbl1.Hotkeys[key] = Enum.KeyCode[name] end
        end
    end
end

local saveConfig

saveConfig = function(force)
    if not force and not tbl1.AutoSave then return end
    if type(writefile) ~= "function" then return end
    local data = {}
    for _, key in ipairs(configKeys) do data[key] = tbl1[key] end
    data.EnabledFloating = tbl1.EnabledFloating
    data.FloatingButtonSettings = tbl1.FloatingButtonSettings
    data.Positions = tbl1.Positions
    data.Layout = 11
    data.Hotkeys = {}
    for key, value in pairs(tbl1.Hotkeys) do data.Hotkeys[key] = value.Name end
    pcall(function()
        if type(makefolder) == "function" and type(isfolder) == "function" and not isfolder(CONFIG_FOLDER) then
            makefolder(CONFIG_FOLDER)
        end
        writefile(CONFIG_FILE, HttpService:JSONEncode(data))
    end)
end

tbl1.SelectedPlayerUserId = nil
tbl1.Notifications = true
tbl1.Animations = true
tbl1.GuiTransparency = 25

tbl1.Hotkeys = {
    ToggleGui = Enum.KeyCode.BackSlash,
    Camlock = Enum.KeyCode.V,
    ShootMurderer = Enum.KeyCode.Q,
    KillAll = Enum.KeyCode.N,
    AutoWalkSpeed = Enum.KeyCode.Y,
    SilentAim = Enum.KeyCode.H
}

tbl1.FloatingEnabled = true
tbl1.FloatingLocked = false
tbl1.EnabledFloating = {}
tbl1.Positions = {}
pcall(__XenoMMV.loadConfig)
tbl1.SilentAimFOV = 2000
tbl1.KnifeAimFOV = 2000
tbl1.KnifeAimDistance = 3000
for old, new in pairs({Shoot = "ShootMurderer", SpeedGlitch = "AutoWalkSpeed"}) do
    if tbl1.EnabledFloating[old] then
        tbl1.EnabledFloating[new], tbl1.EnabledFloating[old] = true, nil
    end
end
tbl1.Camlock = false
tbl1.GuiTransparency = 35
if tbl1.ESP and not (tbl1.ESPInnocent or tbl1.ESPMurderer or tbl1.ESPSheriff) then
    tbl1.ESPInnocent, tbl1.ESPMurderer, tbl1.ESPSheriff = true, true, true
end
tbl1.ESP = tbl1.ESPInnocent or tbl1.ESPMurderer or tbl1.ESPSheriff
pcall(function() settings().Rendering.EagerBulkExecution = false end)
local __XenoBombJumpTrigger

local tbl2 = {
    Camlock = "Camlock",
    AutoShoot = "Auto Shoot",
    KillAll = "Kill All",
    AutoWalkSpeed = "Auto WalkSpeed",
    Noclip = "Noclip",
    GrabGun = "Grab Gun",
    SilentAim = "Silent Aim",
    ShootMurderer = "Shoot Murderer",
    KnifeSilentAim = "Knife Silent Aim",
    BombJump = "Bomb Jump"
}

local tbl3 = {
    "Camlock", "AutoShoot",
    "KillAll",
    "GrabGun", "AutoWalkSpeed",
    "Noclip",
    "SilentAim",
    "ShootMurderer",
    "KnifeSilentAim",
    "BombJump"
}

local tbl4 = {"ToggleGui", "Camlock", "ShootMurderer", "KillAll", "AutoWalkSpeed", "SilentAim"}

local tbl5 = {
    ToggleGui = "Toggle GUI",
    Camlock = "Camlock",
    ShootMurderer = "Shoot Murderer",
    KillAll = "Kill All",
    AutoWalkSpeed = "Auto WalkSpeed",
    SilentAim = "Silent Aim"
}

local tbl6 = {}
local lastRebindAt = 0

local function func(arg1, arg2)
    tbl6[arg1] = tbl6[arg1] or {}
    table.insert(tbl6[arg1], arg2)
end

local function func1(arg1, arg2)
    if tbl1[arg1] == arg2 then
        return
    end

    tbl1[arg1] = arg2
    if saveConfig then task.defer(saveConfig) end

    if tbl6[arg1] then
        for _, v1 in ipairs(tbl6[arg1]) do
            if tbl1[arg1] ~= arg2 then
                break
            end
            pcall(v1, arg2)
        end
    end
end

local function func2(player)
    return player and player.Character
end

__XenoMMV.func3 = function(arg1)
    local v1 = func2(arg1)
    return v1 and v1:FindFirstChild("HumanoidRootPart")
end

__XenoMMV.func4 = function(arg1)
    local v1 = func2(arg1)
    return v1 and v1:FindFirstChildOfClass("Humanoid")
end

__XenoMMV.func5 = function(arg1)
    local v1 = __XenoMMV.func4(arg1)
    return v1 and v1.Health > 0
end

__XenoMMV.func6 = function(player, arg2)
    local v1 = arg2 == "Weapon_Knife" and "Knife" or arg2 == "Weapon_Gun" and "Gun"
        for slot = 1, 2 do
        local v2
        if slot == 1 then
            v2 = player:FindFirstChild("Backpack")
        else
            v2 = player.Character
        end
        if v2 then
            for _, child in ipairs(v2:GetChildren()) do
                if child:IsA("Tool") then
                    local ok, result = pcall(function()
                        return child:HasTag(arg2)
                    end)

                    if ok and result then
                        return true
                    end

                    if v1 and child.Name == v1 then
                        return true
                    end
                end
            end
        end
    end

    return false
end

__XenoMMV.func7 = function()
    if CurrentRoundClient then
        local ok, result = pcall(function()
            if CurrentRoundClient.PlayerData then
                for _, v1 in pairs(CurrentRoundClient.PlayerData) do
                    if v1.Role then
                        local str = tostring(v1.Role)
                        if
                            str == "Murderer"
                                or str == "Sheriff"
                                or str == "Hero"
                                or str == "Survivor"
                                or str == "Zombie"
                        then
                            return true
                        end
                    end
                end
            end
            return false
        end)
        if ok and result then
            return true
        end
    end

    for _, player in ipairs(Players:GetPlayers()) do
        if __XenoMMV.func6(player, "Weapon_Knife") or __XenoMMV.func6(player, "Weapon_Gun") then
            return true
        end
    end

    return false
end

__XenoMMV.func7Raw = __XenoMMV.func7
__XenoMMV.func7Cache = {at = -1, value = false}
__XenoMMV.func7 = function()
    local cache = __XenoMMV.func7Cache
    local now = os.clock()
    if now - cache.at >= 0.25 then
        cache.value = __XenoMMV.func7Raw()
        cache.at = now
    end
    return cache.value
end

__XenoMMV.gunHeldByAnyone = function()
    for _, player in ipairs(Players:GetPlayers()) do
        if __XenoMMV.func6(player, "Weapon_Gun") and __XenoMMV.func5(player) then
            return true
        end
    end
    return false
end

__XenoMMV.func8Raw = function(arg1)
    if not arg1 then
        return "Unknown"
    end

    if __XenoMMV.func6(arg1, "Weapon_Knife") then
        return "Murderer"
    end
    if __XenoMMV.func6(arg1, "Weapon_Gun") then
        return "Sheriff"
    end

    local roundData = CurrentRoundClient and CurrentRoundClient.PlayerData
    if roundData then
        local playerData = roundData[arg1.Name]
            or roundData[arg1.UserId]
            or roundData[tostring(arg1.UserId)]
        if playerData and playerData.Role then
            local role = tostring(playerData.Role)
            if role == "Murderer" then
                return "Murderer"
            elseif role == "Sheriff" or role == "Hero" then
                return __XenoMMV.gunHeldByAnyone() and "Innocent" or "Sheriff"
            elseif role == "Innocent" or role == "Survivor" or role == "Zombie" then
                return "Innocent"
            end
        end
    end

    if not __XenoMMV.func7() then
        return "Lobby"
    end
    if __XenoMMV.func6(arg1, "Weapon_Knife") then
        return "Murderer"
    end
    if __XenoMMV.func6(arg1, "Weapon_Gun") then
        return "Sheriff"
    end
    if __XenoMMV.func5(arg1) then
        return "Innocent"
    end
    return "Unknown"
end

__XenoMMV.roleCache = setmetatable({}, {__mode = "k"})
__XenoMMV.func8 = function(player)
    if not player then
        return "Unknown"
    end
    local entry = __XenoMMV.roleCache[player]
    local now = os.clock()
    if not entry or now - entry.at >= 0.2 then
        entry = {at = now, role = __XenoMMV.func8Raw(player)}
        __XenoMMV.roleCache[player] = entry
    end
    return entry.role
end

__XenoMMV.func9 = function()
    for _, player in ipairs(Players:GetPlayers()) do
        if __XenoMMV.func5(player) and __XenoMMV.func8(player) == "Murderer" then
            return player
        end
    end
    return nil
end

__XenoMMV.func10 = function()
    for _, player in ipairs(Players:GetPlayers()) do
        if __XenoMMV.func5(player) and __XenoMMV.func8(player) == "Sheriff" then
            return player
        end
    end
    return nil
end

__XenoMMV.func11 = function()
    return (__XenoMMV.func8(LocalPlayer))
end

__XenoMMV.getFreshPlayerRole = function(player, roundData)
    if not player then return nil end
    local playerData = roundData and (
        roundData[player.Name]
        or roundData[player.UserId]
        or roundData[tostring(player.UserId)]
    )
    if type(playerData) == "table" and playerData.Role ~= nil then
        local role = tostring(playerData.Role)
        if role == "Murderer" then return "Murderer" end
        if role == "Sheriff" or role == "Hero" then return "Sheriff" end
        if role == "Innocent" or role == "Survivor" or role == "Zombie" then return "Innocent" end
        return nil
    end
    if __XenoMMV.func6(player, "Weapon_Knife") then return "Murderer" end
    if __XenoMMV.func6(player, "Weapon_Gun") then return "Sheriff" end
    return nil
end

__XenoMMV.detectLocalRoleInstantly = function()
    local roundData = CurrentRoundClient and CurrentRoundClient.PlayerData
    local localRole = __XenoMMV.getFreshPlayerRole(LocalPlayer, roundData)
    if localRole == "Murderer" or localRole == "Sheriff" then
        return localRole
    end

    local hasMurderer = false
    local hasSheriff = false
    local roundActive = false
    for _, player in ipairs(Players:GetPlayers()) do
        local role = __XenoMMV.getFreshPlayerRole(player, roundData)
        if role == "Murderer" then
            roundActive = true
            if player ~= LocalPlayer then hasMurderer = true end
        elseif role == "Sheriff" then
            roundActive = true
            if player ~= LocalPlayer then hasSheriff = true end
        end
    end

    if not roundActive then return nil end
    if not hasMurderer then return "Murderer" end
    if not hasSheriff then return "Sheriff" end
    return "Innocent"
end

local tbl7 = {
    dark = Color3.fromRGB(13, 14, 20),
    panel = Color3.fromRGB(23, 25, 35),
    slot = Color3.fromRGB(39, 42, 58),
    border = Color3.fromRGB(56, 60, 82),
    text = Color3.fromRGB(240, 242, 250),
    dim = Color3.fromRGB(150, 156, 182),
    faint = Color3.fromRGB(102, 108, 134),
    pink = Color3.fromRGB(124, 110, 255),
    cyan = Color3.fromRGB(104, 200, 255),
    yellow = Color3.fromRGB(255, 204, 90),
    green = Color3.fromRGB(70, 210, 150),
    red = Color3.fromRGB(240, 86, 112),
    orange = Color3.fromRGB(255, 158, 82)
}

local v4 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local ViewportSize = Workspace.CurrentCamera.ViewportSize
local v5 = ViewportSize.X < 900 or ViewportSize.Y < 500
local num = 1

if v4 and v5 then
    num = 0.6
elseif v4 then
    num = 0.75
end

tbl1.FloatingButtonSettings = tbl1.FloatingButtonSettings or {}
__XenoMMV.funcFloatingButtonSettings = function(buttonName)
    local isToggleGui = buttonName == "ToggleGui"
    local defaults = isToggleGui
        and {Size = 1, Width = 50, Length = 48}
        or {Size = 1, Width = 104, Length = 46}
    local settings = tbl1.FloatingButtonSettings[buttonName]
    if type(settings) ~= "table" then
        settings = {}
        tbl1.FloatingButtonSettings[buttonName] = settings
    end
    for key, value in pairs(defaults) do
        if type(settings[key]) ~= "number" then
            settings[key] = value
        end
    end
    settings.Size = math.clamp(settings.Size, 0.5, 2.5)
    settings.Width = math.clamp(settings.Width, 50, 400)
    settings.Length = math.clamp(settings.Length, 36, 300)
    return settings
end

__XenoMMV.func12 = function(arg1)
    local frame = Instance.new("Frame")
    frame.BorderSizePixel = 0
    frame.BackgroundColor3 = tbl7.panel

    for k, v1 in pairs(arg1 or {}) do
        frame[k] = v1
    end

    return frame
end

__XenoMMV.func13 = function(arg1, arg2)
    local uiCorner = Instance.new("UICorner", arg1)
    uiCorner.CornerRadius = UDim.new(0, arg2 or 8)
    return uiCorner
end

__XenoMMV.func14 = function(arg1, arg2, arg3)
    return
        TweenService:Create(arg1, TweenInfo.new(tbl1.Animations and (arg3 or 0.15) or 0, Enum.EasingStyle.Quart), arg2):Play()
end

__XenoMMV.pointerDrag = function(handle, onStart, onMove, onEnd)
    local active, origin, moved
    handle.InputBegan:Connect(function(input)
        local kind = input.UserInputType
        if kind ~= Enum.UserInputType.Touch and kind ~= Enum.UserInputType.MouseButton1 then return end
        if input.UserInputState ~= Enum.UserInputState.Begin then return end
        if active and active.UserInputState ~= Enum.UserInputState.End and active.UserInputState ~= Enum.UserInputState.Cancel then return end
        active, origin, moved = input, input.Position, false
        onStart(input)
    end)
    local changed = __XenoMMV.__XenoTrackConn(UserInputService.InputChanged:Connect(function(input)
        if not active then return end
        local mouse = active.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement
        if input ~= active and not mouse then return end
        local delta = input.Position - origin
        if delta.Magnitude > 6 then moved = true end
        onMove(delta, input, moved)
    end))
    local ended = __XenoMMV.__XenoTrackConn(UserInputService.InputEnded:Connect(function(input)
        if not active then return end
        local mouse = active.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseButton1
        if input ~= active and not mouse then return end
        active = nil
        onEnd(moved)
    end))
    handle.Destroying:Connect(function()
        changed:Disconnect()
        ended:Disconnect()
    end)
end

local xenoHubMMVUtility = Instance.new("ScreenGui")
xenoHubMMVUtility.Name = "XenoHubMMVUtility"
xenoHubMMVUtility.ResetOnSpawn = false
xenoHubMMVUtility.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
xenoHubMMVUtility.IgnoreGuiInset = true
xenoHubMMVUtility.DisplayOrder = 2147483646
xenoHubMMVUtility.Parent = LocalPlayer.PlayerGui
local xenoHubFloatingButtons = Instance.new("ScreenGui")
xenoHubFloatingButtons.Name = "XenoHubFloatingButtons"
xenoHubFloatingButtons.ResetOnSpawn = false
xenoHubFloatingButtons.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
xenoHubFloatingButtons.IgnoreGuiInset = true
xenoHubFloatingButtons.DisplayOrder = 2147483645
xenoHubFloatingButtons.Parent = LocalPlayer.PlayerGui
local xenoHubToasts = Instance.new("ScreenGui")
xenoHubToasts.Name = "XenoHubToasts"
xenoHubToasts.ResetOnSpawn = false
xenoHubToasts.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
xenoHubToasts.IgnoreGuiInset = true
xenoHubToasts.DisplayOrder = 2147483647
xenoHubToasts.Parent = LocalPlayer.PlayerGui
task.spawn(function()
    while xenoHubMMVUtility.Parent and flag do
        if xenoHubMMVUtility.DisplayOrder ~= 2147483646 then
            xenoHubMMVUtility.DisplayOrder = 2147483646
        end

        if
            xenoHubFloatingButtons
                and xenoHubFloatingButtons.Parent
                and xenoHubFloatingButtons.DisplayOrder ~= 2147483645
        then
            xenoHubFloatingButtons.DisplayOrder = 2147483645
        end

        if
            xenoHubToasts and xenoHubToasts.Parent and xenoHubToasts.DisplayOrder ~= 2147483647
        then
            xenoHubToasts.DisplayOrder = 2147483647
        end

        task.wait(3)
    end
end)
local tbl8 = {}

__XenoMMV.func15 = function()
    local v1 = tbl1.GuiTransparency / 100
    for _, v2 in ipairs(tbl8) do
        if v2 and v2.Parent and not v2:GetAttribute("__noFade") then
            pcall(function()
                if
                    v2:IsA("Frame")
                        or v2:IsA("TextButton")
                        or v2:IsA("TextBox")
                        or v2:IsA("ScrollingFrame")
                        or v2:IsA("ImageLabel")
                        or v2:IsA("ImageButton")
                then
                    local __origBG = v2:GetAttribute("__origBG")

                    if __origBG == nil then
                        __origBG = v2.BackgroundTransparency
                        v2:SetAttribute("__origBG", __origBG)
                    end

                    if __origBG < 1 then
                        v2.BackgroundTransparency = math.clamp(__origBG + v1 * (1 - __origBG), 0, 1)
                    end
                end

                if v2:IsA("TextLabel") or v2:IsA("TextButton") or v2:IsA("TextBox") then
                    local __origTT = v2:GetAttribute("__origTT")

                    if __origTT == nil then
                        __origTT = v2.TextTransparency
                        v2:SetAttribute("__origTT", __origTT)
                    end

                    v2.TextTransparency = math.clamp(__origTT + v1 * (1 - __origTT), 0, 1)
                end

                if v2:IsA("ImageLabel") or v2:IsA("ImageButton") then
                    local __origIT = v2:GetAttribute("__origIT")

                    if __origIT == nil then
                        __origIT = v2.ImageTransparency
                        v2:SetAttribute("__origIT", __origIT)
                    end

                    v2.ImageTransparency = math.clamp(__origIT + v1 * (1 - __origIT), 0, 1)
                end

                if v2:IsA("UIStroke") then
                    local __origST = v2:GetAttribute("__origST")

                    if __origST == nil then
                        __origST = v2.Transparency
                        v2:SetAttribute("__origST", __origST)
                    end

                    v2.Transparency = math.clamp(__origST + v1 * (1 - __origST), 0, 1)
                end
            end)
        end
    end
end

__XenoMMV.func16 = function(arg1)
    table.insert(tbl8, arg1)
end

func("GuiTransparency", __XenoMMV.func15)
local toastViewport = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(800, 600)
local toastWidth = math.max(180, math.min(300, toastViewport.X - 24))
local frame = Instance.new("Frame", xenoHubToasts)
frame.Size = UDim2.new(0, toastWidth + 16, 1, -20)
frame.Position = UDim2.new(0.5, -(toastWidth + 16) / 2, 0, 4)
frame.BackgroundTransparency = 1
frame.ZIndex = 100
local uiListLayout = Instance.new("UIListLayout", frame)
uiListLayout.Padding = UDim.new(0, 8)
uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Top
local num1 = 0

local liveToasts = {}

local function dropToast(key)
    local entry = liveToasts[key]
    if not entry then return end
    liveToasts[key] = nil
    local scale = entry.card:FindFirstChildOfClass("UIScale")
    if scale then
        TweenService:Create(scale, TweenInfo.new(tbl1.Animations and 0.18 or 0, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Scale = 0}):Play()
    end
    task.delay(0.2, function() entry.card:Destroy() end)
end

__XenoMMV.clearToasts = function()
    local keys = {}
    for key in pairs(liveToasts) do table.insert(keys, key) end
    for _, key in ipairs(keys) do dropToast(key) end
end

__XenoMMV.func17 = function(title, message, kind)
    if not tbl1.Notifications then
        return
    end
    local key = tostring(title) .. "\0" .. tostring(message)
    local entry = liveToasts[key]
    local duration = tbl1.Animations and 0.25 or 0

    if not entry then
        local oldestKey, oldest, total = nil, math.huge, 0
        for otherKey, other in pairs(liveToasts) do
            total += 1
            if other.order < oldest then
                oldestKey, oldest = otherKey, other.order
            end
        end
        if total >= 3 then dropToast(oldestKey) end

        num1 += 1
        local color = kind == "error" and tbl7.red or kind == "warn" and tbl7.yellow or tbl7.pink
        local card = Instance.new("Frame")
        card.Size = UDim2.new(0, math.min(270, toastWidth), 0, 44)
        card.LayoutOrder = num1
        card.BackgroundColor3 = tbl7.panel
        card.BorderSizePixel = 0
        Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)
        local stroke = Instance.new("UIStroke", card)
        stroke.Color = color
        stroke.Transparency = 0.45
        local bar = Instance.new("Frame", card)
        bar.Size = UDim2.new(0, 4, 1, -18)
        bar.Position = UDim2.new(0, 9, 0, 9)
        bar.BackgroundColor3 = color
        bar.BorderSizePixel = 0
        Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 2)

        local function line(text, y, size, textColor, font)
            local item = Instance.new("TextLabel", card)
            item.BackgroundTransparency = 1
            item.Size = UDim2.new(1, -62, 0, 16)
            item.Position = UDim2.new(0, 21, 0, y)
            item.Text = text
            item.TextSize = size
            item.TextColor3 = textColor
            item.Font = font
            item.TextXAlignment = Enum.TextXAlignment.Left
            item.TextTruncate = Enum.TextTruncate.AtEnd
        end
        line(tostring(title), 6, 12, tbl7.text, Enum.Font.GothamBlack)
        line(tostring(message or ""), 22, 11, tbl7.dim, Enum.Font.GothamMedium)

        local badge = Instance.new("TextLabel", card)
        badge.Size = UDim2.new(0, 30, 0, 22)
        badge.Position = UDim2.new(1, -38, 0.5, -11)
        badge.BackgroundColor3 = color
        badge.BorderSizePixel = 0
        badge.TextColor3 = tbl7.dark
        badge.Font = Enum.Font.GothamBlack
        badge.TextSize = 12
        badge.Visible = false
        Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 11)

        local scale = Instance.new("UIScale", card)
        scale.Scale = 0.6
        card.Parent = frame
        TweenService:Create(scale, TweenInfo.new(duration, Enum.EasingStyle.Back), {Scale = 1}):Play()
        entry = {card = card, badge = badge, scale = scale, count = 0, token = 0, order = num1}
        liveToasts[key] = entry
    end

    entry.count += 1
    entry.token += 1
    if entry.count > 1 then
        entry.badge.Text = entry.count .. "x"
        entry.badge.Visible = true
        entry.scale.Scale = 1.06
        TweenService:Create(entry.scale, TweenInfo.new(duration, Enum.EasingStyle.Back), {Scale = 1}):Play()
    end
    local current, token = entry, entry.token
    task.delay(2.6, function()
        if liveToasts[key] == current and current.token == token then
            dropToast(key)
        end
    end)
end

local v6, v7 = 560, 340
local tbl9 = {Name = "Main", Size = UDim2.new(0, v6, 0, v7)}
tbl9.AnchorPoint = Vector2.new(0.5, 0.5)
tbl9.Position = UDim2.new(0.5, 0, 0.5, 0)
tbl9.BackgroundColor3 = tbl7.dark
tbl9.Active = true
local v8 = __XenoMMV.func12(tbl9)
v8.Parent = xenoHubMMVUtility

local uiScale = Instance.new("UIScale", v8)
uiScale.Scale = 0
__XenoMMV.getMainGuiFitScale = function()
    local camera = Workspace.CurrentCamera
    if not camera then
        return 1
    end
    local viewport = camera.ViewportSize
    local availableX = math.max(160, viewport.X - 16)
    local availableY = math.max(160, viewport.Y - 16)
    return math.clamp(math.min(1, availableX / v6, availableY / v7), 0.35, 1)
end
local mainGuiViewportConnection
__XenoMMV.bindMainGuiViewport = function()
    if mainGuiViewportConnection then
        mainGuiViewportConnection:Disconnect()
        mainGuiViewportConnection = nil
    end
    local camera = Workspace.CurrentCamera
    if camera then
        mainGuiViewportConnection = __XenoMMV.__XenoTrackConn(camera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
            if uiScale.Scale > 0 then
                uiScale.Scale = __XenoMMV.getMainGuiFitScale()
                local main = xenoHubMMVUtility:FindFirstChild("Main")
                if main then main.Position = UDim2.new(0.5, 0, 0.5, 0) end
            end
        end))
    end
end
__XenoMMV.bindMainGuiViewport()
__XenoMMV.__XenoTrackConn(Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(__XenoMMV.bindMainGuiViewport))
local v9 = __XenoMMV.func12({Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1, Active = true})
v9.Parent = v8

local headerCapture = Instance.new("TextButton", v9)
headerCapture.Size = UDim2.new(1, 0, 1, 0)
headerCapture.BackgroundTransparency = 1
headerCapture.Text = ""
headerCapture.ZIndex = 0
local windowStart
__XenoMMV.pointerDrag(headerCapture, function()
    windowStart = v8.Position
end, function(delta)
    local camera = Workspace.CurrentCamera
    if not camera then return end
    local viewport = camera.ViewportSize
    local halfW, halfH = v6 * uiScale.Scale / 2, v7 * uiScale.Scale / 2
    local x = windowStart.X.Scale * viewport.X + windowStart.X.Offset + delta.X
    local y = windowStart.Y.Scale * viewport.Y + windowStart.Y.Offset + delta.Y
    x = math.clamp(x, halfW, math.max(halfW, viewport.X - halfW))
    y = math.clamp(y, halfH, math.max(halfH, viewport.Y - halfH))
    v8.Position = UDim2.new(0.5, x - viewport.X / 2, 0.5, y - viewport.Y / 2)
end, function() end)

local function label(parent, text, size, position, textSize, color, font)
    local item = Instance.new("TextLabel", parent)
    item.BackgroundTransparency = 1
    item.Size = size
    item.Position = position
    item.Text = text
    item.TextSize = textSize
    item.TextColor3 = color or tbl7.text
    item.Font = font or Enum.Font.GothamMedium
    item.TextXAlignment = Enum.TextXAlignment.Left
    item.TextTruncate = Enum.TextTruncate.AtEnd
    return item
end

local function button(parent, text, size, position, color)
    local item = Instance.new("TextButton", parent)
    item.Size = size
    item.Position = position
    item.BackgroundColor3 = color or tbl7.slot
    item.BorderSizePixel = 0
    item.Text = text
    item.TextSize = 13
    item.TextColor3 = tbl7.text
    item.Font = Enum.Font.GothamBold
    item.AutoButtonColor = true
    item.TextWrapped = true
    item.TextXAlignment = Enum.TextXAlignment.Center
    item.TextYAlignment = Enum.TextYAlignment.Center
    __XenoMMV.func13(item, 8)
    return item
end

local Lib = {help = {
    ["Silent Aim"] = "As Sheriff or Hero, your own shots use the same aim as Shoot Murderer. Warns you when there is no clear shot.",
    ["Show Role Instantly"] = "Displays your detected role in the middle of the screen and refreshes it during each round.",
    ["Esp Innocent"] = "Highlights innocent players.",
    ["Esp Murder"] = "Highlights the murderer.",
    ["Esp Sheriff"] = "Highlights the sheriff or hero.",
    ["Show Knife Aura"] = "Draws a red ring on the floor showing the Knife Aura radius.",
    ["Notify"] = "On shows notifications. Off hides them all.",
    ["Anti Lag"] = "Turns off particles, screen effects, small lights and shadows.",

    ["Main"] = "Fling and protection features.",
    ["Sheriff"] = "Gun pickup, shooting and sheriff aim controls.",
    ["Murder"] = "Knife, Knife Aura and murderer aim controls.",
    ["Aim"] = "Gun aim, knife aim, accuracy and Camlock.",
    ["Visuals"] = "Esp for players and the dropped gun.",
    ["Local"] = "Your movement and performance settings.",
    ["Settings"] = "Saving, interface and floating buttons.",
    ["Fling Murderer"] = "Keeps flinging the murderer while this is on.",
    ["Fling Sheriff"] = "Keeps flinging the sheriff while this is on.",
    ["Fling Selected Player"] = "Keeps flinging the player picked in the Target box.",
    ["Target"] = "Type a name and pick a player for Fling Selected Player.",
    ["Anti-Fling"] = "Turns off collision on moving parts near you so other players can't fling you as easily.",
    ["Anti-AFK"] = "Stops the idle kick by sending a click when Roblox marks you idle.",
    ["Grab Gun"] = "Tries to pick up the dropped gun now.",
    ["Auto Grab Gun"] = "Picks up the gun when it drops. The box is the maximum distance in studs (1 to 5000).",
    ["Kill All"] = "As Murderer, attacks every other living player with your knife.",
    ["Knife Aura"] = "As Murderer, attacks players inside the radius. The box is the radius (5 to 100).",
    ["Auto Shoot"] = "Fires at the murderer for you when a clear shot exists.",
    ["Shoot Murderer"] = "Equips the gun if allowed, then fires at the murderer.",
    ["Auto Equip Gun"] = "Lets Shoot Murderer pull out the gun for you.",
    ["Wait For Clear Shot"] = "Briefly retries when the first check is blocked.",
    ["Aim For Head"] = "Tries the head first, then the body.",
    ["Protect Innocents"] = "Holds the gun shot when another player is in the way.",
    ["Knife Silent Aim"] = "As Murderer, redirects knife throws to a target. Range is 3000 studs.",
    ["Sticky Knife Target"] = "Favors the previous target so aim doesn't flicker.",
    ["Predict Movement"] = "Leads moving targets using their speed, your ping and your frame rate.",
    ["Predict Jumps"] = "Includes jump and fall motion in the lead.",
    ["Wall Check"] = "Skips shots that a wall would block.",
    ["Aim Lead %"] = "Scales the lead for gun and knife. Lower it if shots land ahead, raise it if they land behind.",
    ["Camlock"] = "Turns your camera to follow a visible target. It switches off if there is none.",
    ["Show Names"] = "Shows names on Esp.",
    ["Show Distance"] = "Shows distance on Esp.",
    ["Show Dropped Gun"] = "Marks the dropped gun.",
    ["Infinite Jump"] = "Lets you jump again while in the air.",
    ["Noclip"] = "Lets your character pass through objects.",
    ["Auto WalkSpeed"] = "Keeps your walk speed at the value in the box.",
    ["Auto JumpPower"] = "Keeps your jump power at the value in the box.",
    ["Remove Coins"] = "Hides the coin containers without any notifications.",
    ["Auto Save Config"] = "Saves settings when they change. Save stores them right away.",
    ["Animations"] = "Turns interface animations on or off.",
    ["Click Sounds"] = "Plays a click when you tap a control.",
    ["Floating Buttons Enabled"] = "Shows your chosen shortcut buttons on screen.",
    ["Lock Floating Buttons"] = "Stops floating buttons from being dragged.",
    ["Manage Floating Buttons"] = "Choose which shortcuts show, set their size or reset their positions.",
    ["Bomb Jump"] = "Uses the FakeBomb tool for a boosted jump.",
    ["Menu button"] = "Tap to open the menu. Drag to move it.",
}}
Lib.FRAME_LEAD = 1.5
Lib.frameTime = 1 / 60

function Lib.frameLag()
    return math.clamp(Lib.frameTime - 1 / 60, 0, 0.12) * Lib.FRAME_LEAD
end

Lib.sound = Instance.new("Sound")
Lib.sound.Volume = 0.35
Lib.sound.Parent = xenoHubToasts
task.spawn(function()
    for _, id in ipairs({"rbxasset://sounds/switch.wav", "rbxasset://sounds/switch.mp3", "rbxasset://sounds/button.wav", "rbxasset://sounds/electronicpingshort.wav"}) do
        Lib.sound.SoundId = id
        local limit = os.clock() + 1.5
        while not Lib.sound.IsLoaded and os.clock() < limit do task.wait(0.1) end
        if Lib.sound.IsLoaded and Lib.sound.TimeLength > 0 then break end
    end
end)

function Lib.click()
    if tbl1.ClickSounds then
        pcall(function() game:GetService("SoundService"):PlayLocalSound(Lib.sound) end)
    end
end

function Lib.animate(object, duration, style, goal)
    if not tbl1.Animations then duration = 0 end
    TweenService:Create(object, TweenInfo.new(duration, style, Enum.EasingDirection.Out), goal):Play()
end

function Lib.closeHelp()
    if Lib.overlay then
        Lib.overlay:Destroy()
        Lib.overlay = nil
    end
end

function Lib.showHelp(title)
    Lib.closeHelp()
    local overlay = button(xenoHubToasts, "", UDim2.new(1, 0, 1, 0), UDim2.new(), Color3.new(0, 0, 0))
    overlay.AutoButtonColor = false
    overlay.BackgroundTransparency = 1
    overlay.ZIndex = 500
    Lib.overlay = overlay
    Lib.animate(overlay, 0.2, Enum.EasingStyle.Quad, {BackgroundTransparency = 0.45})

    local card = Instance.new("TextButton", overlay)
    card.Text = ""
    card.AutoButtonColor = false
    card.AnchorPoint = Vector2.new(0.5, 0.5)
    card.Position = UDim2.new(0.5, 0, 0.5, 0)
    card.Size = UDim2.new(0, 300, 0, 0)
    card.AutomaticSize = Enum.AutomaticSize.Y
    card.BackgroundColor3 = tbl7.panel
    __XenoMMV.func13(card, 16)
    local stroke = Instance.new("UIStroke", card)
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Color = tbl7.pink
    stroke.Thickness = 1.5
    local padding = Instance.new("UIPadding", card)
    padding.PaddingTop = UDim.new(0, 14)
    padding.PaddingBottom = UDim.new(0, 14)
    padding.PaddingLeft = UDim.new(0, 16)
    padding.PaddingRight = UDim.new(0, 16)
    local layout = Instance.new("UIListLayout", card)
    layout.Padding = UDim.new(0, 10)
    layout.SortOrder = Enum.SortOrder.LayoutOrder

    local function line(order, text, size, color, font)
        local item = Instance.new("TextLabel", card)
        item.LayoutOrder = order
        item.BackgroundTransparency = 1
        item.Size = UDim2.new(1, 0, 0, 0)
        item.AutomaticSize = Enum.AutomaticSize.Y
        item.Text = text
        item.TextSize = size
        item.TextColor3 = color
        item.Font = font
        item.TextWrapped = true
        item.TextXAlignment = Enum.TextXAlignment.Left
    end
    line(1, title, 16, tbl7.text, Enum.Font.GothamBlack)
    line(2, Lib.help[title] or Lib.help[(title:gsub(" %b()", ""))] or "No description yet.", 13, tbl7.dim, Enum.Font.GothamMedium)
    local ok = button(card, "Got it", UDim2.new(1, 0, 0, 36), UDim2.new(), tbl7.pink)
    ok.LayoutOrder = 3

    local scale = Instance.new("UIScale", card)
    scale.Scale = 0.8
    Lib.animate(scale, 0.25, Enum.EasingStyle.Back, {Scale = 1})
    local function close()
        Lib.click()
        Lib.closeHelp()
    end
    ok.Activated:Connect(close)
    overlay.Activated:Connect(close)
end

function Lib.ripple(item, input)
    if not tbl1.Animations then return end
    item.ClipsDescendants = true
    local scale = math.max(uiScale.Scale, 0.1)
    local x = (input.Position.X - item.AbsolutePosition.X) / scale
    local y = (input.Position.Y - item.AbsolutePosition.Y) / scale
    local circle = Instance.new("Frame", item)
    circle.AnchorPoint = Vector2.new(0.5, 0.5)
    circle.Position = UDim2.new(0, x, 0, y)
    circle.BackgroundColor3 = Color3.new(1, 1, 1)
    circle.BackgroundTransparency = 0.75
    circle.BorderSizePixel = 0
    circle.ZIndex = item.ZIndex
    __XenoMMV.func13(circle, 999)
    local size = item.AbsoluteSize.X / scale * 1.6
    Lib.animate(circle, 0.45, Enum.EasingStyle.Quad, {Size = UDim2.new(0, size, 0, size), BackgroundTransparency = 1})
    task.delay(0.5, function() circle:Destroy() end)
end

function Lib.interactive(item, title, onTap)
    local token, longPressed = 0, false
    item.InputBegan:Connect(function(input)
        local kind = input.UserInputType
        if kind ~= Enum.UserInputType.Touch and kind ~= Enum.UserInputType.MouseButton1 then return end
        if input.UserInputState ~= Enum.UserInputState.Begin then return end
        token += 1
        longPressed = false
        local current, origin, active = token, input.Position, true
        local function same(other, mouseKind)
            return other == input or (kind == Enum.UserInputType.MouseButton1 and other.UserInputType == mouseKind)
        end
        local changed, ended
        changed = UserInputService.InputChanged:Connect(function(other)
            if same(other, Enum.UserInputType.MouseMovement) and (other.Position - origin).Magnitude > 10 then
                active = false
            end
        end)
        ended = UserInputService.InputEnded:Connect(function(other)
            if same(other, Enum.UserInputType.MouseButton1) then
                active = false
                changed:Disconnect()
                ended:Disconnect()
            end
        end)
        Lib.ripple(item, input)
        task.delay(1, function()
            if active and current == token and item.Parent then
                longPressed = true
                Lib.showHelp(title)
            end
        end)
    end)
    item.Activated:Connect(function()
        if longPressed then return end
        if onTap then
            Lib.click()
            onTap()
        end
    end)
end

function Lib.helpZone(row, title, size)
    local zone = button(row, "", size, UDim2.new())
    zone.BackgroundTransparency = 1
    zone.AutoButtonColor = false
    Lib.interactive(zone, title)
end

local ACCENT = ColorSequence.new(Color3.fromRGB(150, 112, 255), Color3.fromRGB(76, 164, 255))
Lib.accent = ACCENT

function Lib.gradient(object, sequence, rotation)
    local gradient = Instance.new("UIGradient", object)
    gradient.Color = sequence or ACCENT
    gradient.Rotation = rotation or 0
    return gradient
end

function Lib.stroke(object, color, transparency, thickness)
    local stroke = Instance.new("UIStroke", object)
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Color = color or tbl7.border
    stroke.Transparency = transparency or 0
    stroke.Thickness = thickness or 1
    return stroke
end

__XenoMMV.func13(v8, 18)
Lib.gradient(Lib.stroke(v8, Color3.new(1, 1, 1), 0.45, 1.5), ACCENT, 35)

local brand = label(v9, "XENO HUB", UDim2.new(0, 100, 1, 0), UDim2.new(0, 18, 0, 0), 15, Color3.new(1, 1, 1), Enum.Font.GothamBlack)
Lib.gradient(brand)
local roleChip = label(v9, "", UDim2.new(0, 92, 0, 24), UDim2.new(0, 126, 0.5, -12), 11, tbl7.text, Enum.Font.GothamBold)
roleChip.BackgroundTransparency = 0
roleChip.BackgroundColor3 = tbl7.slot
roleChip.TextXAlignment = Enum.TextXAlignment.Center
__XenoMMV.func13(roleChip, 12)

local roleInstantLabel = Instance.new("TextLabel", xenoHubToasts)
roleInstantLabel.Name = "XenoRoleInstantDisplay"
roleInstantLabel.AnchorPoint = Vector2.new(0.5, 0.5)
roleInstantLabel.Position = UDim2.new(0.5, 0, 0.5, -13)
roleInstantLabel.Size = UDim2.new(0, 260, 0, 44)
roleInstantLabel.BackgroundTransparency = 1
roleInstantLabel.BorderSizePixel = 0
roleInstantLabel.Font = Enum.Font.GothamBlack
roleInstantLabel.TextSize = 25
roleInstantLabel.Text = ""
roleInstantLabel.TextColor3 = Color3.new(1, 1, 1)
roleInstantLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
roleInstantLabel.TextStrokeTransparency = 0.25
roleInstantLabel.TextXAlignment = Enum.TextXAlignment.Center
roleInstantLabel.TextYAlignment = Enum.TextYAlignment.Center
roleInstantLabel.Visible = false
roleInstantLabel.ZIndex = 100

__XenoMMV.roleDisplayState = {lastRole = nil, confirmedRole = nil, roundActive = false, hideAt = 0, elapsed = 0}
__XenoMMV.__XenoTrackConn(RunService.Heartbeat:Connect(function(deltaTime)
    local state = __XenoMMV.roleDisplayState
    state.elapsed += deltaTime
    if state.elapsed < 0.1 then return end
    state.elapsed = 0

    if not flag or not roleInstantLabel.Parent then return end

    if not tbl1.ShowRoleInstantly then
        roleInstantLabel.Visible = false
        roleInstantLabel.Text = ""
        state.lastRole = nil
        state.confirmedRole = nil
        state.roundActive = false
        state.hideAt = 0
        return
    end

    local data = CurrentRoundClient and CurrentRoundClient.PlayerData
    if type(data) ~= "table" or next(data) == nil then
        if state.roundActive then
            state.roundActive = false
            state.lastRole = nil
            state.confirmedRole = nil
        end
        roleInstantLabel.Visible = false
        roleInstantLabel.Text = ""
        state.hideAt = 0
        return
    end

    state.roundActive = true
    local playerData = data[LocalPlayer.Name]
        or data[LocalPlayer.UserId]
        or data[tostring(LocalPlayer.UserId)]

    if type(playerData) ~= "table" or playerData.Role == nil then
        roleInstantLabel.Visible = false
        roleInstantLabel.Text = ""
        state.lastRole = nil
        state.hideAt = 0
        return
    end

    local assignedRole = tostring(playerData.Role)
    if assignedRole == "Hero" then
        assignedRole = "Sheriff"
    elseif assignedRole == "Survivor" or assignedRole == "Zombie" then
        assignedRole = "Innocent"
    end

    if assignedRole ~= "Murderer" and assignedRole ~= "Sheriff" and assignedRole ~= "Innocent" then
        roleInstantLabel.Visible = false
        roleInstantLabel.Text = ""
        state.lastRole = nil
        state.hideAt = 0
        return
    end

    if state.confirmedRole == nil then
        state.confirmedRole = assignedRole
    end
    local role = state.confirmedRole

    if role ~= state.lastRole then
        state.lastRole = role
        state.hideAt = os.clock() + 5
        roleInstantLabel.Text = string.upper(role)
        if role == "Murderer" then
            roleInstantLabel.TextColor3 = tbl7.red
        elseif role == "Sheriff" then
            roleInstantLabel.TextColor3 = Color3.fromRGB(65, 145, 255)
        else
            roleInstantLabel.TextColor3 = tbl7.green
        end
        roleInstantLabel.Visible = true
    end

    if state.hideAt > 0 and os.clock() >= state.hideAt then
        roleInstantLabel.Visible = false
        roleInstantLabel.Text = ""
        state.hideAt = 0
    end
end))
task.spawn(function()
    while flag and xenoHubMMVUtility.Parent do
        roleChip.Text = __XenoMMV.func11()
        task.wait(1)
    end
end)

local menuToken = 0
function Lib.setMenu(open)
    menuToken += 1
    local token = menuToken
    local fit = __XenoMMV.getMainGuiFitScale()
    if open then
        xenoHubMMVUtility.Enabled = true
        uiScale.Scale = fit * 0.9
        Lib.animate(uiScale, 0.22, Enum.EasingStyle.Back, {Scale = fit})
    else
        Lib.animate(uiScale, 0.12, Enum.EasingStyle.Quad, {Scale = fit * 0.9})
        task.delay(tbl1.Animations and 0.12 or 0, function()
            if token == menuToken then
                xenoHubMMVUtility.Enabled = false
                uiScale.Scale = fit
            end
        end)
    end
end

local close = button(v9, "X", UDim2.new(0, 32, 0, 32), UDim2.new(1, -42, 0.5, -16), tbl7.slot)
__XenoMMV.func13(close, 16)
close.Activated:Connect(function()
    Lib.click()
    Lib.setMenu(false)
end)

local pill = __XenoMMV.func12({Size = UDim2.new(0, 108, 0, 36), Position = UDim2.new(0, 10, 0, 50), BackgroundColor3 = Color3.new(1, 1, 1)})
pill.Parent = v8
__XenoMMV.func13(pill, 11)
Lib.gradient(pill)

local v11 = Instance.new("ScrollingFrame", v8)
v11.Size = UDim2.new(0, 108, 1, -60)
v11.Position = UDim2.new(0, 10, 0, 50)
v11.BackgroundTransparency = 1
v11.BorderSizePixel = 0
v11.ScrollBarThickness = 3
v11.ScrollBarImageColor3 = tbl7.pink
v11.ScrollingEnabled = true
v11.ScrollingDirection = Enum.ScrollingDirection.Y
v11.AutomaticCanvasSize = Enum.AutomaticSize.Y
v11.CanvasSize = UDim2.new()
v11.Active = true
local railLayout = Instance.new("UIListLayout", v11)
railLayout.Padding = UDim.new(0, 4)
railLayout.SortOrder = Enum.SortOrder.LayoutOrder
local v12 = __XenoMMV.func12({Size = UDim2.new(1, -136, 1, -58), Position = UDim2.new(0, 128, 0, 50), BackgroundTransparency = 1})
v12.Parent = v8

local tbl10 = {"MAIN", "SHERIFF", "MURDER", "AIM", "VISUALS", "LOCAL", "ANIMATIONS", "SETTINGS"}
local tbl11 = {}
local v30
local tbl12 = {}
local function updateRailPill()
    local selectedTab = tbl12[v30]
    if not selectedTab or not selectedTab.Parent then return end
    local offsetY = selectedTab.AbsolutePosition.Y - v8.AbsolutePosition.Y
    pill.Position = UDim2.new(0, 10, 0, offsetY)
end

__XenoMMV.func18 = function(name)
    local changed = v30 ~= name
    v30 = name
    for key, page in pairs(tbl11) do
        page.Visible = key == name
        if key == name and changed then
            page.Position = UDim2.new(0, 0, 0, 18)
            Lib.animate(page, 0.28, Enum.EasingStyle.Quint, {Position = UDim2.new()})
        end
    end
    for _, key in ipairs(tbl10) do
        local active = key == name
        if active then
            updateRailPill()
        end
        __XenoMMV.func14(tbl12[key], {TextColor3 = active and Color3.new(1, 1, 1) or tbl7.dim}, 0.2)
    end
end

v11:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
    if v30 then updateRailPill() end
end)
v11:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
    if v30 then updateRailPill() end
end)

for i, name in ipairs(tbl10) do
    local shown = name:sub(1, 1) .. name:sub(2):lower()
    local tab = button(v11, shown, UDim2.new(1, 0, 0, 34), UDim2.new(), tbl7.panel)
    tab.BackgroundTransparency = 1
    tab.AutoButtonColor = false
    tab.LayoutOrder = i
    tab.TextColor3 = tbl7.dim
    tbl12[name] = tab
    Lib.interactive(tab, shown, function() __XenoMMV.func18(name) end)
end

local cards = {}

__XenoMMV.func19 = function(page, order, text)
    local card = Instance.new("Frame", page)
    card.Size = UDim2.new(1, -10, 0, 0)
    card.AutomaticSize = Enum.AutomaticSize.Y
    card.BackgroundColor3 = tbl7.panel
    card.BorderSizePixel = 0
    card.LayoutOrder = order
    __XenoMMV.func13(card, 14)
    Lib.stroke(card, tbl7.border, 0.35)
    local layout = Instance.new("UIListLayout", card)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    local header = label(card, text:lower() == "esp" and "Esp" or text:upper(), UDim2.new(1, 0, 0, 32), UDim2.new(), 11, Color3.new(1, 1, 1), Enum.Font.GothamBlack)
    header.LayoutOrder = 0
    Instance.new("UIPadding", header).PaddingLeft = UDim.new(0, 14)
    Lib.gradient(header)
    cards[page] = card
end

__XenoMMV.func20 = function(name)
    local page = Instance.new("ScrollingFrame", v12)
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 3
    page.ScrollBarImageColor3 = tbl7.pink
    page.ScrollingDirection = Enum.ScrollingDirection.Y
    page.CanvasSize = UDim2.new()
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = false
    local layout = Instance.new("UIListLayout", page)
    layout.Padding = UDim.new(0, 8)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    local padding = Instance.new("UIPadding", page)
    padding.PaddingTop = UDim.new(0, 2)
    padding.PaddingBottom = UDim.new(0, 4)
    padding.PaddingLeft = UDim.new(0, 2)
    tbl11[name] = page
    return page
end

__XenoMMV.func21 = function(page, order, height)
    local row = __XenoMMV.func12({Size = UDim2.new(1, 0, 0, height or 46), BackgroundTransparency = 1, LayoutOrder = order})
    row.Parent = cards[page] or page
    local line = __XenoMMV.func12({Size = UDim2.new(1, -28, 0, 1), Position = UDim2.new(0, 14, 0, 0), BackgroundColor3 = tbl7.border})
    line.BackgroundTransparency = 0.45
    line.Parent = row
    return row
end

function Lib.valueBox(row, key, minimum, maximum, position)
    local box = Instance.new("TextBox", row)
    box.Size = UDim2.new(0, 60, 0, 30)
    box.Position = position
    box.BackgroundColor3 = tbl7.slot
    box.BorderSizePixel = 0
    box.Text = tostring(tbl1[key])
    box.TextColor3 = tbl7.text
    box.Font = Enum.Font.GothamBold
    box.TextSize = 13
    box.TextScaled = true
    Instance.new("UITextSizeConstraint", box).MaxTextSize = 13
    box.ClearTextOnFocus = false
    __XenoMMV.func13(box, 9)
    local stroke = Lib.stroke(box, tbl7.border, 0.3)
    box.Focused:Connect(function()
        __XenoMMV.func14(stroke, {Color = tbl7.pink, Transparency = 0}, 0.15)
    end)
    box.FocusLost:Connect(function()
        __XenoMMV.func14(stroke, {Color = tbl7.border, Transparency = 0.3}, 0.15)
        local typed = box.Text:gsub(",", "."):gsub("%s", "")
        local value = tonumber(typed)
        if value and value == value and math.abs(value) < 1e9 then
            if minimum then value = math.clamp(value, minimum, maximum) end
            func1(key, value)
        end
        box.Text = tostring(tbl1[key])
    end)
    func(key, function(value)
        if not box:IsFocused() then box.Text = tostring(value) end
    end)
end

__XenoMMV.func22 = function(page, order, text, key, extra)
    local row = __XenoMMV.func21(page, order)
    local reserved = extra and 144 or 76
    label(row, text, UDim2.new(1, -reserved - 14, 1, 0), UDim2.new(0, 14, 0, 0), 13).TextWrapped = true
    local track = __XenoMMV.func12({Size = UDim2.new(0, 48, 0, 26), Position = UDim2.new(1, -60, 0.5, -13), BackgroundColor3 = Color3.new(1, 1, 1)})
    track.Parent = row
    __XenoMMV.func13(track, 13)
    local gradient = Lib.gradient(track)
    local knob = __XenoMMV.func12({Size = UDim2.new(0, 20, 0, 20), BackgroundColor3 = Color3.new(1, 1, 1)})
    knob.Parent = track
    __XenoMMV.func13(knob, 10)
    local function render(on)
        gradient.Enabled = on == true
        __XenoMMV.func14(track, {BackgroundColor3 = on and Color3.new(1, 1, 1) or tbl7.slot}, 0.2)
        Lib.animate(knob, 0.3, Enum.EasingStyle.Back, {Position = UDim2.new(0, on and 25 or 3, 0, 3)})
    end
    render(tbl1[key])
    func(key, render)

    local function hitArea(size, position)
        local hit = button(row, "", size, position)
        hit.BackgroundTransparency = 1
        hit.AutoButtonColor = false
        Lib.interactive(hit, text, function() func1(key, not tbl1[key]) end)
    end
    if not extra then
        hitArea(UDim2.new(1, 0, 1, 0), UDim2.new())
        return row
    end
    hitArea(UDim2.new(1, -reserved, 1, 0), UDim2.new())
    hitArea(UDim2.new(0, 68, 1, 0), UDim2.new(1, -68, 0, 0))
    if extra.run then
        local action = button(row, extra.text, UDim2.new(0, 60, 0, 30), UDim2.new(1, -134, 0.5, -15), tbl7.slot)
        Lib.stroke(action, tbl7.pink, 0.4)
        Lib.interactive(action, text, extra.run)
    else
        Lib.valueBox(row, extra.key, extra.min, extra.max, UDim2.new(1, -134, 0.5, -15))
    end
    return row
end

__XenoMMV.func23 = function(page, order, text, minimum, maximum, initial, key)
    local row = __XenoMMV.func21(page, order, 60)
    Lib.helpZone(row, text, UDim2.new(1, 0, 0, 28))
    label(row, text, UDim2.new(1, -90, 0, 18), UDim2.new(0, 14, 0, 9), 13)
    local valueLabel = label(row, "", UDim2.new(0, 60, 0, 18), UDim2.new(1, -74, 0, 9), 13, tbl7.cyan, Enum.Font.GothamBold)
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    local bar = __XenoMMV.func12({Size = UDim2.new(1, -40, 0, 6), Position = UDim2.new(0, 20, 0, 41), BackgroundColor3 = tbl7.slot})
    bar.Parent = row
    __XenoMMV.func13(bar, 3)
    local fill = __XenoMMV.func12({BackgroundColor3 = Color3.new(1, 1, 1)})
    fill.Parent = bar
    __XenoMMV.func13(fill, 3)
    Lib.gradient(fill)
    local knob = __XenoMMV.func12({Size = UDim2.new(0, 18, 0, 18), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.new(1, 1, 1)})
    knob.Parent = bar
    __XenoMMV.func13(knob, 12)
    local function render(value)
        value = math.clamp(math.floor(tonumber(value) or initial), minimum, maximum)
        local fraction = (value - minimum) / (maximum - minimum)
        valueLabel.Text = tostring(value)
        fill.Size = UDim2.new(fraction, 0, 1, 0)
        knob.Position = UDim2.new(fraction, 0, 0.5, 0)
    end
    render(initial)
    func(key, render)
    local function setFrom(x)
        local fraction = math.clamp((x - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
        func1(key, math.floor(minimum + fraction * (maximum - minimum)))
    end
    local hit = button(row, "", UDim2.new(1, -16, 0, 30), UDim2.new(0, 8, 0, 29))
    hit.BackgroundTransparency = 1
    hit.AutoButtonColor = false
    __XenoMMV.pointerDrag(hit, function(input)
        page.ScrollingEnabled = false
        Lib.animate(knob, 0.15, Enum.EasingStyle.Quad, {Size = UDim2.new(0, 24, 0, 24)})
        setFrom(input.Position.X)
    end, function(_, input)
        setFrom(input.Position.X)
    end, function()
        page.ScrollingEnabled = true
        Lib.animate(knob, 0.15, Enum.EasingStyle.Quad, {Size = UDim2.new(0, 18, 0, 18)})
    end)
    return row
end

local performanceSnapshots = {
    particles = {},
    antiLag = {},
    coins = {}
}

__XenoMMV.rememberAndSet = function(snapshot, instance, property, value)
    if not instance then
        return
    end

    local saved = snapshot[instance]
    if not saved then
        saved = {}
        snapshot[instance] = saved
    end

    if saved[property] == nil then
        local ok, original = pcall(function()
            return instance[property]
        end)
        if not ok then
            return
        end
        saved[property] = original
    end

    pcall(function()
        instance[property] = value
    end)
end

__XenoMMV.restoreSnapshot = function(snapshot)
    for instance, properties in pairs(snapshot) do
        for property, original in pairs(properties) do
            pcall(function()
                instance[property] = original
            end)
        end
    end
    table.clear(snapshot)
end

local ANTI_LAG_CLASSES = {
    ParticleEmitter = true, Trail = true, Beam = true, Fire = true, Smoke = true, Sparkles = true,
    PointLight = true, SpotLight = true, SurfaceLight = true,
    BloomEffect = true, BlurEffect = true, ColorCorrectionEffect = true, SunRaysEffect = true, DepthOfFieldEffect = true
}

__XenoMMV.optimizeAntiLagObject = function(instance)
    if ANTI_LAG_CLASSES[instance.ClassName] then
        __XenoMMV.rememberAndSet(performanceSnapshots.antiLag, instance, "Enabled", false)
    end
end

__XenoMMV.applyAntiLagEnvironment = function()
    __XenoMMV.rememberAndSet(performanceSnapshots.antiLag, game:GetService("Lighting"), "GlobalShadows", false)
end

__XenoMMV.isCoinContainerName = function(instance)
    if not instance then
        return false
    end

    local normalizedName = string.lower(tostring(instance.Name)):gsub("[^%w]", "")
    return string.find(normalizedName, "coincontainer", 1, true) ~= nil
        or string.find(normalizedName, "CoinContainer", 1, true) ~= nil
end

local removedCoinContainers = {}

__XenoMMV.findCoinContainers = function()
    local matches = {}
    local matchCount = 0

    for _, instance in ipairs(Workspace:GetDescendants()) do
        if __XenoMMV.isCoinContainerName(instance) then
            matches[instance] = true
            matchCount += 1
        end
    end

    local targets = {}
    for instance in pairs(matches) do
        local ancestor = instance.Parent
        local hasMatchingAncestor = false

        while ancestor and ancestor ~= Workspace do
            if matches[ancestor] then
                hasMatchingAncestor = true
                break
            end
            ancestor = ancestor.Parent
        end

        if not hasMatchingAncestor then
            table.insert(targets, instance)
        end
    end

    return targets, matchCount
end

__XenoMMV.removeCoinContainers = function()
    local targets, matchCount = __XenoMMV.findCoinContainers()
    local removedCount = 0

    for _, container in ipairs(targets) do
        if container.Parent then
            if not removedCoinContainers[container] then
                removedCoinContainers[container] = container.Parent
            end
            container.Parent = nil
            removedCount += 1
        end
    end

    return removedCount, matchCount
end

__XenoMMV.restoreCoinContainers = function()
    local restoredCount = 0

    for container, originalParent in pairs(removedCoinContainers) do
        if container and originalParent then
            local parentIsInWorkspace = originalParent == Workspace
                or originalParent:IsDescendantOf(Workspace)

            if parentIsInWorkspace then
                local success = pcall(function()
                    container.Parent = originalParent
                end)
                if success then
                    restoredCount += 1
                end
            end
        end
    end

    table.clear(removedCoinContainers)
    return restoredCount
end

local coinContainerConnection
local coinRefreshQueued = false

__XenoMMV.applyCoinContainerTargets = function()
    local removedCount, matchCount = __XenoMMV.removeCoinContainers()
    local detachedCount = 0

    for container in pairs(removedCoinContainers) do
        if container and container.Parent == nil then
            detachedCount += 1
        end
    end

    return removedCount, matchCount, detachedCount
end

__XenoMMV.isCoinContainerUpdate = function(instance)
    if __XenoMMV.isCoinContainerName(instance) then
        return true
    end

    if instance:IsA("Model") or instance:IsA("Folder") then
        for _, descendant in ipairs(instance:GetDescendants()) do
            if __XenoMMV.isCoinContainerName(descendant) then
                return true
            end
        end
    end

    return false
end

__XenoMMV.queueCoinContainerRefresh = function()
    if coinRefreshQueued then
        return
    end

    coinRefreshQueued = true
    task.defer(function()
        coinRefreshQueued = false
        if tbl1.RemoveCoins then
            __XenoMMV.applyCoinContainerTargets()
        end
    end)
end

local lagConnections = {}

__XenoMMV.refreshPerformance = function()
    local Lighting = game:GetService("Lighting")
    if tbl1.AntiLag then
        if #lagConnections > 0 then
            return
        end
        __XenoMMV.applyAntiLagEnvironment()
        for _, container in ipairs({Workspace, Lighting}) do
            table.insert(lagConnections, __XenoMMV.__XenoTrackConn(container.DescendantAdded:Connect(__XenoMMV.optimizeAntiLagObject)))
            for _, instance in ipairs(container:GetDescendants()) do
                __XenoMMV.optimizeAntiLagObject(instance)
            end
        end
    else
        for _, connection in ipairs(lagConnections) do
            connection:Disconnect()
        end
        table.clear(lagConnections)
        __XenoMMV.restoreSnapshot(performanceSnapshots.antiLag)
    end
end

__XenoMMV.refreshCoinAreas = function()
    if tbl1.RemoveCoins then
        if not coinContainerConnection then
            coinContainerConnection = __XenoMMV.__XenoTrackConn(Workspace.DescendantAdded:Connect(function(instance)
                if tbl1.RemoveCoins and __XenoMMV.isCoinContainerName(instance) then
                    task.defer(function()
                        if tbl1.RemoveCoins and instance:IsDescendantOf(Workspace) then
                            removedCoinContainers[instance] = instance.Parent
                            instance.Parent = nil
                        end
                    end)
                end
            end))
        end

        local _, matchCount, detachedCount = __XenoMMV.applyCoinContainerTargets()
        local message

        if detachedCount > 0 then
            message = string.format(
                "Removed %d CoinContainer object(s) from Workspace",
                detachedCount
            )
        elseif matchCount > 0 then
            message = string.format(
                "Found %d CoinContainer object(s); checking newly loaded maps",
                matchCount
            )
        else
            message = "Searching all Workspace descendants for CoinContainer objects"
        end

        
    else
        if coinContainerConnection then
            coinContainerConnection:Disconnect()
            coinContainerConnection = nil
        end

        local restoredCount = __XenoMMV.restoreCoinContainers()
    end
end

__XenoMMV.func25 = function(page, order, action)
    local row = __XenoMMV.func21(page, order)
    label(row, tbl5[action] or action, UDim2.new(1, -150, 1, 0), UDim2.new(0, 14, 0, 0), 13)
    local bind = button(row, tbl1.Hotkeys[action].Name, UDim2.new(0, 124, 0, 30), UDim2.new(1, -136, 0.5, -15))
    local waiting = false
    bind.Activated:Connect(function()
        Lib.click()
        waiting = true
        bind.Text = "Press a key"
    end)
    __XenoMMV.__XenoTrackConn(UserInputService.InputBegan:Connect(function(input)
        if waiting and input.UserInputType == Enum.UserInputType.Keyboard then
            waiting = false
            tbl1.Hotkeys[action] = input.KeyCode
            lastRebindAt = os.clock()
            bind.Text = input.KeyCode.Name
            task.defer(saveConfig)
        end
    end))
    return row
end

__XenoMMV.func26 = function(page, order, text, callback, danger)
    local row = __XenoMMV.func21(page, order, 52)
    local item = button(row, "", UDim2.new(1, -20, 0, 38), UDim2.new(0.5, 0, 0.5, 0), Color3.new(1, 1, 1))
    item.AnchorPoint = Vector2.new(0.5, 0.5)
    item.AutoButtonColor = false
    __XenoMMV.func13(item, 11)
    Lib.gradient(item, danger and ColorSequence.new(Color3.fromRGB(246, 92, 122), Color3.fromRGB(188, 54, 108)) or ACCENT)
    local title = label(item, text, UDim2.new(1, 0, 1, 0), UDim2.new(), 13, Color3.new(1, 1, 1), Enum.Font.GothamBlack)
    title.TextXAlignment = Enum.TextXAlignment.Center
    local scale = Instance.new("UIScale", item)
    item.InputBegan:Connect(function(input)
        if input.UserInputState == Enum.UserInputState.Begin and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1) then
            scale.Scale = 0.95
            Lib.animate(scale, 0.35, Enum.EasingStyle.Back, {Scale = 1})
        end
    end)
    Lib.interactive(item, text, callback)
    return item
end

do
    local previousKill = getgenv().__XenoSessionKill
    getgenv().__XenoSessionKill = function()
        if previousKill then previousKill() end
        __XenoMMV.restoreSnapshot(performanceSnapshots.particles)
        __XenoMMV.restoreSnapshot(performanceSnapshots.antiLag)
        __XenoMMV.restoreCoinContainers()
    end
end

local onSetting = func
__XenoMMV.func27 = function(arg1, arg2, text)
    local v1 = __XenoMMV.func21(arg1, arg2, 46)
    Lib.helpZone(v1, "Target", UDim2.new(0, 76, 1, 0))
    local textLabel = Instance.new("TextLabel", v1)
    textLabel.BackgroundTransparency = 1
    textLabel.Size = UDim2.new(0, 60, 1, 0)
    textLabel.Position = UDim2.new(0, 14, 0, 0)
    textLabel.Text = text
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextSize = 13
    textLabel.TextColor3 = tbl7.text
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    local textBox = Instance.new("TextBox", v1)
    textBox.Size = UDim2.new(1, -180, 0, 32)
    textBox.Position = UDim2.new(0, 80, 0.5, -16)
    textBox.BackgroundColor3 = tbl7.slot
    textBox.Text = ""
    textBox.PlaceholderText = "Search player..."
    textBox.PlaceholderColor3 = tbl7.faint
    textBox.TextColor3 = tbl7.text
    textBox.Font = Enum.Font.Gotham
    textBox.TextSize = 11
    textBox.ClearTextOnFocus = false
    textBox.TextXAlignment = Enum.TextXAlignment.Left
    __XenoMMV.func13(textBox, 5)
    local textLabel1 = Instance.new("TextLabel", v1)
    textLabel1.BackgroundTransparency = 1
    textLabel1.Size = UDim2.new(0, 88, 1, 0)
    textLabel1.Position = UDim2.new(1, -94, 0, 0)
    textLabel1.TextTruncate = Enum.TextTruncate.AtEnd
    textLabel1.Text = ""
    textLabel1.Font = Enum.Font.GothamBold
    textLabel1.TextSize = 10
    textLabel1.TextColor3 = tbl7.cyan
    textLabel1.TextXAlignment = Enum.TextXAlignment.Right
    local scrollingFrame = Instance.new("ScrollingFrame", xenoHubMMVUtility)
    scrollingFrame.Size = UDim2.new(0, 240, 0, 0)
    scrollingFrame.BackgroundColor3 = tbl7.slot
    scrollingFrame.BorderSizePixel = 0
    scrollingFrame.Visible = false
    scrollingFrame.ZIndex = 500
    scrollingFrame.ScrollBarThickness = 3
    scrollingFrame.ScrollBarImageColor3 = tbl7.border
    scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    __XenoMMV.func13(scrollingFrame, 6)
    Instance.new("UIListLayout", scrollingFrame).Padding = UDim.new(0, 2)

    local function func()
        local AbsolutePosition = textBox.AbsolutePosition - xenoHubMMVUtility.AbsolutePosition
        local AbsoluteSize = textBox.AbsoluteSize
        scrollingFrame.Position = UDim2.new(
            0,
            AbsolutePosition.X,
            0,
            AbsolutePosition.Y + AbsoluteSize.Y + 4
        )
        scrollingFrame.Size = UDim2.new(0, AbsoluteSize.X, 0, scrollingFrame.Size.Y.Offset)
    end

    local Focused = textBox.Focused

    local function func2()
        for _, child in ipairs(scrollingFrame:GetChildren()) do
            if child:IsA("TextButton") then
                child:Destroy()
            end
        end

        local v1 = string.lower(textBox.Text)
        local num = 0

        for _, player in ipairs(Players:GetPlayers()) do
            if
                player ~= LocalPlayer
                    and (v1 == "" or string.find(string.lower(player.Name), v1, 1, true))
            then
                local textButton = Instance.new("TextButton")
                textButton.Size = UDim2.new(1, 0, 0, 34)
                textButton.BackgroundColor3 = tbl7.slot
                textButton.Text = player.Name
                textButton.Font = Enum.Font.Gotham
                textButton.TextSize = 11
                textButton.TextColor3 = tbl7.text
                textButton.AutoButtonColor = false
                textButton.ZIndex = 501
                textButton.Parent = scrollingFrame
                __XenoMMV.func13(textButton, 4)
                local UserId = player.UserId
                local Name = player.Name
                textButton.MouseEnter:Connect(function()
                    __XenoMMV.func14(textButton, {BackgroundColor3 = tbl7.panel}, 0.1)
                end)
                textButton.MouseLeave:Connect(function()
                    __XenoMMV.func14(textButton, {BackgroundColor3 = tbl7.slot}, 0.1)
                end)
                textButton.MouseButton1Click:Connect(function()
                    Lib.click()
                    func1("SelectedPlayerUserId", UserId)
                    textBox.Text = Name
                    textLabel1.Text = Name
                    scrollingFrame.Visible = false
                    __XenoMMV.func17("TARGET SET", Name, "info")
                end)
                num = num + 1

                if num >= 20 then
                    break
                end
            end
        end

        scrollingFrame.Size = UDim2.new(0, textBox.AbsoluteSize.X, 0, math.min(4, num) * 36)
        scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, num * 36)
        func()
    end

    Focused:Connect(function()
        func2()
        func()
        scrollingFrame.Visible = true
    end)
    textBox:GetPropertyChangedSignal("Text"):Connect(func2)
    textBox.FocusLost:Connect(function()
        task.wait(0.25)
        scrollingFrame.Visible = false
    end)
    local function hideList()
        scrollingFrame.Visible = false
    end
    arg1:GetPropertyChangedSignal("Visible"):Connect(hideList)
    xenoHubMMVUtility:GetPropertyChangedSignal("Enabled"):Connect(hideList)
    textBox:GetPropertyChangedSignal("AbsolutePosition"):Connect(func)
    onSetting("SelectedPlayerUserId", function(userId)
        local selected = userId and Players:GetPlayerByUserId(userId)
        textLabel1.Text = selected and selected.Name or ""
    end)
    __XenoMMV.__XenoTrackConn(
        Players.PlayerAdded:Connect(function()
            if scrollingFrame.Visible then
                func2()
            end
        end)
    )
    __XenoMMV.__XenoTrackConn(
        Players.PlayerRemoving:Connect(function(player)
            if tbl1.SelectedPlayerUserId == player.UserId then
                func1("SelectedPlayerUserId", nil)
                textBox.Text = ""
                textLabel1.Text = ""
                __XenoMMV.func17("TARGET LOST", player.Name .. " left", "warn")
            end
            if scrollingFrame.Visible then
                func2()
            end
        end)
    )
    return v1
end

__XenoMMV.func28 = function()
    if not tbl1.SelectedPlayerUserId then
        return nil
    end

    for _, player in ipairs(Players:GetPlayers()) do
        if player.UserId == tbl1.SelectedPlayerUserId then
            return player
        end
    end

    return nil
end

__XenoMMV.backpackItems = function()
    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    return backpack and backpack:GetChildren() or {}
end

__XenoMMV.func29 = function()
    if LocalPlayer.Character then
        for _, child in ipairs(LocalPlayer.Character:GetChildren()) do
            if child:IsA("Tool") then
                local ok, result = pcall(function()
                    return child:HasTag("Weapon_Gun")
                end)
                if ok and result or child.Name == "Gun" then
                    return child, true
                end
            end
        end
    end

    for _, child1 in ipairs(__XenoMMV.backpackItems()) do
        if child1:IsA("Tool") then
            local ok1, result1 = pcall(function()
                return child1:HasTag("Weapon_Gun")
            end)
            if ok1 and result1 or child1.Name == "Gun" then
                return child1, false
            end
        end
    end

    return nil, false
end

__XenoMMV.func30 = function()
    local v1, v2 = __XenoMMV.func29()

    if not v1 then
        return nil
    end

    if not v2 then
        local v3 = __XenoMMV.func4(LocalPlayer)
        if v3 then
            v3:EquipTool(v1)
            local limit = os.clock() + 0.4
            repeat
                task.wait(0.05)
            until select(2, __XenoMMV.func29()) or os.clock() > limit
            local equippedNow
            v1, equippedNow = __XenoMMV.func29()
            if not equippedNow then return nil end
        end
    end

    return v1
end

local __xenoPingEmaMs = 0
local __xenoPingLastRead = 0

__XenoMMV.__XenoGetPingMs = function()
    local now = os.clock()
    if now - __xenoPingLastRead >= 0.2 then
        __xenoPingLastRead = now
        local ok, sample = pcall(function()
            local stats = game:GetService("Stats")
            local network = stats:FindFirstChild("Network")
            local serverStats = network and network:FindFirstChild("ServerStatsItem")
            local pingStat = serverStats and serverStats:FindFirstChild("Data Ping")
            return pingStat and pingStat:GetValue() or nil
        end)
        if ok and type(sample) == "number" and sample > 0 then
            sample = math.clamp(sample, 0, 800)
            if __xenoPingEmaMs <= 0 then
                __xenoPingEmaMs = sample
            else
                __xenoPingEmaMs = __xenoPingEmaMs * 0.65 + sample * 0.35
            end
        end
    end
    return __xenoPingEmaMs
end

__XenoMMV.__XenoKnifeWallBlocked = function(origin, destination)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.RespectCanCollide = true
    params.IgnoreWater = true
    local exclusions = {}
    if LocalPlayer.Character then table.insert(exclusions, LocalPlayer.Character) end
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            table.insert(exclusions, player.Character)
        end
    end
    params.FilterDescendantsInstances = exclusions
    local ok, result = pcall(function()
        return Workspace:Raycast(origin, destination - origin, params)
    end)
    return ok and result ~= nil
end

local motion = setmetatable({}, {__mode = "k"})
__XenoMMV.__XenoTrackConn(RunService.Heartbeat:Connect(function(delta)
    Lib.frameTime += (math.min(delta, 0.2) - Lib.frameTime) * 0.1
    local now = os.clock()
    for _, player in ipairs(Players:GetPlayers()) do
        local root = player ~= LocalPlayer and __XenoMMV.func3(player)
        if root then
            local record = motion[root]
            if not record then
                motion[root] = {position = root.Position, time = now, velocity = Vector3.zero, still = 0}
            elseif now - record.time >= 0.05 then
                local elapsed = now - record.time
                local measured = (root.Position - record.position) / elapsed
                record.vertical, record.step = measured.Y, elapsed
                measured = Vector3.new(measured.X, 0, measured.Z)
                record.still = measured.Magnitude < 1 and record.still + elapsed or 0
                if measured.Magnitude > 80 or record.still >= 0.12 then
                    record.velocity = Vector3.zero
                elseif measured.Magnitude >= 1 then
                    if measured:Dot(record.velocity) < 0 then
                        record.velocity = measured
                    else
                        record.velocity = record.velocity:Lerp(measured, 1 - math.exp(-elapsed / 0.055))
                    end
                end
                record.position, record.time = root.Position, now
            end
        end
    end
end))

__XenoMMV.airState = function(root, humanoid)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {root.Parent}
    params.RespectCanCollide = true
    local standing = humanoid.HipHeight > 0 and humanoid.HipHeight + root.Size.Y / 2 or 3
    local vertical = root.AssemblyLinearVelocity.Y
    local record = motion[root]
    if math.abs(vertical) < 1 and record and record.vertical and math.abs(record.vertical) < 150 then
        vertical = record.vertical - Workspace.Gravity * record.step / 2
    end
    local hit = Workspace:Raycast(root.Position, Vector3.new(0, -(standing + 1), 0), params)
    return not hit or vertical > 8, math.clamp(vertical, -120, 75)
end

local AIM_PARTS = {"UpperTorso", "Torso", "HumanoidRootPart", "Head", "LowerTorso"}
local AIM_PARTS_HEAD = {"Head", "UpperTorso", "Torso", "HumanoidRootPart", "LowerTorso"}

__XenoMMV.targetVelocity = function(root)
    local live = root.AssemblyLinearVelocity
    live = Vector3.new(live.X, 0, live.Z)
    if live.Magnitude > 80 then live = Vector3.zero end
    local smooth = motion[root] and motion[root].velocity
    if not smooth then return live end
    if live.Magnitude > 1 and smooth.Magnitude > 1 and smooth:Dot(live) > 0 then
        return (smooth + live) / 2
    end
    return smooth
end

__XenoMMV.shotBlocked = function(origin, point, targetCharacter)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.RespectCanCollide = false
    params.IgnoreWater = true
    local ignore = {targetCharacter, LocalPlayer.Character}
    params.FilterDescendantsInstances = ignore
    for _ = 1, 12 do
        local hit = Workspace:Raycast(origin, point - origin, params)
        if not hit then return false end
        local model = hit.Instance:FindFirstAncestorOfClass("Model")
        if model and model:FindFirstChildOfClass("Humanoid") then
            if tbl1.GunAimProtect then return true end
        elseif tbl1.GunAimWallCheck and hit.Instance.CanCollide and hit.Instance.Transparency < 1 then
            return true
        end
        table.insert(ignore, hit.Instance)
        params.FilterDescendantsInstances = ignore
    end
    return true
end

__XenoMMV.clampToFloor = function(vertical, root, humanoid)
    if vertical >= 0 then return vertical end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {root.Parent}
    params.RespectCanCollide = true
    local hit = Workspace:Raycast(root.Position, Vector3.new(0, -200, 0), params)
    if not hit then return vertical end
    local drop = math.max(0, hit.Distance - humanoid.HipHeight - root.Size.Y / 2)
    return math.max(vertical, -drop)
end

__XenoMMV.__XenoPredictGunAimPoint = function(target, origin)
    if not target or not __XenoMMV.func5(target) then return nil end
    local character = target.Character
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local root = __XenoMMV.func3(target)
    if not humanoid or not root then return nil end
    origin = origin or (Workspace.CurrentCamera and Workspace.CurrentCamera.CFrame.Position) or root.Position

    local horizontal = __XenoMMV.targetVelocity(root)
    if horizontal.Magnitude < 1 and humanoid.MoveDirection.Magnitude > 0.05 then
        horizontal = humanoid.MoveDirection * humanoid.WalkSpeed
        horizontal = Vector3.new(horizontal.X, 0, horizontal.Z)
    end
    local lead = (math.clamp(__XenoMMV.__XenoGetPingMs() / 2000 + 0.05, 0.05, 0.3) + Lib.frameLag()) * tbl1.GunAimLead / 100
    local vertical = 0
    local airborne, fallSpeed = __XenoMMV.airState(root, humanoid)
    if tbl1.GunAimJump and airborne then
        vertical = fallSpeed * lead - 0.5 * Workspace.Gravity * lead * lead
        vertical = __XenoMMV.clampToFloor(vertical, root, humanoid)
    end
    local offset = horizontal * lead + Vector3.new(0, vertical, 0)
    if not tbl1.GunAimPrediction then offset = Vector3.zero end
    local parts = tbl1.GunAimHead and AIM_PARTS_HEAD or AIM_PARTS

    local function clearAt(point)
        return not __XenoMMV.shotBlocked(origin, point, character)
    end
    local fallback, narrow
    for _, name in ipairs(parts) do
        local part = character:FindFirstChild(name)
        if part then
            local point = part.Position + offset
            fallback = fallback or point
            if clearAt(point) then
                local side = part.CFrame.RightVector * (part.Size.X * 0.35)
                if clearAt(point + side) and clearAt(point - side) then
                    return point, true
                end
                narrow = narrow or point
            end
        end
    end
    if narrow then return narrow, true end
    for _, name in ipairs(parts) do
        local part = character:FindFirstChild(name)
        if part then
            for _, sign in ipairs({-0.4, 0.4}) do
                local point = part.Position + part.CFrame.RightVector * (part.Size.X * sign) + offset
                if clearAt(point) then
                    return point, true
                end
            end
        end
    end
    return fallback, false
end

function Lib.aimCenter(camera)
    local scripts = LocalPlayer:FindFirstChild("PlayerScripts")
    local lock = scripts and scripts:FindFirstChild("MouseLock")
    if (lock and lock:GetAttribute("Enabled") == true)
        or (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled) then
        return camera.ViewportSize / 2
    end
    return UserInputService:GetMouseLocation()
end

function Lib.gunOrigin()
    local character = LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local attachment = root:FindFirstChild("GunRaycastAttachment")
    return attachment and attachment.WorldCFrame.Position or root.Position
end

__XenoMMV.silentAimPoint = function()
    local target = __XenoMMV.func9()
    if not target or target == LocalPlayer then
        return nil, "No living murderer"
    end
    local point, clear = __XenoMMV.__XenoPredictGunAimPoint(target, Lib.gunOrigin())
    if not point then
        return nil, "target aim point unavailable"
    end
    if not clear then
        return nil, "no clear shot"
    end
    return point
end

local __XenoGetKnifeAimPoint

if WeaponService and not _G.__XenoWeaponServicePatched then
    _G.__XenoOrigGMTCF = _G.__XenoOrigGMTCF or WeaponService.GetMouseTargetCFrame
    _G.__XenoOrigGTP = _G.__XenoOrigGTP or WeaponService.GetTargetPosition
    _G.__XenoWeaponServicePatched = true

    local function __XenoGetAimOverride()
        if tbl1.KnifeSilentAim and __XenoMMV.func11() == "Murderer" and __XenoGetKnifeAimPoint then
            local ok, point = pcall(__XenoGetKnifeAimPoint)
            if ok and point then
                return CFrame.new(point)
            end
        end

        if tbl1.SilentAim and __XenoMMV.func11() == "Sheriff" then
            local point = __XenoMMV.silentAimPoint()
            if point then return CFrame.new(point) end
        end
        return nil
    end

    function WeaponService.GetMouseTargetCFrame(arg1, ...)
        local override = __XenoGetAimOverride()
        if override then return override end
        return _G.__XenoOrigGMTCF(arg1, ...)
    end

    function WeaponService.GetTargetPosition(arg1, arg2, arg3, ...)
        local override = __XenoGetAimOverride()
        if override then return override end
        return _G.__XenoOrigGTP(arg1, arg2, arg3, ...)
    end
end

__XenoMMV.func32 = function(arg1, forceExplicitTarget, noAutoEquip)
    if not arg1 or not __XenoMMV.func5(arg1) then
        return false, "no target"
    end

    local v1
    if noAutoEquip then
        local equipped
        v1, equipped = __XenoMMV.func29()
        if not v1 or not equipped then
            return false, "equip your gun first"
        end
    else
        v1 = __XenoMMV.func30()
    end

    if not v1 then
        return false, "no gun"
    end

    local Shoot = v1:FindFirstChild("Shoot", true)

    if not Shoot then
        return false, "no Shoot remote"
    end

    local Character = LocalPlayer.Character

    if not Character then
        return false
    end

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return false
    end

    local v2 = arg1

    

    local targetCharacter = v2.Character
    local targetRoot = __XenoMMV.func3(v2)
    if not targetCharacter or not targetRoot then
        return false, "target character unavailable"
    end

    local GunRaycastAttachment = HumanoidRootPart:FindFirstChild("GunRaycastAttachment")
    local origin = GunRaycastAttachment and GunRaycastAttachment.WorldCFrame.Position
        or HumanoidRootPart.Position
    local aimPoint, clear = __XenoMMV.__XenoPredictGunAimPoint(v2, origin)
    if not aimPoint then
        return false, "target aim point unavailable"
    end
    if not clear then
        return false, "no clear shot"
    end
    local cFrame = CFrame.new(origin, aimPoint)
    local cFrame1 = CFrame.new(aimPoint)
    local ok, result = pcall(function()
        Shoot:FireServer(cFrame, cFrame1)
    end)
    return ok, result
end

local shootBusy = false

__XenoMMV.__XenoHubShootMurderer = function()
    if shootBusy then return end
    if __XenoMMV.func11() ~= "Sheriff" then
        __XenoMMV.func17("Shoot Murderer", "You need the gun", "warn")
        return
    end
    shootBusy = true
    task.spawn(function()
        local ok, err = pcall(function()
            local murderer = __XenoMMV.func9()
            if not murderer or murderer == LocalPlayer then
                __XenoMMV.func17("Shoot Murderer", "No living murderer", "warn")
                return
            end
            if not tbl1.ShootAutoEquip then
                local gun, equipped = __XenoMMV.func29()
                if gun and not equipped then
                    __XenoMMV.func17("Shoot Murderer", "Equip your gun first", "warn")
                    return
                end
            end
            if not __XenoMMV.func30() then
                __XenoMMV.func17("Shoot Murderer", "No gun", "warn")
                return
            end
            RunService.Heartbeat:Wait()
        local deadline = os.clock() + (tbl1.ShootWaitClear and math.max(0.1, Lib.frameTime * 3) or 0)
            local fired, reason
            repeat
                fired, reason = __XenoMMV.func32(murderer, true)
                if fired or reason ~= "no clear shot" then break end
                task.wait()
            until os.clock() > deadline or not __XenoMMV.func5(murderer)
            if not fired then
                __XenoMMV.func17("Shoot Murderer", tostring(reason or "Failed"), "warn")
                return
            end
            
        end)
        shootBusy = false
        if not ok then warn("Xeno Hub shoot: " .. tostring(err)) end
    end)
end

do
    local watched = setmetatable({}, {__mode = "k"})
    local lastNotice = 0
    local function watch(tool)
        if not tool:IsA("Tool") or watched[tool] then return end
        local ok, tagged = pcall(function() return tool:HasTag("Weapon_Gun") end)
        if not (ok and tagged) and tool.Name ~= "Gun" then return end
        watched[tool] = true
        __XenoMMV.__XenoTrackConn(tool.Activated:Connect(function()
            if not tbl1.SilentAim or os.clock() - lastNotice < 0.6 then return end
            local _, reason = __XenoMMV.silentAimPoint()
            if reason then
                lastNotice = os.clock()
                __XenoMMV.func17("Silent Aim", reason, "warn")
            end
        end))
    end
    local function watchCharacter(character)
        if not character then return end
        for _, child in ipairs(character:GetChildren()) do watch(child) end
        __XenoMMV.__XenoTrackConn(character.ChildAdded:Connect(watch))
    end
    __XenoMMV.__XenoTrackConn(LocalPlayer.CharacterAdded:Connect(watchCharacter))
    watchCharacter(LocalPlayer.Character)
end

func("SilentAim", function(enabled)
    __XenoMMV.func17("SILENT AIM", enabled and "ON — shots redirect to murderer" or "Disabled", enabled and "info" or "warn")
end)

local v31

__XenoMMV.func33 = function()
    if v31 and v31.Parent then
        return v31
    end

    v31 = nil

    for _, descendant in ipairs(Workspace:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Name == "GunDrop" then
            v31 = descendant
            break
        end
    end

    return v31
end

__XenoMMV.__XenoGrabGun = function(arg1)
    if not __XenoMMV.func7() then
        if arg1 then
            arg1(false, "lobby - wait for round")
        end
        return
    end

    local v1 = __XenoMMV.func11()

    if v1 == "Lobby" or v1 == "Unknown" then
        if arg1 then
            arg1(false, "spectator - wait to join round")
        end
        return
    end

    if not __XenoMMV.func5(LocalPlayer) then
        if arg1 then
            arg1(false, "you are dead")
        end
        return
    end

    if v1 ~= "Innocent" then
        if arg1 then
            arg1(false, "innocent only (you are " .. v1 .. ")")
        end
        return
    end

    local v2 = __XenoMMV.func3(LocalPlayer)

    if not v2 then
        if arg1 then
            arg1(false, "no character")
        end
        return
    end

    local CFrame1 = v2.CFrame

    if not CFrame1 then
        if arg1 then
            arg1(false, "couldn't lock position")
        end
        return
    end

    local v3 = __XenoMMV.func33()

    if not v3 then
        if arg1 then
            arg1(false, "no gun drop")
        end
        return
    end

    task.spawn(function()
        local function func()
            for _, child in ipairs(__XenoMMV.backpackItems()) do
                if child:IsA("Tool") then
                    local ok, result = pcall(function()
                        return child:HasTag("Weapon_Gun")
                    end)
                    if ok and result or child.Name == "Gun" then
                        return true
                    end
                end
            end

            if LocalPlayer.Character then
                for _, child1 in ipairs(LocalPlayer.Character:GetChildren()) do
                    if child1:IsA("Tool") then
                        local ok1, result1 = pcall(function()
                            return child1:HasTag("Weapon_Gun")
                        end)
                        if ok1 and result1 or child1.Name == "Gun" then
                            return true
                        end
                    end
                end
            end

            return false
        end

        if
            pcall(function()
                if firetouchinterest then
                    firetouchinterest(v2, v3, 0)
                    task.wait(0.05)
                    firetouchinterest(v2, v3, 1)
                else
                    error("firetouchinterest not available")
                end
            end)
        then
            task.wait(0.2)
            if func() then
                if arg1 then
                    arg1(true, "silent")
                end
                return
            end
        end

        pcall(function()
            if getconnections then
                for _, v1 in ipairs(getconnections(v3.Touched) or {}) do
                    pcall(function()
                        v1:Fire(v2)
                    end)
                end
                task.wait(0.15)
            end
        end)

        if func() then
            if arg1 then
                arg1(true, "connection fire")
            end
            return
        end

        local num = 1

        while v3.Parent do
            if __XenoMMV.func5(LocalPlayer) then
                pcall(function()
                    if firetouchinterest then
                        firetouchinterest(v2, v3, 0)
                        firetouchinterest(v2, v3, 1)
                    end
                end)
                task.wait(0.1)

                if func() then
                    if arg1 then
                        arg1(true, "silent retry")
                    end
                    return
                end

                num = num + 1

                if not (num > 5) then
                    continue
                end
            end
            break
        end

        __XenoMMV.func17("Grab Gun", "Silent failed - physical grab", "warn")
        local num1 = 1

        while v3 and v3.Parent do
            if __XenoMMV.func5(LocalPlayer) then
                local v1 = __XenoMMV.func3(LocalPlayer)
                if v1 then
                    local CFrame2 = v3.CFrame
                    if CFrame2 then
                        pcall(function()
                            v1.CFrame = CFrame2 + Vector3.new(0, 3, 0)
                        end)
                        task.wait(0.08)

                        if func() then
                            task.wait(0.1)
                            local num2 = 1

                            while true do
                                local v4 = __XenoMMV.func3(LocalPlayer)

                                if v4 and CFrame1 then
                                    pcall(function()
                                        v4.CFrame = CFrame1
                                    end)
                                    pcall(function()
                                        v4.Velocity = Vector3.new(0, 0, 0)
                                    end)
                                    pcall(function()
                                        v4.RotVelocity = Vector3.new(0, 0, 0)
                                    end)
                                    pcall(function()
                                        v4.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                                    end)
                                    pcall(function()
                                        v4.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                                    end)

                                    if (v4.Position - CFrame1.Position).Magnitude < 5 then
                                        break
                                    end
                                end

                                task.wait(0.05)
                                num2 = num2 + 1

                                if num2 > 8 then
                                    break
                                end
                            end

                            if arg1 then
                                arg1(true, "physical")
                            end

                            return
                        end

                        num1 = num1 + 1

                        if not (num1 > 10) then
                            continue
                        end
                    end
                end
            end
            break
        end

        local v5 = __XenoMMV.func3(LocalPlayer)

        if v5 and CFrame1 then
            local num3 = 1
            while true do
                pcall(function()
                    v5.CFrame = CFrame1
                end)
                pcall(function()
                    v5.Velocity = Vector3.new(0, 0, 0)
                end)

                if (v5.Position - CFrame1.Position).Magnitude < 5 then
                    break
                end

                task.wait(0.05)
                num3 = num3 + 1

                if num3 > 5 then
                    break
                end
            end
        end

        if arg1 then
            arg1(false, "grab failed")
        end
    end)
end

__XenoMMV.func34 = function()
    local Character = LocalPlayer.Character

    if not Character then
        return nil
    end

    for _, child in ipairs(Character:GetChildren()) do
        if child:IsA("Tool") then
            local ok, result = pcall(function()
                return child:HasTag("Weapon_Knife")
            end)
            if ok and result or child.Name == "Knife" then
                return child
            end
        end
    end

    for _, child1 in ipairs(__XenoMMV.backpackItems()) do
        if child1:IsA("Tool") then
            local ok1, result1 = pcall(function()
                return child1:HasTag("Weapon_Knife")
            end)
            if ok1 and result1 or child1.Name == "Knife" then
                local v1 = __XenoMMV.func4(LocalPlayer)

                if v1 then
                    v1:EquipTool(child1)
                end

                return child1
            end
        end
    end

    return nil
end

local __xenoKnifeAimCachePoint = nil
local __xenoKnifeAimCacheAt = 0
local __xenoKnifeAimStickyCharacter = nil

__XenoMMV.__XenoFindEquippedKnife = function(character)
    if not character then return nil end
    for _, item in ipairs(character:GetChildren()) do
        if item:IsA("Tool") then
            local tagged = false
            pcall(function() tagged = item:HasTag("Weapon_Knife") end)
            if tagged or item.Name == "Knife" then return item end
        end
    end
    return nil
end

__XenoGetKnifeAimPoint = function()
    if not tbl1.KnifeSilentAim or __XenoMMV.func11() ~= "Murderer" then
        __xenoKnifeAimCachePoint = nil
        __xenoKnifeAimStickyCharacter = nil
        return nil
    end

    local now = os.clock()
    if __xenoKnifeAimCachePoint and now - __xenoKnifeAimCacheAt < 0.035 then
        return __xenoKnifeAimCachePoint
    end

    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local localRoot = __XenoMMV.func3(LocalPlayer)
    if not character or not humanoid or humanoid.Health <= 0 or not localRoot then return nil end

    local knife = __XenoMMV.__XenoFindEquippedKnife(character)
    if not knife then return nil end
    local handle = knife:FindFirstChild("Handle")
    local origin = handle and handle.Position or localRoot.Position
    local camera = Workspace.CurrentCamera
    if not camera then return nil end

    local pingSeconds = math.clamp(__XenoMMV.__XenoGetPingMs() / 1000, 0, 1) + Lib.frameLag()

    local bestPlayer, bestPoint, bestScore = nil, nil, math.huge
    local look = camera.CFrame.LookVector
    local maxDistance = tbl1.KnifeAimDistance
    local maxFov = math.min(tbl1.KnifeAimFOV, 360)
    local leadScale = math.clamp(tbl1.GunAimLead / 100, 0, 2)

    for _, target in ipairs(Players:GetPlayers()) do
        if target == LocalPlayer or not __XenoMMV.func5(target) then continue end
        if __XenoMMV.func8(target) == "Murderer" or __XenoMMV.func6(target, "Weapon_Knife") then continue end

        local targetCharacter = target.Character
        local targetRoot = targetCharacter and targetCharacter:FindFirstChild("HumanoidRootPart")
        local targetHumanoid = targetCharacter and targetCharacter:FindFirstChildOfClass("Humanoid")
        local targetPart = targetCharacter and (targetCharacter:FindFirstChild("UpperTorso")
            or targetCharacter:FindFirstChild("Torso") or targetRoot)
        
        if not targetRoot or not targetHumanoid or targetHumanoid.Health <= 0 or not targetPart then continue end

        local offset = targetRoot.Position - origin
        local distance = offset.Magnitude
        if distance <= 0.5 or distance > maxDistance then continue end

        local angle = math.deg(math.acos(math.clamp(look:Dot(offset.Unit), -1, 1)))
        if angle > maxFov * 0.5 then continue end

        local velocity = targetRoot.AssemblyLinearVelocity
        if velocity.Magnitude > 80 then velocity = Vector3.zero end
        local flat = __XenoMMV.targetVelocity(targetRoot)
        velocity = Vector3.new(flat.X, velocity.Y, flat.Z)
        local move = targetHumanoid.MoveDirection
        if Vector3.new(velocity.X, 0, velocity.Z).Magnitude < 1 and move.Magnitude > 0.05 then
            velocity = Vector3.new(move.X * targetHumanoid.WalkSpeed, velocity.Y, move.Z * targetHumanoid.WalkSpeed)
        end

        local point = targetPart.Position
        if tbl1.GunAimPrediction then
            local airborne, fallSpeed = __XenoMMV.airState(targetRoot, targetHumanoid)
            airborne = tbl1.GunAimJump and airborne
            local travel = 0
            for _ = 1, 5 do
                travel = math.clamp((pingSeconds + (point - origin).Magnitude / 96) * leadScale, 0, 4)
                local vertical = airborne and (fallSpeed * travel - 0.5 * Workspace.Gravity * travel * travel) or 0
                vertical = __XenoMMV.clampToFloor(vertical, targetRoot, targetHumanoid)
                point = targetPart.Position + Vector3.new(velocity.X * travel, vertical, velocity.Z * travel)
            end
        end

        if tbl1.GunAimWallCheck and __XenoMMV.__XenoKnifeWallBlocked(origin, point) then
            local lead, visible = point - targetPart.Position, nil
            for _, name in ipairs(AIM_PARTS) do
                local part = targetCharacter:FindFirstChild(name)
                if part and not __XenoMMV.__XenoKnifeWallBlocked(origin, part.Position + lead) then
                    visible = part.Position + lead
                    break
                end
            end
            if not visible then
                for _, sign in ipairs({-0.4, 0.4}) do
                    local edge = point + targetPart.CFrame.RightVector * (targetPart.Size.X * sign)
                    if not __XenoMMV.__XenoKnifeWallBlocked(origin, edge) then
                        visible = edge
                        break
                    end
                end
            end
            if not visible then continue end
            point = visible
        end

        local score = angle + distance * 0.1
        
        if tbl1.KnifeAimSticky and __xenoKnifeAimStickyCharacter == targetCharacter then
            score -= 8
        end
        if score < bestScore then
            bestPlayer, bestPoint, bestScore = target, point, score
        end
    end

    __xenoKnifeAimCacheAt = now
    __xenoKnifeAimCachePoint = bestPoint
    __xenoKnifeAimStickyCharacter = bestPlayer and bestPlayer.Character or nil
    return bestPoint
end

__XenoMMV.func35 = function(arg1)
    if not arg1 or arg1 == LocalPlayer or not __XenoMMV.func5(arg1) then
        return false
    end

    local v1 = __XenoMMV.func34()

    if not v1 then
        return false
    end

    local Events = v1:FindFirstChild("Events")

    if not Events then
        return false
    end

    local HandleTouched = Events:FindFirstChild("HandleTouched")
    local KnifeStabbed = Events:FindFirstChild("KnifeStabbed")
    local v2 = __XenoMMV.func3(arg1)

    if not v2 then
        return false
    end

    if HandleTouched then
        pcall(function()
            HandleTouched:FireServer(v2)
        end)
    end

    if KnifeStabbed then
        pcall(function()
            KnifeStabbed:FireServer(v2)
        end)
    end

    return true
end

__XenoMMV.__XenoKillAll = function()
    if not __XenoMMV.func7() then
        __XenoMMV.func17("KILL ALL", "Lobby - wait for round", "warn")
        return
    end

    if __XenoMMV.func11() ~= "Murderer" then
        __XenoMMV.func17("KILL ALL", "Only as Murderer", "warn")
        return
    end

    if not __XenoMMV.func5(LocalPlayer) then
        __XenoMMV.func17("KILL ALL", "You are dead", "warn")
        return
    end

    local num = 0

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and __XenoMMV.func5(player) then
            if __XenoMMV.func35(player) then
                num = num + 1
            end
        end
    end

    __XenoMMV.func17("KILL ALL", num .. " stabbed", "info")
end

local v14 = __XenoMMV.func20("MAIN")
__XenoMMV.func19(v14, 1, "Fling")
__XenoMMV.func22(v14, 1, "Fling Murderer", "FlingMurderer")
__XenoMMV.func22(v14, 2, "Fling Sheriff", "FlingSheriff")
__XenoMMV.func19(v14, 2, "Selected Player")
__XenoMMV.func27(v14, 1, "Target")
__XenoMMV.func22(v14, 2, "Fling Selected Player", "FlingSelected")
__XenoMMV.func19(v14, 3, "Protection")
__XenoMMV.func22(v14, 1, "Anti-Fling", "AntiFling")
__XenoMMV.func22(v14, 2, "Anti-AFK", "AntiAFK")

local sheriff = __XenoMMV.func20("SHERIFF")
__XenoMMV.func19(sheriff, 1, "Gun")
__XenoMMV.func26(sheriff, 1, "Grab Gun", function()
    __XenoMMV.__XenoGrabGun(function(got, how)
        __XenoMMV.func17("Grab Gun", got and ("Got gun (" .. (how or "?") .. ")") or how or "Failed", got and "info" or "warn")
    end)
end)
__XenoMMV.func22(sheriff, 2, "Auto Grab Gun", "AutoGrabGun", {key = "AutoGrabGunDistance", min = 0, max = 5000})
__XenoMMV.func19(sheriff, 2, "Shooting")
__XenoMMV.func26(sheriff, 1, "Shoot Murderer", __XenoMMV.__XenoHubShootMurderer)
__XenoMMV.func22(sheriff, 2, "Silent Aim", "SilentAim")
__XenoMMV.func22(sheriff, 3, "Auto Shoot", "AutoShoot")
__XenoMMV.func22(sheriff, 4, "Auto Equip Gun", "ShootAutoEquip")
__XenoMMV.func22(sheriff, 5, "Wait For Clear Shot", "ShootWaitClear")
__XenoMMV.func22(sheriff, 6, "Aim For Head", "GunAimHead")
__XenoMMV.func22(sheriff, 7, "Protect Innocents", "GunAimProtect")

local murder = __XenoMMV.func20("MURDER")
__XenoMMV.func19(murder, 1, "Knife")
__XenoMMV.func26(murder, 1, "Kill All (Murderer)", __XenoMMV.__XenoKillAll, true)
__XenoMMV.func22(murder, 2, "Knife Aura", "KnifeAura", {key = "KnifeRadius", min = 0, max = 100})
__XenoMMV.func22(murder, 3, "Show Knife Aura", "ShowKnifeAura")
__XenoMMV.func19(murder, 2, "Knife Aim")
__XenoMMV.func22(murder, 1, "Knife Silent Aim", "KnifeSilentAim")
__XenoMMV.func22(murder, 2, "Sticky Knife Target", "KnifeAimSticky")

local aim = __XenoMMV.func20("AIM")
__XenoMMV.func19(aim, 1, "Accuracy (Gun + Knife)")
__XenoMMV.func22(aim, 1, "Predict Movement", "GunAimPrediction")
__XenoMMV.func22(aim, 2, "Predict Jumps", "GunAimJump")
__XenoMMV.func22(aim, 3, "Wall Check", "GunAimWallCheck")
__XenoMMV.func23(aim, 4, "Aim Lead %", 0, 200, tbl1.GunAimLead, "GunAimLead")
__XenoMMV.func19(aim, 2, "Camera")
__XenoMMV.func22(aim, 1, "Camlock", "Camlock")

local v17 = __XenoMMV.func20("VISUALS")
__XenoMMV.func19(v17, 1, "ESP")
__XenoMMV.func22(v17, 1, "Show Role Instantly", "ShowRoleInstantly")
__XenoMMV.func22(v17, 2, "Esp Innocent", "ESPInnocent")
__XenoMMV.func22(v17, 3, "Esp Murder", "ESPMurderer")
__XenoMMV.func22(v17, 4, "Esp Sheriff", "ESPSheriff")
__XenoMMV.func22(v17, 5, "Show Names", "ESPNames")
__XenoMMV.func22(v17, 6, "Show Distance", "ESPDistance")
__XenoMMV.func22(v17, 7, "Show Dropped Gun", "GunESP")

local v20 = __XenoMMV.func20("LOCAL")
__XenoMMV.func19(v20, 1, "Movement")
__XenoMMV.func22(v20, 1, "Infinite Jump", "InfiniteJump")
__XenoMMV.func22(v20, 2, "Noclip", "Noclip")
__XenoMMV.func22(v20, 3, "Auto WalkSpeed", "AutoWalkSpeed", {key = "WalkSpeed"})
__XenoMMV.func22(v20, 4, "Auto JumpPower", "AutoJumpPower", {key = "JumpPower"})
__XenoMMV.func19(v20, 2, "Performance")
__XenoMMV.func22(v20, 1, "Anti Lag", "AntiLag")
__XenoMMV.func22(v20, 2, "Remove Coins", "RemoveCoins")

local animationPage = __XenoMMV.func20("ANIMATIONS")
local v21 = __XenoMMV.func20("SETTINGS")
__XenoMMV.func19(v21, 1, "Interface")
__XenoMMV.func22(v21, 1, "Auto Save Config", "AutoSave", {text = "Save", run = function()
    saveConfig(true)
    __XenoMMV.func17("Saved", "Configuration saved", "info")
end})
func("AutoSave", function() saveConfig(true) end)
__XenoMMV.func22(v21, 0, "Notify", "Notifications")
func("Notifications", function(on)
    if not on then __XenoMMV.clearToasts() end
end)
__XenoMMV.func22(v21, 3, "Interface Animations", "Animations")
__XenoMMV.func22(v21, 4, "Click Sounds", "ClickSounds")

__XenoMMV.func19(v21, 2, "Floating Buttons")
__XenoMMV.func22(v21, 1, "Floating Buttons Enabled", "FloatingEnabled")
__XenoMMV.func22(v21, 2, "Lock Floating Buttons", "FloatingLocked")
__XenoMMV.func26(v21, 3, "Manage Floating Buttons", function()
    if _G.__OpenFloatingManager then _G.__OpenFloatingManager() end
end)

func("RemoveCoins", __XenoMMV.refreshCoinAreas)
func("AntiLag", __XenoMMV.refreshPerformance)

if tbl1.RemoveCoins then
    __XenoMMV.refreshCoinAreas()
end

if tbl1.AntiLag then
    __XenoMMV.refreshPerformance()
end

if not v4 then
    __XenoMMV.func19(v21, 14, "Hotkeys (PC)")
    for i1, v22 in ipairs(tbl4) do
        __XenoMMV.func25(v21, 14 + i1, v22)
    end
end


do
local AnimationFeature = {}
do

local ANIMATION_SLOTS = {
	idle = "IdleAnimation", walk = "WalkAnimation", run = "RunAnimation", jump = "JumpAnimation",
	fall = "FallAnimation", climb = "ClimbAnimation", swim = "SwimAnimation", swimidle = "SwimAnimation",
}
local ANIMATION_TYPES = {IdleAnimation = true, WalkAnimation = true, RunAnimation = true, JumpAnimation = true,
	FallAnimation = true, ClimbAnimation = true, SwimAnimation = true}
local ANIMATION_ORDER = {"IdleAnimation", "WalkAnimation", "RunAnimation", "JumpAnimation", "FallAnimation", "ClimbAnimation", "SwimAnimation"}

function AnimationFeature.defaults(saved)
	saved = type(saved) == "table" and saved or {}
	return {
		favorites = type(saved.favorites) == "table" and saved.favorites or {}, lastBundle = saved.lastBundle,
		speed = tonumber(saved.speed) or 1, emoteSpeed = tonumber(saved.emoteSpeed) or 1,
		mix = type(saved.mix) == "table" and saved.mix or {}, mixSaves = type(saved.mixSaves) == "table" and saved.mixSaves or {},
		lastMode = saved.lastMode or "bundle",
		autoLoad = saved.autoLoad ~= false, emoteHold = saved.emoteHold == true, animPreview = saved.animPreview ~= false,
	}
end

function AnimationFeature.load(context, path)
	local ok, value = pcall(function()
		if not context.environment.isfile(path) then return nil end
		return context.http:JSONDecode(context.environment.readfile(path))
	end)
	if ok and type(value) == "table" then return value end
	return {}
end

function AnimationFeature.write(state, path, value)
	pcall(function()
		local environment = state.context.environment
		if not environment.isfolder("BundleAnimations") then environment.makefolder("BundleAnimations") end
		environment.writefile(path, state.context.http:JSONEncode(value))
	end)
end

function AnimationFeature.parseId(value)
	if not value then return nil end
	value = tostring(value)
	return tonumber(value:match("bundles/(%d+)") or value:match("(%d%d%d%d+)") or value:match("(%d+)"))
end

function AnimationFeature.assetAnimations(model, wanted)
	local result = {}
	local animate = model:FindFirstChild("Animate")
	if not animate then return result end
	for _, folder in animate:GetChildren() do
		local kind = ANIMATION_SLOTS[folder.Name:lower()]
		if not kind or wanted and not wanted[kind] then continue end
		for _, animation in folder:GetChildren() do
			if not animation:IsA("Animation") or animation.AnimationId == "" then continue end
			result[kind] = result[kind] or {}
			result[kind][animation.Name] = animation.AnimationId
		end
	end
	return result
end

function AnimationFeature.bundle(state, id, progress)
	local context, environment = state.context, state.context.environment
	id = tonumber(id)
	if not id then return nil end
	local cached = state.cache[tostring(id)]
	if type(cached) == "table" then return cached, state.details[id] end

	local ok, details = pcall(context.avatar.GetItemDetails, context.avatar, id, environment.Enum.AvatarItemType.Bundle)
	if not ok or type(details) ~= "table" or type(details.BundledItems) ~= "table" then return nil end
	state.details[id] = details
	local assets, wanted = {}, {}
	for _, item in details.BundledItems do
		local kind = tostring(item.AssetType)
		if not item.Id or not ANIMATION_TYPES[kind] then continue end
		table.insert(assets, {kind = kind, id = item.Id})
		wanted[kind] = true
	end

	local result
	local description = environment.Instance.new("HumanoidDescription")
	for _, asset in assets do pcall(function() description[asset.kind] = tonumber(asset.id) end) end
	local created, model = pcall(context.players.CreateHumanoidModelFromDescription, context.players, description, environment.Enum.HumanoidRigType.R15)
	description:Destroy()
	if created and model then
		pcall(function() result = AnimationFeature.assetAnimations(model, wanted) end)
		pcall(function() model:Destroy() end)
	end
	if result and next(result) and progress then pcall(progress, #assets, #assets) end
	if not result or not next(result) then
		result = {}
		for index, asset in assets do
			pcall(function()
				for _, model in environment.game:GetObjects("rbxassetid://" .. asset.id) do
					for _, animation in model:GetDescendants() do
						if not animation:IsA("Animation") then continue end
						result[asset.kind] = result[asset.kind] or {}
						result[asset.kind][animation.Name] = animation.AnimationId
					end
				end
			end)
			if progress then pcall(progress, index, #assets) end
			environment.task.wait()
		end
	end
	if not next(result) then return nil, details end
	state.cache[tostring(id)] = result
	AnimationFeature.write(state, "BundleAnimations/anims_cache.json", state.cache)
	return result, details
end

function AnimationFeature.stop(state)
	state.token += 1
	local emote = state.gameEmote
	state.gameEmote = nil
	if emote then pcall(function() emote:Stop(0) end) end
	for _, connection in state.connections do pcall(function() connection:Disconnect() end) end
	table.clear(state.connections)
	state.toolSync, state.resume = nil, nil
	for _, track in state.tracks do pcall(function() track:Stop(0) end) end
	table.clear(state.tracks)
	state.current = nil
	local backup = state.backup
	if not backup then return end
	for animation, id in backup.ids do pcall(function() if animation.Parent then animation.AnimationId = id end end) end
	pcall(function() if backup.animate.Parent then backup.animate.Disabled = backup.disabled end end)
	state.backup = nil
end

function AnimationFeature.backup(state, animate)
	if not animate then return end
	local backup = {animate = animate, disabled = animate.Disabled, ids = {}}
	state.backup = backup
	animate.Disabled = true
	for _, folder in animate:GetChildren() do
		if not ANIMATION_SLOTS[folder.Name:lower()] then continue end
		for _, animation in folder:GetChildren() do
			if not animation:IsA("Animation") then continue end
			local id = animation.AnimationId
			if id == "" then id = animation:GetAttribute("XenoOrigAnim") or "" else animation:SetAttribute("XenoOrigAnim", id) end
			backup.ids[animation] = id
			animation.AnimationId = ""
		end
	end
end

function AnimationFeature.track(state, animator, id, priority, looped)
	local digits = tostring(id or ""):match("%d+")
	if not digits or digits == "0" then return nil end
	local animation = state.context.environment.Instance.new("Animation")
	animation.AnimationId = "rbxassetid://" .. digits
	local ok, track = pcall(animator.LoadAnimation, animator, animation)
	if not ok or not track then return nil end
	track.Looped, track.Priority = looped ~= false, priority
	return track
end

function AnimationFeature.choose(animations, kind, preferred)
	local choices = animations[kind]
	if type(choices) ~= "table" then return nil end
	if preferred and choices[preferred] then return choices[preferred] end
	for _, id in choices do return id end
end

function AnimationFeature.play(state, track, fade, speed)
	if not track then return end
	if state.current ~= track then
		if state.current then pcall(function() state.current:Stop(fade or 0.15) end) end
		state.current = track
		pcall(function() track:Play(fade or 0.15) end)
	end
	if not speed then return end
	state.baseSpeed = speed
	pcall(function() track:AdjustSpeed(speed * (state.speedMultiplier or state.config.speed)) end)
end

function AnimationFeature.refreshSpeed(state)
	if state.current then pcall(function() state.current:AdjustSpeed(state.baseSpeed * state.speedMultiplier) end) end
end

function AnimationFeature.setSpeed(state, value)
	state.speedMultiplier = tonumber(value) or 1
	AnimationFeature.refreshSpeed(state)
end

function AnimationFeature.stopGameEmote(state, fade)
	local track = state.gameEmote
	state.gameEmote = nil
	if track then pcall(function() track:Stop(fade or 0.2) end) end
end

function AnimationFeature.gameEmoteId(state, animate, animator, input)
	local environment = state.context.environment
	local id
	if environment.typeof(input) == "Instance" and input:IsA("Animation") then id = input.AnimationId:match("%d+") end
	if type(input) == "string" and not tonumber(input) then
		local folder = animate and animate:FindFirstChild(input)
		local animation = folder and folder:FindFirstChildOfClass("Animation")
		return animation and animation.AnimationId:match("%d+") or nil
	end
	if not id and tonumber(input) then id = tostring(tonumber(input)) end
	if not id then return nil end
	if state.cache["e" .. id] then return state.cache["e" .. id] end

	local preview = AnimationFeature.track(state, animator, id, environment.Enum.AnimationPriority.Action4, false)
	if preview then
		for _ = 1, 8 do
			if preview.Length > 0 then
				state.cache["e" .. id] = id
				pcall(function() preview:Destroy() end)
				return id
			end
			environment.task.wait(0.05)
		end
		pcall(function() preview:Destroy() end)
	end
	return AnimationFeature.emoteId(state, id)
end

function AnimationFeature.playGameEmote(state, animate, animator, token, input)
	if token ~= state.token then return false end
	local id = AnimationFeature.gameEmoteId(state, animate, animator, input)
	if not id or token ~= state.token then return false end
	AnimationFeature.stopGameEmote(state, 0)
	local environment = state.context.environment
	local animation = environment.Instance.new("Animation")
	animation.AnimationId = "rbxassetid://" .. id
	local ok, track = pcall(animator.LoadAnimation, animator, animation)
	if not ok or not track then return false end
	track.Priority = environment.Enum.AnimationPriority.Action4
	state.gameEmote = track
	if state.current then pcall(function() state.current:Stop(0.15) end) end
	state.current, state.pose = nil, "Emote"
	pcall(function() track:Play(0.1) end)
	track.Stopped:Once(function()
		if state.gameEmote ~= track then return end
		state.gameEmote = nil
		if token == state.token and state.resume then state.resume() end
	end)
	return true
end

function AnimationFeature.gameData(state)
	if state.gameSync ~= nil then return state.gameSync or nil end
	local context = state.context
	local ok, result = pcall(function()
		local database = context.storage:WaitForChild("Database", 5)
		return context.environment.require(database:WaitForChild("Sync", 5))
	end)
	state.gameSync = ok and type(result) == "table" and result or false
	return state.gameSync or nil
end

function AnimationFeature.gameCommand(state, character, humanoid, animate, play, token, command)
	if token ~= state.token or type(command) ~= "string" then return end
	if animate and animate.Parent and not animate.Disabled then return end
	local context, environment = state.context, state.context.environment
	local sync = AnimationFeature.gameData(state)
	local backpack = context.player:FindFirstChildOfClass("Backpack")
	local toys = backpack and backpack:FindFirstChild("Toys")
	local owned = toys and toys:FindFirstChild(command)
	if owned or sync and type(sync.Toys) == "table" and sync.Toys[command] ~= nil then
		local tool
		if owned then
			local remotes = context.storage:FindFirstChild("Remotes")
			local extras = remotes and remotes:FindFirstChild("Extras")
			local replicate = extras and extras:FindFirstChild("ReplicateToy")
			if replicate then pcall(function() tool = replicate:InvokeServer(command) end) end
			environment.task.wait()
		else
			tool = backpack and backpack:FindFirstChild(command) or character:FindFirstChild(command)
		end
		if environment.typeof(tool) ~= "Instance" or not tool:IsA("Tool") or token ~= state.token then return end
		if tool.Parent ~= character then pcall(function() tool.Parent = backpack end); environment.task.wait() end
		pcall(humanoid.EquipTool, humanoid, tool)
		return
	end
	local emote = sync and type(sync.Emotes) == "table" and sync.Emotes[command]
	if type(emote) ~= "table" then return end
	if type(emote.Command) == "string" and animate and animate:FindFirstChild(emote.Command) then play(emote.Command); return end
	if emote.AnimationID then play(tostring(emote.AnimationID)) end
end

function AnimationFeature.bindGameEmotes(state, character, humanoid, animate, animator, token)
	local context, environment = state.context, state.context.environment
	local function play(value) return AnimationFeature.playGameEmote(state, animate, animator, token, value) end
	local bindable = animate and animate:FindFirstChild("PlayEmote")
	if bindable and bindable:IsA("BindableFunction") then
		local previous
		pcall(function() previous = bindable.OnInvoke end)
		local assigned = pcall(function() bindable.OnInvoke = play end)
		if assigned then table.insert(state.connections, {Disconnect = function()
			pcall(function() if bindable.OnInvoke == play then bindable.OnInvoke = previous end end)
		end}) end
	end
	local remotes = context.storage and context.storage:FindFirstChild("Remotes")
	local misc = remotes and remotes:FindFirstChild("Misc")
	local event = misc and misc:FindFirstChild("PlayEmote")
	if event and event:IsA("BindableEvent") then
		table.insert(state.connections, event.Event:Connect(function(command)
			environment.task.spawn(AnimationFeature.gameCommand, state, character, humanoid, animate, play, token, command)
		end))
	end
	if context.player and context.player.Chatted then table.insert(state.connections, context.player.Chatted:Connect(function(message)
		if type(message) ~= "string" or token ~= state.token then return end
		local command = message:match("^/e%s+(%S+)") or message:match("^/emote%s+(%S+)")
		if not command then return end
		local sync = AnimationFeature.gameData(state)
		local emote = sync and type(sync.Emotes) == "table" and sync.Emotes[command]
		if type(emote) == "table" and emote.AnimationID then environment.task.spawn(play, tostring(emote.AnimationID)); return end
		if animate and animate:FindFirstChild(command) then environment.task.spawn(play, command) end
	end)) end
end

function AnimationFeature.bindTools(state, character, humanoid, animate, animator, token)
	local environment = state.context.environment
	local priority = environment.Enum.AnimationPriority
	local fallback = humanoid.RigType == environment.Enum.HumanoidRigType.R6
		and {toolnone = "182393478", toolslash = "129967390", toollunge = "129967478"}
		or {toolnone = "507768375", toolslash = "522635514", toollunge = "522638767"}
	local function animationId(name)
		local folder = animate and animate:FindFirstChild(name)
		local animation = folder and folder:FindFirstChildOfClass("Animation")
		return animation and animation.AnimationId:match("%d+") or fallback[name]
	end
	local hold = AnimationFeature.track(state, animator, animationId("toolnone"), priority.Action, true)
	state.tracks.toolnone = hold
	local own = {}
	for _, track in state.tracks do own[track] = true end
	local tool, action, toolConnections = nil, nil, {}
	local function updateWeight()
		if not hold or token ~= state.token then return end
		local other = false
		for _, track in animator:GetPlayingAnimationTracks() do
			if own[track] or track == state.gameEmote or not track.IsPlaying or track.WeightTarget <= 0.05 then continue end
			if track.Priority ~= priority.Core and track.Priority.Value >= priority.Action.Value then other = true; break end
		end
		pcall(function() hold:AdjustWeight(other and 0.001 or 1, 0.12) end)
	end
	local function actionRequested(target)
		if token ~= state.token then return end
		local request = target:FindFirstChild("toolanim")
		if not request or not request:IsA("StringValue") then return end
		local value = request.Value
		pcall(function() request:Destroy() end)
		local name = value == "Slash" and "toolslash" or value == "Lunge" and "toollunge"
		if not name then return end
		if action then own[action] = nil; pcall(function() action:Stop(0) end) end
		action = AnimationFeature.track(state, animator, animationId(name), priority.Action2, false)
		if not action then return end
		own[action], state.tracks.toolAct = true, action
		pcall(function() action:Play(0.05) end)
	end
	local function disconnectTool()
		for _, connection in toolConnections do pcall(function() connection:Disconnect() end) end
		table.clear(toolConnections)
	end
	local function synchronize()
		if token ~= state.token then return end
		local current = character:FindFirstChildOfClass("Tool")
		if current ~= tool then
			disconnectTool()
			tool = current
			if tool then
				actionRequested(tool)
				table.insert(toolConnections, tool.ChildAdded:Connect(function(child)
					if child.Name == "toolanim" then environment.task.defer(actionRequested, tool) end
				end))
			end
		end
		if not hold then return end
		if tool and not hold.IsPlaying then pcall(function() hold:Play(0.1) end); updateWeight(); return end
		if not tool and hold.IsPlaying then pcall(function() hold:Stop(0.1) end) end
	end
	state.toolSync = synchronize
	table.insert(state.connections, {Disconnect = disconnectTool})
	for _, signal in {character.ChildAdded, character.ChildRemoved} do
		if not signal then continue end
		table.insert(state.connections, signal:Connect(function(child)
			if child:IsA("Tool") then environment.task.defer(synchronize) end
		end))
	end
	if animator.AnimationPlayed then table.insert(state.connections, animator.AnimationPlayed:Connect(function(track)
		if token ~= state.token or own[track] or not tool then return end
		if track.Priority == priority.Core or track.Priority.Value < priority.Action.Value then return end
		updateWeight()
		track.Stopped:Once(function()
			environment.task.delay(0.05, updateWeight)
			environment.task.delay(0.3, updateWeight)
		end)
	end)) end
	synchronize()
end

function AnimationFeature.applyTracks(state, character, animations)
	AnimationFeature.stop(state)
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
	if not animator then return false end
	local environment = state.context.environment
	local priority = environment.Enum.AnimationPriority
	local definitions = {
		{"idle", "IdleAnimation", "Animation1", priority.Idle}, {"walk", "WalkAnimation", nil, priority.Movement},
		{"run", "RunAnimation", nil, priority.Movement}, {"jump", "JumpAnimation", nil, priority.Movement, false},
		{"fall", "FallAnimation", nil, priority.Movement}, {"climb", "ClimbAnimation", nil, priority.Movement},
		{"swim", "SwimAnimation", "Swim", priority.Movement}, {"swimidle", "SwimAnimation", "SwimIdle", priority.Idle},
	}
	for _, definition in definitions do
		local id = AnimationFeature.choose(animations, definition[2], definition[3])
		state.tracks[definition[1]] = AnimationFeature.track(state, animator, id, definition[4], definition[5])
	end
	local tracks = state.tracks
	if not tracks.idle and not tracks.walk and not tracks.run then return false end
	local animate = character:FindFirstChild("Animate")
	if animate then pcall(AnimationFeature.backup, state, animate) end
	for _, track in animator:GetPlayingAnimationTracks() do pcall(function() track:Stop(0) end) end
	state.pose = "Standing"
	local token = state.token
	local function movementSpeed()
		local root = humanoid.RootPart
		if not root then return 0 end
		local velocity = root.AssemblyLinearVelocity
		return math.sqrt(velocity.X * velocity.X + velocity.Z * velocity.Z)
	end
	local function running(speed)
		if token ~= state.token then return end
		if speed > 0.5 then
			AnimationFeature.stopGameEmote(state, 0.1)
			state.pose = "Running"
			AnimationFeature.play(state, speed > 9 and tracks.run or tracks.walk or tracks.run, 0.15, speed / 16)
			return
		end
		if state.gameEmote or state.pose == "Jumping" or state.pose == "FreeFall" then return end
		state.pose = "Standing"
		AnimationFeature.play(state, tracks.idle, 0.2, 1)
	end
	local function connect(signal, callback)
		if signal then table.insert(state.connections, signal:Connect(callback)) end
	end
	state.resume = function() running(movementSpeed()) end
	AnimationFeature.bindGameEmotes(state, character, humanoid, animate, animator, token)
	AnimationFeature.bindTools(state, character, humanoid, animate, animator, token)
	connect(humanoid.Running, running)
	connect(humanoid.Jumping, function()
		if token ~= state.token then return end
		AnimationFeature.stopGameEmote(state, 0.1)
		state.pose = "Jumping"
		AnimationFeature.play(state, tracks.jump or tracks.fall, 0.1, 1)
	end)
	connect(humanoid.FreeFalling, function(active)
		if token ~= state.token then return end
		if active then
			AnimationFeature.stopGameEmote(state, 0.1)
			state.pose = "FreeFall"
			AnimationFeature.play(state, tracks.fall or tracks.jump, 0.25, 1)
			return
		end
		state.pose = "Landed"
		running(movementSpeed())
	end)
	connect(humanoid.Climbing, function(speed)
		if token ~= state.token then return end
		AnimationFeature.stopGameEmote(state, 0.1)
		state.pose = "Climbing"
		AnimationFeature.play(state, tracks.climb, 0.15, speed / 5)
	end)
	connect(humanoid.Swimming, function(speed)
		if token ~= state.token then return end
		state.pose = "Swimming"
		AnimationFeature.play(state, math.abs(speed or 0) > 1 and tracks.swim or tracks.swimidle or tracks.swim, 0.2, 1)
	end)
	connect(humanoid.Seated, function(active) if not active then running(0) end end)
	connect(humanoid.StateChanged, function(_, nextState)
		if token ~= state.token or state.pose ~= "Jumping" and state.pose ~= "FreeFall" then return end
		local states = environment.Enum.HumanoidStateType
		if nextState ~= states.Landed and nextState ~= states.Running and nextState ~= states.RunningNoPhysics then return end
		state.pose = "Landed"
		running(movementSpeed())
	end)
	AnimationFeature.play(state, tracks.idle, 0.2, 1)
	environment.task.spawn(function()
		while state.alive and token == state.token do
			environment.task.wait(0.4)
			if token ~= state.token or not state.alive then return end
			if animate and animate.Parent then animate.Disabled = true end
			if state.current and state.current.Looped and not state.current.IsPlaying then pcall(function() state.current:Play(0.1) end) end
			if state.toolSync then pcall(state.toolSync) end
		end
	end)
	environment.task.spawn(function()
		while state.alive and token == state.token do
			environment.task.wait(0.1)
			if token ~= state.token or not state.alive then return end
			if not state.gameEmote and state.pose ~= "Jumping" and state.pose ~= "FreeFall" then pcall(running, movementSpeed()) end
		end
	end)
	return true
end

function AnimationFeature.save(state)
	AnimationFeature.write(state, "BundleAnimations/config.json", state.config)
end

function AnimationFeature.enableAutoLoad(state)
	if state.config.autoLoad then return end
	state.config.autoLoad = true
	local setter = state.context.setters and state.context.setters["Free anims/bundles/Auto-load on respawn"]
	if setter then pcall(setter, true) end
end

function AnimationFeature.resetTracks(state)
	AnimationFeature.stop(state)
	local character = state.context.player.Character
	local animate = character and character:FindFirstChild("Animate")
	if not animate then return end
	pcall(function()
		animate.Disabled = true
		state.context.environment.task.wait(0.1)
		animate.Disabled = false
	end)
end

function AnimationFeature.applyBundle(state, value, progress)
	local id = AnimationFeature.parseId(value)
	local character = state.context.player.Character
	if not character or not character:FindFirstChildOfClass("Humanoid") then return false, "No character" end
	local animations, details = AnimationFeature.bundle(state, id, progress)
	if not animations then return false, "Failed to load bundle animations (ID: " .. tostring(id) .. ")" end
	if not AnimationFeature.applyTracks(state, character, animations) then return false, "Couldn't apply (no Animator)" end
	state.config.lastBundle, state.config.lastMode = tostring(id), "bundle"
	AnimationFeature.enableAutoLoad(state)
	AnimationFeature.save(state)
	return true, "Applied (visible to all): " .. (details and details.Name or "ID " .. id)
end

function AnimationFeature.applyMix(state)
	local character = state.context.player.Character
	if not character or not character:FindFirstChildOfClass("Humanoid") then return false, "No character" end
	local assigned = false
	for _, kind in ANIMATION_ORDER do if state.config.mix[kind] then assigned = true; break end end
	if not assigned then return false, "Assign at least one slot first (tap SET)" end
	local animations = AnimationFeature.assetAnimations(character)
	local cache = {}
	for _, kind in ANIMATION_ORDER do
		local slot = state.config.mix[kind]
		local id = slot and tonumber(slot.id)
		if not id then continue end
		if cache[id] == nil then cache[id] = AnimationFeature.bundle(state, id) or false end
		if cache[id] and cache[id][kind] then animations[kind] = cache[id][kind] end
	end
	if not AnimationFeature.applyTracks(state, character, animations) then return false, "Couldn't apply mix (no Animator)" end
	state.config.lastMode = "mix"
	AnimationFeature.enableAutoLoad(state)
	AnimationFeature.save(state)
	return true, "Applied mix (visible to all)"
end

function AnimationFeature.setMixSlot(state, kind, id, name)
	state.config.mix[kind] = {id = tostring(id), name = name}
	AnimationFeature.save(state)
end

function AnimationFeature.clearMixSlot(state, kind)
	state.config.mix[kind] = nil
	AnimationFeature.save(state)
end

function AnimationFeature.clearMix(state)
	state.config.mix = {}
	AnimationFeature.save(state)
	if state.config.lastMode == "mix" then state.reset() end
end

function AnimationFeature.copyMix(mix)
	local copy = {}
	for key, value in type(mix) == "table" and mix or {} do
		if type(value) == "table" then copy[key] = {id = value.id, name = value.name} end
	end
	return copy
end

function AnimationFeature.queueMix(state)
	state.mixGeneration = (state.mixGeneration or 0) + 1
	local generation = state.mixGeneration
	state.context.environment.task.delay(0.05, function()
		if not state.alive or state.mixGeneration ~= generation then return end
		if next(state.config.mix) then pcall(AnimationFeature.applyMix, state); return end
		if state.config.lastMode == "mix" then state.reset() end
	end)
end

function AnimationFeature.stopEmote(state)
	for _, connection in state.emoteConnections do pcall(function() connection:Disconnect() end) end
	table.clear(state.emoteConnections)
	if state.emote then pcall(function() state.emote:Stop(0.2) end) end
	state.emote = nil
end

function AnimationFeature.emoteId(state, value)
	local id = tostring(value or ""):match("%d+")
	if not id then return nil end
	local key = "e" .. id
	if state.cache[key] then return state.cache[key] end

	local context, environment = state.context, state.context.environment
	local character = context.player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local animate = character and character:FindFirstChild("Animate")
	local resolved
	if humanoid and animate then
		local previous = animate:FindFirstChild("PlayEmote")
		local proxy = environment.Instance.new("BindableFunction")
		proxy.OnInvoke = function(animation)
			if environment.typeof(animation) == "Instance" and animation:IsA("Animation") then resolved = animation.AnimationId:match("%d+") end
			return false
		end
		if previous then previous.Name = "PlayEmote_PulseHold" end
		proxy.Name, proxy.Parent = "PlayEmote", animate
		pcall(humanoid.PlayEmoteAndGetAnimTrackById, humanoid, tonumber(id))
		proxy:Destroy()
		if previous and previous.Parent then previous.Name = "PlayEmote" end
	end
	if not resolved then
		pcall(function()
			for _, model in environment.game:GetObjects("rbxassetid://" .. id) do
				local objects = model:GetDescendants()
				table.insert(objects, model)
				for _, animation in objects do
					if not animation:IsA("Animation") then continue end
					resolved = animation.AnimationId:match("%d+")
					if resolved then return end
				end
			end
		end)
	end
	if resolved then
		state.cache[key] = resolved
		AnimationFeature.write(state, "BundleAnimations/anims_cache.json", state.cache)
	end
	return resolved or id
end

function AnimationFeature.applyEmote(state, value, name)
	local character = state.context.player.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
	if not animator then return false, "No character" end
	local id = AnimationFeature.emoteId(state, value)
	if not id then return false, "Couldn't load emote" end
	AnimationFeature.stopEmote(state)
	local track = AnimationFeature.track(state, animator, id, state.context.environment.Enum.AnimationPriority.Action4, true)
	if not track then return false, "Couldn't load emote" end
	state.emote = track
	pcall(function() track:Play(0.15); track:AdjustSpeed(state.config.emoteSpeed) end)
	for _, signal in {humanoid.Running, humanoid.Jumping} do
		if not signal then continue end
		table.insert(state.emoteConnections, signal:Connect(function(value)
			if state.config.emoteHold then return end
			if value == true or type(value) == "number" and value > 0.5 then AnimationFeature.stopEmote(state) end
		end))
	end
	return true, "Playing emote: " .. (name or "ID " .. id)
end

end
function AnimationFeature.search(state, kind, query)
	local environment = state.context.environment
	local params = environment.CatalogSearchParams.new()
	query = tostring(query or "")
	if query ~= "" then params.SearchKeyword = query end
	if kind == "emote" then params.AssetTypes = {environment.Enum.AvatarAssetType.EmoteAnimation}
	else params.BundleTypes = {environment.Enum.BundleType.Animations} end
	pcall(function() params.SortType = environment.Enum.CatalogSortType.MostFavorited end)
	local pages = state.context.avatar:SearchCatalog(params)
	local result = {}
	for _ = 1, 5 do
		for _, item in pages:GetCurrentPage() do
			table.insert(result, {code = tostring(item.Id), label = item.Name or tostring(item.Id)})
			if #result >= 150 then break end
		end
		if #result >= 150 or pages.IsFinished then break end
		pages:AdvanceToNextPageAsync()
	end
	return result
end
local AnimationEnvironment = {
    game = game,
    task = task,
    Instance = Instance,
    Enum = Enum,
    math = math,
    typeof = typeof,
    type = type,
    tonumber = tonumber,
    tostring = tostring,
    require = require,
    isfile = isfile,
    readfile = readfile,
    writefile = writefile,
    isfolder = isfolder,
    makefolder = makefolder,
    setclipboard = setclipboard,
    toclipboard = toclipboard,
    CatalogSearchParams = CatalogSearchParams
}
local AnimationContext = {
    environment = AnimationEnvironment,
    http = HttpService,
    player = LocalPlayer,
    players = Players,
    avatar = game:GetService("AvatarEditorService"),
    storage = ReplicatedStorage
}
local AnimationState = {
    context = AnimationContext,
    alive = true,
    token = 0,
    generation = 0,
    connections = {},
    tracks = {},
    emoteConnections = {},
    details = {},
    config = AnimationFeature.defaults(AnimationFeature.load(AnimationContext, "BundleAnimations/config.json")),
    cache = AnimationFeature.load(AnimationContext, "BundleAnimations/anims_cache.json"),
    baseSpeed = 1
}
AnimationState.speedMultiplier = AnimationState.config.speed
AnimationState.config.speed = math.clamp((tonumber(tbl1.AnimationSpeedPercent) or 100) / 100, 0.1, 3)
AnimationState.config.emoteSpeed = math.clamp((tonumber(tbl1.EmoteSpeedPercent) or 100) / 100, 0.1, 3)
AnimationState.config.autoLoad = tbl1.AnimationAutoLoad == true
AnimationState.config.emoteHold = tbl1.AnimationEmoteHold == true
AnimationState.speedMultiplier = AnimationState.config.speed
function AnimationFeature.enableAutoLoad(state)
    if state.config.autoLoad then return end
    state.config.autoLoad = true
    func1("AnimationAutoLoad", true)
end
AnimationState.save = function()
    AnimationFeature.save(AnimationState)
end
AnimationState.setSpeed = function(value)
    AnimationFeature.setSpeed(AnimationState, value)
end
AnimationState.stopEmote = function()
    AnimationFeature.stopEmote(AnimationState)
end
AnimationState.reset = function()
    AnimationFeature.stopEmote(AnimationState)
    AnimationFeature.resetTracks(AnimationState)
    AnimationState.config.lastBundle = nil
    AnimationState.config.lastMode = "bundle"
    AnimationFeature.save(AnimationState)
    __XenoMMV.func17("ANIMATIONS", "Default animations restored", "info")
end
AnimationState.applyBundle = function(id)
    AnimationFeature.stopEmote(AnimationState)
    local ok, message = AnimationFeature.applyBundle(AnimationState, id)
    __XenoMMV.func17("ANIMATION", message or (ok and "Applied" or "Failed"), ok and "info" or "warn")
    return ok, message
end
AnimationState.applyMix = function()
    AnimationFeature.stopEmote(AnimationState)
    local ok, message = AnimationFeature.applyMix(AnimationState)
    __XenoMMV.func17("ANIMATION COMBO", message or (ok and "Applied" or "Failed"), ok and "info" or "warn")
    return ok, message
end
AnimationState.applyEmote = function(id, name)
    local ok, message = AnimationFeature.applyEmote(AnimationState, id, name)
    __XenoMMV.func17("EMOTE", message or (ok and "Playing" or "Failed"), ok and "info" or "warn")
    return ok, message
end
AnimationState.resetTracks = function()
    AnimationState.reset()
end
AnimationState.MIX_SLOTS = {
    {key = "IdleAnimation", label = "Idle"},
    {key = "WalkAnimation", label = "Walk"},
    {key = "RunAnimation", label = "Run"},
    {key = "JumpAnimation", label = "Jump"},
    {key = "FallAnimation", label = "Fall"},
    {key = "ClimbAnimation", label = "Climb"},
    {key = "SwimAnimation", label = "Swim"}
}
AnimationFeature.save(AnimationState)
local function animationRow(order, height)
    local row = __XenoMMV.func12({
        Size = UDim2.new(1, -12, 0, height),
        BackgroundTransparency = 1,
        LayoutOrder = order
    })
    row.Parent = cards[animationPage]
    return row
end
local function animationTextBox(row, placeholder, position, size)
    local box = Instance.new("TextBox")
    box.Size = size
    box.Position = position
    box.BackgroundColor3 = tbl7.slot
    box.BorderSizePixel = 0
    box.Text = ""
    box.PlaceholderText = placeholder
    box.PlaceholderColor3 = tbl7.faint
    box.TextColor3 = tbl7.text
    box.Font = Enum.Font.GothamMedium
    box.TextSize = 13
    box.ClearTextOnFocus = false
    box.TextXAlignment = Enum.TextXAlignment.Left
    box.Parent = row
    __XenoMMV.func13(box, 8)
    local padding = Instance.new("UIPadding", box)
    padding.PaddingLeft = UDim.new(0, 10)
    padding.PaddingRight = UDim.new(0, 8)
    Lib.stroke(box, tbl7.border, 0.35)
    return box
end
local function animationButton(row, text, size, position, callback)
    local item = button(row, text, size, position, tbl7.slot)
    item.AutoButtonColor = false
    Lib.interactive(item, text, callback)
    return item
end
local function animationNotify(title, message, success)
    __XenoMMV.func17(title, tostring(message or ""), success and "info" or "warn")
end
local function copyAnimationId(value)
    local copy = AnimationEnvironment.setclipboard or AnimationEnvironment.toclipboard
    if not copy then
        animationNotify("COPY ID", "Clipboard is unavailable", false)
        return
    end
    local ok = pcall(copy, tostring(value))
    animationNotify("COPY ID", ok and ("Copied " .. tostring(value)) or "Could not copy ID", ok)
end
local refreshAnimationFavorites
local function createAnimationCatalog(kind, cardOrder, title)
    __XenoMMV.func19(animationPage, cardOrder, title)
    local searchRow = animationRow(1, 42)
    local queryBox = animationTextBox(searchRow, "Search animation packs or enter ID",
        UDim2.new(0, 12, 0, 5), UDim2.new(1, -24, 0, 32))
    local statusRow = animationRow(2, 24)
    local status = label(statusRow, "Loading 150 popular animation packs...", UDim2.new(1, -16, 1, 0), UDim2.new(0, 10, 0, 0), 11, tbl7.dim)
    local actionRow = animationRow(3, 42)
    local filterRow = animationRow(4, 36)
    local resultsRow = animationRow(5, 126)
    local results = Instance.new("ScrollingFrame")
    results.Size = UDim2.new(1, -24, 1, -8)
    results.Position = UDim2.new(0, 12, 0, 4)
    results.BackgroundColor3 = tbl7.dark
    results.BackgroundTransparency = 0.15
    results.BorderSizePixel = 0
    results.ScrollBarThickness = 3
    results.ScrollBarImageColor3 = tbl7.pink
    results.AutomaticCanvasSize = Enum.AutomaticSize.Y
    results.CanvasSize = UDim2.new()
    results.Parent = resultsRow
    __XenoMMV.func13(results, 8)
    local listLayout = Instance.new("UIListLayout", results)
    listLayout.Padding = UDim.new(0, 4)
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    local listPadding = Instance.new("UIPadding", results)
    listPadding.PaddingTop = UDim.new(0, 4)
    listPadding.PaddingBottom = UDim.new(0, 4)
    listPadding.PaddingLeft = UDim.new(0, 4)
    listPadding.PaddingRight = UDim.new(0, 4)
    local selected, names, serial = nil, {}, 0
    local itemButtons = {}
    local allFound = {}
    local showFavorites = false
    local function updateSelection()
        for id, item in pairs(itemButtons) do
            item.BackgroundColor3 = id == selected and tbl7.pink or tbl7.slot
        end
        status.Text = selected and ((names[selected] or "ID " .. selected) .. "  •  " .. selected) or "No selection"
    end
    local function clearResults()
        for _, child in ipairs(results:GetChildren()) do
            if child:IsA("GuiObject") and child ~= listLayout then child:Destroy() end
        end
        itemButtons = {}
        selected = nil
    end
    local function populate(found)
        allFound = found or {}
        clearResults()
        names = {}
        local visible = {}
        if showFavorites then
            for id, entry in pairs(AnimationState.config.favorites) do
                local kind = type(entry) == "table" and entry.kind or "bundle"
                if kind == "bundle" then
                    local key = tostring(id)
                    local name = type(entry) == "table" and tostring(entry.name or key) or key
                    names[key] = name
                    table.insert(visible, {code = key, label = name})
                end
            end
            table.sort(visible, function(a, b) return tostring(a.label):lower() < tostring(b.label):lower() end)
        else
            for _, entry in ipairs(allFound) do
                local id = tostring(entry.code)
                names[id] = entry.label or ("ID " .. id)
                table.insert(visible, entry)
            end
        end
        for index, entry in ipairs(visible) do
            local id = tostring(entry.code)
            local item = button(results, tostring(entry.label or id) .. "  •  " .. id,
                UDim2.new(1, -4, 0, 30), UDim2.new(), tbl7.slot)
            item.LayoutOrder = index
            item.TextSize = 11
            item.TextXAlignment = Enum.TextXAlignment.Left
            item.TextTruncate = Enum.TextTruncate.AtEnd
            local pad = Instance.new("UIPadding", item)
            pad.PaddingLeft = UDim.new(0, 8)
            itemButtons[id] = item
            item.Activated:Connect(function()
                Lib.click()
                selected = id
                updateSelection()
            end)
        end
        if #visible == 0 then
            local emptyText = showFavorites and "No saved animation packs in this list" or "No results"
            local empty = label(results, emptyText, UDim2.new(1, -8, 0, 28), UDim2.new(), 11, tbl7.faint)
            empty.LayoutOrder = 1
        else
            selected = tostring(visible[1].code)
        end
        updateSelection()
        if showFavorites then
            status.Text = tostring(#visible) .. " saved favorites shown"
        elseif #allFound > 0 then
            status.Text = tostring(#allFound) .. " animation packs loaded • select one"
        else
            status.Text = "No results found"
        end
    end
    local function chosenId()
        if selected then return selected end
        return AnimationFeature.parseId(queryBox.Text)
    end
    local function search()
        serial += 1
        local current = serial
        local query = tostring(queryBox.Text or ""):gsub("^%s+", ""):gsub("%s+$", "")
        if query == "" and kind ~= "bundle" then
            status.Text = "Enter a search term or ID"
            return
        end
        local direct = AnimationFeature.parseId(query)
        if query ~= "" and direct and (query:match("^%d+$") or query:find("bundles/", 1, true) or query:find("catalog/", 1, true)) then
            selected = tostring(direct)
            names[selected] = "ID " .. selected
            updateSelection()
            status.Text = "ID ready: " .. selected
            return
        end
        status.Text = query == "" and "Loading 150 popular animation packs..." or "Searching..."
        task.spawn(function()
            local ok, found = pcall(AnimationFeature.search, AnimationState, kind, query)
            if not AnimationState.alive or current ~= serial then return end
            if not ok then
                status.Text = "Catalog search failed. Try again later."
                return
            end
            populate(found)
        end)
    end
    animationButton(actionRow, "Search", UDim2.new(0.25, -6, 0, 32), UDim2.new(0, 6, 0.5, -16), search)
    animationButton(actionRow, "Apply", UDim2.new(0.25, -6, 0, 32), UDim2.new(0.25, 2, 0.5, -16), function()
        local id = chosenId()
        if not id then status.Text = "Select an item or enter an ID"; return end
        task.spawn(function() AnimationState.applyBundle(id) end)
    end)
    animationButton(actionRow, "Copy ID", UDim2.new(0.25, -6, 0, 32), UDim2.new(0.5, 2, 0.5, -16), function()
        local id = chosenId()
        if id then copyAnimationId(id) end
    end)
    animationButton(actionRow, "Favorite", UDim2.new(0.25, -6, 0, 32), UDim2.new(0.75, 2, 0.5, -16), function()
        local id = chosenId()
        if not id then return end
        id = tostring(id)
        local favorites = AnimationState.config.favorites
        if favorites[id] then
            favorites[id] = nil
            animationNotify("FAVORITES", "Removed " .. id, true)
        else
            favorites[id] = {name = names[id] or ("Animation " .. id), kind = "bundle"}
            animationNotify("FAVORITES", "Added " .. id, true)
        end
        AnimationFeature.save(AnimationState)
        if refreshAnimationFavorites then refreshAnimationFavorites() end
        if #allFound > 0 then populate(allFound) end
    end)
    local favoritesButton
    favoritesButton = animationButton(filterRow, "Show Favorites", UDim2.new(1, -24, 0, 28), UDim2.new(0, 12, 0.5, -14), function()
        showFavorites = not showFavorites
        favoritesButton.Text = showFavorites and "Show All Animations" or "Show Favorites"
        if showFavorites then
            populate(allFound)
        elseif #allFound > 0 then
            populate(allFound)
        else
            status.Text = "Loading 150 popular animation packs..."
            search()
        end
    end)
    task.defer(search)
    return {query = queryBox, status = status, search = search, selected = function() return chosenId() end}
end

__XenoMMV.func19(animationPage, 1, "Animation Options")
__XenoMMV.func23(animationPage, 1, "Animation Speed (%)", 10, 300, tbl1.AnimationSpeedPercent, "AnimationSpeedPercent")
__XenoMMV.func22(animationPage, 2, "Auto-load on respawn", "AnimationAutoLoad")
__XenoMMV.func26(animationPage, 3, "Reset to Default Animations", function()
    AnimationState.reset()
end)
func("AnimationSpeedPercent", function(value)
    AnimationState.config.speed = math.clamp((tonumber(value) or 100) / 100, 0.1, 3)
    AnimationFeature.setSpeed(AnimationState, AnimationState.config.speed)
    AnimationFeature.save(AnimationState)
end)
func("AnimationAutoLoad", function(value)
    AnimationState.config.autoLoad = value == true
    AnimationFeature.save(AnimationState)
end)
createAnimationCatalog("bundle", 2, "Animation Packs")
__XenoMMV.func19(animationPage, 3, "Animation Combo")
local animationComboCard = cards[animationPage]
local slotOrder = {
    "IdleAnimation", "WalkAnimation", "RunAnimation", "JumpAnimation",
    "FallAnimation", "ClimbAnimation", "SwimAnimation"
}
local slotLabels = {
    IdleAnimation = "Idle", WalkAnimation = "Walk", RunAnimation = "Run",
    JumpAnimation = "Jump", FallAnimation = "Fall", ClimbAnimation = "Climb", SwimAnimation = "Swim"
}
local selectedSlot = "IdleAnimation"
local selectedSlotLabel = label(animationRow(1, 30), "Selected slot: Idle", UDim2.new(1, -16, 1, 0), UDim2.new(0, 10, 0, 0), 12, tbl7.cyan, Enum.Font.GothamBold)
local function selectAnimationSlot(slot)
    selectedSlot = slot
    selectedSlotLabel.Text = "Selected slot: " .. slotLabels[slot]
    for _, child in ipairs(animationComboCard:GetChildren()) do
        if child:IsA("TextButton") and child:GetAttribute("AnimationSlot") then
            child.BackgroundColor3 = child:GetAttribute("AnimationSlot") == slot and tbl7.pink or tbl7.slot
        end
    end
end
local slotRowA = animationRow(2, 38)
for index = 1, 4 do
    local slot = slotOrder[index]
    local item = animationButton(slotRowA, slotLabels[slot], UDim2.new(0.25, -5, 0, 30), UDim2.new((index - 1) * 0.25, 2, 0.5, -15), function()
        selectAnimationSlot(slot)
    end)
    item:SetAttribute("AnimationSlot", slot)
end
local slotRowB = animationRow(3, 38)
for index = 5, 7 do
    local slot = slotOrder[index]
    local item = animationButton(slotRowB, slotLabels[slot], UDim2.new(1 / 3, -5, 0, 30), UDim2.new((index - 5) / 3, 2, 0.5, -15), function()
        selectAnimationSlot(slot)
    end)
    item:SetAttribute("AnimationSlot", slot)
end
local mixInputRow = animationRow(4, 42)
local mixInput = animationTextBox(mixInputRow, "Bundle ID for selected slot", UDim2.new(0, 12, 0, 5), UDim2.new(1, -24, 0, 32))
local mixActionRow = animationRow(5, 42)
animationButton(mixActionRow, "Set Slot", UDim2.new(1 / 3, -6, 0, 32), UDim2.new(0, 4, 0.5, -16), function()
    local id = AnimationFeature.parseId(mixInput.Text)
    if not id then
        animationNotify("ANIMATION COMBO", "Enter a valid bundle ID", false)
        return
    end
    AnimationFeature.setMixSlot(AnimationState, selectedSlot, id, "ID " .. tostring(id))
    AnimationFeature.queueMix(AnimationState)
    animationNotify("ANIMATION COMBO", slotLabels[selectedSlot] .. " slot set to " .. tostring(id), true)
end)
animationButton(mixActionRow, "Clear Slot", UDim2.new(1 / 3, -6, 0, 32), UDim2.new(1 / 3, 2, 0.5, -16), function()
    AnimationFeature.clearMixSlot(AnimationState, selectedSlot)
    AnimationFeature.queueMix(AnimationState)
    animationNotify("ANIMATION COMBO", slotLabels[selectedSlot] .. " slot cleared", true)
end)
animationButton(mixActionRow, "Clear Combo", UDim2.new(1 / 3, -6, 0, 32), UDim2.new(2 / 3, 0, 0.5, -16), function()
    AnimationFeature.clearMix(AnimationState)
    animationNotify("ANIMATION COMBO", "All slots cleared", true)
end)
__XenoMMV.func19(animationPage, 4, "Emote Options")
__XenoMMV.func23(animationPage, 1, "Emote Speed (%)", 10, 300, tbl1.EmoteSpeedPercent, "EmoteSpeedPercent")
__XenoMMV.func22(animationPage, 2, "Hold Emote While Moving", "AnimationEmoteHold")
__XenoMMV.func26(animationPage, 3, "Stop Emote", function()
    AnimationFeature.stopEmote(AnimationState)
    animationNotify("EMOTE", "Stopped", true)
end)
func("EmoteSpeedPercent", function(value)
    AnimationState.config.emoteSpeed = math.clamp((tonumber(value) or 100) / 100, 0.1, 3)
    if AnimationState.emote then pcall(function() AnimationState.emote:AdjustSpeed(AnimationState.config.emoteSpeed) end) end
    AnimationFeature.save(AnimationState)
end)
func("AnimationEmoteHold", function(value)
    AnimationState.config.emoteHold = value == true
    AnimationFeature.save(AnimationState)
end)
__XenoMMV.func19(animationPage, 5, "Favorites")
local favoritesRow = animationRow(1, 126)
local favoritesList = Instance.new("ScrollingFrame")
favoritesList.Size = UDim2.new(1, -24, 1, -8)
favoritesList.Position = UDim2.new(0, 12, 0, 4)
favoritesList.BackgroundColor3 = tbl7.dark
favoritesList.BackgroundTransparency = 0.15
favoritesList.BorderSizePixel = 0
favoritesList.ScrollBarThickness = 3
favoritesList.ScrollBarImageColor3 = tbl7.pink
favoritesList.AutomaticCanvasSize = Enum.AutomaticSize.Y
favoritesList.CanvasSize = UDim2.new()
favoritesList.Parent = favoritesRow
__XenoMMV.func13(favoritesList, 8)
local favoritesLayout = Instance.new("UIListLayout", favoritesList)
favoritesLayout.Padding = UDim.new(0, 4)
favoritesLayout.SortOrder = Enum.SortOrder.LayoutOrder
local favPadding = Instance.new("UIPadding", favoritesList)
favPadding.PaddingTop = UDim.new(0, 4)
favPadding.PaddingBottom = UDim.new(0, 4)
favPadding.PaddingLeft = UDim.new(0, 4)
favPadding.PaddingRight = UDim.new(0, 4)
local selectedFavorite
refreshAnimationFavorites = function()
    for _, child in ipairs(favoritesList:GetChildren()) do
        if child:IsA("GuiObject") and child ~= favoritesLayout then child:Destroy() end
    end
    local entries = {}
    for id, entry in pairs(AnimationState.config.favorites) do
        local kind = type(entry) == "table" and entry.kind or "bundle"
        if kind == "bundle" or kind == "emote" then
            table.insert(entries, {
                id = tostring(id),
                kind = kind,
                name = type(entry) == "table" and tostring(entry.name or id) or tostring(id)
            })
        end
    end
    table.sort(entries, function(a, b) return a.name:lower() < b.name:lower() end)
    selectedFavorite = entries[1] and entries[1].id or nil
    for index, entry in ipairs(entries) do
        local item = button(favoritesList, entry.name .. "  •  " .. entry.kind .. "  •  " .. entry.id,
            UDim2.new(1, -4, 0, 30), UDim2.new(), tbl7.slot)
        item.LayoutOrder = index
        item.TextSize = 11
        item.TextXAlignment = Enum.TextXAlignment.Left
        item.TextTruncate = Enum.TextTruncate.AtEnd
        Instance.new("UIPadding", item).PaddingLeft = UDim.new(0, 8)
        item.BackgroundColor3 = entry.id == selectedFavorite and tbl7.pink or tbl7.slot
        item.Activated:Connect(function()
            Lib.click()
            selectedFavorite = entry.id
            for _, child in ipairs(favoritesList:GetChildren()) do
                if child:IsA("TextButton") then
                    child.BackgroundColor3 = child == item and tbl7.pink or tbl7.slot
                end
            end
        end)
    end
    if #entries == 0 then
        local empty = label(favoritesList, "No favorites saved", UDim2.new(1, -8, 0, 28), UDim2.new(), 11, tbl7.faint)
        empty.LayoutOrder = 1
    end
end
local favoriteActions = animationRow(2, 42)
animationButton(favoriteActions, "Apply", UDim2.new(0.5, -6, 0, 32), UDim2.new(0, 4, 0.5, -16), function()
    if not selectedFavorite then return end
    local entry = AnimationState.config.favorites[selectedFavorite]
    if type(entry) ~= "table" then entry = {kind = "bundle"} end
    if entry.kind == "emote" then
        AnimationState.applyEmote(selectedFavorite, entry.name)
    else
        AnimationState.applyBundle(selectedFavorite)
    end
end)
animationButton(favoriteActions, "Remove", UDim2.new(0.5, -6, 0, 32), UDim2.new(0.5, 2, 0.5, -16), function()
    if not selectedFavorite then return end
    AnimationState.config.favorites[selectedFavorite] = nil
    AnimationFeature.save(AnimationState)
    refreshAnimationFavorites()
end)
refreshAnimationFavorites()
local function restoreAnimations()
    if not AnimationState.alive or not AnimationState.config.autoLoad then return end
    if AnimationState.config.lastMode == "mix" and next(AnimationState.config.mix) then
        AnimationState.applyMix()
    elseif AnimationState.config.lastBundle then
        AnimationState.applyBundle(AnimationState.config.lastBundle)
    end
end
local animationRespawnConnection = LocalPlayer.CharacterAdded:Connect(function(character)
    character:WaitForChild("Humanoid")
    task.wait(1)
    if AnimationState.alive and LocalPlayer.Character == character then
        pcall(restoreAnimations)
    end
end)
__XenoMMV.__XenoTrackConn(animationRespawnConnection)
task.spawn(function()
    task.wait(0.75)
    pcall(restoreAnimations)
end)
local animationCleanup = function()
    if not AnimationState.alive then return end
    AnimationState.alive = false
    AnimationState.generation += 1
    pcall(function() animationRespawnConnection:Disconnect() end)
    pcall(AnimationFeature.stopEmote, AnimationState)
    pcall(AnimationFeature.stop, AnimationState)
end
getgenv().__XenoAnimationsCleanup = animationCleanup
local previousSessionKillForAnimations = getgenv().__XenoSessionKill
getgenv().__XenoSessionKill = function()
    pcall(animationCleanup)
    if previousSessionKillForAnimations then previousSessionKillForAnimations() end
end
__XenoMMV.AnimationFeature = {
    applyBundle = AnimationState.applyBundle,
    applyEmote = AnimationState.applyEmote,
    reset = AnimationState.reset,
    stopEmote = AnimationState.stopEmote,
    state = AnimationState
}
end

__XenoMMV.func18("MAIN")
_G.__XenoKillAll = __XenoMMV.__XenoKillAll
_G.__XenoGrabGun = __XenoMMV.__XenoGrabGun

function _G.__XenoCachedGunDrop()
    return v31
end

function _G.__XenoSetCachedGunDrop(arg1)
    v31 = arg1
end

_G.__XenoTrackConn = __XenoMMV.__XenoTrackConn
_G.__XenoUIScale = num
local __XenoTrackConn1 = _G.__XenoTrackConn
local tbl13 = {}

__XenoMMV.setPos = function(key, button, x, y)
    button.Position = UDim2.new(0, x, 0, y)
    tbl1.Positions[key] = {x, y}
end

__XenoMMV.freeSlot = function(width, height)
    local camera = Workspace.CurrentCamera
    local viewport = camera and camera.ViewportSize or Vector2.new(800, 600)
    for y = 64, math.max(64, viewport.Y - height - 8), height + 8 do
        for x = 8, math.max(8, viewport.X - width - 8), width + 8 do
            local free = true
            for _, other in ipairs(xenoHubFloatingButtons:GetChildren()) do
                local ox, oy = other.Position.X.Offset, other.Position.Y.Offset
                local ow, oh = other.Size.X.Offset, other.Size.Y.Offset
                if x < ox + ow and x + width > ox and y < oy + oh and y + height > oy then
                    free = false
                    break
                end
            end
            if free then return x, y end
        end
    end
    return 8, 64
end

function _G.__ResetFloatingPositions()
    tbl1.Positions = {}
    for _, button in ipairs(xenoHubFloatingButtons:GetChildren()) do
        button.Position = UDim2.new(0, -10000, 0, -10000)
    end
    local camera = Workspace.CurrentCamera
    local viewport = camera and camera.ViewportSize or Vector2.new(800, 600)
    local toggle = xenoHubFloatingButtons:FindFirstChild("XenoHubReopen")
    if toggle then
        __XenoMMV.setPos("ToggleGui", toggle, 8, math.floor(viewport.Y / 2))
    end
    for _, key in ipairs(tbl3) do
        local button = tbl13[key]
        if button then
            __XenoMMV.setPos(key, button, __XenoMMV.freeSlot(button.Size.X.Offset, button.Size.Y.Offset))
        end
    end
    saveConfig()
end

local BombJumpState = {
    busy = false,
    cooling = false,
    handleTime = 25,
    claimRadius = 12,
    claimTime = 0.6,
    fireClaimWindow = 3,
    endWhenHandleGone = false,
    jumpAfterFire = true,
    jumpDelay = 0.025,
    predict = true,
    leadPingScale = 1,
    leadExtra = 0.04,
    maxLead = 0.5,
    stopFactor = 0.4,
    footPart = nil,
    rootPart = nil,
    humanoid = nil,
    footCF = nil,
    footVel = Vector3.zero,
    lastSample = 0,
    pingEma = 0,
    pingTimer = 0,
    lastFirePos = nil,
    lastFireAt = 0,
    cooldownUntil = 0,
    ownHandle = nil,
    seen = setmetatable({}, {__mode = "k"}),
    watched = setmetatable({}, {__mode = "k"}),
    connections = {}
}

__XenoMMV.__XenoBombTrack = function(connection)
    if connection then
        table.insert(BombJumpState.connections, connection)
        __XenoTrackConn1(connection)
    end
    return connection
end

__XenoMMV.__XenoBombSetButtonStatus = function(text, color)
    local button = tbl13.BombJump
    local label = button and button:FindFirstChild("Status")
    if label then
        if label.Text ~= text then label.Text = text end
        local nextColor = color or tbl7.cyan
        if label.TextColor3 ~= nextColor then label.TextColor3 = nextColor end
    end
end

__XenoMMV.__XenoBombReadPing = function()
    local ok, value = pcall(function()
        return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
    end)
    if ok and type(value) == "number" and value > 0 then return value / 1000 end
    return nil
end

__XenoMMV.__XenoBombResolveParts = function()
    local character = LocalPlayer.Character
    if not character then
        BombJumpState.footPart, BombJumpState.rootPart, BombJumpState.humanoid = nil, nil, nil
        return
    end
    BombJumpState.humanoid = character:FindFirstChildOfClass("Humanoid")
    BombJumpState.rootPart = character:FindFirstChild("HumanoidRootPart")
    BombJumpState.footPart = character:FindFirstChild("LeftFoot") or character:FindFirstChild("Left Leg")
        or character:FindFirstChild("LeftFoot", true)
end

__XenoMMV.__XenoBombSample = function(force)
    local now = os.clock()
    if not force and now - BombJumpState.lastSample < 1 / 120 then return end
    BombJumpState.lastSample = now
    if not (BombJumpState.footPart and BombJumpState.footPart.Parent
        and BombJumpState.footPart:IsDescendantOf(Workspace)) then
        __XenoMMV.__XenoBombResolveParts()
    end
    if BombJumpState.footPart then
        BombJumpState.footCF = BombJumpState.footPart.CFrame
        BombJumpState.footVel = BombJumpState.footPart.AssemblyLinearVelocity
    end
end

__XenoMMV.__XenoBombCurrentPing = function()
    if BombJumpState.pingEma > 0 then return BombJumpState.pingEma end
    return __XenoMMV.__XenoBombReadPing() or 0
end

__XenoMMV.__XenoBombAirborne = function(humanoid)
    local state = humanoid:GetState()
    return state == Enum.HumanoidStateType.Jumping
        or state == Enum.HumanoidStateType.Freefall
        or humanoid.FloorMaterial == Enum.Material.Air
end

__XenoMMV.__XenoBombPredictedFootCFrame = function()
    __XenoMMV.__XenoBombSample(true)
    local footCF = BombJumpState.footCF
    if not footCF then return nil end
    if not BombJumpState.predict then return footCF end

    local origin = footCF.Position
    local lead = math.clamp(__XenoMMV.__XenoBombCurrentPing() * BombJumpState.leadPingScale
        + BombJumpState.leadExtra, 0, BombJumpState.maxLead)
    if lead <= 0 then return footCF end

    local humanoid = BombJumpState.humanoid
    local airborne = humanoid ~= nil and __XenoMMV.__XenoBombAirborne(humanoid)
    local horizontal = Vector3.new(BombJumpState.footVel.X, 0, BombJumpState.footVel.Z)
    if humanoid and not airborne and humanoid.MoveDirection.Magnitude < 0.05 then
        horizontal *= BombJumpState.stopFactor
    end
    local vertical = airborne and (BombJumpState.footVel.Y * lead
        - 0.5 * Workspace.Gravity * lead * lead) or 0
    local delta = Vector3.new(horizontal.X * lead, vertical, horizontal.Z * lead)
    if delta.Magnitude < 0.01 then return footCF end

    local filter = {}
    if BombJumpState.footPart and BombJumpState.footPart.Parent then
        table.insert(filter, BombJumpState.footPart.Parent)
    end
    for _, child in ipairs(Workspace:GetChildren()) do
        if child.Name == "Handle" then table.insert(filter, child) end
    end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.IgnoreWater = true
    params.FilterDescendantsInstances = filter
    local target = origin + delta
    local result = Workspace:Raycast(origin, delta, params)
    if result then
        local half = BombJumpState.footPart and BombJumpState.footPart.Size.Y / 2 or 0.5
        target = result.Position + result.Normal * half
    end
    return CFrame.new(target) * (footCF - origin)
end

__XenoMMV.__XenoBombFindTool = function(character)
    local equipped = character and character:FindFirstChild("FakeBomb")
    if equipped and equipped:IsA("Tool") then return equipped end
    local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
    local stored = backpack and backpack:FindFirstChild("FakeBomb")
    return stored and stored:IsA("Tool") and stored or nil
end

__XenoMMV.__XenoBombAcquireTool = function(timeout)
    local started = os.clock()
    local tool = __XenoMMV.__XenoBombFindTool(LocalPlayer.Character)
    while not tool and os.clock() - started < timeout do
        RunService.Heartbeat:Wait()
        tool = __XenoMMV.__XenoBombFindTool(LocalPlayer.Character)
    end
    return tool
end

local BombJumpLockedTool, BombJumpLockedOriginal, BombJumpLockToken = nil, nil, 0

__XenoMMV.__XenoBombRestoreTool = function()
    BombJumpLockToken += 1
    if BombJumpLockedTool then
        local tool, original = BombJumpLockedTool, BombJumpLockedOriginal
        BombJumpLockedTool, BombJumpLockedOriginal = nil, nil
        pcall(function() tool.Enabled = original end)
    end
end

__XenoMMV.__XenoBombLockTool = function()
    local tool = __XenoMMV.__XenoBombFindTool(LocalPlayer.Character)
    if not tool then return end
    BombJumpLockToken += 1
    if BombJumpLockedTool and BombJumpLockedTool ~= tool then
        local previous, original = BombJumpLockedTool, BombJumpLockedOriginal
        pcall(function() previous.Enabled = original end)
        BombJumpLockedTool, BombJumpLockedOriginal = nil, nil
    end
    if not BombJumpLockedTool then
        local ok, original = pcall(function() return tool.Enabled end)
        BombJumpLockedTool = tool
        if ok then
            BombJumpLockedOriginal = original
        else
            BombJumpLockedOriginal = true
        end
    end
    pcall(function() tool.Enabled = false end)
end

__XenoMMV.__XenoBombUnlockTool = function(delayTime)
    local token = BombJumpLockToken
    task.delay(delayTime, function()
        if token ~= BombJumpLockToken or not BombJumpLockedTool then return end
        local tool, original = BombJumpLockedTool, BombJumpLockedOriginal
        BombJumpLockedTool, BombJumpLockedOriginal = nil, nil
        pcall(function() tool.Enabled = original end)
    end)
end

__XenoMMV.__XenoBombPreEquip = function()
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.Health <= 0 then return end
    local tool = __XenoMMV.__XenoBombFindTool(character)
    if tool and tool.Parent ~= character then
        pcall(function() humanoid:EquipTool(tool) end)
    end
end

__XenoMMV.__XenoBombPosOf = function(instance)
    if instance:IsA("BasePart") then return instance.Position end
    if instance:IsA("Model") then
        local ok, pivot = pcall(function() return instance:GetPivot() end)
        if ok then return pivot.Position end
    end
    return nil
end

__XenoMMV.__XenoBombNearFire = function(position)
    return BombJumpState.lastFirePos ~= nil
        and (BombJumpState.lastFirePos - position).Magnitude <= BombJumpState.claimRadius
end

__XenoMMV.__XenoBombStartCooldown = function(startedAt, handle)
    if BombJumpState.cooling then return end
    BombJumpState.cooling = true
    BombJumpState.ownHandle = handle
    BombJumpState.cooldownUntil = startedAt + BombJumpState.handleTime
    __XenoMMV.__XenoBombSetButtonStatus("25s", tbl7.orange)
    __XenoMMV.func17("Bomb Jump", "Cooldown started", "warn")
end

__XenoMMV.__XenoBombClaimHandle = function(instance)
    if BombJumpState.seen[instance] then return end
    BombJumpState.seen[instance] = true
    local appearedAt = os.clock()
    if BombJumpState.lastFireAt <= 0
        or appearedAt - BombJumpState.lastFireAt > BombJumpState.fireClaimWindow then return end
    local deadline = appearedAt + BombJumpState.claimTime
    repeat
        if not instance:IsDescendantOf(Workspace) then return end
        local position = __XenoMMV.__XenoBombPosOf(instance)
        if position and __XenoMMV.__XenoBombNearFire(position) then
            __XenoMMV.__XenoBombStartCooldown(appearedAt, instance)
            return
        end
        task.wait()
    until os.clock() >= deadline
end

__XenoMMV.__XenoBombWatchTool = function(tool)
    if BombJumpState.watched[tool] or not tool:IsA("Tool") or tool.Name ~= "FakeBomb" then return end
    BombJumpState.watched[tool] = true
    __XenoMMV.__XenoBombTrack(tool.Activated:Connect(function()
        __XenoMMV.__XenoBombSample(true)
        BombJumpState.lastFireAt = os.clock()
        BombJumpState.lastFirePos = BombJumpState.footCF and BombJumpState.footCF.Position or nil
    end))
end

__XenoMMV.__XenoBombWatchContainer = function(container)
    if not container then return end
    for _, child in ipairs(container:GetChildren()) do __XenoMMV.__XenoBombWatchTool(child) end
    __XenoMMV.__XenoBombTrack(container.ChildAdded:Connect(__XenoMMV.__XenoBombWatchTool))
end

__XenoMMV.__XenoBombResetCooldown = function()
    BombJumpState.cooling = false
    BombJumpState.cooldownUntil = 0
    BombJumpState.ownHandle = nil
    __XenoMMV.__XenoBombSetButtonStatus("", tbl7.cyan)
end

__XenoMMV.__XenoBombLaunch = function()
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.Health <= 0 then
        __XenoMMV.func17("Bomb Jump", "No living character", "warn")
        return false
    end

    local tool = __XenoMMV.__XenoBombAcquireTool(0.6)
    if not tool then
        __XenoMMV.func17("Bomb Jump", "FakeBomb not found", "warn")
        return false
    end

    if tool.Parent ~= character then
        __XenoMMV.func17("Bomb Jump", "Equipping FakeBomb", "info")
        pcall(function() humanoid:EquipTool(tool) end)
        local elapsed = 0
        while tool.Parent ~= character and elapsed < 1.5 do
            elapsed += RunService.Heartbeat:Wait()
        end
        if tool.Parent ~= character then
            __XenoMMV.func17("Bomb Jump", "Equip failed", "warn")
            return false
        end
        RunService.Heartbeat:Wait()
    end

    local remote = tool:FindFirstChild("Remote") or tool:WaitForChild("Remote", 1)
    if not remote or not remote:IsA("RemoteEvent") then
        __XenoMMV.func17("Bomb Jump", "Remote not found", "warn")
        return false
    end

    local footCFrame = __XenoMMV.__XenoBombPredictedFootCFrame()
    if not footCFrame then
        __XenoMMV.func17("Bomb Jump", "Left foot not found", "warn")
        return false
    end

    BombJumpState.lastFirePos = footCFrame.Position
    BombJumpState.lastFireAt = os.clock()
    local ok, result = pcall(function() remote:FireServer(footCFrame, 50) end)
    if not ok then
        __XenoMMV.func17("Bomb Jump", "Launch request failed", "error")
        return false
    end
    __XenoMMV.func17("Bomb Jump", "Launched", "info")

    if BombJumpState.jumpAfterFire then
        if BombJumpState.jumpDelay > 0 then task.wait(BombJumpState.jumpDelay) end
        if humanoid.Parent and humanoid.Health > 0 then
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            humanoid.Jump = true
        end
    end
    return true
end

__XenoBombJumpTrigger = function()
    if BombJumpState.busy then return end
    if BombJumpState.cooling then
        local remaining = math.max(0, BombJumpState.cooldownUntil - os.clock())
        __XenoMMV.func17("Bomb Jump", string.format("On cooldown: %.1fs", remaining), "warn")
        return
    end
    BombJumpState.busy = true
    task.spawn(function()
        local ok = pcall(__XenoMMV.__XenoBombLaunch)
        if not ok then
            __XenoMMV.func17("Bomb Jump", "Error while launching", "error")
        end
        BombJumpState.busy = false
    end)
end

__XenoMMV.__XenoBombResolveParts()
__XenoMMV.__XenoBombSample(true)
__XenoMMV.__XenoBombWatchContainer(LocalPlayer:FindFirstChildOfClass("Backpack"))
__XenoMMV.__XenoBombWatchContainer(LocalPlayer.Character)
__XenoMMV.__XenoBombTrack(Workspace.ChildAdded:Connect(function(child)
    if child.Name == "Handle" then task.spawn(__XenoMMV.__XenoBombClaimHandle, child) end
end))
__XenoMMV.__XenoBombTrack(LocalPlayer.CharacterAdded:Connect(function(character)
    __XenoMMV.__XenoBombRestoreTool()
    __XenoMMV.__XenoBombResetCooldown()
    BombJumpState.footPart, BombJumpState.rootPart, BombJumpState.humanoid, BombJumpState.footCF = nil, nil, nil, nil
    __XenoMMV.__XenoBombResolveParts()
    __XenoMMV.__XenoBombWatchContainer(character)
    task.spawn(function()
        __XenoMMV.__XenoBombWatchContainer(LocalPlayer:WaitForChild("Backpack", 5))
    end)
end))
__XenoMMV.__XenoBombTrack(LocalPlayer.ChildAdded:Connect(function(child)
    if child:IsA("Backpack") then __XenoMMV.__XenoBombWatchContainer(child) end
end))
__XenoMMV.__XenoBombTrack(RunService.Heartbeat:Connect(function(deltaTime)
    __XenoMMV.__XenoBombSample(false)
    BombJumpState.pingTimer += deltaTime
    if BombJumpState.pingTimer >= 0.2 then
        BombJumpState.pingTimer = 0
        local ping = __XenoMMV.__XenoBombReadPing()
        if ping then
            if BombJumpState.pingEma <= 0 then
                BombJumpState.pingEma = ping
            else
                BombJumpState.pingEma = BombJumpState.pingEma * 0.7 + ping * 0.3
            end
        end
    end
    if BombJumpState.cooling then
        if BombJumpState.endWhenHandleGone and BombJumpState.ownHandle
            and not BombJumpState.ownHandle:IsDescendantOf(Workspace) then
            __XenoMMV.__XenoBombResetCooldown()
        elseif os.clock() >= BombJumpState.cooldownUntil then
            __XenoMMV.__XenoBombResetCooldown()
            __XenoMMV.func17("Bomb Jump", "Ready", "info")
        else
            local seconds = math.ceil(BombJumpState.cooldownUntil - os.clock())
            __XenoMMV.__XenoBombSetButtonStatus(tostring(seconds) .. "s", tbl7.orange)
        end
    end
end))

getgenv().BombJumpCleanup = function()
    BombJumpState.busy = false
    __XenoMMV.__XenoBombRestoreTool()
    __XenoMMV.__XenoBombResetCooldown()
    for _, connection in ipairs(BombJumpState.connections) do
        pcall(function() connection:Disconnect() end)
    end
    BombJumpState.connections = {}
end

local tbl15 = {KillAll = true, GrabGun = true, ShootMurderer = true, BombJump = true}

__XenoMMV.func36 = function(arg1)
    if tbl13[arg1] then
        return
    end

    local settings = __XenoMMV.funcFloatingButtonSettings(arg1)
    local v2 = math.floor(settings.Width * settings.Size)
    local v3 = math.floor(settings.Length * settings.Size)
    local viewport = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(800, 600)
    local index = 0
    for _ in pairs(tbl13) do
        index += 1
    end
    local saved = tbl1.Positions[arg1]
    local positionX, positionY
    if saved then
        positionX, positionY = saved[1], saved[2]
    else
        positionX, positionY = __XenoMMV.freeSlot(v2, v3)
    end
    positionX = math.clamp(positionX, 0, math.max(0, viewport.X - v2))
    positionY = math.clamp(positionY, 0, math.max(0, viewport.Y - v3))
    local v4 = __XenoMMV.func12(
        {
            Name = arg1,
            Size = UDim2.new(0, v2, 0, v3),
            Position = UDim2.new(0, positionX, 0, positionY),
            BackgroundColor3 = tbl7.panel,
            Active = true
        }
    )
    v4.Parent = xenoHubFloatingButtons
    __XenoMMV.func13(v4, 16)
    local fill = Lib.gradient(v4, Lib.accent, 30)
    fill.Enabled = false
    local edge = Instance.new("UIStroke", v4)
    edge.Color = tbl7.pink
    edge.Thickness = 1.5
    local textLabel = Instance.new("TextLabel", v4)
    textLabel.Name = "Title"
    textLabel.BackgroundTransparency = 1
    textLabel.Size = UDim2.new(1, -6, 0.42, 0)
    textLabel.Position = UDim2.new(0, 3, 0.09, 0)
    textLabel.TextXAlignment = Enum.TextXAlignment.Center
    textLabel.TextYAlignment = Enum.TextYAlignment.Center
    textLabel.TextScaled = true
    Instance.new("UITextSizeConstraint", textLabel).MaxTextSize = 11
    textLabel.Text = tbl2[arg1] or arg1
    textLabel.Font = Enum.Font.GothamBlack
    textLabel.TextSize = 11
    textLabel.TextColor3 = tbl7.text
    local textLabel1 = Instance.new("TextLabel", v4)
    textLabel1.Name = "Status"
    textLabel1.BackgroundTransparency = 1
    textLabel1.Size = UDim2.new(1, -6, 0.4, 0)
    textLabel1.Position = UDim2.new(0, 3, 0.51, 0)
    textLabel1.TextXAlignment = Enum.TextXAlignment.Center
    textLabel1.TextYAlignment = Enum.TextYAlignment.Center
    textLabel1.TextScaled = true
    Instance.new("UITextSizeConstraint", textLabel1).MaxTextSize = 14
    textLabel1.Text = "OFF"
    textLabel1.Font = Enum.Font.GothamBlack
    textLabel1.TextSize = 14
    textLabel1.TextColor3 = tbl7.dim
    local v5 = tbl15[arg1]
    local v6 = tbl1[arg1] ~= nil and not v5

    local function func2(arg1)
        if arg1 then
            textLabel1.Text = "ON"
            textLabel1.TextColor3 = tbl7.text
            v4.BackgroundColor3 = Color3.new(1, 1, 1)
            fill.Enabled = true
        else
            textLabel1.Text = "OFF"
            textLabel1.TextColor3 = tbl7.dim
            v4.BackgroundColor3 = tbl7.panel
            fill.Enabled = false
        end
    end

    if v6 then
        func2(tbl1[arg1])
        func(arg1, func2)
        v4.Destroying:Connect(function()
            local listeners = tbl6[arg1]
            local index = listeners and table.find(listeners, func2)
            if index then
                table.remove(listeners, index)
            end
        end)
    else
        textLabel1.Text = ""
        textLabel1.TextColor3 = tbl7.cyan
    end

    if not v6 and arg1 ~= "BombJump" then
        textLabel.Size = UDim2.new(1, -6, 1, 0)
        textLabel.Position = UDim2.new(0, 3, 0, 0)
    end

    local touchCapture = Instance.new("TextButton")
    touchCapture.Name = "TouchCapture"
    touchCapture.Size = UDim2.new(1, 0, 1, 0)
    touchCapture.Position = UDim2.new(0, 0, 0, 0)
    touchCapture.BackgroundTransparency = 1
    touchCapture.BorderSizePixel = 0
    touchCapture.Text = ""
    touchCapture.AutoButtonColor = false
    touchCapture.Active = true
    touchCapture.Selectable = false
    touchCapture.ZIndex = 50
    touchCapture.Parent = v4

    local start, held, dragged, wandered, helped
    local press = 0

    local function grabbed(ok, how)
        __XenoMMV.func17("Grab Gun", ok and ("Got gun (" .. (how or "?") .. ")") or how or "Failed", ok and "info" or "warn")
    end

    local function tap()
        if v6 then
            func1(arg1, not tbl1[arg1])
        elseif arg1 == "ShootMurderer" then
            __XenoMMV.__XenoHubShootMurderer()
        elseif arg1 == "BombJump" then
            if __XenoBombJumpTrigger then __XenoBombJumpTrigger() end
        elseif arg1 == "KillAll" then
            if _G.__XenoKillAll then _G.__XenoKillAll() end
        elseif arg1 == "GrabGun" then
            if _G.__XenoGrabGun then _G.__XenoGrabGun(grabbed) end
        end
    end

    __XenoMMV.pointerDrag(touchCapture, function()
        start, held, dragged = v4.Position, true, false
        press += 1
        wandered, helped = false, false
        local current = press
        task.delay(1, function()
            if held and current == press and not wandered then
                helped = true
                Lib.showHelp(tbl2[arg1] or arg1)
            end
        end)
        if arg1 == "BombJump" then
            __XenoMMV.__XenoBombLockTool()
            task.delay(0.06, function()
                if held and not dragged then __XenoMMV.__XenoBombPreEquip() end
            end)
        end
    end, function(delta, _, moved)
        local camera = Workspace.CurrentCamera
        if moved then wandered = true end
        if helped or not moved or tbl1.FloatingLocked or not camera then return end
        dragged = true
        local viewport = camera.ViewportSize
        __XenoMMV.setPos(arg1, v4,
            math.clamp(start.X.Offset + delta.X, 0, math.max(0, viewport.X - v4.Size.X.Offset)),
            math.clamp(start.Y.Offset + delta.Y, 0, math.max(0, viewport.Y - v4.Size.Y.Offset)))
    end, function()
        held = false
        if arg1 == "BombJump" then
            __XenoMMV.__XenoBombUnlockTool(dragged and 0.1 or 0.6)
        end
        if dragged then
            task.defer(saveConfig)
        elseif not helped then
            Lib.click()
            tap()
        end
    end)
    tbl13[arg1] = v4
    v4.Visible = not xenoHubMMVUtility.Enabled
    if arg1 == "BombJump" and BombJumpState.cooling then
        __XenoMMV.__XenoBombSetButtonStatus(tostring(math.max(0, math.ceil(BombJumpState.cooldownUntil - os.clock()))) .. "s", tbl7.orange)
    end
end

__XenoMMV.func37 = function(arg1)
    if tbl13[arg1] then
        tbl13[arg1]:Destroy()
        tbl13[arg1] = nil
    end
end

__XenoMMV.func38 = function()
    if not tbl1.FloatingEnabled then
        for k in pairs(tbl13) do
            __XenoMMV.func37(k)
        end
        return
    end

    local tbl = {}

    for k1, v1 in pairs(tbl1.EnabledFloating) do
        if v1 then
            tbl[k1] = true
        end
    end

    for k2 in pairs(tbl13) do
        if not tbl[k2] then
            __XenoMMV.func37(k2)
        end
    end

    for k3 in pairs(tbl) do
        if not tbl13[k3] then
            __XenoMMV.func36(k3)
        end
    end
end

func("FloatingEnabled", __XenoMMV.func38)
local toggleGuiSettings = __XenoMMV.funcFloatingButtonSettings("ToggleGui")
local v23 = math.floor(toggleGuiSettings.Width * toggleGuiSettings.Size)
local v24 = math.floor(toggleGuiSettings.Length * toggleGuiSettings.Size)
local tbl16 = {Name = "XenoHubReopen", Size = UDim2.new(0, v23, 0, v24)}
local savedToggle = tbl1.Positions.ToggleGui
local startViewport = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(800, 600)
tbl16.Position = UDim2.new(0, savedToggle and math.clamp(savedToggle[1], 0, math.max(0, startViewport.X - v23)) or 8,
    0, savedToggle and math.clamp(savedToggle[2], 0, math.max(0, startViewport.Y - v24)) or math.floor(startViewport.Y / 2))
tbl16.BackgroundColor3 = Color3.new(1, 1, 1)
tbl16.Active = true
tbl16.ZIndex = 200
local v25 = __XenoMMV.func12(tbl16)
v25.Parent = xenoHubFloatingButtons
__XenoMMV.func13(v25, 24)
Lib.gradient(v25, Lib.accent, 45)
Lib.stroke(v25, Color3.new(1, 1, 1), 0.6, 1.5)
v25.Visible = false
local textLabel4 = Instance.new("TextLabel", v25)
textLabel4.BackgroundTransparency = 1
textLabel4.Size = UDim2.new(1, 0, 1, 0)
textLabel4.Text = "XH"
textLabel4.Font = Enum.Font.GothamBlack
textLabel4.TextSize = 14
textLabel4.TextColor3 = tbl7.text
textLabel4.ZIndex = 201
local toggleStart, toggleDragged, toggleHeld, toggleHelped
local togglePress = 0
local toggleCapture = Instance.new("TextButton", v25)
toggleCapture.Size = UDim2.new(1, 0, 1, 0)
toggleCapture.BackgroundTransparency = 1
toggleCapture.Text = ""
toggleCapture.ZIndex = 202
__XenoMMV.pointerDrag(toggleCapture, function()
    toggleStart, toggleDragged = v25.Position, false
    toggleHeld, toggleHelped = true, false
    togglePress += 1
    local current = togglePress
    task.delay(1, function()
        if toggleHeld and current == togglePress and not toggleDragged then
            toggleHelped = true
            Lib.showHelp("Menu button")
        end
    end)
end, function(delta, _, moved)
    local camera = Workspace.CurrentCamera
    if toggleHelped or not moved or not camera then return end
    toggleDragged = true
    local viewport = camera.ViewportSize
    __XenoMMV.setPos("ToggleGui", v25,
        math.clamp(toggleStart.X.Offset + delta.X, 0, math.max(0, viewport.X - v25.Size.X.Offset)),
        math.clamp(toggleStart.Y.Offset + delta.Y, 0, math.max(0, viewport.Y - v25.Size.Y.Offset)))
end, function()
    toggleHeld = false
    if toggleDragged then
        task.defer(saveConfig)
    elseif not toggleHelped then
        Lib.click()
        Lib.setMenu(not xenoHubMMVUtility.Enabled)
    end
end)

__XenoTrackConn1(xenoHubMMVUtility:GetPropertyChangedSignal("Enabled"):Connect(function()
    v25.Visible = not xenoHubMMVUtility.Enabled
    for _, button in pairs(tbl13) do
        button.Visible = not xenoHubMMVUtility.Enabled
    end
end))

function _G.__OpenFloatingManager()
    if xenoHubMMVUtility:FindFirstChild("FloatingManager") then
        return
    end
    local panel = button(xenoHubMMVUtility, "", UDim2.new(1, 0, 1, 0), UDim2.new(), Color3.new(0, 0, 0))
    panel.Name = "FloatingManager"
    panel.BackgroundTransparency = 0.4
    panel.AutoButtonColor = false
    panel.ZIndex = 400
    local viewport = Workspace.CurrentCamera and Workspace.CurrentCamera.ViewportSize or Vector2.new(800, 600)
    local width, height = math.min(440, viewport.X - 24), math.min(420, viewport.Y - 24)
    local card = __XenoMMV.func12({Size = UDim2.new(0, width, 0, height), Position = UDim2.new(0.5, -width / 2, 0.5, -height / 2), BackgroundColor3 = tbl7.dark, Active = true})
    card.Parent = panel
    __XenoMMV.func13(card, 18)
    Lib.gradient(Lib.stroke(card, Color3.new(1, 1, 1), 0.45, 1.5), Lib.accent, 35)
    local pop = Instance.new("UIScale", card)
    pop.Scale = 0.85
    Lib.animate(pop, 0.25, Enum.EasingStyle.Back, {Scale = 1})
    local reset = button(card, "Reset", UDim2.new(0, 64, 0, 32), UDim2.new(1, -152, 0, 7), tbl7.slot)
    reset.Activated:Connect(function()
        Lib.click()
        _G.__ResetFloatingPositions()
    end)
    label(card, "Floating buttons", UDim2.new(1, -100, 0, 46), UDim2.new(0, 16, 0, 0), 15, tbl7.text, Enum.Font.GothamBlack)
    button(card, "Done", UDim2.new(0, 72, 0, 32), UDim2.new(1, -82, 0, 7), tbl7.pink).Activated:Connect(function()
        Lib.click()
        panel:Destroy()
        saveConfig()
    end)
    local list = Instance.new("ScrollingFrame", card)
    list.Size = UDim2.new(1, -16, 1, -54)
    list.Position = UDim2.new(0, 8, 0, 46)
    list.BackgroundTransparency = 1
    list.BorderSizePixel = 0
    list.ScrollBarThickness = 3
    local layout = Instance.new("UIListLayout", list)
    layout.Padding = UDim.new(0, 6)
    layout.SortOrder = Enum.SortOrder.LayoutOrder

    local function resize(key)
        local settings = __XenoMMV.funcFloatingButtonSettings(key)
        local target = key == "ToggleGui" and v25 or tbl13[key]
        if target then
            local w, h = math.floor(settings.Width * settings.Size), math.floor(settings.Length * settings.Size)
            target.Size = UDim2.new(0, w, 0, h)
            __XenoMMV.setPos(key, target, math.clamp(target.Position.X.Offset, 0, math.max(0, viewport.X - w)),
                math.clamp(target.Position.Y.Offset, 0, math.max(0, viewport.Y - h)))
        end
    end

    local order = {"ToggleGui"}
    for _, key in ipairs(tbl3) do table.insert(order, key) end
    for index, key in ipairs(order) do
        local row = __XenoMMV.func12({Size = UDim2.new(1, -8, 0, 92), BackgroundColor3 = tbl7.panel, LayoutOrder = index})
        row.Parent = list
        __XenoMMV.func13(row, 10)
        label(row, key == "ToggleGui" and "Menu button" or (tbl2[key] or key), UDim2.new(1, -96, 0, 40), UDim2.new(0, 12, 0, 0), 13)
        if key ~= "ToggleGui" then
            local show = button(row, "", UDim2.new(0, 68, 0, 30), UDim2.new(1, -78, 0, 6))
            local function render()
                show.Text = tbl1.EnabledFloating[key] and "Shown" or "Hidden"
                show.BackgroundColor3 = tbl1.EnabledFloating[key] and tbl7.pink or tbl7.slot
            end
            render()
            Lib.interactive(show, tbl2[key] or key, function()
                tbl1.EnabledFloating[key] = not tbl1.EnabledFloating[key] or nil
                if tbl1.EnabledFloating[key] then func1("FloatingEnabled", true) end
                __XenoMMV.func38()
                render()
            end)
        end
        for i, field in ipairs({{"Size", "Scale", 0.1}, {"Width", "Width", 10}, {"Length", "Height", 4}}) do
            local cell = __XenoMMV.func12({Size = UDim2.new(0.333, -8, 0, 44), Position = UDim2.new((i - 1) * 0.333, 6, 0, 42), BackgroundColor3 = tbl7.slot})
            cell.Parent = row
            __XenoMMV.func13(cell, 8)
            local value = label(cell, "", UDim2.new(1, -60, 1, 0), UDim2.new(0, 30, 0, 0), 10)
            value.TextXAlignment = Enum.TextXAlignment.Center
            value.TextWrapped = true
            local function render()
                local current = __XenoMMV.funcFloatingButtonSettings(key)[field[1]]
                value.Text = field[2] .. "\n" .. (field[1] == "Size" and string.format("%.1f", current) or tostring(current))
            end
            render()
            for _, step in ipairs({{"-", -1, UDim2.new(0, 2, 0, 6)}, {"+", 1, UDim2.new(1, -30, 0, 6)}}) do
                button(cell, step[1], UDim2.new(0, 28, 0, 32), step[3], tbl7.panel).Activated:Connect(function()
                    Lib.click()
                    local settings = __XenoMMV.funcFloatingButtonSettings(key)
                    settings[field[1]] += step[2] * field[3]
                    resize(key)
                    render()
                end)
            end
        end
    end
    list.CanvasSize = UDim2.new(0, 0, 0, #order * 98)
end

getgenv().__XenoFPDH = getgenv().__XenoFPDH or Workspace.FallenPartsDestroyHeight
getgenv().__XenoOldPos = nil
local tbl17 = {}

__XenoMMV.__XenoSkidFling = function(player, arg2)
    local Character = LocalPlayer.Character
    local v1 = Character and Character:FindFirstChildOfClass("Humanoid")
    local v2 = v1 and v1.RootPart
    local Character1 = player.Character

    if not Character1 then
        return
    end

    local Humanoid = Character1:FindFirstChildOfClass("Humanoid")
    local v3 = Humanoid and Humanoid.RootPart
    local Head = Character1:FindFirstChild("Head")
    local Accessory = Character1:FindFirstChildOfClass("Accessory")
    local v4 = Accessory and Accessory:FindFirstChild("Handle")

    if not (Character and v1 and v2) then
        return
    end

    if v2.Velocity.Magnitude < 50 then
        getgenv().__XenoOldPos = v2.CFrame
    end

    if Humanoid and Humanoid.Sit then
        return
    end

    if Head then
        Workspace.CurrentCamera.CameraSubject = Head
    elseif v4 then
        Workspace.CurrentCamera.CameraSubject = v4
    elseif Humanoid then
        Workspace.CurrentCamera.CameraSubject = Humanoid
    end

    if not Character1:FindFirstChildWhichIsA("BasePart") then
        return
    end

    local function func(arg1, arg2, arg3)
        v2.CFrame = CFrame.new(arg1.Position) * arg2 * arg3
        pcall(function()
            Character:SetPrimaryPartCFrame(CFrame.new(arg1.Position) * arg2 * arg3)
        end)
        v2.Velocity = Vector3.new(90000000, 900000000, 90000000)
        v2.RotVelocity = Vector3.new(900000000, 900000000, 900000000)
    end

    local function func1(arg1)
        local v1 = tick()
        local num = 0

        repeat
            if not (v2 and Humanoid) then task.wait() end
            if v2 and Humanoid then
                if arg1.Velocity.Magnitude < 50 then
                    num = num + 100
                    local cFrame = CFrame.new(0, 1.5, 0)
                    local v3 = Humanoid.MoveDirection * arg1.Velocity.Magnitude / 1.25
                    func(arg1, cFrame + v3, CFrame.Angles(math.rad(num), 0, 0))
                    task.wait()
                    local cFrame1 = CFrame.new(0, -1.5, 0)
                    local v4 = Humanoid.MoveDirection * arg1.Velocity.Magnitude / 1.25
                    func(arg1, cFrame1 + v4, CFrame.Angles(math.rad(num), 0, 0))
                    task.wait()
                    local cFrame2 = CFrame.new(0, 1.5, 0)
                    local v5 = Humanoid.MoveDirection * arg1.Velocity.Magnitude / 1.25
                    func(arg1, cFrame2 + v5, CFrame.Angles(math.rad(num), 0, 0))
                    task.wait()
                    func(
                        arg1,
                        CFrame.new(0, -1.5, 0)
                            + Humanoid.MoveDirection * arg1.Velocity.Magnitude / 1.25,
                        CFrame.Angles(math.rad(num), 0, 0)
                    )
                    task.wait()
                    func(
                        arg1,
                        CFrame.new(0, 1.5, 0) + Humanoid.MoveDirection,
                        CFrame.Angles(math.rad(num), 0, 0)
                    )
                    task.wait()
                    local cFrame3 = CFrame.new(0, -1.5, 0)
                    local MoveDirection = Humanoid.MoveDirection
                    func(arg1, cFrame3 + MoveDirection, CFrame.Angles(math.rad(num), 0, 0))
                    task.wait()
                else
                    func(
                        arg1,
                        CFrame.new(0, 1.5, Humanoid.WalkSpeed),
                        CFrame.Angles(5156.620156177409, 0, 0)
                    )
                    task.wait()
                    func(arg1, CFrame.new(0, -1.5, -Humanoid.WalkSpeed), CFrame.Angles(0, 0, 0))
                    task.wait()
                    func(
                        arg1,
                        CFrame.new(0, 1.5, Humanoid.WalkSpeed),
                        CFrame.Angles(5156.620156177409, 0, 0)
                    )
                    task.wait()
                    func(arg1, CFrame.new(0, -1.5, 0), CFrame.Angles(5156.620156177409, 0, 0))
                    task.wait()
                    func(arg1, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                    task.wait()
                    func(arg1, CFrame.new(0, -1.5, 0), CFrame.Angles(5156.620156177409, 0, 0))
                    task.wait()
                    func(arg1, CFrame.new(0, -1.5, 0), CFrame.Angles(0, 0, 0))
                    task.wait()
                end
            end
        until v1 + 2 < tick() or not tbl17[arg2]
    end

    Workspace.FallenPartsDestroyHeight = (0/0)
    local bodyVelocity = Instance.new("BodyVelocity")
    bodyVelocity.Parent = v2
    bodyVelocity.Velocity = Vector3.new(0, 0, 0)
    bodyVelocity.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
    v1:SetStateEnabled(Enum.HumanoidStateType.Seated, false)

    if v3 then
        func1(v3)
    elseif Head then
        func1(Head)
    elseif v4 then
        func1(v4)
    end

    bodyVelocity:Destroy()
    v1:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
    Workspace.CurrentCamera.CameraSubject = v1

    if getgenv().__XenoOldPos then
        local num = 0

        repeat
            num = num + 1
            v2.CFrame = getgenv().__XenoOldPos * CFrame.new(0, 0.5, 0)
            pcall(function()
                Character:SetPrimaryPartCFrame(getgenv().__XenoOldPos * CFrame.new(0, 0.5, 0))
            end)
            v1:ChangeState("GettingUp")

            for _, child in ipairs(Character:GetChildren()) do
                if child:IsA("BasePart") then
                    child.Velocity = Vector3.new()
                    child.RotVelocity = Vector3.new()
                end
            end

            task.wait()
        until (v2.Position - getgenv().__XenoOldPos.p).Magnitude < 25 or num > 100

    end
    Workspace.FallenPartsDestroyHeight = getgenv().__XenoFPDH
end

local flingBusy = false
local flingTokens = {}

__XenoMMV.func42 = function(arg1, arg2)
    tbl17[arg1] = true
    flingTokens[arg1] = (flingTokens[arg1] or 0) + 1
    local token = flingTokens[arg1]
    task.spawn(function()
        while flag and tbl1[arg1] and token == flingTokens[arg1] do
            local v1 = arg2()
            if not flingBusy and v1 and v1 ~= LocalPlayer and __XenoMMV.func5(v1) then
                flingBusy = true
                pcall(__XenoMMV.__XenoSkidFling, v1, arg1)
                flingBusy = false
                task.wait(0.1)
            else
                task.wait(0.5)
            end
        end
    end)
end

__XenoMMV.func43 = function(arg1)
    tbl17[arg1] = false
end

func(
    "FlingMurderer",
    function(arg1)
        if arg1 then
            local v1 = __XenoMMV.func9()

            if v1 then
                __XenoMMV.func17("FLING", "Murderer: " .. v1.Name, "info")
            else
                __XenoMMV.func17("FLING", "Waiting", "warn")
            end

            __XenoMMV.func42("FlingMurderer", __XenoMMV.func9)
        else
            __XenoMMV.func43("FlingMurderer")
            __XenoMMV.func17("FLING", "Murderer OFF", "info")
        end
    end
)
func(
    "FlingSheriff",
    function(arg1)
        if arg1 then
            local v1 = __XenoMMV.func10()

            if v1 then
                __XenoMMV.func17("FLING", "Sheriff: " .. v1.Name, "info")
            else
                __XenoMMV.func17("FLING", "Waiting", "warn")
            end

            __XenoMMV.func42("FlingSheriff", __XenoMMV.func10)
        else
            __XenoMMV.func43("FlingSheriff")
            __XenoMMV.func17("FLING", "Sheriff OFF", "info")
        end
    end
)
func(
    "FlingSelected",
    function(arg1)
        if arg1 then
            local v1 = __XenoMMV.func28()
            __XenoMMV.func17("FLING", v1 and v1.Name or "no target", "info")
            __XenoMMV.func42("FlingSelected", __XenoMMV.func28)
        else
            __XenoMMV.func43("FlingSelected")
            __XenoMMV.func17("FLING", "Selected OFF", "info")
        end
    end
)
_G.__XenoSkidFling = __XenoMMV.__XenoSkidFling
_G.__XenoFlingActive = tbl17
local v33
local v34
local v35
local num2 = 0

__XenoMMV.func44 = function(character)
    if not character then
        return
    end

    task.wait(0.3)
    local Humanoid = character:FindFirstChildOfClass("Humanoid")

    if Humanoid then
        pcall(function()
            Humanoid:SetStateEnabled(Enum.HumanoidStateType.Seated, false)
        end)
    end

    local HumanoidRootPart = character:FindFirstChild("HumanoidRootPart")

    if HumanoidRootPart then
        pcall(function()
            HumanoidRootPart.Anchored = false
        end)
    end

    if v34 then
        v34:Disconnect()
    end

    if Humanoid then
        v34 = __XenoTrackConn1(
            Humanoid:GetPropertyChangedSignal("Sit")
                :Connect(function()
                    if not tbl1.AntiFling then
                        return
                    end
                    if Humanoid.Sit then
                        Humanoid.Sit = false
                    end
                end)
        )
    end
end

func(
    "AntiFling",
    function(arg1)
        if v33 then
            v33:Disconnect()
            v33 = nil
        end

        if v35 then
            v35:Disconnect()
            v35 = nil
        end

        if v34 then
            v34:Disconnect()
            v34 = nil
        end

        if arg1 then
            __XenoMMV.func17("ANTI FLING", "Enabled (collision)", "info")
            local v1 = __XenoMMV.func3(LocalPlayer)

            if v1 then
                pcall(function()
                    v1.Anchored = false
                end)
            end

            if
                Workspace.FallenPartsDestroyHeight ~= Workspace.FallenPartsDestroyHeight
                    or math.abs(Workspace.FallenPartsDestroyHeight) > 10000
            then
                pcall(function()
                    Workspace.FallenPartsDestroyHeight = -500
                end)
            end

            if LocalPlayer.Character then
                __XenoMMV.func44(LocalPlayer.Character)
            end

            v35 = __XenoTrackConn1(LocalPlayer.CharacterAdded:Connect(__XenoMMV.func44))
            v33 = __XenoTrackConn1(
                RunService.Heartbeat:Connect(function(deltaTime)
                    if not tbl1.AntiFling then
                        return
                    end

                    num2 = num2 + deltaTime

                    if num2 < 0.1 then
                        return
                    end

                    num2 = 0
                    local Character = LocalPlayer.Character

                    if not Character then
                        return
                    end

                    for _, player in ipairs(Players:GetPlayers()) do
                        local other = player ~= LocalPlayer and player.Character
                        local root = other and other:FindFirstChild("HumanoidRootPart")
                        if root and (root.AssemblyLinearVelocity.Magnitude > 3 or root.AssemblyAngularVelocity.Magnitude > 3) then
                            for _, part in ipairs(other:GetDescendants()) do
                                if part:IsA("BasePart") and part.CanCollide then
                                    part.CanCollide = false
                                end
                            end
                        end
                    end
                end)
            )
        else
            __XenoMMV.func17("ANTI FLING", "Disabled", "info")
            local v2 = __XenoMMV.func4(LocalPlayer)

            if v2 then
                pcall(function()
                    v2:SetStateEnabled(Enum.HumanoidStateType.Seated, true)
                end)
            end
        end
    end
)
local v36
func(
    "KnifeAura",
    function(arg1)
        if v36 then
            v36:Disconnect()
            v36 = nil
        end
        if arg1 then
            __XenoMMV.func17("KNIFE AURA", "Enabled — radius " .. tbl1.KnifeRadius, "info")
            local num = 0
            v36 = __XenoTrackConn1(
                RunService.Heartbeat:Connect(function(deltaTime)
                    if not tbl1.KnifeAura then
                        return
                    end

                    num = num + deltaTime

                    if num < 0.1 then
                        return
                    end

                    num = 0

                    local v1 = __XenoMMV.func3(LocalPlayer)

                    if not v1 then
                        return
                    end

                    for _, player in ipairs(Players:GetPlayers()) do
                        if player ~= LocalPlayer and __XenoMMV.func5(player) then
                            local v2 = __XenoMMV.func3(player)
                            if v2 and (v2.Position - v1.Position).Magnitude <= tbl1.KnifeRadius then
                                __XenoMMV.func35(player)
                            end
                        end
                    end
                end)
            )
        else
            __XenoMMV.func17("KNIFE AURA", "Disabled", "info")
        end
    end
)
do
    local ring
    local elapsed = 0
    local function removeRing()
        if ring then ring:Destroy() ring = nil end
    end
    local previousKill = getgenv().__XenoSessionKill
    getgenv().__XenoSessionKill = function()
        if previousKill then previousKill() end
        removeRing()
    end
    __XenoMMV.__XenoTrackConn(RunService.Heartbeat:Connect(function(delta)
        elapsed += delta
        if elapsed < 0.1 then return end
        elapsed = 0
        local root = tbl1.ShowKnifeAura and __XenoMMV.func3(LocalPlayer)
        local humanoid = root and __XenoMMV.func4(LocalPlayer)
        if not humanoid or humanoid.Health <= 0 then
            removeRing()
            return
        end
        if not ring or ring.Adornee ~= root or not ring.Parent then
            removeRing()
            ring = Instance.new("CylinderHandleAdornment")
            ring.Name = "XenoKnifeAuraRing"
            ring.Adornee = root
            ring.Color3 = tbl7.red
            ring.Transparency = 0.3
            ring.Height = 0.15
            ring.Parent = root
        end
        local radius = tonumber(tbl1.KnifeRadius) or 0
        local drop = humanoid.HipHeight > 0 and humanoid.HipHeight + root.Size.Y / 2 or 3
        ring.Radius = radius
        ring.InnerRadius = math.max(0, radius - 0.35)
        ring.CFrame = CFrame.new(0, 0.1 - drop, 0) * CFrame.Angles(math.rad(90), 0, 0)
    end))
end

local v37
local v38
func(
    "AntiAFK",
    function(arg1)
        if v38 then
            v38:Disconnect()
            v38 = nil
        end
        if arg1 then
            __XenoMMV.func17("ANTI-AFK", "Enabled", "info")
            v38 = __XenoTrackConn1(
                LocalPlayer.Idled:Connect(function()
                    pcall(function()
                        VirtualUser:CaptureController()
                        VirtualUser:ClickButton2(Vector2.new())
                    end)
                end)
            )
        else
            __XenoMMV.func17("ANTI-AFK", "Disabled", "info")
        end
    end
)
local v39
local autoGrabTargets = setmetatable({}, {__mode = "k"})
local autoGrabLastAttempt = setmetatable({}, {__mode = "k"})
local autoGrabWorkerRunning = false

__XenoMMV.isForgeGunTouchTarget = function(object)
    if not object or not object:IsA("TouchTransmitter") then
        return false
    end

    local gunPart = object.Parent
    if not gunPart or not gunPart:IsA("BasePart") then
        return false
    end

    local model = gunPart:FindFirstAncestorOfClass("Model")
    if model and model:FindFirstChildOfClass("Humanoid") then
        return false
    end

    return gunPart.Name == "GunDrop" or gunPart.Name == "Gun" or gunPart.Name == "Handle"
end

__XenoMMV.registerForgeAutoGrabTarget = function(object)
    if not tbl1.AutoGrabGun or not __XenoMMV.isForgeGunTouchTarget(object) then
        return
    end

    local gunPart = object.Parent
    if gunPart and gunPart.Parent then
        autoGrabTargets[gunPart] = true
    end
end

__XenoMMV.triggerForgeAutoGrab = function()
    if autoGrabWorkerRunning then
        return
    end

    autoGrabWorkerRunning = true
    task.spawn(function()
        while tbl1.AutoGrabGun do
            if __XenoMMV.func5(LocalPlayer) and __XenoMMV.func11() ~= "Murderer" and type(firetouchinterest) == "function" then
                local root = __XenoMMV.func3(LocalPlayer)

                if root then
                    local maxDistance = math.clamp(tonumber(tbl1.AutoGrabGunDistance) or 5000, 0, 5000)
                    local now = os.clock()

                    for gunPart in pairs(autoGrabTargets) do
                        if not tbl1.AutoGrabGun then
                            break
                        end

                        if not gunPart.Parent then
                            autoGrabTargets[gunPart] = nil
                            autoGrabLastAttempt[gunPart] = nil
                        elseif gunPart:IsA("BasePart") then
                            local lastAttempt = autoGrabLastAttempt[gunPart] or 0

                            if now - lastAttempt >= 1.25 then
                                local distance = (gunPart.Position - root.Position).Magnitude

                                if distance <= maxDistance then
                                    autoGrabLastAttempt[gunPart] = now
                                    pcall(function()
                                        firetouchinterest(root, gunPart, 0)
                                        task.wait(0.02)
                                        firetouchinterest(root, gunPart, 1)
                                    end)
                                end
                            end
                        end
                    end
                end
            end

            task.wait(0.5)
        end

        autoGrabWorkerRunning = false
    end)
end

func(
    "AutoGrabGun",
    function(arg1)
        if v39 then
            v39:Disconnect()
            v39 = nil
        end

        autoGrabTargets = setmetatable({}, {__mode = "k"})
        autoGrabLastAttempt = setmetatable({}, {__mode = "k"})

        if arg1 then
            __XenoMMV.func17("AUTO GRAB", "Enabled", "info")

            v39 = __XenoTrackConn1(
                Workspace.DescendantAdded:Connect(function(descendant)
                    __XenoMMV.registerForgeAutoGrabTarget(descendant)
                end)
            )

            task.spawn(function()
                local descendants = Workspace:GetDescendants()
                for index, descendant in ipairs(descendants) do
                    if not tbl1.AutoGrabGun then
                        break
                    end

                    __XenoMMV.registerForgeAutoGrabTarget(descendant)

                    if index % 300 == 0 then
                        task.wait()
                    end
                end
            end)

            __XenoMMV.triggerForgeAutoGrab()
        else
            __XenoMMV.func17("AUTO GRAB", "Disabled", "info")
        end
    end
)

local v40
func(
    "AutoShoot",
    function(arg1)
        if v40 then
            v40:Disconnect()
            v40 = nil
        end
        if arg1 then
            __XenoMMV.func17("AUTO SHOOT", "Enabled", "info")
            local num = 0
            v40 = __XenoTrackConn1(
                RunService.Heartbeat:Connect(function()
                    if not tbl1.AutoShoot then
                        return
                    end

                    local v1 = __XenoMMV.func11()

                    if v1 ~= "Sheriff" and v1 ~= "Hero" then
                        return
                    end

                    if tick() - num < 0.5 then
                        return
                    end

                    local v2 = __XenoMMV.func9()

                    if not v2 or not __XenoMMV.func5(v2) then
                        return
                    end

                    num = tick()
                    if not __XenoMMV.func32(v2, false, true) then
                        num = tick() - 0.45
                    end
                end)
            )
        else
            __XenoMMV.func17("AUTO SHOOT", "Disabled", "info")
        end
    end
)
local v41
local v42

__XenoMMV.func45 = function()
    local v1 = __XenoMMV.func11()
    
    local playerRef
    local magnitude
    local CurrentCamera = Workspace.CurrentCamera

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and __XenoMMV.func5(player) then
            local v2 = __XenoMMV.func8(player)
            local flag

            if v1 == "Murderer" then
                flag = true
            else
                flag = v2 == "Murderer"
            end

            if flag then
                local v3 = __XenoMMV.func3(player)
                if v3 then
                    local v4, v5 = CurrentCamera:WorldToViewportPoint(v3.Position)
                    if v5 then
                        local Magnitude =
                            (Lib.aimCenter(CurrentCamera) - Vector2.new(v4.X, v4.Y)).Magnitude
                        if not magnitude or Magnitude < magnitude then
                            magnitude = Magnitude
                            playerRef = player
                        end
                    end
                end
            end
        end
    end

    return playerRef
end

func(
    "Camlock",
    function(arg1)
        if v41 then
            v41:Disconnect()
            v41 = nil
        end
        if arg1 then
            if not __XenoMMV.func7() then
                __XenoMMV.func17("CAMLOCK", "Lobby - wait for round", "warn")
                func1("Camlock", false)
                return
            end

            local v1 = __XenoMMV.func11()
            v42 = __XenoMMV.func45()

            if not v42 then
                __XenoMMV.func17(
                    "CAMLOCK",
                    v1 == "Murderer" and "No target" or "Murderer not visible",
                    "warn"
                )
                func1("Camlock", false)
                return
            end

            __XenoMMV.func17("CAMLOCK", v42.Name, "info")
            local v3
            local v2 = tick()
            local v4
            v41 = __XenoTrackConn1(
                RunService.RenderStepped:Connect(function(deltaTime)
                    if not tbl1.Camlock then
                        return
                    end

                    if not __XenoMMV.func7() then
                        func1("Camlock", false)
                        v42 = nil
                        return
                    end

                    if not v42 or not __XenoMMV.func5(v42) then
                        func1("Camlock", false)
                        v42 = nil
                        return
                    end

                    local v1 = __XenoMMV.func11()
                    local v5 = __XenoMMV.func8(v42)

                    if v1 ~= "Murderer" and v5 ~= "Murderer" then
                        func1("Camlock", false)
                        v42 = nil
                        __XenoMMV.func17("CAMLOCK", "Target no longer valid", "warn")
                        return
                    end

                    local v6 = __XenoMMV.func3(v42)
                    local CurrentCamera = Workspace.CurrentCamera

                    if not v6 or not CurrentCamera then
                        return
                    end

                    local v7 = v6.Position + Vector3.new(0, 0, 0)
                    local v8 = v7

                    if v3 then
                        local v9 = tick() - v2
                        if v9 > 0 then
                            v8 =
                                v7
                                    + ((v7 - v3) / v9 + (v6.AssemblyLinearVelocity or v6.Velocity))
                                        * 0.5
                                        * 0.12
                        end
                    end

                    v3 = v7
                    v2 = tick()

                    if v4 then
                        v4 = v4:Lerp(v8, 1 - 0.35 ^ (deltaTime * 60))
                    else
                        v4 = v8
                    end

                    CurrentCamera.CFrame = CFrame.new(CurrentCamera.CFrame.Position, v4)
                end)
            )
        else
            v42 = nil
            __XenoMMV.func17("CAMLOCK", "Disabled", "info")
        end
    end
)
local tbl18 = {}
local v43

__XenoMMV.func46 = function(arg1)
    local v1 = tbl18[arg1]

    if not v1 then
        return
    end

    if v1.highlight then
        v1.highlight:Destroy()
    end

    if v1.billboard then
        v1.billboard:Destroy()
    end

    tbl18[arg1] = nil
end

__XenoMMV.func47 = function(arg1)
    local v1 = __XenoMMV.func8(arg1)

    if v1 == "Murderer" then
        return tbl7.red
    end

    if v1 == "Sheriff" then
        return tbl7.cyan
    end

    return tbl7.green
end

__XenoMMV.espWanted = function(player)
    local role = __XenoMMV.func8(player)
    if role == "Murderer" then return tbl1.ESPMurderer end
    if role == "Sheriff" then return tbl1.ESPSheriff end
    return tbl1.ESPInnocent
end

__XenoMMV.func48 = function(player)
    if player == LocalPlayer then
        return
    end

    if not __XenoMMV.func5(player) or not __XenoMMV.espWanted(player) then
        __XenoMMV.func46(player)
        return
    end

    local Character = player.Character

    if not Character then
        return
    end

    local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

    if not HumanoidRootPart then
        return
    end

    __XenoMMV.func46(player)
    local v1 = __XenoMMV.func47(player)
    local highlight = Instance.new("Highlight")
    highlight.Adornee = Character
    highlight.FillColor = v1
    highlight.OutlineColor = v1
    highlight.FillTransparency = 0.6
    highlight.OutlineTransparency = 0
    highlight.Parent = Character
    local billboardGui = Instance.new("BillboardGui")
    billboardGui.Adornee = HumanoidRootPart
    billboardGui.Size = UDim2.new(0, 200, 0, 40)
    billboardGui.StudsOffset = Vector3.new(0, 3, 0)
    billboardGui.AlwaysOnTop = true
    billboardGui.Parent = Character
    local textLabel = Instance.new("TextLabel", billboardGui)
    textLabel.BackgroundTransparency = 1
    textLabel.Size = UDim2.new(1, 0, 0, 18)
    textLabel.Text = player.Name
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextSize = 14
    textLabel.TextColor3 = v1
    textLabel.TextStrokeTransparency = 0.5
    local textLabel1 = Instance.new("TextLabel", billboardGui)
    textLabel1.BackgroundTransparency = 1
    textLabel1.Size = UDim2.new(1, 0, 0, 16)
    textLabel1.Position = UDim2.new(0, 0, 0, 18)
    textLabel1.Text = ""
    textLabel1.Font = Enum.Font.Gotham
    textLabel1.TextSize = 11
    textLabel1.TextColor3 = tbl7.text
    textLabel1.TextStrokeTransparency = 0.5

    tbl18[player] = {
        highlight = highlight,
        billboard = billboardGui,
        nameLabel = textLabel,
        subLabel = textLabel1,
        color = v1
    }
end

__XenoMMV.func49 = function()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            if tbl1.ESP then
                __XenoMMV.func48(player)
            else
                __XenoMMV.func46(player)
            end
        end
    end
end

__XenoMMV.func50 = function()
    if v43 then
        if v43.highlight then
            v43.highlight:Destroy()
        end

        if v43.billboard then
            v43.billboard:Destroy()
        end

        v43 = nil
    end
end

__XenoMMV.func51 = function(adornee)
    __XenoMMV.func50()
    local highlight = Instance.new("Highlight")
    highlight.Adornee = adornee
    highlight.FillColor = tbl7.yellow
    highlight.OutlineColor = tbl7.yellow
    highlight.FillTransparency = 0.4
    highlight.OutlineTransparency = 0
    highlight.Parent = adornee
    local billboardGui = Instance.new("BillboardGui")
    billboardGui.Adornee = adornee
    billboardGui.Size = UDim2.new(0, 100, 0, 30)
    billboardGui.StudsOffset = Vector3.new(0, 3, 0)
    billboardGui.AlwaysOnTop = true
    billboardGui.Parent = adornee
    local textLabel = Instance.new("TextLabel", billboardGui)
    textLabel.BackgroundTransparency = 1
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.Text = "GUN"
    textLabel.Font = Enum.Font.GothamBlack
    textLabel.TextSize = 16
    textLabel.TextColor3 = tbl7.yellow
    textLabel.TextStrokeTransparency = 0.3
    v43 = {highlight = highlight, billboard = billboardGui, part = adornee}
end

__XenoMMV.func52 = function()
    if tbl1.ESP then
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                local character = player.Character
                local rootPart = character and character:FindFirstChild("HumanoidRootPart")
                local existing = tbl18[player]
                if rootPart and __XenoMMV.func5(player) and __XenoMMV.espWanted(player) then
                    if not existing
                        or not existing.highlight or not existing.highlight.Parent
                        or not existing.billboard or not existing.billboard.Parent
                        or existing.highlight.Adornee ~= character
                        or existing.billboard.Adornee ~= rootPart then
                        __XenoMMV.func48(player)
                    end
                elseif existing then
                    __XenoMMV.func46(player)
                end
            end
        end
        local v1 = __XenoMMV.func3(LocalPlayer)
        for k, v2 in pairs(tbl18) do
            if not v2 or not k.Character or not __XenoMMV.func5(k) then
                __XenoMMV.func46(k)
            else
                local v3 = __XenoMMV.func47(k)

                if v2.color ~= v3 then
                    v2.highlight.FillColor = v3
                    v2.highlight.OutlineColor = v3
                    v2.nameLabel.TextColor3 = v3
                    v2.color = v3
                end

                v2.nameLabel.Text = tbl1.ESPNames and k.Name or ""
                local tbl = {}

                if tbl1.ESPDistance and v1 then
                    local v4 = __XenoMMV.func3(k)
                    if v4 then
                        table.insert(
                            tbl,
                            string.format("%dm", (v4.Position - v1.Position).Magnitude)
                        )
                    end
                end

                v2.subLabel.Text = table.concat(tbl, " • ")
            end
        end
    end
    if tbl1.GunESP then
        if v43 and (not v43.part.Parent or v43.part ~= _G.__XenoCachedGunDrop()) then
            __XenoMMV.func50()
        end

        local v5 = _G.__XenoCachedGunDrop()

        if v5 and not v5.Parent then
            _G.__XenoSetCachedGunDrop(nil)
            v5 = nil
        end

        if not v43 and v5 then
            __XenoMMV.func51(v5)
        end
    else
        __XenoMMV.func50()
    end
end

local num3 = 0
__XenoTrackConn1(
    RunService.Heartbeat:Connect(function(deltaTime)
        num3 = num3 + deltaTime

        if num3 < 0.1 then
            return
        end

        num3 = 0

        if not tbl1.ESP and not tbl1.GunESP then
            return
        end

        __XenoMMV.func52()
    end)
)
__XenoTrackConn1(
    Workspace.DescendantAdded:Connect(function(descendant)
        if descendant:IsA("BasePart") and descendant.Name == "GunDrop" then
            _G.__XenoSetCachedGunDrop(descendant)
        end
    end)
)
for _, option in ipairs({{"ESPInnocent", "Esp Innocent"}, {"ESPMurderer", "Esp Murder"}, {"ESPSheriff", "Esp Sheriff"}}) do
    func(option[1], function(enabled)
        tbl1.ESP = tbl1.ESPInnocent or tbl1.ESPMurderer or tbl1.ESPSheriff
        __XenoMMV.func49()
        __XenoMMV.func17(option[2], enabled and "Enabled" or "Disabled", "info")
    end)
end
func(
    "GunESP",
    function(arg1)
        if not arg1 then
            __XenoMMV.func50()
        end
        __XenoMMV.func17("GUN Esp", arg1 and "Enabled" or "Disabled", "info")
    end
)
__XenoTrackConn1(
    Players.PlayerAdded:Connect(function(player)
        __XenoTrackConn1(
            player.CharacterAdded:Connect(function()
                if tbl1.ESP then
                    __XenoMMV.func48(player)
                end
            end)
        )
    end)
)
__XenoTrackConn1(
    Players.PlayerRemoving:Connect(function(player)
        __XenoMMV.func46(player)
    end)
)

for _, player in ipairs(Players:GetPlayers()) do
    if player ~= LocalPlayer then
        __XenoTrackConn1(
            player.CharacterAdded:Connect(function()
                if tbl1.ESP then
                    __XenoMMV.func48(player)
                end
            end)
        )
    end
end

local Character = LocalPlayer.Character
local v26 = Character and Character:FindFirstChildOfClass("Humanoid")

if v26 then
    v26:Move(Vector3.zero, false)
end

__XenoTrackConn1(
    UserInputService.JumpRequest:Connect(function()
        if tbl1.InfiniteJump then
            local v1 = __XenoMMV.func4(LocalPlayer)
            if v1 then
                v1:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end
    end)
)
local v45
local noclipOriginals = setmetatable({}, {__mode = "k"})
func(
    "Noclip",
    function(arg1)
        if v45 then
            v45:Disconnect()
            v45 = nil
        end
        local originals = noclipOriginals
        if arg1 then
            __XenoMMV.func17("NOCLIP", "Enabled", "info")
            v45 = __XenoTrackConn1(
                RunService.Stepped:Connect(function()
                    if not tbl1.Noclip then
                        return
                    end

                    local Character = LocalPlayer.Character

                    if not Character then
                        return
                    end

                    for _, descendant in ipairs(Character:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            if originals[descendant] == nil then originals[descendant] = descendant.CanCollide end
                            descendant.CanCollide = false
                        end
                    end
                end)
            )
        else
            for part, canCollide in pairs(originals) do
                part.CanCollide = canCollide
                originals[part] = nil
            end

            __XenoMMV.func17("NOCLIP", "Disabled", "info")
        end
    end
)
local v46
local v47
func(
    "AutoWalkSpeed",
    function(arg1)
        if v46 then
            v46:Disconnect()
            v46 = nil
        end
        if arg1 then
            local num = 0
            v46 = __XenoTrackConn1(
                RunService.Heartbeat:Connect(function(deltaTime)
                    if not tbl1.AutoWalkSpeed then
                        return
                    end

                    num = num + deltaTime

                    if num < 0.25 then
                        return
                    end

                    num = 0
                    local v1 = __XenoMMV.func4(LocalPlayer)

                    if v1 and v1.WalkSpeed ~= tbl1.WalkSpeed then
                        v1.WalkSpeed = tbl1.WalkSpeed
                    end
                end)
            )
        else
            local v1 = __XenoMMV.func4(LocalPlayer)
            if v1 then
                v1.WalkSpeed = 16
            end
        end
    end
)
func(
    "AutoJumpPower",
    function(arg1)
        if v47 then
            v47:Disconnect()
            v47 = nil
        end
        if arg1 then
            local num = 0
            v47 = __XenoTrackConn1(
                RunService.Heartbeat:Connect(function(deltaTime)
                    if not tbl1.AutoJumpPower then
                        return
                    end

                    num = num + deltaTime

                    if num < 0.25 then
                        return
                    end

                    num = 0
                    local v1 = __XenoMMV.func4(LocalPlayer)

                    if v1 and v1.JumpPower ~= tbl1.JumpPower then
                        v1.JumpPower = tbl1.JumpPower
                    end
                end)
            )
        else
            local v1 = __XenoMMV.func4(LocalPlayer)
            if v1 then
                v1.JumpPower = 50
            end
        end
    end
)
__XenoTrackConn1(
    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed or os.clock() - lastRebindAt < 0.1 then
            return
        end

        local KeyCode = input.KeyCode

        if KeyCode == tbl1.Hotkeys.ToggleGui then
            Lib.setMenu(not xenoHubMMVUtility.Enabled)
        elseif KeyCode == tbl1.Hotkeys.Camlock then
            func1("Camlock", not tbl1.Camlock)
        elseif KeyCode == tbl1.Hotkeys.ShootMurderer then
            __XenoMMV.__XenoHubShootMurderer()
        elseif KeyCode == tbl1.Hotkeys.KillAll then
            if _G.__XenoKillAll then
                _G.__XenoKillAll()
            end
        elseif KeyCode == tbl1.Hotkeys.AutoWalkSpeed then
            func1("AutoWalkSpeed", not tbl1.AutoWalkSpeed)
        elseif KeyCode == tbl1.Hotkeys.SilentAim then
            func1("SilentAim", not tbl1.SilentAim)
        end
    end)
);
(function(arg1)
    for _, descendant in ipairs(arg1:GetDescendants()) do
        if descendant:IsA("GuiObject") or descendant:IsA("UIStroke") then
            __XenoMMV.func16(descendant)
        end
    end
end)(xenoHubMMVUtility)
__XenoMMV.func15()
local tweenInfo = TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
TweenService:Create(uiScale, tweenInfo, {Scale = __XenoMMV.getMainGuiFitScale()}):Play()
__XenoMMV.func33()
__XenoMMV.func38()
for _, key in ipairs(configKeys) do
    if tbl1[key] == true and tbl6[key] and key ~= "FloatingEnabled" then
        for _, callback in ipairs(tbl6[key]) do
            task.spawn(callback, true)
        end
    end
end
task.spawn(function()
    task.wait(1)
    local v1 = __XenoMMV.func3(LocalPlayer)

    if v1 then
        pcall(function()
            v1.Anchored = false
        end)
    end

    if
        Workspace.FallenPartsDestroyHeight ~= Workspace.FallenPartsDestroyHeight
            or math.abs(Workspace.FallenPartsDestroyHeight) > 10000
    then
        pcall(function()
            Workspace.FallenPartsDestroyHeight = -500
        end)
    end
end)

task.spawn(function()
    local function compact(list)
        for index = #list, 1, -1 do
            if typeof(list[index]) == "RBXScriptConnection" and not list[index].Connected then
                table.remove(list, index)
            end
        end
    end

    while flag do
        task.wait(20)

        for _, snapshot in pairs(performanceSnapshots) do
            local keys = {}
            for instance in pairs(snapshot) do
                table.insert(keys, instance)
            end
            for index, instance in ipairs(keys) do
                if not instance:IsDescendantOf(game) and not instance:IsA("RenderSettings") then
                    snapshot[instance] = nil
                end
                if index % 500 == 0 then
                    task.wait()
                end
            end
        end

        for container, originalParent in pairs(removedCoinContainers) do
            if not originalParent:IsDescendantOf(game) then
                pcall(function() container:Destroy() end)
                removedCoinContainers[container] = nil
            end
        end

        compact(tbl)
        compact(BombJumpState.connections)
    end
end)
