local Twill = {}
Twill.__index = Twill
Twill.License = [[MIT License

Copyright (c) 2026 Avafe

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
]]

local tokens = {
    ["spacing"] = 4,
    ["spacing-px"] = 1,
    ["radius-none"] = 0,
    ["radius-xs"] = 2,
    ["radius-sm"] = 4,
    ["radius-md"] = 6,
    ["radius-lg"] = 8,
    ["radius-xl"] = 12,
    ["radius-2xl"] = 16,
    ["radius-3xl"] = 24,
    ["radius-4xl"] = 32,
    ["radius-full"] = 10000,
    ["container-3xs"] = 256,
    ["container-2xs"] = 288,
    ["container-xs"] = 320,
    ["container-sm"] = 384,
    ["container-md"] = 448,
    ["container-lg"] = 512,
    ["container-xl"] = 576,
    ["container-2xl"] = 672,
    ["container-3xl"] = 768,
    ["container-4xl"] = 896,
    ["container-5xl"] = 1024,
    ["container-6xl"] = 1152,
    ["container-7xl"] = 1280,
    ["text-xs"] = 12,
    ["text-sm"] = 14,
    ["text-base"] = 16,
    ["text-lg"] = 18,
    ["text-xl"] = 20,
    ["text-2xl"] = 24,
    ["text-3xl"] = 30,
    ["text-4xl"] = 36,
    ["text-5xl"] = 48,
    ["text-6xl"] = 60,
    ["text-7xl"] = 72,
    ["text-8xl"] = 96,
    ["text-9xl"] = 128,
    ["scale"] = 1 / 100,
    ["scale-none"] = 1,
    ["aspect"] = 1,
    ["aspect-video"] = 16 / 9,
    ["aspect-square"] = 1,
    ["opacity"] = 1 / 100,
    ["order"] = 1,
    ["order-first"] = -9999,
    ["order-last"] = 9999,
    ["border"] = 1,
    ["border-default"] = 1,
    ["rotate"] = 1,
    ["rotate-none"] = 0,
    ["duration"] = 1 / 1000,
    ["duration-default"] = 150 / 1000,
    ["duration-none"] = 0,
    ["ease-linear"] = Enum.EasingStyle.Linear,
    ["ease-linear--direction"] = Enum.EasingDirection.InOut,
    ["ease-in"] = Enum.EasingStyle.Sine,
    ["ease-in--direction"] = Enum.EasingDirection.In,
    ["ease-out"] = Enum.EasingStyle.Cubic,
    ["ease-out--direction"] = Enum.EasingDirection.Out,
    ["ease-in-out"] = Enum.EasingStyle.Sine,
    ["ease-in-out--direction"] = Enum.EasingDirection.InOut,
    ["ease-default"] = Enum.EasingStyle.Sine,
    ["ease-default--direction"] = Enum.EasingDirection.InOut,
    ["delay"] = 1 / 1000,
    ["align-top"] = Enum.TextYAlignment.Top,
    ["align-middle"] = Enum.TextYAlignment.Center,
    ["align-bottom"] = Enum.TextYAlignment.Bottom,
    ["automatic-size-none"] = Enum.AutomaticSize.None,
    ["automatic-size-x"] = Enum.AutomaticSize.X,
    ["automatic-size-y"] = Enum.AutomaticSize.Y,
    ["automatic-size-xy"] = Enum.AutomaticSize.XY,
    ["horizontal-alignment-normal"] = Enum.HorizontalAlignment.Left,
    ["horizontal-alignment-start"] = Enum.HorizontalAlignment.Left,
    ["horizontal-alignment-center"] = Enum.HorizontalAlignment.Center,
    ["horizontal-alignment-end"] = Enum.HorizontalAlignment.Right,
    ["vertical-alignment-normal"] = Enum.VerticalAlignment.Top,
    ["vertical-alignment-start"] = Enum.VerticalAlignment.Top,
    ["vertical-alignment-center"] = Enum.VerticalAlignment.Center,
    ["vertical-alignment-end"] = Enum.VerticalAlignment.Bottom,
    ["fill-direction-default"] = Enum.FillDirection.Horizontal,
    ["fill-direction-row"] = Enum.FillDirection.Horizontal,
    ["fill-direction-col"] = Enum.FillDirection.Vertical,
    ["text-align-left"] = Enum.TextXAlignment.Left,
    ["text-align-center"] = Enum.TextXAlignment.Center,
    ["text-align-right"] = Enum.TextXAlignment.Right,
    ["text-align-start"] = Enum.TextXAlignment.Left,
    ["text-align-end"] = Enum.TextXAlignment.Right,
    ["text-truncate-default"] = Enum.TextTruncate.AtEnd,
    ["text-truncate-ellipsis"] = Enum.TextTruncate.AtEnd,
    ["text-truncate-clip"] = Enum.TextTruncate.None,
    ["text-wrapped-wrap"] = true,
    ["text-wrapped-nowrap"] = false,
    ["whitespace-nowrap"] = false,
    ["whitespace-normal"] = true,
    ["overflow-hidden"] = true,
    ["overflow-clip"] = true,
    ["overflow-visible"] = false,
    ["object-cover"] = Enum.ScaleType.Crop,
    ["object-contain"] = Enum.ScaleType.Fit,
    ["object-fill"] = Enum.ScaleType.Stretch,
    ["z"] = 1,
    ["font-sans"] = Enum.Font.Figtree,
    ["font-serif"] = Enum.Font.Lora,
    ["font-mono"] = Enum.Font.Mono,
    ["font-pixel"] = Enum.Font.PressStart2P,
    ["fraction-full"] = 1,
}

