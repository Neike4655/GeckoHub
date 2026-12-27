# Gecko Hub

© 2026 Nvrmorrow. All rights reserved (see `LICENSE`).

Owner: **Nvrmorrow**. Developers: **WermdDevs**, **LTRSD3**.

## Publishing

1. Create the `GeckoHub` repository and upload all these files to the `main` branch.
2. Replace `nome` with your GitHub username in `GeckoHub.lua` (`BaseUrl`) and `Example.lua`.

## Usage

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/nome/GeckoHub/main/GeckoHub.lua"))()
local Window = Library:CreateWindow({ Title = "Gecko Hub", Blurring = true })
local Tab = Window:CreateTab({ Title = "Main" })
Tab:AddButton({ Title = "Hello", Callback = function() print("Hello") end })
```

It also supports the `Window:AddButton({ Tab = Tab, ... })` style.

See `Example.lua` for all available components. Press `LeftControl` to hide or show the window.

## Saved Files

`GeckoHub/settings.json`, `GeckoHub/autosave.json`, and `GeckoHub/configs/*.txt`.

If file system functions are unavailable in the environment, everything remains stored in memory until you exit.
