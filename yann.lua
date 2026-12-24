-- YANN TOOLS v7.0 (ULTRA CLEAN UI + FIXED SYNTAX + AIM LOCK FAST)
-- Roblox | Delta Executor | Lua

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")
local Http = game:GetService("HttpService")

local Player = Players.LocalPlayer
local Root = (gethui and gethui()) or game:GetService("CoreGui")

local old = Root:FindFirstChild("DeltaMovement")
if old then old:Destroy() end

-- ========== THEMES ==========
local THEMES = {
    ["Liquid Glass"] = {
        bg = Color3.fromRGB(24, 28, 50), side = Color3.fromRGB(44, 50, 86),
        card = Color3.fromRGB(72, 82, 136), accent = Color3.fromRGB(150, 190, 255),
        accent2 = Color3.fromRGB(240, 140, 255), text = Color3.fromRGB(252, 252, 255),
        dim = Color3.fromRGB(175, 182, 220), glass = 0.30, rim = true, blob = true,
    },
    ["Midnight Navy"] = {
        bg = Color3.fromRGB(12, 20, 42), side = Color3.fromRGB(20, 32, 64),
        card = Color3.fromRGB(34, 50, 92), accent = Color3.fromRGB(168, 198, 255),
        accent2 = Color3.fromRGB(130, 160, 245), text = Color3.fromRGB(240, 245, 255),
        dim = Color3.fromRGB(140, 155, 190), glass = 0.22, rim = true, blob = true,
    },
    ["Neon Dark"] = {
        bg = Color3.fromRGB(8, 6, 20), side = Color3.fromRGB(18, 14, 40),
        card = Color3.fromRGB(32, 24, 64), accent = Color3.fromRGB(160, 110, 255),
        accent2 = Color3.fromRGB(80, 230, 255), text = Color3.fromRGB(245, 242, 255),
        dim = Color3.fromRGB(140, 130, 180), glass = 0.15, rim = true, blob = true,
    },
    ["Aurora"] = {
        bg = Color3.fromRGB(24, 16, 46), side = Color3.fromRGB(42, 28, 76),
        card = Color3.fromRGB(64, 44, 110), accent = Color3.fromRGB(140, 255, 210),
        accent2 = Color3.fromRGB(255, 140, 220), text = Color3.fromRGB(248, 245, 255),
        dim = Color3.fromRGB(165, 150, 195), glass = 0.25, rim = true, blob = true,
    },
    ["Sunset"] = {
        bg = Color3.fromRGB(34, 18, 38), side = Color3.fromRGB(52, 28, 52),
        card = Color3.fromRGB(80, 42, 72), accent = Color3.fromRGB(255, 150, 110),
        accent2 = Color3.fromRGB(255, 90, 170), text = Color3.fromRGB(255, 248, 250),
        dim = Color3.fromRGB(200, 160, 180), glass = 0.28, rim = true, blob = true,
    },
    ["Brutalism"] = {
        bg = Color3.fromRGB(255, 248, 232), side = Color3.fromRGB(255, 255, 255),
        card = Color3.fromRGB(245, 240, 220), accent = Color3.fromRGB(255, 212, 59),
        accent2 = Color3.fromRGB(255, 92, 168), text = Color3.fromRGB(18, 18, 18),
        dim = Color3.fromRGB(90, 90, 90), glass = 0.0, rim = false, blob = false,
    },
}

local currentTheme = "Liquid Glass"
local C = {}
local function applyTheme(name)
    currentTheme = name
    for k, v in pairs(THEMES[name]) do C[k] = v end
end
applyTheme(currentTheme)

local connections = {}
local features = {}
local selectedFeature = nil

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
    local c = obj:FindFirstChildOfClass("UICorner")
    if c then c.CornerRadius = UDim.new(0, r or 8) return c end
    return new("UICorner", {CornerRadius = UDim.new(0, r or 8)}, obj)
end

local function tween(obj, props, t)
    TweenService:Create(obj, TweenInfo.new(t or 0.3, Enum.EasingStyle.Quint), props):Play()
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

-- ========== GLASS CLICK ANIMATION ==========
local function addClick(btn, fn)
    local sc = btn:FindFirstChildOfClass("UIScale") or new("UIScale", {}, btn)
    local stroke = btn:FindFirstChildOfClass("UIStroke")
        or new("UIStroke", {Color = C.accent, Thickness = 1.2, Transparency = 0.9}, btn)
    local c1 = btn.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
            TweenService:Create(sc, TweenInfo.new(0.1, Enum.EasingStyle.Back,
                Enum.EasingDirection.Out), {Scale = 0.9}):Play()
            TweenService:Create(stroke, TweenInfo.new(0.1, Enum.EasingStyle.Quint),
                {Transparency = 0, Thickness = 2}):Play()
            task.delay(0.14, function()
                if btn.Parent then
                    TweenService:Create(sc, TweenInfo.new(0.22, Enum.EasingStyle.Back,
                        Enum.EasingDirection.Out), {Scale = 1}):Play()
                    TweenService:Create(stroke, TweenInfo.new(0.3, Enum.EasingStyle.Quint),
                        {Transparency = 0.9, Thickness = 1.2}):Play()
                end
            end)
        end
    end)
    table.insert(connections, c1)
    if fn then btn.Activated:Connect(fn) end
end

-- ========== GUI ==========
local Gui = new("ScreenGui", {
    Name = "DeltaMovement", ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, Root)

local view = workspace.CurrentCamera.ViewportSize
local W = math.min(480, view.X - 20)
local H = math.min(320, view.Y - 40)

local Main = new("Frame", {
    Size = UDim2.fromOffset(W, H),
    Position = UDim2.new(0.5, -W / 2, 0.5, -H / 2),
    BackgroundColor3 = C.bg, BorderSizePixel = 0,
    Active = true, ClipsDescendants = true, ZIndex = 1,
}, Gui)
round(Main, 20)
local mainStroke = new("UIStroke", {
    Color = C.accent, Transparency = C.brutalism and 0 or 0.2,
    Thickness = C.brutalism and 3 or 1.5,
}, Main)
local Scale = new("UIScale", {}, Main)

-- Background blob layer
local BlobLayer = new("Frame", {
    Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
    ZIndex = 0, ClipsDescendants = true,
}, Main)
round(BlobLayer, 20)

local blobs = {}
local function makeBlob(color, size)
    local b = new("Frame", {
        Size = UDim2.fromOffset(size, size),
        Position = UDim2.new(0.5, -size/2, 0.5, -size/2),
        BackgroundColor3 = color, BackgroundTransparency = 0.55,
        BorderSizePixel = 0, ZIndex = 0,
    }, BlobLayer)
    new("UICorner", {CornerRadius = UDim.new(1, 0)}, b)
    new("UIGradient", {
        Color = ColorSequence.new(color, color:Lerp(Color3.new(1,1,1), 0.4)),
        Rotation = 45,
    }, b)
    return b
end

local function spawnBlobs()
    for _, b in ipairs(blobs) do b:Destroy() end
    table.clear(blobs)
    if not C.blob then return end
    for i, v in ipairs({{C.accent, 180}, {C.accent2, 160}, {C.accent, 130}}) do
        blobs[i] = makeBlob(v[1], v[2])
    end
end

bind(RunService.RenderStepped, function()
    for i, b in ipairs(blobs) do
        if b.Parent then
            local t = os.clock() * 0.4 + i * 1.7
            b.Position = UDim2.new(0.5 + math.sin(t) * 0.35, -b.Size.X.Offset / 2,
                0.5 + math.cos(t * 0.7) * 0.35, -b.Size.Y.Offset / 2)
        end
    end
end)

-- ========== HEADER ==========
local Header = new("Frame", {
    Size = UDim2.new(1, 0, 0, 38), BackgroundTransparency = 1, Active = true, ZIndex = 5,
}, Main)
label(Header, "👑 YANN TOOLS", 13, C.text, {
    Size = UDim2.new(1, -220, 1, 0), Position = UDim2.fromOffset(14, 0),
    Font = Enum.Font.GothamBold, ZIndex = 6,
})

local ThemeBtn = new("TextButton", {
    Size = UDim2.fromOffset(78, 24), Position = UDim2.new(1, -164, 0, 7),
    BackgroundColor3 = C.card, BackgroundTransparency = 0.3,
    Text = "🎨 Tema", TextColor3 = C.text,
    Font = Enum.Font.GothamBold, TextSize = 10, ZIndex = 6,
    AutoButtonColor = false, Active = true,
}, Header)
round(ThemeBtn, 12)
addClick(ThemeBtn)

local function headerButton(text, offset)
    local b = new("TextButton", {
        Size = UDim2.fromOffset(26, 24), Position = UDim2.new(1, offset, 0, 7),
        BackgroundColor3 = C.card, BackgroundTransparency = 0.3,
        Text = text, TextColor3 = C.text,
        Font = Enum.Font.GothamBold, TextSize = 14, ZIndex = 6,
        AutoButtonColor = false, Active = true,
    }, Header)
    round(b, 12)
    addClick(b)
    return b
end
local MinBtn = headerButton("−", -62)
local CloseBtn = headerButton("×", -32)

-- ========== PANELS ==========
local Left = new("ScrollingFrame", {
    Size = UDim2.new(0, 112, 1, -48), Position = UDim2.fromOffset(10, 40),
    BackgroundColor3 = C.side, BackgroundTransparency = C.glass,
    BorderSizePixel = 0, ScrollBarThickness = 0,
    CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ZIndex = 3, Active = true,
}, Main)
round(Left, 14)
new("UIStroke", {Color = C.accent, Thickness = 1, Transparency = 0.75}, Left)
new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, Left)

