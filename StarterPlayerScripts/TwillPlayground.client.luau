local Twill = require(game:GetService("ReplicatedStorage"):WaitForChild("Twill"))
local ui = Twill.new()
local tokens = ui:getTokens()
local gui = Instance.new("ScreenGui")
gui.Name = "TwillPlayground"
gui.ResetOnSpawn = false
gui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
ui:mount(gui)

local function make(parent, kind, name, x, y, width, height, tags, text)
    local item = Instance.new(kind)
    item.Name = name
    item.Position = UDim2.new(0,x,0,y)
    item.Size = UDim2.new(0,width,0,height)
    if text then
        item.Font = Enum.Font.Figtree
        item.Text = text
    end
    if tags then ui:addTags(item,tags) end
    item.Parent = parent
    return item
end

local backdrop = make(gui,"Frame","Backdrop",0,0,0,0,"bg-zinc-950")
backdrop.Size = UDim2.new(1,0,1,0)
local panel = make(backdrop,"Frame","Playground",0,0,512,536,"bg-zinc-900 border border-zinc-700 rounded-3xl")
panel.AnchorPoint = Vector2.new(0.5,0.5)
panel.Position = UDim2.new(0.5,0,0.5,0)
local scale = Instance.new("UIScale")
scale.Parent = panel
local function fit()
    local size = gui.AbsoluteSize
    if size.X > 0 and size.Y > 0 then
        scale.Scale = math.min(1.2,size.X/536,size.Y/560)
    end
end
gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
fit()

make(panel,"TextLabel","Title",24,16,320,36,"bg-transparent text-white text-2xl text-left","Twill Playground")
local reset = make(panel,"TextButton","Reset",412,16,76,34,"rounded-lg text-base text-zinc-100 bg-zinc-800 hover:bg-zinc-700 active:bg-zinc-600","Reset")
local stage = make(panel,"Frame","Preview",24,66,464,210,"bg-slate-100 rounded-xl overflow-hidden")
local box = make(stage,"TextButton","Box",0,0,144,88,nil,"Hello!")
box.AnchorPoint = Vector2.new(0.5,0.5)
box.Position = UDim2.new(0.5,0,0.5,0)
box.AutoButtonColor = false
box.BackgroundColor3 = tokens["color-white"]
box.TextColor3 = tokens["color-slate-900"]
box.TextSize = 18
box.ClipsDescendants = true

local presets = {
    {"Pulse","w-44 h-24 bg-violet-600 rounded-2xl text-white text-2xl scale-100 hover:bg-violet-700 active:scale-90 transition-150"},
    {"Pill","w-48 h-16 bg-emerald-300 text-emerald-950 text-xl rounded-full hover:bg-emerald-400 transition"},
    {"Outline","w-40 h-20 bg-white text-blue-700 font-mono border-2 border-blue-600 rounded-lg hover:bg-blue-100"},
    {"Tilt","size-28 rotate-12 bg-amber-300 rounded-xl text-amber-950 text-xl hover:rotate-0 transition-200 ease-out"},
}
local buttons = {}
for index,preset in ipairs(presets) do
    local button = make(panel,"TextButton",preset[1],24+(index-1)*118,292,110,36,"bg-zinc-800 text-zinc-200 text-base rounded-lg hover:bg-zinc-700",preset[1])
    button.ZIndex = 2
    buttons[index] = button
end
make(panel,"TextLabel","Classes",24,342,180,24,"bg-transparent text-zinc-200 text-base text-left","Classes")
local editor = make(panel,"Frame","Editor",24,374,464,106,"bg-zinc-950 border border-zinc-700 rounded-xl overflow-hidden")
editor.ZIndex = 2
local input = make(editor,"TextBox","Input",12,10,440,86,"bg-transparent text-violet-200 font-mono text-base text-left align-top text-wrap","")
input.PlaceholderText = "Try bg-blue-600 text-white rounded-xl"
input.PlaceholderColor3 = tokens["color-zinc-400"]
input.ClearTextOnFocus = false
input.MultiLine = true
local status = make(panel,"TextLabel","Feedback",24,488,464,28,"bg-transparent text-zinc-400 text-sm text-left truncate","")
local blur
input.Focused:Connect(function()
    if not blur then blur = ui:addTags(editor,"border-violet-400") end
end)
input.FocusLost:Connect(function()
    if blur then blur() blur = nil end
end)