local palette = {
    slate = "f8fafc f1f5f9 e2e8f0 cad5e2 90a1b9 62748e 45556c 314158 1d293d 0f172b 020618",
    gray = "f9fafb f3f4f6 e5e7eb d1d5dc 99a1af 6a7282 4a5565 364153 1e2939 101828 030712",
    zinc = "fafafa f4f4f5 e4e4e7 d4d4d8 9f9fa9 71717b 52525c 3f3f46 27272a 18181b 09090b",
    neutral = "fafafa f5f5f5 e5e5e5 d4d4d4 a1a1a1 737373 525252 404040 262626 171717 0a0a0a",
    stone = "fafaf9 f5f5f4 e7e5e4 d6d3d1 a6a09b 79716b 57534d 44403b 292524 1c1917 0c0a09",
    mauve = "fafafa f3f1f3 e7e4e7 d7d0d7 a89ea9 79697b 594c5b 463947 2a212c 1d161e 0c090c",
    olive = "fbfbf9 f4f4f0 e8e8e3 d8d8d0 abab9c 7c7c67 5b5b4b 474739 2b2b22 1d1d16 0c0c09",
    mist = "f9fbfb f1f3f3 e3e7e8 d0d6d8 9ca8ab 67787c 4b585b 394447 22292b 161b1d 090b0c",
    taupe = "fbfaf9 f3f1f1 e8e4e3 d8d2d0 aba09c 7c6d67 5b4f4b 473c39 2b2422 1d1816 0c0a09",
    red = "fef2f2 ffe2e2 ffc9c9 ffa2a2 ff6467 fb2c36 e7000b c10007 9f0712 82181a 460809",
    orange = "fff7ed ffedd4 ffd6a8 ffb86a ff8904 ff6900 f54900 ca3500 9f2d00 7e2a0c 441306",
    amber = "fffbeb fef3c6 fee685 ffd230 ffb900 fe9a00 e17100 bb4d00 973c00 7b3306 461901",
    yellow = "fefce8 fef9c2 fff085 ffdf20 fdc700 f0b100 d08700 a65f00 894b00 733e0a 432004",
    lime = "f7fee7 ecfcca d8f999 bbf451 9ae600 7ccf00 5ea500 497d00 3c6300 35530e 192e03",
    green = "f0fdf4 dcfce7 b9f8cf 7bf1a8 05df72 00c950 00a63e 008236 016630 0d542b 032e15",
    emerald = "ecfdf5 d0fae5 a4f4cf 5ee9b5 00d492 00bc7d 009966 007a55 006045 004f3b 002c22",
    teal = "f0fdfa cbfbf1 96f7e4 46ecd5 00d5be 00bba7 009689 00786f 005f5a 0b4f4a 022f2e",
    cyan = "ecfeff cefafe a2f4fd 53eafd 00d3f3 00b8db 0092b8 007595 005f78 104e64 053345",
    sky = "f0f9ff dff2fe b8e6fe 74d4ff 00bcff 00a6f4 0084d1 0069a8 00598a 024a70 052f4a",
    blue = "eff6ff dbeafe bedbff 8ec5ff 51a2ff 2b7fff 155dfc 1447e6 193cb8 1c398e 162456",
    indigo = "eef2ff e0e7ff c6d2ff a3b3ff 7c86ff 615fff 4f39f6 432dd7 372aac 312c85 1e1a4d",
    violet = "f5f3ff ede9fe ddd6ff c4b4ff a684ff 8e51ff 7f22fe 7008e7 5d0ec0 4d179a 2f0d68",
    purple = "faf5ff f3e8ff e9d4ff dab2ff c27aff ad46ff 9810fa 8200db 6e11b0 59168b 3c0366",
    fuchsia = "fdf4ff fae8ff f6cfff f4a8ff ed6aff e12afb c800de a800b7 8a0194 721378 4b004f",
    pink = "fdf2f8 fce7f3 fccee8 fda5d5 fb64b6 f6339a e60076 c6005c a3004c 861043 510424",
    rose = "fff1f2 ffe4e6 ffccd3 ffa1ad ff637e ff2056 ec003f c70036 a50036 8b0836 4d0218",
}

