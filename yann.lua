-- DELTA MOVEMENT V2
-- Roblox | Delta Executor | Lua

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local Player = Players.LocalPlayer
local Root = (gethui and gethui()) or game:GetService("CoreGui")

local old = Root:FindFirstChild("DeltaMovement")
if old then old:Destroy() end

local C = {
    bg = Color3.fromRGB(14, 15, 20),
    side = Color3.fromRGB(20, 22, 29),
    card = Color3.fromRGB(29, 31, 41),
    accent = Color3.fromRGB(140, 110, 255),
    text = Color3.fromRGB(240, 240, 248),
    dim = Color3.fromRGB(130, 134, 150),
}

local connections = {}
local features = {}

local function bind(signal, fn)
    local c = signal:Connect(fn)
    table.insert(connections, c)
    return c
end

local function humanoid()
    local c = Player.Character
    return c and c:FindFirstChildOfClass("Humanoid")
end

local function rootPart()
    local c = Player.Character
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function new(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props) do o[k] = v end
    o.Parent = parent
    return o
end

local function round(obj, r)
    new("UICorner", {CornerRadius = UDim.new(0, r or 8)}, obj)
end

local function tween(obj, props, t)
    TweenService:Create(obj, TweenInfo.new(t or 0.18, Enum.EasingStyle.Quint), props):Play()
end

