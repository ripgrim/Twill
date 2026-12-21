# Twill

Utility-first styling for Vortex.

Copy the `Twill` ModuleScript from [Twill.vrtx](https://github.com/ripgrim/Twill/releases/latest/download/Twill.vrtx) into `ReplicatedStorage`.

Add a LocalScript to a TextButton.

```luau
local Twill = require(game:GetService("ReplicatedStorage"):WaitForChild("Twill"))
local ui = Twill.new()
local button = script.Parent

ui:mount(button)
ui:addTags(button, "w-40 h-12 rounded-xl bg-violet-600 text-white hover:bg-violet-700")
```

[Download the playground](https://github.com/ripgrim/Twill/releases/latest/download/Twill-Playground.vrtx)

Based on [Tilly](https://github.com/ImAvafe/tilly) by Avafe. [MIT](LICENSE)