local shades = {50,100,200,300,400,500,600,700,800,900,950}
for family, values in pairs(palette) do
    local index = 1
    for hex in string.gmatch(values, "%x+") do
        local r,g,b = hex:match("(%x%x)(%x%x)(%x%x)")
        tokens["color-"..family.."-"..shades[index]] = Color3.fromRGB(tonumber(r,16),tonumber(g,16),tonumber(b,16))
        index = index + 1
    end
end
tokens["color-black"] = Color3.fromRGB(0,0,0)
tokens["color-white"] = Color3.fromRGB(255,255,255)

local utility = {}
local function bind(prefixes, namespace, paths, conversion, rank)
    for prefix in prefixes:gmatch("%S+") do
        utility[prefix] = utility[prefix] or {}
        table.insert(utility[prefix], {namespace, paths, conversion, rank})
    end
end

bind("text", "text", "TextSize")
bind("text", "color", "TextColor3")
bind("text", "text-align", "TextXAlignment")
bind("text", "text-wrapped", "TextWrapped")
bind("whitespace", "whitespace", "TextWrapped")
bind("text truncate", "text-truncate", "TextTruncate")
bind("align", "align", "TextYAlignment")
bind("font", "font", "Font")
bind("bg", "color", "BackgroundColor3")
bind("object bg", "object", "ScaleType")
bind("stroke fill", "color", "ImageColor3")
bind("scrollbar-thumb", "color", "ScrollBarImageColor3")
bind("opacity", "opacity", "BackgroundTransparency", "transparency", 2)
bind("text-opacity", "opacity", "TextTransparency", "transparency")
bind("image-opacity", "opacity", "ImageTransparency", "transparency")
bind("border", "border", "UIStroke.Thickness")
bind("border", "color", "UIStroke.Color")
bind("rounded", "radius", "UICorner.CornerRadius", "udim")
bind("p", "spacing", "UIPadding.PaddingTop UIPadding.PaddingBottom UIPadding.PaddingLeft UIPadding.PaddingRight", "udim")
bind("px", "spacing", "UIPadding.PaddingLeft UIPadding.PaddingRight", "udim", 2)
bind("py", "spacing", "UIPadding.PaddingTop UIPadding.PaddingBottom", "udim", 2)
bind("pt pbs", "spacing", "UIPadding.PaddingTop", "udim", 3)
bind("pb pbe", "spacing", "UIPadding.PaddingBottom", "udim", 3)
bind("pl ps", "spacing", "UIPadding.PaddingLeft", "udim", 3)
bind("pr pe", "spacing", "UIPadding.PaddingRight", "udim", 3)
bind("size", "spacing", "SizeX SizeY", "dim")
bind("w inline", "spacing", "SizeX", "dim", 2)
bind("h block", "spacing", "SizeY", "dim", 2)
bind("min-w min-inline", "spacing", "UISizeConstraint.MinSizeX", "width")
bind("min-h min-block", "spacing", "UISizeConstraint.MinSizeY")
bind("max-w max-inline", "spacing", "UISizeConstraint.MaxSizeX", "width")
bind("max-h max-block", "spacing", "UISizeConstraint.MaxSizeY")
bind("aspect", "aspect", "UIAspectRatioConstraint.AspectRatio")
bind("auto", "automatic-size", "AutomaticSize")
bind("inset translate", "spacing", "PositionX PositionY", "dim")
bind("left inset-x inset-s translate-x", "spacing", "PositionX", "dim", 2)
bind("top inset-y inset-bs translate-y", "spacing", "PositionY", "dim", 2)
bind("scale", "scale", "UIScale.Scale")
bind("rotate", "rotate", "Rotation")
bind("order", "order", "LayoutOrder")
bind("z", "z", "ZIndex")
bind("overflow", "overflow", "ClipsDescendants")
bind("gap", "spacing", "Layout.GapX Layout.GapY", "udim")
bind("gap-x", "spacing", "Layout.GapX", "udim", 2)
bind("gap-y", "spacing", "Layout.GapY", "udim", 2)
bind("flex", "fill-direction", "UIListLayout.FillDirection")
bind("grid grid-flow", "fill-direction", "UIGridLayout.FillDirection")
bind("grid-cols grid-rows", "max-cells", "UIGridLayout.FillDirectionMaxCells")
bind("justify place-content", "horizontal-alignment", "Layout.HorizontalAlignment")
bind("content items place-items", "vertical-alignment", "Layout.VerticalAlignment")
bind("transition duration", "duration", "Transition.Time")
bind("delay", "delay", "Transition.DelayTime")
bind("ease", "ease", "Transition.EasingStyle")
tokens["max-cells"] = 1