local function label(parent, text, size, color, props)
    local l = new("TextLabel", {
        BackgroundTransparency = 1, Text = text, TextSize = size,
        TextColor3 = color, Font = Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, parent)
    for k, v in pairs(props or {}) do l[k] = v end
    return l
end

-- ========== GUI ==========
local Gui = new("ScreenGui", {
    Name = "DeltaMovement", ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, Root)

local Main = new("Frame", {
    Size = UDim2.fromOffset(390, 250),
    Position = UDim2.new(0.5, -195, 0.5, -125),
    BackgroundColor3 = C.bg, BorderSizePixel = 0,
    Active = true, ClipsDescendants = true,
}, Gui)
round(Main, 14)
new("UIStroke", {Color = C.accent, Transparency = 0.6}, Main)
local Scale = new("UIScale", {}, Main)

local Header = new("Frame", {
    Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1, Active = true,
}, Main)
label(Header, "DELTA  •  MOVEMENT", 12, C.text, {
    Size = UDim2.new(1, -90, 1, 0), Position = UDim2.fromOffset(14, 0),
    Font = Enum.Font.GothamBold,
})

local function headerButton(text, offset)
    local b = new("TextButton", {
        Size = UDim2.fromOffset(26, 24), Position = UDim2.new(1, offset, 0, 6),
        BackgroundColor3 = C.card, Text = text, TextColor3 = C.text,
        Font = Enum.Font.GothamBold, TextSize = 14,
    }, Header)
    round(b, 7)
    return b
end
local MinBtn = headerButton("−", -64)
local CloseBtn = headerButton("×", -34)

local Side = new("ScrollingFrame", {
    Size = UDim2.new(0, 132, 1, -44), Position = UDim2.fromOffset(8, 36),
    BackgroundColor3 = C.side, BorderSizePixel = 0, ScrollBarThickness = 2,
    CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, Main)
round(Side, 10)
new("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}, Side)

local Pages = new("Frame", {
    Size = UDim2.new(1, -156, 1, -44), Position = UDim2.fromOffset(148, 36),
    BackgroundColor3 = C.side, BorderSizePixel = 0,
}, Main)
round(Pages, 10)

-- ========== KOMPONEN ==========
local selected

local function select(f)
    if selected then
        selected.page.Visible = false
        tween(selected.tab, {BackgroundTransparency = 1})
    end
    selected = f
    f.page.Visible = true
    tween(f.tab, {BackgroundTransparency = 0})
end

local function addFeature(name, desc, onToggle)
    local f = {enabled = false}

    f.tab = new("TextButton", {
        Size = UDim2.new(1, -4, 0, 30), BackgroundColor3 = C.card,
        BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
        LayoutOrder = #features + 1,
    }, Side)
    round(f.tab, 7)
    label(f.tab, name, 11, C.text, {
        Size = UDim2.new(1, -28, 1, 0), Position = UDim2.fromOffset(10, 0),
    })
    local dot = new("Frame", {
        Size = UDim2.fromOffset(6, 6), Position = UDim2.new(1, -15, 0.5, -3),
        BackgroundColor3 = C.dim, BorderSizePixel = 0,
    }, f.tab)
    round(dot, 3)

    f.page = new("ScrollingFrame", {
        Size = UDim2.new(1, -16, 1, -16), Position = UDim2.fromOffset(8, 8),
        BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false,
        ScrollBarThickness = 2, CanvasSize = UDim2.new(),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
    }, Pages)
    new("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, f.page)

    local order = 0
    local function nextOrder() order += 1 return order end

    label(f.page, name, 15, C.text, {
        Size = UDim2.new(1, 0, 0, 18), Font = Enum.Font.GothamBold, LayoutOrder = nextOrder(),
    })
    label(f.page, desc, 10, C.dim, {
        Size = UDim2.new(1, -4, 0, 28), TextWrapped = true, LayoutOrder = nextOrder(),
    })

    function f.button(text, fn)
        local b = new("TextButton", {
            Size = UDim2.new(1, -4, 0, 32), BackgroundColor3 = C.card,
            Text = text, TextColor3 = C.text, TextSize = 11,
            Font = Enum.Font.GothamBold, LayoutOrder = nextOrder(),
        }, f.page)
        round(b)
        b.Activated:Connect(function() fn(b) end)
        return b
    end

    if onToggle then
        local btn
        function f.set(state)
            if f.enabled == state then return end
            f.enabled = state
            btn.Text = state and "AKTIF" or "NONAKTIF"
            tween(btn, {BackgroundColor3 = state and C.accent or C.card})
            tween(dot, {BackgroundColor3 = state and C.accent or C.dim})
            onToggle(state)
        end
        btn = f.button("NONAKTIF", function() f.set(not f.enabled) end)
    end

    function f.slider(text, min, max, default, fn)
        f.value = default
        local box = new("Frame", {
            Size = UDim2.new(1, -4, 0, 40), BackgroundTransparency = 1,
            LayoutOrder = nextOrder(),
        }, f.page)
        local title = label(box, text .. ": " .. default, 11, C.text, {Size = UDim2.new(1, 0, 0, 16)})
        local hit = new("TextButton", {
            Size = UDim2.new(1, -12, 0, 22), Position = UDim2.fromOffset(6, 18),
            BackgroundTransparency = 1, Text = "",
        }, box)
        local bar = new("Frame", {
            Size = UDim2.new(1, 0, 0, 5), Position = UDim2.new(0, 0, 0.5, -2),
            BackgroundColor3 = C.card, BorderSizePixel = 0,
        }, hit)
        round(bar, 3)
        local fill = new("Frame", {
            Size = UDim2.fromScale((default - min) / (max - min), 1),
            BackgroundColor3 = C.accent, BorderSizePixel = 0,
        }, bar)
        round(fill, 3)

        local active
        local function update(input)
            local p = math.clamp((input.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
            f.value = math.floor(min + (max - min) * p + 0.5)
            fill.Size = UDim2.fromScale(p, 1)
            title.Text = text .. ": " .. f.value
            if fn then fn(f.value) end
        end
        hit.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.Touch
            or i.UserInputType == Enum.UserInputType.MouseButton1 then
                active = i
                f.page.ScrollingEnabled = false
                update(i)
            end
        end)
        bind(UIS.InputChanged, function(i)
            if active and (i == active or (active.UserInputType == Enum.UserInputType.MouseButton1
                and i.UserInputType == Enum.UserInputType.MouseMovement)) then
                update(i)
            end
        end)
        bind(UIS.InputEnded, function(i)
            if i == active then
                active = nil
                f.page.ScrollingEnabled = true
            end
        end)
    end

    f.tab.Activated:Connect(function() select(f) end)
    table.insert(features, f)
    return f
end

-- ========== FITUR ==========

-- FLY
local flyForce
local fly = addFeature("Fly", "Terbang mengikuti arah kamera dan joystick.", function(on)
    if not on and flyForce then flyForce:Destroy() flyForce = nil end
end)
fly.slider("Kecepatan", 10, 300, 50)

bind(RunService.Heartbeat, function()
    local hum, root, cam = humanoid(), rootPart(), workspace.CurrentCamera
    if not (fly.enabled and hum and root and cam) then return end
    if not flyForce or flyForce.Parent ~= root then
        if flyForce then flyForce:Destroy() end
        flyForce = new("BodyVelocity", {MaxForce = Vector3.one * 1e5}, root)
    end
    local move, look = hum.MoveDirection, cam.CFrame.LookVector
    local flat = Vector3.new(look.X, 0, look.Z)
    if flat.Magnitude > 0 then flat = flat.Unit end
    local dir = Vector3.new(move.X, look.Y * move:Dot(flat), move.Z)
    if dir.Magnitude > 1 then dir = dir.Unit end
    flyForce.Velocity = dir * fly.value
end)

-- SPEED
local speed, oldSpeed
speed = addFeature("Speed", "Lari lebih cepat.", function(on)
    local hum = humanoid()
    if not hum then return end
    if on then oldSpeed = hum.WalkSpeed
    else hum.WalkSpeed = oldSpeed or 16 end
end)
speed.slider("WalkSpeed", 16, 300, 32)

-- HIGH JUMP
local jump, oldJump, oldUse
jump = addFeature("High Jump", "Lompatan lebih tinggi.", function(on)
    local hum = humanoid()
    if not hum then return end
    if on then
        oldJump, oldUse = hum.JumpPower, hum.UseJumpPower
    else
        hum.JumpPower = oldJump or 50
        if oldUse ~= nil then hum.UseJumpPower = oldUse end
    end
end)
jump.slider("JumpPower", 50, 400, 100)

bind(RunService.Heartbeat, function()
    local hum = humanoid()
    if not hum then return end
    if speed.enabled then hum.WalkSpeed = speed.value end
    if jump.enabled then
        hum.UseJumpPower = true
        hum.JumpPower = jump.value
    end
end)

-- INFINITE JUMP
local infinite = addFeature("Infinite Jump", "Lompat terus di udara.", function() end)
bind(UIS.JumpRequest, function()
    local hum = humanoid()
    if infinite.enabled and hum then
        hum:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- NOCLIP
local changed = {}
local noclip = addFeature("Noclip", "Tembus tembok dan objek.", function(on)
    if on then return end
    for part in pairs(changed) do
        if part.Parent then part.CanCollide = true end
    end
    table.clear(changed)
end)
bind(RunService.Stepped, function()
    if not (noclip.enabled and Player.Character) then return end
    for _, p in ipairs(Player.Character:GetDescendants()) do
        if p:IsA("BasePart") and p.CanCollide then
            changed[p] = true
            p.CanCollide = false
        end
    end
end)

-- TAP TELEPORT
local tp = addFeature("Tap Teleport", "Aktifkan, lalu tap tempat tujuan.", function() end)
local function teleportTo(pos)
    local root, cam = rootPart(), workspace.CurrentCamera
    if not (tp.enabled and root and cam) then return end
    local ray = cam:ScreenPointToRay(pos.X, pos.Y)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {Player.Character}
    local hit = workspace:Raycast(ray.Origin, ray.Direction * 1000, params)
    if hit then root.CFrame = CFrame.new(hit.Position + Vector3.new(0, 4, 0)) end
end
bind(UIS.TouchTapInWorld, function(pos, processed)
    if not processed then teleportTo(pos) end
end)
bind(UIS.InputBegan, function(i, processed)
    if not processed and i.UserInputType == Enum.UserInputType.MouseButton1 then
        teleportTo(i.Position)
    end
end)

-- WAYPOINT
local saved
local way = addFeature("Waypoint", "Simpan posisi, lalu kembali kapan saja.")
way.button("SIMPAN POSISI", function(b)
    local root = rootPart()
    if root then
        saved = root.CFrame
        b.Text = "TERSIMPAN ✓"
        task.delay(1, function() b.Text = "SIMPAN POSISI" end)
    end
end)
way.button("KEMBALI KE POSISI", function()
    local root = rootPart()
    if root and saved then root.CFrame = saved end
end)

-- GRAVITY
local oldGravity
local gravity
gravity = addFeature("Low Gravity", "Melayang seperti di bulan.", function(on)
    if on then oldGravity = workspace.Gravity
        workspace.Gravity = gravity.value
    else workspace.Gravity = oldGravity end
end)
gravity.slider("Gravitasi", 0, 196, 60, function(v)
    if gravity.enabled then workspace.Gravity = v end
end)

-- FOV
local oldFov
local fov = addFeature("FOV", "Perlebar sudut pandang kamera.", function(on)
    local cam = workspace.CurrentCamera
    if on then oldFov = cam.FieldOfView
    else cam.FieldOfView = oldFov end
end)
fov.slider("Sudut", 40, 120, 90)
bind(RunService.RenderStepped, function()
    if fov.enabled then workspace.CurrentCamera.FieldOfView = fov.value end
end)

-- FULLBRIGHT
local light = {}
local bright = addFeature("Fullbright", "Map gelap jadi terang.", function(on)
    if on then
        for _, k in ipairs({"Brightness", "ClockTime", "GlobalShadows", "Ambient", "FogEnd"}) do
            light[k] = Lighting[k]
        end
        Lighting.Brightness, Lighting.ClockTime = 2, 14
        Lighting.GlobalShadows, Lighting.FogEnd = false, 1e6
        Lighting.Ambient = Color3.fromRGB(180, 180, 180)
    else
        for k, v in pairs(light) do Lighting[k] = v end
    end
end)

-- ========== MINIMIZE / DRAG ==========
local Bubble = new("TextButton", {
    Size = UDim2.fromOffset(52, 52), BackgroundColor3 = C.bg,
    Text = "✦", TextColor3 = C.accent, TextSize = 24,
    Font = Enum.Font.GothamBold, Visible = false, AutoButtonColor = false,
}, Gui)
new("UICorner", {CornerRadius = UDim.new(1, 0)}, Bubble)
new("UIStroke", {
    Color = C.accent, Thickness = 2,
    ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
}, Bubble)

local function draggable(handle, target, onTap)
    local active, start, origin, moved
    handle.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.Touch
        or i.UserInputType == Enum.UserInputType.MouseButton1 then
            active, start, origin, moved = i, i.Position, target.Position, false
        end
    end)
    bind(UIS.InputChanged, function(i)
        if not active then return end
        if i == active or i.UserInputType == Enum.UserInputType.MouseMovement then
            local d = i.Position - start
            if d.Magnitude > 8 then moved = true end
            if moved then
                target.Position = UDim2.new(origin.X.Scale, origin.X.Offset + d.X,
                    origin.Y.Scale, origin.Y.Offset + d.Y)
            end
        end
    end)
    bind(UIS.InputEnded, function(i)
        if i == active then
            active = nil
            if not moved and onTap then onTap() end
        end
    end)
end

MinBtn.Activated:Connect(function()
    tween(Scale, {Scale = 0}, 0.2)
    task.wait(0.2)
    Main.Visible = false
    Bubble.Position = Main.Position + UDim2.fromOffset(169, 99)
    Bubble.Visible = true
end)

draggable(Header, Main)
draggable(Bubble, Bubble, function()
    Bubble.Visible = false
    Main.Visible = true
    tween(Scale, {Scale = 1}, 0.25)
end)

CloseBtn.Activated:Connect(function() Gui:Destroy() end)

-- Matikan semua fitur dan koneksi saat ditutup / dijalankan ulang
Gui.Destroying:Connect(function()
    for _, f in ipairs(features) do
        if f.set then pcall(f.set, false) end
    end
    for _, c in ipairs(connections) do c:Disconnect() end
end)

select(features[1])
print("DELTA MOVEMENT V2 LOADED")
