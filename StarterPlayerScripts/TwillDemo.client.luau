local Twill = require(game:GetService("ReplicatedStorage"):WaitForChild("Twill"))
local gui = Instance.new("ScreenGui")
gui.ResetOnSpawn = false
gui.Name = "TwillDemo"
gui.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")

local ui = Twill.new({["color-paper"]=Color3.fromRGB(250,250,252)})
ui:mount(gui)
local function make(parent, class, name, tags, text)
    local object = Instance.new(class)
    object.Name = name
    if text then object.Text = text end
    ui:addTags(object,tags)
    object.Parent = parent
    return object
end

local panel = make(gui,"Frame","Outfit","w-74 h-64 bg-paper rounded-3xl p-5 flex-col gap-3")
panel.AnchorPoint = Vector2.new(0.5,0.5)
panel.Position = UDim2.new(0.5,0,0.5,0)
make(panel,"TextLabel","Title","order-1 w-full h-8 bg-transparent text-2xl text-left text-slate-950","Choose a color")
local palette = make(panel,"Frame","Palette","order-2 bg-transparent w-full h-12 flex gap-2 *:rounded-full *:size-11")
local sample = make(panel,"TextLabel","Sample","order-3 bg-transparent text-slate-600 font-mono text-left w-full h-10 text-sm")
local action = make(panel,"TextButton","Apply","order-4 w-full h-12 rounded-xl text-white text-lg scale-100 transition ease-out active:scale-95","Apply color")
local options = {"blue","violet","rose","orange","teal"}
local selection,clearStyle,clearRing
local function selectColor(button,name)
    if clearStyle then clearStyle() clearRing() end
    selection = name
    local tag = "bg-"..name.."-700"
    sample.Text = tag.." rounded-xl"
    action.Text = "Apply color"
    clearStyle = ui:addTags(action,tag.." hover:bg-"..name.."-800 active:bg-"..name.."-900")
    clearRing = ui:addTags(button,"border-2 border-slate-950")
end
for i,name in ipairs(options) do
    local button = make(palette,"TextButton",name,"order-"..i.." bg-"..name.."-600 scale-100 hover:scale-90 transition-100","")
    button.Activated:Connect(function() selectColor(button,name) end)
    if i == 2 then selectColor(button,name) end
end
local clearPanel
action.Activated:Connect(function()
    if clearPanel then clearPanel() end
    clearPanel = ui:addTags(panel,"bg-"..selection.."-100")
    action.Text = "Applied"
end)