local Mid = new("ScrollingFrame", {
    Size = UDim2.new(0, 160, 1, -48), Position = UDim2.fromOffset(128, 40),
    BackgroundColor3 = C.side, BackgroundTransparency = C.glass,
    BorderSizePixel = 0, ScrollBarThickness = 0,
    CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ZIndex = 3, Active = true,
}, Main)
round(Mid, 14)
new("UIStroke", {Color = C.accent, Thickness = 1, Transparency = 0.75}, Mid)
new("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, Mid)

local Right = new("Frame", {
    Size = UDim2.new(1, -300, 1, -48), Position = UDim2.fromOffset(294, 40),
    BackgroundColor3 = C.side, BackgroundTransparency = C.glass,
    BorderSizePixel = 0, ZIndex = 3, Active = true, ClipsDescendants = true,
}, Main)
round(Right, 14)
new("UIStroke", {Color = C.accent, Thickness = 1, Transparency = 0.75}, Right)

local rightScroll = new("ScrollingFrame", {
    Size = UDim2.new(1, -10, 1, -10), Position = UDim2.fromOffset(5, 5),
    BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0,
    CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
    ZIndex = 4, Active = true,
}, Right)

local rightPlaceholder = label(rightScroll, "◀ Pilih fitur di tengah", 11, C.dim, {
    Size = UDim2.new(1, -16, 0, 40), Position = UDim2.fromOffset(8, 8),
    TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 5,
})

-- ========== CATEGORIES ==========
local categories = {
    {name = "VISUAL", icon = "🎨"},
    {name = "CONTROL", icon = "🎮"},
    {name = "COMBAT", icon = "⚔"},
    {name = "ESP", icon = "👁"},
    {name = "AVATAR", icon = "🧍"},
    {name = "LAINNYA", icon = "⚙"},
}

local categoryTabs = {}

local function selectCategory(catName)
    for name, tab in pairs(categoryTabs) do
        tween(tab, {BackgroundTransparency = name == catName and 0.15 or 1})
    end
    for _, f in ipairs(features) do
        f.tab.Visible = f.category == catName
    end
    if selectedFeature then
        selectedFeature.rightPage.Visible = false
        tween(selectedFeature.tab, {BackgroundTransparency = 1})
        selectedFeature = nil
    end
    rightPlaceholder.Visible = true
end

for i, cat in ipairs(categories) do
    local btn = new("TextButton", {
        Size = UDim2.new(1, -8, 0, 30), BackgroundColor3 = C.card,
        BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
        LayoutOrder = i, ZIndex = 4, Active = true,
    }, Left)
    round(btn, 10)
    label(btn, cat.icon .. " " .. cat.name, 10, C.text, {
        Size = UDim2.new(1, -10, 1, 0), Position = UDim2.fromOffset(8, 0), ZIndex = 5,
    })
    addClick(btn, function() selectCategory(cat.name) end)
    categoryTabs[cat.name] = btn
end

-- ========== FEATURE ==========
local function selectFeature(f)
    if selectedFeature then
        tween(selectedFeature.tab, {BackgroundTransparency = 1})
        selectedFeature.rightPage.Visible = false
    end
    selectedFeature = f
    tween(f.tab, {BackgroundTransparency = 0.15})
    rightPlaceholder.Visible = false
    f.rightPage.Visible = true
    local s = f.rightPage:FindFirstChildOfClass("UIScale") or new("UIScale", {}, f.rightPage)
    s.Scale = 0.9
    tween(s, {Scale = 1}, 0.2)
end

local function addFeature(category, name, desc, onToggle)
    local f = {enabled = false, name = name, category = category}

    f.tab = new("TextButton", {
        Size = UDim2.new(1, -8, 0, 28), BackgroundColor3 = C.card,
        BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
        LayoutOrder = #features + 1, Visible = false, ZIndex = 4, Active = true,
    }, Mid)
    round(f.tab, 10)
    label(f.tab, name, 10, C.text, {
        Size = UDim2.new(1, -24, 1, 0), Position = UDim2.fromOffset(8, 0), ZIndex = 5,
    })
    f.dot = new("Frame", {
        Size = UDim2.fromOffset(6, 6), Position = UDim2.new(1, -14, 0.5, -3),
        BackgroundColor3 = C.dim, BorderSizePixel = 0, ZIndex = 5,
    }, f.tab)
    round(f.dot, 3)
    addClick(f.tab, function() selectFeature(f) end)

    f.rightPage = new("Frame", {
        Name = "RightPage",
        Size = UDim2.new(1, -14, 0, 0),
        Position = UDim2.fromOffset(7, 7),
        BackgroundTransparency = 1, Visible = false, ZIndex = 4,
        AutomaticSize = Enum.AutomaticSize.Y,
    }, rightScroll)
    new("UIListLayout", {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder}, f.rightPage)

    local order = 0
    local function nextOrder() order = order + 1 return order end
    f.nextOrder = nextOrder

    label(f.rightPage, name, 13, C.text, {
        Size = UDim2.new(1, 0, 0, 18), Font = Enum.Font.GothamBold,
        LayoutOrder = nextOrder(), ZIndex = 5,
    })
    label(f.rightPage, desc, 9, C.dim, {
        Size = UDim2.new(1, -2, 0, 26), TextWrapped = true,
        LayoutOrder = nextOrder(), ZIndex = 5,
    })

    function f.button(text, fn)
        local b = new("TextButton", {
            Size = UDim2.new(1, -2, 0, 28), BackgroundColor3 = C.card,
            BackgroundTransparency = 0.25,
            Text = text, TextColor3 = C.text, TextSize = 10,
            Font = Enum.Font.GothamBold, LayoutOrder = nextOrder(), ZIndex = 6,
            Active = true, AutoButtonColor = false,
        }, f.rightPage)
        round(b, 10)
        addClick(b, function() fn(b) end)
        return b
    end

    if onToggle then
        local btn
        function f.set(state)
            if f.enabled == state then return end
            f.enabled = state
            if btn then
                btn.Text = state and "AKTIF" or "NONAKTIF"
                tween(btn, {BackgroundColor3 = state and C.accent or C.card})
            end
            tween(f.dot, {BackgroundColor3 = state and C.accent or C.dim})
            pcall(onToggle, state)
        end
        btn = f.button("NONAKTIF", function() f.set(not f.enabled) end)
    end

    function f.slider(text, min, max, default, fn)
        f.value = default
        local box = new("Frame", {
            Size = UDim2.new(1, -2, 0, 36), BackgroundTransparency = 1,
            LayoutOrder = nextOrder(), ZIndex = 5,
        }, f.rightPage)
        local title = label(box, text .. ": " .. default, 10, C.text, {
            Size = UDim2.new(1, 0, 0, 12), ZIndex = 6,
        })
        local hit = new("TextButton", {
            Size = UDim2.new(1, -8, 0, 18), Position = UDim2.fromOffset(4, 16),
            BackgroundTransparency = 1, Text = "", ZIndex = 7, Active = true,
        }, box)
        local bar = new("Frame", {
            Size = UDim2.new(1, 0, 0, 5), Position = UDim2.new(0, 0, 0.5, -2.5),
            BackgroundColor3 = C.card, BorderSizePixel = 0, ZIndex = 5,
        }, hit)
        round(bar, 3)
        local fill = new("Frame", {
            Size = UDim2.fromScale((default - min) / (max - min), 1),
            BackgroundColor3 = C.accent, BorderSizePixel = 0, ZIndex = 6,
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
                rightScroll.ScrollingEnabled = false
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
                rightScroll.ScrollingEnabled = true
            end
        end)
    end

    table.insert(features, f)
    return f
end

local function flash(b, text)
    local normal = b:GetAttribute("Label") or b.Text
    b:SetAttribute("Label", normal)
    b.Text = text
    task.delay(1.5, function() b.Text = normal end)
end

local function textBox(f, placeholder)
    local t = new("TextBox", {
        Size = UDim2.new(1, -2, 0, 28), BackgroundColor3 = C.card,
        BackgroundTransparency = 0.25, PlaceholderText = placeholder, Text = "",
        TextColor3 = C.text, PlaceholderColor3 = C.dim, TextSize = 10,
        Font = Enum.Font.GothamMedium, ClearTextOnFocus = false,
        LayoutOrder = f.nextOrder(), ZIndex = 6, Active = true,
    }, f.rightPage)
    round(t, 10)
    local index = 0
    f.button("PILIH PEMAIN ▶", function(b)
        local list = Players:GetPlayers()
        local idx = table.find(list, Player)
        if idx then table.remove(list, idx) end
        if #list == 0 then return flash(b, "TIDAK ADA PEMAIN") end
        index = index % #list + 1
        t.Text = list[index].Name
    end)
    return t
end

local function findPlayer(name)
    name = name:lower()
    if name == "" then return end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player and (p.Name:lower():sub(1, #name) == name
            or p.DisplayName:lower():sub(1, #name) == name) then
            return p
        end
    end
end

-- ========== CONTROL ==========
local flyForce
local fly = addFeature("CONTROL", "Fly", "Terbang mengikuti arah kamera.", function(on)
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

local speed, oldSpeed
speed = addFeature("CONTROL", "Speed", "Lari lebih cepat.", function(on)
    local hum = humanoid()
    if not hum then return end
    if on then oldSpeed = hum.WalkSpeed
    else hum.WalkSpeed = oldSpeed or 16 end
end)
speed.slider("WalkSpeed", 16, 300, 32)

local jump, oldJump, oldUse
jump = addFeature("CONTROL", "High Jump", "Lompatan lebih tinggi.", function(on)
    local hum = humanoid()
    if not hum then return end
    if on then oldJump, oldUse = hum.JumpPower, hum.UseJumpPower
    else hum.JumpPower = oldJump or 50
        if oldUse ~= nil then hum.UseJumpPower = oldUse end end
end)
jump.slider("JumpPower", 50, 400, 100)

bind(RunService.Heartbeat, function()
    local hum = humanoid()
    if not hum then return end
    if speed.enabled then hum.WalkSpeed = speed.value end
    if jump.enabled then hum.UseJumpPower = true hum.JumpPower = jump.value end
end)

local infinite = addFeature("CONTROL", "Infinite Jump", "Lompat terus di udara.", function() end)
bind(UIS.JumpRequest, function()
    local hum = humanoid()
    if infinite.enabled and hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

local changedParts = {}
local noclip = addFeature("CONTROL", "Noclip", "Tembus tembok.", function(on)
    if on then return end
    for part in pairs(changedParts) do
        if part.Parent then part.CanCollide = true end
    end
    table.clear(changedParts)
end)
bind(RunService.Stepped, function()
    if not (noclip.enabled and Player.Character) then return end
    for _, p in ipairs(Player.Character:GetDescendants()) do
        if p:IsA("BasePart") and p.CanCollide then
            changedParts[p] = true
            p.CanCollide = false
        end
    end
end)

local dash = addFeature("CONTROL", "Dash", "Meluncur cepat ke depan.", function() end)
dash.slider("Kekuatan", 50, 500, 200)
local dashCD = 0
dash.button("DASH SEKARANG", function(b)
    if os.clock() - dashCD < 0.5 then return flash(b, "COOLDOWN") end
    local root, cam = rootPart(), workspace.CurrentCamera
    if not root then return end
    local dir = cam.CFrame.LookVector * dash.value
    root.AssemblyLinearVelocity = Vector3.new(dir.X, root.AssemblyLinearVelocity.Y + 30, dir.Z)
    dashCD = os.clock()
    flash(b, "DASH ✓")
end)

addFeature("CONTROL", "Slide", "Meluncur seperti slide.", function(on)
    local hum = humanoid()
    if not hum then return end
    if on then hum.HipHeight = hum.HipHeight - 1 hum.WalkSpeed = 80
    else hum.HipHeight = hum.HipHeight + 1 hum.WalkSpeed = 16 end
end)

local airWalkEnabled = false
addFeature("CONTROL", "Air Walk", "Berjalan di udara.", function(on) airWalkEnabled = on end)
bind(RunService.Heartbeat, function()
    if not airWalkEnabled then return end
    local root = rootPart()
    if root and root.AssemblyLinearVelocity.Y < 0 then
        root.AssemblyLinearVelocity = Vector3.new(
            root.AssemblyLinearVelocity.X, 0, root.AssemblyLinearVelocity.Z)
    end
end)

local tp = addFeature("CONTROL", "Tap Teleport", "Tap tempat tujuan.", function() end)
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

local tpPlayer = addFeature("CONTROL", "Teleport ke Player", "Teleport ke pemain lain.", nil)
local tpNameBox = textBox(tpPlayer, "Username pemain...")
tpPlayer.slider("Offset (stud)", 0, 15, 5)
tpPlayer.button("ACAK PEMAIN 🎲", function(b)
    local list = Players:GetPlayers()
    local idx = table.find(list, Player)
    if idx then table.remove(list, idx) end
    if #list == 0 then return flash(b, "TIDAK ADA PEMAIN") end
    local picked = list[math.random(1, #list)]
    tpNameBox.Text = picked.Name
    flash(b, "ACAK: " .. picked.Name)
end)
tpPlayer.button("TELEPORT KE PEMAIN 🚀", function(b)
    local target = findPlayer(tpNameBox.Text)
    if not target then return flash(b, "PEMAIN TIDAK ADA") end
    local root = rootPart()
    local tRoot = target.Character and target.Character:FindFirstChild("HumanoidRootPart")
    if not (root and tRoot) then return flash(b, "TARGET TIDAK SIAP") end
    local offset = tpPlayer.value or 5
    local targetCF = tRoot.CFrame
    local pos = targetCF.Position - targetCF.LookVector * offset + Vector3.new(0, 3, 0)
    root.CFrame = CFrame.new(pos, targetCF.Position)
    flash(b, "KE " .. target.Name .. " ✓")
end)

local saved
local way = addFeature("CONTROL", "Waypoint", "Simpan & kembali ke posisi.", function() end)
way.button("SIMPAN POSISI", function(b)
    local root = rootPart()
    if root then saved = root.CFrame flash(b, "TERSIMPAN ✓") end
end)
way.button("KEMBALI KE POSISI", function()
    local root = rootPart()
    if root and saved then root.CFrame = saved end
end)

local oldGravity
local gravity = addFeature("CONTROL", "Low Gravity", "Melayang seperti di bulan.", function(on)
    if on then oldGravity = workspace.Gravity workspace.Gravity = gravity.value
    else workspace.Gravity = oldGravity end
end)
gravity.slider("Gravitasi", 0, 196, 60, function(v)
    if gravity.enabled then workspace.Gravity = v end
end)

addFeature("CONTROL", "Sit Anywhere", "Duduk di mana saja.", function(on)
    local hum = humanoid()
    if not hum then return end
    hum:ChangeState(on and Enum.HumanoidStateType.Seated or Enum.HumanoidStateType.Running)
end)

-- ========== COMBAT ==========
local lockedTarget = nil
local aimLock = addFeature("COMBAT", "Aim Lock", "Geser layar otomatis ke musuh.", function(on)
    local cam = workspace.CurrentCamera
    if not on and cam then
        cam.CameraType = Enum.CameraType.Custom
        local hum = humanoid()
        if hum then cam.CameraSubject = hum end
    end
    if not on then lockedTarget = nil end
end)
local aimLockFov = 1500
aimLock.slider("FOV Circle (px)", 50, 3000, aimLockFov, function(v) aimLockFov = v end)
local aimLockSmooth = 30
aimLock.slider("Smooth", 1, 60, aimLockSmooth, function(v) aimLockSmooth = v end)
local aimLockMaxDist = 2500
aimLock.slider("Max Dist (stud)", 0, 3000, aimLockMaxDist, function(v) aimLockMaxDist = v end)
local aimLockLead = 1.5
aimLock.slider("Lead Prediction", 0, 5, aimLockLead, function(v) aimLockLead = v end)
local aimPoint = "Kepala"
aimLock.button("AIM POINT: KEPALA", function(b)
    local pts = {"Kepala", "Badan"}
    local idx = table.find(pts, aimPoint) or 1
    aimPoint = pts[idx % #pts + 1]
    b.Text = "AIM POINT: " .. aimPoint
    flash(b, "AIM POINT: " .. aimPoint)
end)
local aimPreset = "Fast"
aimLock.button("PRESET: FAST", function(b)
    local presets = {
        Fast = { fov = 1500, smooth = 30, lead = 1.5 },
        Instant = { fov = 2500, smooth = 60, lead = 2 },
        Normal = { fov = 700, smooth = 15, lead = 0.5 },
        Sniper = { fov = 2800, smooth = 40, lead = 2.5 },
    }
    local order = {"Fast", "Instant", "Normal", "Sniper"}
    local idx = table.find(order, aimPreset) or 1
    aimPreset = order[idx % #order + 1]
    local p = presets[aimPreset]
    aimLockFov = p.fov
    aimLockSmooth = p.smooth
    aimLockLead = p.lead
    b.Text = "PRESET: " .. aimPreset
    flash(b, "PRESET: " .. aimPreset)
end)

-- FOV Circle
local fovCircle = new("Frame", {
    Size = UDim2.fromOffset(aimLockFov * 2, aimLockFov * 2),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundTransparency = 1, Visible = false, ZIndex = 5,
    AnchorPoint = Vector2.new(0.5, 0.5),
}, Gui)
new("UICorner", {CornerRadius = UDim.new(1, 0)}, fovCircle)
local fovStroke = new("UIStroke", {
    Color = C.accent, Thickness = 2, Transparency = 0.3,
}, fovCircle)

bind(RunService.RenderStepped, function()
    if aimLock.enabled then
        fovCircle.Visible = true
        fovCircle.Size = UDim2.fromOffset(aimLockFov * 2, aimLockFov * 2)
        fovStroke.Color = C.accent
    else
        fovCircle.Visible = false
    end
end)

local silentAim = addFeature("COMBAT", "Silent Aim", "Snap kamera ke target saat tembak.", function() end)
local silentFov = 1500
silentAim.slider("FOV (px)", 50, 3000, silentFov, function(v) silentFov = v end)

local hitboxExpander = addFeature("COMBAT", "Hitbox Expander", "Perbesar hitbox target.", function(on)
    if not on then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= Player and p.Character then
                for _, nm in ipairs({"HumanoidRootPart", "Head"}) do
                    local part = p.Character:FindFirstChild(nm)
                    if part then
                        local orig = part:GetAttribute("OrigSize")
                        if orig then pcall(function() part.Size = orig end) end
                    end
                end
            end
        end
    end
end)
local hitboxSize = 6
hitboxExpander.slider("Size (stud)", 2, 15, hitboxSize, function(v) hitboxSize = v end)

local rapidFire = addFeature("COMBAT", "Rapid Fire", "Tembak cepat berulang.", function() end)
local rapidFireDelayMs = 50
rapidFire.slider("Delay (ms)", 10, 500, rapidFireDelayMs, function(v) rapidFireDelayMs = v end)
local lastRapid = 0

local infiniteAmmo = addFeature("COMBAT", "Infinite Ammo", "Isi ulang ammo otomatis.", function() end)
local autoReload = addFeature("COMBAT", "Auto Reload", "Reload otomatis.", function() end)
local noRecoil = addFeature("COMBAT", "No Recoil / Spread", "Hilangkan recoil & spread.", function(on)
    if not on then return end
end)

local followTarget = addFeature("COMBAT", "Follow Target", "Karakter mengikuti target.", function() end)
local followDist = 8
followTarget.slider("Jarak (stud)", 3, 30, followDist, function(v) followDist = v end)

local freezeTarget = addFeature("COMBAT", "Freeze Target", "Bekukan target (lokal).", function(on)
    if not on then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= Player and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hrp then pcall(function() hrp.Anchored = false end) end
            end
        end
    end
end)

local tpBehind = addFeature("COMBAT", "TP Behind Target", "Teleport ke belakang target.", nil)
tpBehind.button("TP KE BELAKANG TARGET", function(b)
    local best = getBestTargetFromFov and getBestTargetFromFov(workspace.CurrentCamera, 99999)
    if not best then return flash(b, "TARGET TIDAK ADA") end
    local root = rootPart()
    local tRoot = best.part.Parent:FindFirstChild("HumanoidRootPart")
    if not (root and tRoot) then return flash(b, "GAGAL") end
    local back = -tRoot.CFrame.LookVector * 4
    root.CFrame = CFrame.new(tRoot.Position + back + Vector3.new(0, 3, 0), tRoot.Position)
    flash(b, "DI BELAKANG " .. best.p.Name .. " ✓")
end)

local wallbang = addFeature("COMBAT", "Wallbang", "Tembak target di balik dinding.", function(on)
    if not on then
        for p, v in pairs(globalWallbangSaved or {}) do
            if p.Parent then pcall(function() p.Transparency = v end) end
        end
        globalWallbangSaved = {}
    end
end)
local wallbangRadius = 6
wallbang.slider("Radius", 2, 20, wallbangRadius, function(v) wallbangRadius = v end)
local wallbangTransparency = true
wallbang.button("WALL X-RAY: ON", function(b)
    wallbangTransparency = not wallbangTransparency
    b.Text = "WALL X-RAY: " .. (wallbangTransparency and "ON" or "OFF")
end)
globalWallbangSaved = {}

local function getTargetParts(player)
    local char = player.Character
    if not char then return nil end
    if aimPoint == "Kepala" then
        return char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
    else
        return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Head")
    end
end

local function getBestTargetFromFov(cam, fov, maxDist)
    local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
    local best, bestScore
    local myRoot = rootPart()
    local myPos = myRoot and myRoot.Position or cam.CFrame.Position
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Player and p.Character then
            local tPart = getTargetParts(p)
            if tPart then
                local dist = (tPart.Position - myPos).Magnitude
                if not maxDist or maxDist <= 0 or dist <= maxDist then
                    local pos, on = cam:WorldToViewportPoint(tPart.Position)
                    if on then
                        local screenVec = Vector2.new(pos.X, pos.Y) - center
                        local d = screenVec.Magnitude
                        if d <= fov then
                            local score = d * 0.7 + dist * 0.3
                            if not bestScore or score < bestScore then
                                best, bestScore = { p = p, part = tPart, pos = tPart.Position }, score
                            end
                        end
                    end
                end
            end
        end
    end
    return best
end

local function aimLockStep(dt)
    local cam = workspace.CurrentCamera
    if not cam then return end
    if aimLock.enabled then
        local best = nil
        if lockedTarget and lockedTarget.p and lockedTarget.p.Character then
            local tPart = getTargetParts(lockedTarget.p)
            if tPart then
                local myRoot = rootPart()
                local myPos = myRoot and myRoot.Position or cam.CFrame.Position
                local dist = (tPart.Position - myPos).Magnitude
                if (not aimLockMaxDist or aimLockMaxDist <= 0 or dist <= aimLockMaxDist) then
                    local pos, on = cam:WorldToViewportPoint(tPart.Position)
                    local center = Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y / 2)
                    if on and (Vector2.new(pos.X, pos.Y) - center).Magnitude <= aimLockFov * 1.2 then
                        best = { p = lockedTarget.p, part = tPart, pos = tPart.Position }
                    end
                end
            end
        end
        if not best then
            best = getBestTargetFromFov(cam, aimLockFov, aimLockMaxDist)
            if best then lockedTarget = best end
        end
        if best then
            local targetPos = best.pos
            local vel = best.part.AssemblyLinearVelocity
            if aimLockLead and aimLockLead > 0 then
                targetPos = targetPos + vel * (aimLockLead * 0.05)
            end
            local desiredCF = CFrame.new(cam.CFrame.Position, targetPos)
            cam.CameraType = Enum.CameraType.Scriptable
            if aimLockSmooth >= 60 then
                cam.CFrame = desiredCF
            else
                local alpha = math.clamp(dt * aimLockSmooth, 0, 1)
                cam.CFrame = cam.CFrame:Lerp(desiredCF, alpha)
            end
        end
    else
        lockedTarget = nil
    end
end

RunService:BindToRenderStep("YANN_AIMLOCK", Enum.RenderPriority.Camera.Value + 1, aimLockStep)
table.insert(connections, { Disconnect = function() RunService:UnbindFromRenderStep("YANN_AIMLOCK") end })

bind(RunService.RenderStepped, function(dt)
    local cam = workspace.CurrentCamera
    if not cam then return end

    if hitboxExpander.enabled then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= Player and p.Character then
                for _, nm in ipairs({"HumanoidRootPart", "Head"}) do
                    local part = p.Character:FindFirstChild(nm)
                    if part then
                        if not part:GetAttribute("OrigSize") then
                            part:SetAttribute("OrigSize", part.Size)
                        end
                        local s = hitboxSize or 6
                        pcall(function() part.Size = Vector3.new(s, s, s) end)
                    end
                end
            end
        end
    end

    if followTarget.enabled then
        local best = getBestTargetFromFov(cam, 99999)
        local root = rootPart()
        if best and root then
            local tPos = best.part.Position
            local dir = tPos - root.Position
            if dir.Magnitude > (followDist or 8) then
                root.CFrame = root.CFrame + dir.Unit * 0.4
            end
        end
    end

    if freezeTarget.enabled then
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= Player and p.Character then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hrp and not hrp.Anchored then
                    pcall(function() hrp.Anchored = true end)
                end
            end
        end
    end

    if wallbang.enabled then
        local best = getBestTargetFromFov(cam, aimLockFov, aimLockMaxDist)
        if best then
            local parts = workspace:GetPartBoundsInRadius(best.pos, wallbangRadius)
            for _, part in ipairs(parts) do
                if part:IsA("BasePart") and not part:IsA("Terrain") then
                    local model = part:FindFirstAncestorOfClass("Model")
                    local isChar = model and model:FindFirstChildOfClass("Humanoid") ~= nil
                    if not isChar then
                        if wallbangTransparency and not globalWallbangSaved[part] then
                            globalWallbangSaved[part] = part.Transparency
                            part.Transparency = 0.75
                        end
                    end
                end
            end
        end
    end
end)

bind(UIS.InputBegan, function(input, processed)
    if processed then return end
    if input.UserInputType ~= Enum.UserInputType.MouseButton1
    and input.UserInputType ~= Enum.UserInputType.Touch then return end
    local cam = workspace.CurrentCamera
    if not cam then return end

    if silentAim.enabled then
        local best = getBestTargetFromFov(cam, silentFov, aimLockMaxDist)
        if best then
            local origCF = cam.CFrame
            cam.CameraType = Enum.CameraType.Scriptable
            cam.CFrame = CFrame.new(origCF.Position, best.pos)
            task.wait(0.02)
            local char = Player.Character
            local tool = char and char:FindFirstChildOfClass("Tool")
            if tool then pcall(function() tool:Activate() end) end
            cam.CameraType = Enum.CameraType.Custom
            cam.CFrame = origCF
            return
        end
    end

    if wallbang.enabled then
        local best = getBestTargetFromFov(cam, aimLockFov, aimLockMaxDist)
        if best then
            local char = Player.Character
            local tool = char and char:FindFirstChildOfClass("Tool")
            if tool then
                local origCF = cam.CFrame
                cam.CameraType = Enum.CameraType.Scriptable
                cam.CFrame = CFrame.new(origCF.Position, best.pos)
                task.wait(0.03)
                pcall(function() tool:Activate() end)
                task.wait(0.02)
                pcall(function() tool:Activate() end)
                cam.CameraType = Enum.CameraType.Custom
                cam.CFrame = origCF
            end
        end
    end
end)

bind(RunService.Heartbeat, function()
    local char = Player.Character
    if not char then return end
    local tool = char:FindFirstChildOfClass("Tool")
    if not tool then return end

    if rapidFire.enabled then
        local now = os.clock()
        if now - lastRapid >= (rapidFireDelayMs / 1000) then
            lastRapid = now
            pcall(function() tool:Activate() end)
        end
    end
    if infiniteAmmo.enabled then
        for _, o in ipairs(tool:GetDescendants()) do
            if o:IsA("NumberValue") or o:IsA("IntValue") then
                local n = o.Name:lower()
                if n:find("ammo") or n:find("mag") or n:find("clip") then
                    pcall(function() o.Value = 9999 end)
                end
            elseif o:IsA("StringValue") then
                local n = o.Name:lower()
                if n:find("ammo") or n:find("mag") then
                    pcall(function() o.Value = "9999" end)
                end
            end
        end
    end
    if autoReload.enabled then
        local reloaded = false
        for _, o in ipairs(tool:GetDescendants()) do
            if o:IsA("NumberValue") or o:IsA("IntValue") then
                local n = o.Name:lower()
                if (n:find("ammo") or n:find("mag")) and o.Value == 0 then
                    reloaded = true
                    break
                end
            end
        end
        if reloaded then
            pcall(function()
                local reloadFn = tool:FindFirstChild("Reload") or tool:FindFirstChild("ReloadEvent")
                if reloadFn then
                    if reloadFn:IsA("BindableEvent") or reloadFn:IsA("RemoteEvent") then
                        reloadFn:FireServer()
                    else
                        reloadFn:Invoke()
                    end
                else
                    tool:Activate()
                end
            end)
        end
    end
    if noRecoil.enabled then
        for _, o in ipairs(tool:GetDescendants()) do
            if o:IsA("NumberValue") or o:IsA("IntValue") then
                local n = o.Name:lower()
                if n:find("recoil") or n:find("spread") then
                    pcall(function() o.Value = 0 end)
                end
            end
        end
    end
end)

local killAura = addFeature("COMBAT", "Kill Aura", "Otomatis serang target sekitar.", function(on)
    if not on then killAuraTargets = {} end
end)
local killAuraRange = 15
killAura.slider("Jarak (stud)", 5, 40, killAuraRange, function(v) killAuraRange = v end)
local killAuraDelayMs = 200
killAura.slider("Delay (ms)", 50, 1000, killAuraDelayMs, function(v) killAuraDelayMs = v end)
local killAuraMode = "Semua"
local killAuraTargets = {}
local lastKill = 0
local killAuraAutoApproach = true

killAura.button("MODE: Semua (NPC + Player)", function(b)
    local modes = {"Semua", "NPC saja", "Player saja"}
    local idx = table.find(modes, killAuraMode) or 1
    killAuraMode = modes[idx % #modes + 1]
    b.Text = "MODE: " .. killAuraMode
    flash(b, "MODE: " .. killAuraMode)
end)
killAura.button("AUTO DEKAT: ON", function(b)
    killAuraAutoApproach = not killAuraAutoApproach
    b.Text = "AUTO DEKAT: " .. (killAuraAutoApproach and "ON" or "OFF")
end)

local function findKillAuraTargets(char, root, radius)
    local list = {}
    local parts = workspace:GetPartBoundsInRadius(root.Position, radius + 1)
    local seen = {}
    for _, part in ipairs(parts) do
        local model = part:FindFirstAncestorOfClass("Model")
        if model and model ~= char and not seen[model] then
            local hum = model:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local isPlayer = Players:GetPlayerFromCharacter(model) ~= nil
                local allowed = killAuraMode == "Semua"
                    or (killAuraMode == "NPC saja" and not isPlayer)
                    or (killAuraMode == "Player saja" and isPlayer)
                if allowed then
                    local tRoot = model:FindFirstChild("HumanoidRootPart")
                    if tRoot then
                        seen[model] = true
                        table.insert(list, {model = model, hum = hum, root = tRoot})
                    end
                end
            end
        end
    end
    return list
end

local function aimAndStrike(char, myRoot, tool, target)
    local targetPos = target.root.Position
    local myPos = myRoot.Position
    myRoot.CFrame = CFrame.new(myPos, Vector3.new(targetPos.X, myPos.Y, targetPos.Z))
    pcall(function() tool:Activate() end)
    local handle = tool:FindFirstChild("Handle")
    if handle and handle:IsA("BasePart") then
        pcall(function()
            handle.CFrame = CFrame.new(targetPos + (myPos - targetPos).Unit * 1.5, targetPos)
        end)
        task.wait(0.02)
        pcall(function() tool:Activate() end)
    end
end

bind(RunService.Heartbeat, function()
    if not killAura.enabled then return end
    local now = os.clock()
    if now - lastKill < (killAuraDelayMs / 1000) then return end
    lastKill = now

    local char = Player.Character
    if not char then return end
    local root = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not (root and hum) then return end

    local tool = char:FindFirstChildOfClass("Tool")
    if not tool then
        local backpack = Player:FindFirstChildOfClass("Backpack")
        if backpack then
            tool = backpack:FindFirstChildOfClass("Tool")
            if tool then
                pcall(function() hum:EquipTool(tool) end)
                task.wait(0.05)
                tool = char:FindFirstChildOfClass("Tool")
            end
        end
    end
    if not tool then return end

    local targets = findKillAuraTargets(char, root, killAuraRange)
    if #targets == 0 then return end

    table.sort(targets, function(a, b)
        return (a.root.Position - root.Position).Magnitude < (b.root.Position - root.Position).Magnitude
    end)

    if killAuraAutoApproach then
        local nearest = targets[1]
        local dist = (nearest.root.Position - root.Position).Magnitude
        if dist > 4 then
            local dir = (nearest.root.Position - root.Position).Unit
            root.CFrame = CFrame.new(nearest.root.Position - dir * 2 + Vector3.new(0, 3, 0), nearest.root.Position)
        end
    end

    for _, t in ipairs(targets) do
        aimAndStrike(char, root, tool, t)
        task.wait(0.03)
    end
end)

-- ========== AVATAR ==========
local giant = addFeature("AVATAR", "Giant Mode", "Perbesar karakter.", function(on)
    local hum = humanoid()
    if not hum or not Player.Character then return end
    local scale = (on and giant.value or 100) / 100
    for _, p in ipairs(Player.Character:GetDescendants()) do
        if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
            p.Size = p.Size * scale
        end
    end
end)
giant.slider("Skala %", 110, 300, 150)

local tiny = addFeature("AVATAR", "Tiny Mode", "Perkecil karakter.", function(on)
    local hum = humanoid()
    if not hum or not Player.Character then return end
    local scale = (on and tiny.value or 100) / 100
    for _, p in ipairs(Player.Character:GetDescendants()) do
        if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
            p.Size = p.Size * scale
        end
    end
end)
tiny.slider("Skala %", 30, 90, 60)

local spin = addFeature("AVATAR", "Spin Mode", "Karakter berputar.", function() end)
spin.slider("Kecepatan", 1, 30, 5)
bind(RunService.Heartbeat, function(dt)
    if not spin.enabled then return end
    local root = rootPart()
    if root then
        root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(spin.value * 60 * dt), 0)
    end
end)

addFeature("AVATAR", "Freeze Pose", "Bekukan animasi.", function(on)
    local hum = humanoid()
    local animator = hum and hum:FindFirstChildOfClass("Animator")
    if not animator then return end
    for _, t in ipairs(animator:GetPlayingAnimationTracks()) do
        t:AdjustSpeed(on and 0 or 1)
    end
end)

local headlessSaved = {}
addFeature("AVATAR", "Headless Effect", "Sembunyikan kepala.", function(on)
    local char = Player.Character
    if not char then return end
    if on then
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") and p.Name:find("Head") then
                headlessSaved[p] = p.Transparency
                p.Transparency = 1
            end
        end
    else
        for p, v in pairs(headlessSaved) do
            if p.Parent then p.Transparency = v end
        end
        table.clear(headlessSaved)
    end
end)

local auraEffect
addFeature("AVATAR", "Custom Character Aura", "Partikel di sekitar karakter.", function(on)
    local char = Player.Character
    if not char then return end
    if on then
        local host = char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Head")
        if not host then return end
        auraEffect = Instance.new("ParticleEmitter")
        auraEffect.Parent = host
        auraEffect.Rate = 50
        auraEffect.Lifetime = NumberRange.new(0.5, 1.5)
        auraEffect.SpreadAngle = Vector2.new(180, 180)
        auraEffect.Size = NumberSequence.new(0.4)
        auraEffect.Texture = "rbxassetid://243660364"
        auraEffect.Color = ColorSequence.new(C.accent)
        auraEffect.Speed = NumberRange.new(2, 6)
    else
        if auraEffect then auraEffect:Destroy() auraEffect = nil end
    end
end)

local moves = {"idle", "walk", "run", "jump", "fall", "climb", "swim", "swimidle"}
local function copyMoves(source)
    local from = source:FindFirstChild("Animate")
    local to = Player.Character and Player.Character:FindFirstChild("Animate")
    if not (from and to) then return end
    for _, n in ipairs(moves) do
        local a, c = from:FindFirstChild(n), to:FindFirstChild(n)
        for _, item in ipairs(c and c:GetChildren() or {}) do
            local src = a and (a:FindFirstChild(item.Name) or a:FindFirstChildOfClass("Animation"))
            if item:IsA("Animation") and src then item.AnimationId = src.AnimationId end
        end
    end
    to.Disabled = true
    local hum = humanoid()
    for _, t in ipairs(hum and hum:GetPlayingAnimationTracks() or {}) do t:Stop(0) end
    to.Disabled = false
end

local avatarName
do
    local look, original
    local LOOK = {"Shirt", "Pants", "ShirtGraphic", "BodyColors", "CharacterMesh"}
    local DETAIL = {"SurfaceAppearance", "SpecialMesh", "Decal", "FaceControls", "WrapTarget"}
    local function isOneOf(o, list)
        for _, class in ipairs(list) do
            if o:IsA(class) then return true end
        end
        return false
    end
    local function copyPart(src, dst)
        if src:IsA("MeshPart") and dst:IsA("MeshPart") then
            pcall(function() dst:ApplyMesh(src) dst.TextureID = src.TextureID end)
        end
        dst.Size, dst.Color, dst.Transparency = src.Size, src.Color, src.Transparency
        for _, o in ipairs(dst:GetChildren()) do
            if isOneOf(o, DETAIL) then o:Destroy() end
        end
        for _, o in ipairs(src:GetChildren()) do
            if isOneOf(o, DETAIL) then o:Clone().Parent = dst
            elseif o:IsA("Attachment") then
                local a = dst:FindFirstChild(o.Name)
                if a then a.CFrame = o.CFrame end
            end
        end
    end
    local function wear(char, accessory)
        local copy = accessory:Clone()
        local handle = copy:FindFirstChild("Handle")
        local att = handle and handle:FindFirstChildOfClass("Attachment")
        if not att then return copy:Destroy() end
        for _, part in ipairs(char:GetChildren()) do
            local target = part:IsA("BasePart") and part:FindFirstChild(att.Name)
            if target then
                local weld = handle:FindFirstChild("AccessoryWeld")
                if weld then weld:Destroy() end
                handle.Anchored, handle.CanCollide, handle.Massless = false, false, true
                handle.CFrame = part.CFrame * target.CFrame * att.CFrame:Inverse()
                copy.Parent = char
                new("Weld", {Name = "AccessoryWeld", Part0 = part, Part1 = handle,
                    C0 = target.CFrame, C1 = att.CFrame}, handle)
                return
            end
        end
        copy:Destroy()
    end
    local function copyLook(source)
        local char, hum = Player.Character, humanoid()
        local theirs = source and source:FindFirstChildOfClass("Humanoid")
        if not (char and hum and theirs) then return false, "GAGAL" end
        if theirs.RigType ~= hum.RigType then return false, "BEDA R6/R15" end
        for _, o in ipairs(char:GetChildren()) do
            if o:IsA("Accessory") or isOneOf(o, LOOK) then o:Destroy() end
        end
        for _, src in ipairs(source:GetChildren()) do
            local dst = char:FindFirstChild(src.Name)
            if src:IsA("BasePart") and dst and src.Name ~= "HumanoidRootPart" then
                copyPart(src, dst)
            end
        end
        for _, j in ipairs(char:GetDescendants()) do
            if j:IsA("Motor6D") and j.Part0 and j.Part1 then
                local a0 = j.Part0:FindFirstChild(j.Name .. "RigAttachment")
                local a1 = j.Part1:FindFirstChild(j.Name .. "RigAttachment")
                if a0 and a1 then j.C0, j.C1 = a0.CFrame, a1.CFrame end
            end
        end
        if hum.RigType == Enum.HumanoidRigType.R15 then hum.HipHeight = theirs.HipHeight end
        for _, o in ipairs(source:GetChildren()) do
            if o:IsA("Accessory") then wear(char, o)
            elseif isOneOf(o, LOOK) then o:Clone().Parent = char end
        end
        copyMoves(source)
        return true
    end
    local function snapshot(char)
        local was = char.Archivable
        char.Archivable = true
        local copy = char:Clone()
        char.Archivable = was
        return copy
    end
    local function getModel(name)
        local target = findPlayer(name)
        if target and target.Character then return snapshot(target.Character) end
        local hum = humanoid()
        if not hum or name == "" then return end
        local ok, model = pcall(function()
            local id = Players:GetUserIdFromNameAsync(name)
            local desc = Players:GetHumanoidDescriptionFromUserId(id)
            return Players:CreateHumanoidModelFromDescription(desc, hum.RigType)
        end)
        if not ok then warn("Copy Avatar:", model) return end
        local root = model:FindFirstChild("HumanoidRootPart")
        if root then root.Anchored = true end
        model:PivotTo(CFrame.new(0, 10000, 0))
        model.Parent = workspace.CurrentCamera
        task.wait(0.3)
        model.Parent = nil
        return model
    end
    local avatar = addFeature("AVATAR", "Copy Avatar", "Salin baju, tubuh, aksesori.", nil)
    avatarName = textBox(avatar, "Username pemain...")
    avatar.button("PAKAI AVATAR", function(b)
        if not Player.Character then return end
        local model = getModel(avatarName.Text)
        if not model then return flash(b, "GAGAL") end
        original = original or snapshot(Player.Character)
        local ok, reason = copyLook(model)
        if ok then look = model end
        flash(b, ok and "BERHASIL ✓" or reason)
    end)
    avatar.button("KEMBALIKAN AVATARKU", function()
        look = nil
        if original then copyLook(original) end
    end)
    bind(Player.CharacterAdded, function()
        original = nil
        task.wait(1.5)
        if look and Player.Character then
            original = snapshot(Player.Character)
            copyLook(look)
        end
    end)
end

local playing = {}
local function stopEmote()
    for _, t in ipairs(playing) do t:Stop(0.4) end
    table.clear(playing)
end
local anim = addFeature("AVATAR", "Animasi / Emote", "Tiru emote pemain.", nil)
local animName = textBox(anim, "Nama pemain...")
anim.button("TIRU EMOTE SEKARANG", function(b)
    local target = findPlayer(animName.Text)
    local char = target and target.Character
    local theirs = char and char:FindFirstChildOfClass("Humanoid")
    local mine = humanoid()
    if not (theirs and mine) then return flash(b, "PEMAIN TIDAK ADA") end
    local skip = {}
    local animate = char:FindFirstChild("Animate")
    for _, n in ipairs(moves) do
        local folder = animate and animate:FindFirstChild(n)
        for _, a in ipairs(folder and folder:GetChildren() or {}) do
            if a:IsA("Animation") then skip[a.AnimationId] = true end
        end
    end
    stopEmote()
    local animator = mine:FindFirstChildOfClass("Animator")
    for _, track in ipairs(theirs:GetPlayingAnimationTracks()) do
        local source = track.Animation
        if animator and source and not skip[source.AnimationId] then
            pcall(function()
                local copy = animator:LoadAnimation(source)
                copy.Priority, copy.Looped = Enum.AnimationPriority.Action4, true
                copy:Play(0.4)
                copy.TimePosition = track.TimePosition
                table.insert(playing, copy)
            end)
        end
    end
    flash(b, #playing > 0 and "BERHASIL ✓" or "TIDAK ADA EMOTE")
end)
anim.button("STOP EMOTE", stopEmote)
anim.button("TIRU GAYA JALAN & LARI", function(b)
    local target = findPlayer(animName.Text)
    local from = target and target.Character and target.Character:FindFirstChild("Animate")
    local to = Player.Character and Player.Character:FindFirstChild("Animate")
    if not (from and to) then return flash(b, "GAGAL") end
    copyMoves(target.Character)
    flash(b, "BERHASIL ✓")
end)

-- ========== VISUAL ==========
local light = {}
local bright = addFeature("VISUAL", "Fullbright", "Map gelap jadi terang.", function(on)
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

local oldFov
local fov = addFeature("VISUAL", "FOV Changer", "Atur sudut pandang.", function(on)
    local cam = workspace.CurrentCamera
    if on then oldFov = cam.FieldOfView else cam.FieldOfView = oldFov or 70 end
end)
fov.slider("Sudut", 40, 120, 90)
bind(RunService.RenderStepped, function()
    if fov.enabled then workspace.CurrentCamera.FieldOfView = fov.value end
end)

local xraySaved = {}
addFeature("VISUAL", "X-Ray Visual", "Tembus pandang dinding (lokal).", function(on)
    if not on then
        for p, v in pairs(xraySaved) do
            if p.Parent then p.Transparency = v p.CastShadow = true end
        end
        table.clear(xraySaved)
        return
    end
    for _, o in ipairs(workspace:GetDescendants()) do
        if o:IsA("BasePart") and not o:IsA("Terrain")
        and not (o:FindFirstAncestorOfClass("Model") and o:FindFirstAncestorOfClass("Model"):FindFirstChildOfClass("Humanoid")) then
            xraySaved[o] = o.Transparency
            o.Transparency = 0.85
            o.CastShadow = false
        end
    end
end)

local oldZoom
addFeature("VISUAL", "Zoom Bebas", "Kamera bisa di-zoom jauh.", function(on)
    if on then oldZoom = Player.CameraMaxZoomDistance Player.CameraMaxZoomDistance = 1000
    else Player.CameraMaxZoomDistance = oldZoom or 128 end
end)

local hidden = {}
local invis = addFeature("VISUAL", "Invisible", "Karakter hilang di layar sendiri.", function(on)
    if on then return end
    for part, value in pairs(hidden) do
        if part.Parent then part.Transparency = value end
    end
    table.clear(hidden)
end)
bind(RunService.Heartbeat, function()
    if not (invis.enabled and Player.Character) then return end
    for _, p in ipairs(Player.Character:GetDescendants()) do
        if (p:IsA("BasePart") or p:IsA("Decal")) and p.Transparency < 1 then
            hidden[p] = p.Transparency
            p.Transparency = 1
        end
    end
end)

addFeature("VISUAL", "First Person Mode", "Kamera first person.", function(on)
    Player.CameraMode = on and Enum.CameraMode.LockFirstPerson or Enum.CameraMode.Classic
end)
addFeature("VISUAL", "Third Person Mode", "Kamera third person.", function(on)
    Player.CameraMode = on and Enum.CameraMode.Classic or Enum.CameraMode.LockFirstPerson
end)

local saves = {}
local function saveSet(obj, prop, value)
    table.insert(saves, {obj, prop, obj[prop]})
    obj[prop] = value
end
addFeature("VISUAL", "FPS Boost", "Kurangi bayangan & efek.", function(on)
    if not on then
        for i = #saves, 1, -1 do
            local v = saves[i]
            pcall(function() v[1][v[2]] = v[3] end)
        end
        table.clear(saves)
        return
    end
    saveSet(Lighting, "GlobalShadows", false)
    for _, e in ipairs(Lighting:GetChildren()) do
        if e:IsA("PostEffect") then saveSet(e, "Enabled", false) end
    end
    for _, o in ipairs(workspace:GetDescendants()) do
        local model = o:FindFirstAncestorOfClass("Model")
        if not (model and model:FindFirstChildOfClass("Humanoid")) then
            if o:IsA("BasePart") and not o:IsA("Terrain") then
                saveSet(o, "Material", Enum.Material.SmoothPlastic)
                saveSet(o, "CastShadow", false)
            elseif o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Smoke") then
                saveSet(o, "Enabled", false)
            end
        end
    end
end)

-- ========== ESP ==========
local function none() end
local glow = addFeature("ESP", "Player ESP", "Sorot badan pemain.", none)
local boxF = addFeature("ESP", "Box ESP", "Kotak di sekitar pemain.", none)
local nameF = addFeature("ESP", "Name ESP", "Nama pemain.", none)
local distF = addFeature("ESP", "Distance ESP", "Jarak pemain.", none)
local tracerF = addFeature("ESP", "Tracer ESP", "Garis ke pemain.", none)
local skelF = addFeature("ESP", "Skeleton ESP", "Kerangka pemain.", none)

local bones = {
    {"Head","Torso"}, {"Torso","Left Arm"}, {"Torso","Right Arm"}, {"Torso","Left Leg"}, {"Torso","Right Leg"},
    {"Head","UpperTorso"}, {"UpperTorso","LowerTorso"},
    {"UpperTorso","LeftUpperArm"}, {"LeftUpperArm","LeftLowerArm"},
    {"UpperTorso","RightUpperArm"}, {"RightUpperArm","RightLowerArm"},
    {"LowerTorso","LeftUpperLeg"}, {"LeftUpperLeg","LeftLowerLeg"},
    {"LowerTorso","RightUpperLeg"}, {"RightUpperLeg","RightLowerLeg"},
}
local esp = {}
local espFolder = new("Folder", {Name = "YANN_ESP"}, Gui)

local function line()
    return new("Frame", {BackgroundColor3 = C.accent, BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5), Visible = false, ZIndex = 10}, espFolder)
end
local function draw(l, a, b)
    local d, m = b - a, (a + b) / 2
    l.Position = UDim2.fromOffset(m.X, m.Y)
    l.Size = UDim2.fromOffset(d.Magnitude, 1)
    l.Rotation = math.deg(math.atan2(d.Y, d.X))
    l.Visible = true
end
local function espText(color)
    return label(espFolder, "", 10, color, {Size = UDim2.fromOffset(120, 14),
        TextXAlignment = Enum.TextXAlignment.Center, Visible = false, ZIndex = 11})
end
local function removeESP(p)
    local e = esp[p]
    if not e then return end
    for _, o in ipairs({e.box, e.name, e.dist, e.tracer, e.glow}) do o:Destroy() end
    for _, l in ipairs(e.bones) do l:Destroy() end
    esp[p] = nil
end
bind(Players.PlayerRemoving, removeESP)

bind(RunService.RenderStepped, function()
    local cam = workspace.CurrentCamera
    for _, p in ipairs(Players:GetPlayers()) do
        if p == Player then continue end
        local e = esp[p]
        if not e then
            e = {box = new("Frame", {BackgroundTransparency = 1, Visible = false, ZIndex = 10}, espFolder),
                name = espText(C.text), dist = espText(C.accent2), tracer = line(), bones = {},
                glow = new("Highlight", {Enabled = false, FillTransparency = 0.6}, espFolder)}
            e.stroke = new("UIStroke", {Color = C.accent}, e.box)
            for i = 1, #bones do e.bones[i] = line() end
            esp[p] = e
        end
        local char = p.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        e.glow.Adornee = char
        e.glow.FillColor = C.accent
        e.glow.Enabled = glow.enabled and root ~= nil
        local pos, on
        if root then pos, on = cam:WorldToScreenPoint(root.Position) end
        e.box.Visible = on and boxF.enabled or false
        e.name.Visible = on and nameF.enabled or false
        e.dist.Visible = on and distF.enabled or false
        e.tracer.Visible = false
        for _, l in ipairs(e.bones) do l.Visible = false end
        if not on then continue end
        local top = cam:WorldToScreenPoint(root.Position + Vector3.new(0, 2.5, 0))
        local bottom = cam:WorldToScreenPoint(root.Position - Vector3.new(0, 3, 0))
        local h = math.abs(bottom.Y - top.Y)
        e.box.Position = UDim2.fromOffset(pos.X - h * 0.3, top.Y)
        e.box.Size = UDim2.fromOffset(h * 0.6, h)
        e.name.Position = UDim2.fromOffset(pos.X - 60, top.Y - 16)
        e.name.Text = p.Name
        e.dist.Position = UDim2.fromOffset(pos.X - 60, bottom.Y + 2)
        e.dist.Text = string.format("%.0f stud", (root.Position - cam.CFrame.Position).Magnitude)
        if tracerF.enabled then
            draw(e.tracer, Vector2.new(cam.ViewportSize.X / 2, cam.ViewportSize.Y - 60), Vector2.new(pos.X, pos.Y))
        end
        if skelF.enabled then
            for i, pair in ipairs(bones) do
                local a, b = char:FindFirstChild(pair[1]), char:FindFirstChild(pair[2])
                if a and b then
                    local p1, on1 = cam:WorldToScreenPoint(a.Position)
                    local p2, on2 = cam:WorldToScreenPoint(b.Position)
                    if on1 and on2 then
                        draw(e.bones[i], Vector2.new(p1.X, p1.Y), Vector2.new(p2.X, p2.Y))
                    end
                end
            end
        end
    end
end)

-- ========== LAINNYA ==========
local heal = addFeature("LAINNYA", "Auto Heal", "HP diisi penuh terus.", function() end)
bind(RunService.Heartbeat, function()
    local hum = humanoid()
    if heal.enabled and hum and hum.Health > 0 and hum.Health < hum.MaxHealth then
        hum.Health = hum.MaxHealth
    end
end)

local antiFall = addFeature("LAINNYA", "Anti Fall", "Mengerem sebelum mendarat.", function() end)
bind(RunService.Heartbeat, function()
    local root = rootPart()
    if not (antiFall.enabled and root) then return end
    local v = root.AssemblyLinearVelocity
    if v.Y > -50 then return end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {Player.Character}
    params.RespectCanCollide = true
    if workspace:Raycast(root.Position, Vector3.new(0, v.Y * 0.15 - 5, 0), params) then
        root.AssemblyLinearVelocity = Vector3.new(v.X, -5, v.Z)
    end
end)

local safePos
local antiVoid = addFeature("LAINNYA", "Anti Void", "Kembali ke pijakan terakhir.", function() end)
bind(RunService.Heartbeat, function()
    local hum, root = humanoid(), rootPart()
    if not (antiVoid.enabled and hum and root) then return end
    if hum.FloorMaterial ~= Enum.Material.Air then safePos = root.CFrame
    elseif safePos and root.Position.Y < safePos.Position.Y - 150 and not fly.enabled then
        root.AssemblyLinearVelocity = Vector3.zero
        root.CFrame = safePos + Vector3.new(0, 4, 0)
    end
end)
bind(Player.CharacterAdded, function() safePos = nil end)

local afk = addFeature("LAINNYA", "Anti AFK", "Tidak dikeluarkan saat diam.", function() end)
bind(Player.Idled, function()
    if not afk.enabled then return end
    local vu = game:GetService("VirtualUser")
    vu:CaptureController()
    vu:ClickButton2(Vector2.new())
end)

local fpsHud = label(Gui, "", 11, C.text, {
    Size = UDim2.fromOffset(140, 22), Position = UDim2.new(0.5, -70, 0, 4),
    BackgroundColor3 = C.bg, BackgroundTransparency = 0.3, Visible = false,
    TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 20,
})
round(fpsHud)
addFeature("LAINNYA", "Info FPS & Ping", "Tampilkan FPS dan ping.", function(on)
    fpsHud.Visible = on
end)
local frames, since = 0, os.clock()
bind(RunService.RenderStepped, function()
    frames = frames + 1
    local passed = os.clock() - since
    if passed < 1 then return end
    if fpsHud.Visible then
        fpsHud.Text = string.format("FPS %d | %d ms",
            math.floor(frames / passed + 0.5),
            math.floor(Player:GetNetworkPing() * 1000))
    end
    frames, since = 0, os.clock()
end)

local server = addFeature("LAINNYA", "Server", "Masuk ulang ke game.", nil)
server.button("REJOIN", function()
    game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, game.JobId, Player)
end)

local panic = addFeature("LAINNYA", "Matikan Semua", "Nonaktifkan semua fitur.", nil)
panic.button("MATIKAN SEMUA FITUR", function(b)
    for _, f in ipairs(features) do
        if f.set then pcall(f.set, false) end
    end
    flash(b, "SUDAH MATI ✓")
end)

-- ========== THEME PANEL ==========
local ThemePanel = new("Frame", {
    Size = UDim2.fromOffset(180, 180), Position = UDim2.new(1, -188, 0, 44),
    BackgroundColor3 = C.side, BackgroundTransparency = 0.05,
    BorderSizePixel = 0, Visible = false, ZIndex = 50,
}, Main)
round(ThemePanel, 12)
new("UIStroke", {Color = C.accent, Thickness = 1.2, Transparency = 0.5}, ThemePanel)
local panelScale = new("UIScale", {}, ThemePanel)

local themeList = new("Frame", {
    Size = UDim2.new(1, -12, 1, -12), Position = UDim2.fromOffset(6, 6),
    BackgroundTransparency = 1, ZIndex = 51,
}, ThemePanel)
new("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}, themeList)

local themeButtons, busy = {}, false
local KEYS = {"bg", "side", "card", "accent", "accent2", "text", "dim"}

local function refreshTheme(oldC)
    oldC = oldC or C
    for _, o in ipairs(Gui:GetDescendants()) do
        local props = o:IsA("UIStroke") and {"Color"}
            or o:IsA("GuiObject") and {"BackgroundColor3"} or {}
        if o:IsA("TextLabel") or o:IsA("TextButton") then table.insert(props, "TextColor3") end
        for _, prop in ipairs(props) do
            for _, k in ipairs(KEYS) do
                if o[prop]:ToHex() == oldC[k]:ToHex() then
                    tween(o, {[prop] = C[k]}, 0.35)
                    break
                end
            end
        end
        if o:IsA("UIGradient") and o.Parent:IsA("UIStroke") then
            o.Enabled = C.rim
            o.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)),
                ColorSequenceKeypoint.new(0.5, C.accent),
                ColorSequenceKeypoint.new(1, C.accent2),
            })
            o.Parent.Color = C.rim and Color3.new(1, 1, 1) or C.accent2
            o.Parent.Thickness = C.rim and 1.6 or 3
        end
    end
    for _, panel in ipairs({Left, Mid, Right}) do
        tween(panel, {BackgroundTransparency = C.glass}, 0.35)
    end
    for name, b in pairs(themeButtons) do
        tween(b, {BackgroundColor3 = name == currentTheme and C.accent or C.card}, 0.35)
    end
    spawnBlobs()
end

for i, name in ipairs({"Liquid Glass", "Midnight Navy", "Neon Dark", "Aurora", "Sunset", "Brutalism"}) do
    local b = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 24), BackgroundColor3 = C.card,
        Text = name, TextColor3 = C.text, TextSize = 10,
        Font = Enum.Font.GothamBold, LayoutOrder = i, ZIndex = 52,
        AutoButtonColor = false, Active = true,
    }, themeList)
    round(b, 7)
    themeButtons[name] = b
    addClick(b, function()
        if busy or name == currentTheme then return end
        busy = true
        local oldC = table.clone(C)
        applyTheme(name)
        refreshTheme(oldC)
        task.delay(0.4, function() busy = false end)
    end)
end

ThemeBtn.Activated:Connect(function()
    ThemePanel.Visible = not ThemePanel.Visible
    if ThemePanel.Visible then
        panelScale.Scale = 0.6
        tween(panelScale, {Scale = 1}, 0.3)
    end
end)

-- ========== MINIMIZE / DRAG ==========
local Bubble = new("TextButton", {
    Size = UDim2.fromOffset(46, 46), BackgroundColor3 = C.bg,
    Text = "👑", TextColor3 = C.accent, TextSize = 22,
    Font = Enum.Font.GothamBold, Visible = false, AutoButtonColor = false, ZIndex = 40,
}, Gui)
new("UICorner", {CornerRadius = UDim.new(1, 0)}, Bubble)
new("UIStroke", {Color = C.accent, Thickness = 2}, Bubble)
addClick(Bubble)

local FILE = "yann_tools_layout.json"
Bubble.Position = UDim2.new(0, 12, 0.35, 0)

local function pack(u) return {u.X.Scale, u.X.Offset, u.Y.Scale, u.Y.Offset} end
pcall(function()
    local data = Http:JSONDecode(readfile(FILE))
    if data.main then Main.Position = UDim2.new(table.unpack(data.main)) end
    if data.bubble then Bubble.Position = UDim2.new(table.unpack(data.bubble)) end
end)
local function saveLayout()
    pcall(function()
        writefile(FILE, Http:JSONEncode({
            main = pack(Main.Position), bubble = pack(Bubble.Position),
        }))
    end)
end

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
            if moved then saveLayout()
            elseif onTap then onTap() end
        end
    end)
end

local animating = false
MinBtn.Activated:Connect(function()
    if animating then return end
    animating = true
    ThemePanel.Visible = false
    TweenService:Create(Scale, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Scale = 0}):Play()
    task.wait(0.3)
    Main.Visible, Bubble.Visible = false, true
    animating = false
end)

draggable(Header, Main)
draggable(Bubble, Bubble, function()
    Bubble.Visible, Main.Visible = false, true
    TweenService:Create(Scale, TweenInfo.new(0.4, Enum.EasingStyle.Back), {Scale = 1}):Play()
end)

CloseBtn.Activated:Connect(function() Gui:Destroy() end)

Gui.Destroying:Connect(function()
    stopEmote()
    for _, f in ipairs(features) do
        if f.set then pcall(f.set, false) end
    end
    for _, c in ipairs(connections) do
        if c.Disconnect then pcall(c.Disconnect, c) end
    end
end)

-- ========== RIM + SHIMMER ==========
local rims = {}
for _, obj in ipairs({Main, Bubble}) do
    local s = obj:FindFirstChildOfClass("UIStroke")
    if s then
        s.Color, s.Transparency, s.Thickness = Color3.new(1, 1, 1), 0, 1.8
        table.insert(rims, new("UIGradient", {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                ColorSequenceKeypoint.new(0.5, C.accent),
                ColorSequenceKeypoint.new(1, C.accent2),
            }),
        }, s))
    end
end
bind(RunService.RenderStepped, function(dt)
    for _, g in ipairs(rims) do g.Rotation = (g.Rotation + dt * 25) % 360 end
end)

local Shine = new("Frame", {
    Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1),
    BackgroundTransparency = 0.92, BorderSizePixel = 0, ZIndex = 2,
}, Main)
round(Shine, 20)
local sweep = new("UIGradient", {
    Rotation = 25, Offset = Vector2.new(-1, 0),
    Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.35, 1),
        NumberSequenceKeypoint.new(0.5, 0.85), NumberSequenceKeypoint.new(0.65, 1),
        NumberSequenceKeypoint.new(1, 1),
    }),
}, Shine)
TweenService:Create(sweep,
    TweenInfo.new(6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, false, 2),
    {Offset = Vector2.new(1, 0)}):Play()

spawnBlobs()
refreshTheme()
Scale.Scale = 0
tween(Scale, {Scale = 1}, 0.7)
selectCategory("COMBAT")
selectFeature(features[1])
print("YANN TOOLS v7.0 LOADED | Theme: " .. currentTheme)
