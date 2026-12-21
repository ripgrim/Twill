# Twill

**Utility-first styling for Vortex**

Style native GUI objects with short Luau class strings. Twill bundles the theme, state handling and transitions in a single ModuleScript.

[![Build and release](https://github.com/ripgrim/Twill/actions/workflows/release.yml/badge.svg)](https://github.com/ripgrim/Twill/actions/workflows/release.yml)

| Download | Use it for |
| --- | --- |
| [Twill.vrtx](https://github.com/ripgrim/Twill/releases/latest/download/Twill.vrtx) | Add the module to an existing game |
| [Twill-Playground.vrtx](https://github.com/ripgrim/Twill/releases/latest/download/Twill-Playground.vrtx) | Type classes and watch a live preview |
| [Twill-Demo.vrtx](https://github.com/ripgrim/Twill/releases/latest/download/Twill-Demo.vrtx) | Explore a working color picker |

## Try it

Open `Twill-Playground.vrtx` as a separate project in Vortex Studio and press **Play**. Edit **Classes** to restyle the box on every keystroke. Try changing `bg-violet-600` to `bg-rose-600`, or replace the entire field with this example.

```text
w-48 h-20 bg-sky-600 rounded-full text-white text-xl hover:bg-sky-800 active:scale-90 transition-150
```

Hover over the box and press it to test both states. **Pulse**, **Pill**, **Outline** and **Tilt** replace the field with examples. **Reset** restores Pulse. Clear the field to see the unstyled box.

The [playground script](StarterPlayerScripts/TwillPlayground.client.luau) uses the packaged Twill module. It accepts up to 32 supported classes for color, typography, dimensions, padding, borders, rounding, rotation, scale and transitions, including `hover:` and `active:`. It skips incomplete or unsupported classes and shows the first skipped entry below the editor. Size and scale limits keep the preview contained. Layout and positioning utilities are left out of this example.

Open `Twill-Demo.vrtx` as a separate project in Vortex Studio. Play, choose a swatch, then press **Apply color**. The ring moves to the new selection, the button shows the chosen color, and applying it tints the panel. Hover and press the button to see transitions.

For an existing game, copy the `Twill` ModuleScript from `Twill.vrtx` into ReplicatedStorage, or paste [the module source](ReplicatedStorage/Twill.luau) into a ModuleScript named Twill. Use it from a LocalScript.

```luau
local Twill = require(game:GetService("ReplicatedStorage"):WaitForChild("Twill"))
local ui = Twill.new({["color-primary"] = Color3.fromRGB(39,67,193)})
local root = Instance.new("ScreenGui")
root.Parent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
local unmount = ui:mount(root)

local button = Instance.new("TextButton")
button.Text = "Save outfit"
button.AnchorPoint = Vector2.new(0.5,0.5)
button.Position = UDim2.new(0.5,0,0.5,0)
local remove = ui:addTags(button,"w-40 h-12 bg-primary text-white text-base rounded-xl hover:bg-blue-800 active:scale-95 transition-150")
button.Parent = root
```

## Using styles

- `Twill.new(tokens)` merges flat token overrides with the defaults. Examples include `["color-primary"] = Color3.fromRGB(39,67,193)`, `["spacing"] = 5`, `["radius-card"] = 14`, and `["text-price"] = 20`. Use `ui:getTokens()` to read a copy.
- `ui:mount(root)` styles the root and its GUI descendants, including children added later. Each root should be separate. Invoke the returned `unmount()` before destroying the root. Remounting reapplies any remaining tags.
- `ui:addTags(object, tags)` accepts space-separated tags before or after parenting. The returned `remove()` undoes only that call. Independent calls can stack. Tagging only changes the selected properties, so specify backgrounds and sizes explicitly. Keep references to pending objects until they are parented.
- `ui:setDisabled(button, true)` activates disabled **visuals** and suppresses hover/press styles. Guard the actual Activated callback separately. Use false to reset.
- `ui:destroy()` unmounts everything, restores the saved properties and disconnects the listeners. Existing decorators are reused and restored. The module removes only the decorators it created.

### Reference

| Area | Supported examples |
| --- | --- |
| Palette | `bg-slate-900 bg-transparent text-white fill-rose-400 stroke-black scrollbar-thumb-gray-500` |
| Transparency | `opacity-25 text-opacity-50 image-opacity-75`. Like upstream these specify transparency, so 0 is opaque and 100 is transparent. |
| Text | `text-xs` through `text-9xl`, `text-left text-center text-right align-top align-middle align-bottom text-wrap whitespace-nowrap truncate text-ellipsis truncate-clip` |
| Font | `font-sans font-serif font-mono font-pixel` use Figtree, Lora, Mono, PressStart2P. Custom font tokens take Enum.Font values. |
| Size | `w-full h-12 size-10 w-1/2 inline-md block-10 min-w-sm max-h-52 aspect-video aspect-square auto-xy` |
| Position | `inset-4 inset-x-6 left-2 top-px translate-y-3 rotate-45 z-12 order-first` |
| Padding | `p-4 px-2.5 py-2 pt-px pr-3 pb-1 pl-0 ps-2 pe-4 pbs-1 pbe-1` |
| Layout | `flex flex-col flex-row grid grid-flow-col grid-cols-3 grid-rows-2 gap-3 gap-x-2 gap-y-1 justify-center content-end items-center place-content-center` |
| Shape | `border border-2 border-teal-700 rounded-none rounded-lg rounded-full scale-110` |
| Visibility and imagery | `visible hidden overflow-hidden overflow-visible object-contain object-cover object-fill` |
| Variants | `hover:bg-blue-600 active:bg-blue-800 disabled:text-gray-400 *:rounded-md **:text-white bg-rose-600!` |
| State transitions | `transition duration-200 delay-100 ease-in ease-out ease-in-out ease-linear` |

The default spacing step is 4 pixels. Dimensions compose independently. The tag `w-full` preserves the original height. A more specific padding or size axis wins over a general one. Hover, active and disabled states take precedence over ordinary utility tags. A trailing exclamation mark overrides those states. Equal priorities use the latest assignment.

The palette contains 26 families with shades 50 through 950, plus white and black. Twill is a Vortex port of [Avafe’s Tilly](https://github.com/ImAvafe/tilly/tree/cffceb94b385061cf34852061fc7a71706c55d7d). The original MIT license and attribution are in [LICENSE](LICENSE) and the packaged module.

## Vortex differences

The module applies [Vortex GUI properties](https://create.playvortex.io/reference/classes/frame/) directly. It does not create Roblox StyleSheets or publish CollectionService tags. A [UIListLayout](https://create.playvortex.io/reference/classes/ui-list-layout/) supports a single gap along the flow direction. [UIGridLayout](https://create.playvortex.io/reference/classes/ui-grid-layout/) supports two gaps. Place list and grid layouts in separate containers. Set CellSize directly on the grid when needed. On a ScrollingFrame, auto sizing controls AutomaticCanvasSize.

Hover and active use pointer events and turn Active on for non-buttons. These may intercept input. Native [TweenService](https://create.playvortex.io/reference/classes/tween-service/) animates supported properties on state changes. Supply a resting style for a decorator like `scale-100 hover:scale-110` if it should animate in both directions. Shadows, per-corner radii, line height, font weights, flex wrapping, grow/shrink, pointer blocking and Roblox selector queries have no mapping here. Unknown utilities warn once per instance of Twill. A utility specific to text or images is ignored on incompatible elements.

## Rebuild and verify

Use Node 24 or newer. Run `npm ci` then `npm test`. Use `npm run build` to rebuild all three packages in `dist/` without running tests. The test command also rebuilds them, round-trips their binary contents, compiles the packaged Luau, and runs the module and both examples using simulated GUI events and property values. The playground checks cover typing, skipped classes, focus, presets, hover, press, reset and resizing. This verifies logic and serialization. Visual layout and actual tween timing require Vortex Studio.

## Releases

Pull requests and pushes to `main` build and test the three Vortex files. Download a build from the **Twill** artifact on the workflow run.

To publish a release, push a version tag such as `v0.1.1` from the commit you want to ship. GitHub Actions verifies the checksums and publishes those same files and `SHA256SUMS` to [Releases](https://github.com/ripgrim/Twill/releases).