local limits = {
    w=116,h=52,inline=116,block=52,size=52,
    p=24,px=24,py=24,pl=24,pr=24,pt=24,pb=24,
    opacity=100,["text-opacity"]=100,border=16,rotate=360,scale=200,
    duration=2000,transition=2000,delay=2000,
}
local dimensions = {w=true,h=true,inline=true,block=true,size=true}
local function allowed(tag)
    if #tag > 48 then return false end
    local pieces = string.split(tag,":")
    local name = table.remove(pieces):gsub("!$","")
    for _,state in ipairs(pieces) do
        if state ~= "hover" and state ~= "active" then return false end
    end
    if name == "border" or name == "transition" or name == "bg-transparent" or name == "truncate" then return true end
    local prefix,key = name:match("^([a-z]+)%-(.+)$")
    if not prefix then return false end
    if prefix == "bg" or prefix == "text" or prefix == "border" then
        if tokens["color-"..key] then return true end
    end
    if prefix == "text" then
        if key:sub(1,8) == "opacity-" then
            prefix,key = "text-opacity",key:sub(9)
        else
            return type(tokens[name]) == "number" or tokens["text-align-"..key] ~= nil
                or tokens["text-wrapped-"..key] ~= nil or tokens["text-truncate-"..key] ~= nil
        end
    end
    if prefix == "rounded" then return tokens["radius-"..key] ~= nil end
    if prefix == "font" or prefix == "align" or prefix == "whitespace" then return tokens[name] ~= nil end
    if prefix == "ease" then return tokens[name.."--direction"] ~= nil end
    if dimensions[prefix] then
        if key == "full" or key == "px" then return true end
        local a,b = key:match("^(%d+)/(%d+)$")
        if a then return tonumber(b) > 0 and tonumber(a) <= tonumber(b) end
    end
    local limit = limits[prefix]
    if not limit or not (key:match("^%d+$") or key:match("^%d+%.%d+$")) then return false end
    return tonumber(key) <= limit
end

local previous,removeStyle,selected,unselect
local function update()
    local text = input.Text
    local valid,skipped,first = {},0,nil
    for tag in text:gmatch("%S+") do
        if #valid < 32 and allowed(tag) then
            table.insert(valid,tag)
        else
            skipped += 1
            first = first or tag
        end
    end
    local classes = table.concat(valid," ")
    if previous ~= classes then
        if removeStyle then removeStyle() end
        removeStyle = ui:addTags(box,classes)
        previous = classes
    end
    local match
    for index,preset in ipairs(presets) do
        if skipped == 0 and classes == preset[2] then match = index end
    end
    if selected ~= match then
        if unselect then unselect() unselect = nil end
        if match then unselect = ui:addTags(buttons[match],"bg-violet-600! text-white") end
        selected = match
    end
    status.TextColor3 = tokens[first and "color-amber-300" or "color-zinc-400"]
    if first then
        local word = #first <= 32 and first or "a long class"
        status.Text = "Skipped "..word..(skipped > 1 and " and "..(skipped-1).." more" or "")
    elseif #valid == 0 then
        status.Text = "Type a class or choose a preset."
    elseif classes:find("hover:",1,true) or classes:find("active:",1,true) then
        status.Text = "Hover over the box or press it to try its states."
    else
        status.Text = "Changes appear as you type."
    end
end
local function choose(index)
    input.Text = presets[index][2]
    update()
end
input:GetPropertyChangedSignal("Text"):Connect(update)
for index,button in ipairs(buttons) do
    button.Activated:Connect(function() choose(index) end)
end
reset.Activated:Connect(function() choose(1) end)
choose(1)