local function valueFor(theme, prefix, key, spec)
    local namespace, conversion = spec[1], spec[3]
    local value = theme[namespace.."-"..key]
    if value == nil and theme[namespace] and (key:match("^%d+$") or key:match("^%d+%.%d+$")) then
        value = theme[namespace] * tonumber(key)
    end
    if value == nil and (conversion == "width" or prefix == "w" or prefix == "inline") then
        value = theme["container-"..key]
    end
    if conversion == "dim" and value == nil then
        local ratio = theme["fraction-"..key]
        local a,b = key:match("^(%d+)/(%d+)$")
        if a and tonumber(b) > 0 then ratio = tonumber(a)/tonumber(b) end
        if ratio then return UDim.new(ratio,0) end
    end
    if value == nil then return nil end
    if conversion == "udim" or conversion == "dim" then return UDim.new(0,value) end
    if conversion == "transparency" then return math.clamp(value,0,1) end
    return value
end

local stateRank = {hover=10, active=20, disabled=30}
local function compile(theme, tag)
    local parts = string.split(tag, ":")
    local name, important = string.gsub(table.remove(parts), "!$", "")
    local rule = {rank=important*100, props={}, states={}}
    for _,variant in ipairs(parts) do
        if stateRank[variant] then
            rule.states[variant] = true
            rule.rank = rule.rank + stateRank[variant]
        elseif variant == "*" or variant == "**" then
            rule.scope = variant
        else
            return nil
        end
    end
    local props = rule.props
    if name == "hidden" or name == "visible" then
        props.Visible = name == "visible"
        return rule
    elseif name == "bg-transparent" then
        props.BackgroundTransparency = 1
        return rule
    end
    local prefix = name
    while prefix do
        if utility[prefix] then
            local key = name == prefix and "default" or name:sub(#prefix+2)
            for _,spec in ipairs(utility[prefix]) do
                local value = valueFor(theme,prefix,key,spec)
                if value ~= nil then
                    rule.rank = rule.rank + (spec[4] or 0) + (key == "default" and 0 or 1)
                    for path in spec[2]:gmatch("%S+") do props[path] = value end
                    if props.BackgroundColor3 then
                        props.BackgroundTransparency = 0
                    elseif prefix == "place-content" then
                        props["Layout.VerticalAlignment"] = theme["vertical-alignment-"..key]
                    elseif prefix == "ease" then
                        props["Transition.EasingDirection"] = theme["ease-"..key.."--direction"]
                    elseif prefix == "grid-cols" or prefix == "grid-rows" then
                        props["UIGridLayout.FillDirection"] = theme[prefix == "grid-cols" and "fill-direction-row" or "fill-direction-col"]
                        rule.rank = rule.rank + 1
                    end
                    return rule
                end
            end
        end
        prefix = prefix:match("^(.+)%-[^%-]*$")
    end
    return nil
end

local function combine(props, original, name, vector)
    local x,y = props[name.."X"],props[name.."Y"]
    if not (x or y) then return end
    x,y = x or original.X,y or original.Y
    if vector then
        props[name] = Vector2.new(x,y)
    else
        props[name] = UDim2.new(x.Scale,x.Offset,y.Scale,y.Offset)
    end
    props[name.."X"],props[name.."Y"] = nil,nil
end

local function formatTargets(object, fields, interactive)
    local kind = object.ClassName
    local text = kind:sub(1,4) == "Text"
    local image = kind:sub(1,5) == "Image"
    local direct = {}
    local groups = {self=direct}
    local timing = {}
    for path,value in pairs(fields) do
        local group,property = path:match("^([^.]+)%.(.+)$")
        if group == "Transition" then
            timing[property] = value
        elseif group then
            groups[group] = groups[group] or {}
            groups[group][property] = value
        elseif (path:sub(1,4) == "Text" or path == "Font") and not text then
        elseif (path:sub(1,5) == "Image" or path == "ScaleType") and not image then
        elseif path == "ScrollBarImageColor3" and kind ~= "ScrollingFrame" then
        elseif path == "AutomaticSize" and kind == "ScrollingFrame" then
            direct.AutomaticCanvasSize = value
        else
            direct[path] = value
        end
    end
    if groups.UIStroke then groups.UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border end
    if interactive then
        if kind == "TextButton" or kind == "ImageButton" then
            direct.AutoButtonColor = false
        else
            direct.Active = true
        end
    end
    if groups.Layout then
        local layout = groups.Layout
        groups.Layout = nil
        local grid = groups.UIGridLayout or (not groups.UIListLayout and object:FindFirstChildOfClass("UIGridLayout"))
        local key = grid and "UIGridLayout" or "UIListLayout"
        groups[key] = groups[key] or {}
        local target = groups[key]
        target.HorizontalAlignment = layout.HorizontalAlignment
        target.VerticalAlignment = layout.VerticalAlignment
        if grid then
            target.CellPaddingX,target.CellPaddingY = layout.GapX,layout.GapY
        else
            local existing = object:FindFirstChildOfClass(key)
            local direction = target.FillDirection or (existing and existing.FillDirection)
            if direction == Enum.FillDirection.Horizontal then
                target.Padding = layout.GapX or layout.GapY
            else
                target.Padding = layout.GapY or layout.GapX
            end
        end
    end
    return groups,timing
end

local function stop(target)
    if target.tween then
        target.tween:Cancel()
        target.tween = nil
    end
end

local function release(target)
    stop(target)
    if target.owned then
        target.object:Destroy()
    else
        for key,value in pairs(target.saved) do target.object[key] = value end
    end
end

local function patch(target, props, timing)
    local object,saved = target.object,target.saved
    stop(target)
    for _,key in ipairs({"Position","Size","MinSize","MaxSize","CellPadding"}) do
        if props[key.."X"] or props[key.."Y"] then
            combine(props,saved[key] or object[key],key,key == "MinSize" or key == "MaxSize")
        end
    end
    local goals = {}
    for key,value in pairs(props) do
        if saved[key] == nil then saved[key] = object[key] end
        if value ~= object[key] then goals[key] = value end
    end
    for key,value in pairs(saved) do
        if props[key] == nil then
            goals[key] = value
            if not timing or not timing.Time or timing.Time <= 0 then saved[key] = nil end
        end
    end
    if timing and timing.Time and timing.Time > 0 then
        for key,value in pairs(goals) do
            local kind = typeof(value)
            if kind ~= "number" and kind ~= "Color3" and kind ~= "UDim2" and kind ~= "UDim" then
                object[key] = value
                goals[key] = nil
            end
        end
        if next(goals) then
            local info = TweenInfo.new(timing.Time,timing.EasingStyle or Enum.EasingStyle.Sine,
                timing.EasingDirection or Enum.EasingDirection.InOut,0,false,timing.DelayTime or 0)
            target.tween = game:GetService("TweenService"):Create(object,info,goals)
            target.tween:Play()
        end
    else
        for key,value in pairs(goals) do object[key] = value end
    end
end

local function render(node, animate)
    local fields,ranks = {},{}
    for _,rule in ipairs(node.rules) do
        local states = rule.states
        if (not states.disabled or node.disabled)
            and (not states.hover or node.hover and not node.disabled)
            and (not states.active or node.active and not node.disabled) then
            for path,value in pairs(rule.props) do
                if not ranks[path] or ranks[path] <= rule.rank then
                    fields[path],ranks[path] = value,rule.rank
                end
            end
        end
    end
    local groups,timing = formatTargets(node.object,fields,node.input ~= nil)
    for class,target in pairs(node.targets) do
        if not groups[class] then
            release(target)
            node.targets[class] = nil
        end
    end
    for class,props in pairs(groups) do
        local target = node.targets[class]
        if not target then
            local existing = class == "self" and node.object or node.object:FindFirstChildOfClass(class)
            target = {object=existing or Instance.new(class),owned=not existing,saved={}}
            if target.owned then target.object.Parent = node.object end
            node.targets[class] = target
        end
        patch(target,props,animate and timing or nil)
    end
end

local function disconnect(signals)
    for _,connection in ipairs(signals) do connection:Disconnect() end
end

local function setInput(node, enabled)
    if node.input and not enabled then
        disconnect(node.input)
        node.input = nil
        node.hover,node.active = false,false
    elseif enabled and not node.input then
        local object = node.object
        local function change(hover,active)
            if not node.input or node.disabled then return end
            node.hover,node.active = hover,active
            render(node,true)
        end
        node.input = {
            object.MouseEnter:Connect(function() change(true,false) end),
            object.MouseLeave:Connect(function() change(false,false) end),
            object.MouseButton1Down:Connect(function() change(true,true) end),
            object.MouseButton1Up:Connect(function() change(node.hover,false) end),
        }
    end
end

local gui = {TextButton=true,ImageButton=true,TextLabel=true,ImageLabel=true,
    Frame=true,ScrollingFrame=true,TextBox=true,CanvasGroup=true}

local function refresh(self,node,deep)
    local object = node.object
    local direct,children,descendants = {},{},{}
    if node.parent then
        for _,rule in ipairs(node.parent.descendants) do
            table.insert(direct,rule)
            table.insert(descendants,rule)
        end
        for _,rule in ipairs(node.parent.children) do table.insert(direct,rule) end
    end
    for _,layer in ipairs(self._layers[object] or {}) do
        for _,rule in ipairs(layer) do
            local scope = rule.scope
            table.insert(scope == "*" and children or scope == "**" and descendants or direct,rule)
        end
    end
    node.children,node.descendants = children,descendants
    if gui[object.ClassName] then
        node.disabled = self._disabled[object]
        node.rules = direct
        local interactive = false
        for _,rule in ipairs(direct) do
            if rule.states.hover or rule.states.active then interactive = true end
        end
        setInput(node,interactive)
        if #direct > 0 or next(node.targets) then render(node,false) end
    end
    if deep then
        for _,child in pairs(node.nodes) do refresh(self,child,true) end
    end
end

local function detach(self,node)
    self._nodes[node.object] = nil
    if node.parent then node.parent.nodes[node.object] = nil end
    disconnect(node.signals)
    setInput(node,false)
    for _,child in pairs(node.nodes) do detach(self,child) end
    for _,target in pairs(node.targets) do release(target) end
end

local function attach(self,object,parent)
    if parent and not gui[object.ClassName] and object.ClassName ~= "Folder" then return end
    assert(not self._nodes[object],"Twill mounts cannot overlap")
    local node = {object=object,parent=parent,nodes={},targets={}}
    self._nodes[object] = node
    if parent then parent.nodes[object] = node end
    refresh(self,node,false)
    node.signals = {
        object.ChildAdded:Connect(function(child)
            if self._nodes[object] == node and child.Parent == object and not node.nodes[child] then
                attach(self,child,node)
            end
        end),
        object.ChildRemoved:Connect(function(child)
            if node.nodes[child] then detach(self,node.nodes[child]) end
        end),
    }
    for _,child in ipairs(object:GetChildren()) do attach(self,child,node) end
    return node
end

function Twill.new(theme)
    local merged = table.clone(tokens)
    for name,value in pairs(theme or {}) do merged[name] = value end
    return setmetatable({
        _tokens=merged,_cache={},_nodes={},_roots={},
        _layers=setmetatable({},{__mode="k"}),
        _disabled=setmetatable({},{__mode="k"}),
    },Twill)
end

function Twill:getTokens()
    return table.clone(self._tokens)
end

function Twill:mount(root)
    assert(not self._destroyed,"Twill has been destroyed")
    for existing in pairs(self._roots) do
        local cursor = existing
        while cursor do
            assert(cursor ~= root,"Twill mounts cannot overlap")
            cursor = cursor.Parent
        end
    end
    local node = attach(self,root,nil)
    self._roots[root] = node
    return function()
        if self._roots[root] == node then
            self._roots[root] = nil
            detach(self,node)
        end
    end
end

function Twill:addTags(object,tags)
    assert(not self._destroyed,"Twill has been destroyed")
    local layer,deep = {},false
    for tag in tags:gmatch("%S+") do
        if self._cache[tag] == nil then
            self._cache[tag] = compile(self._tokens,tag) or false
            if not self._cache[tag] then warn("Unsupported Twill utility "..tag) end
        end
        local rule = self._cache[tag]
        if rule then
            if rule.scope then deep = true end
            table.insert(layer,rule)
        end
    end
    local layers = self._layers[object] or {}
    self._layers[object] = layers
    table.insert(layers,layer)
    local function apply()
        local node = self._nodes[object]
        if node then refresh(self,node,deep) end
    end
    apply()
    return function()
        local index = table.find(layers,layer)
        if index then
            table.remove(layers,index)
            apply()
        end
    end
end

function Twill:setDisabled(object,disabled)
    assert(not self._destroyed,"Twill has been destroyed")
    self._disabled[object] = disabled == true
    local node = self._nodes[object]
    if node and node.rules then
        node.disabled,node.hover,node.active = disabled == true,false,false
        render(node,true)
    end
end

function Twill:destroy()
    if self._destroyed then return end
    self._destroyed = true
    for _,root in pairs(self._roots) do detach(self,root) end
    table.clear(self._roots)
    table.clear(self._layers)
    table.clear(self._disabled)
    table.clear(self._cache)
end

return Twill
