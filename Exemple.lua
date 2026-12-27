local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/Neike4655/GeckoHub/refs/heads/main/GeckoHub.lua"))()

local Window = Library:CreateWindow({
	Title = "Gecko Hub",
	Size = UDim2.fromOffset(640, 430),
	MinimizeKeybind = Enum.KeyCode.LeftControl,
	Blurring = true,
})

Window:AddTabSection({ Name = "Principal", Order = 1 })
local Main = Window:AddTab({ Title = "Main", Section = "Principal" })

Main:AddSection({ Name = "Exemplos" })
Main:AddButton({ Title = "Botão", Description = "Mostra uma notificação", Callback = function()
	Window:Notify({ Title = "Gecko Hub", Description = "Botão clicado" })
end })
Main:AddToggle({ Title = "Ativar", Description = "Liga ou desliga", Default = false, Callback = print })
Main:AddSlider({ Title = "Volume", Description = "De 0 a 100", MaxValue = 100, Default = 50, Callback = print })
Main:AddInput({ Title = "Texto", Description = "Digite e aperte Enter", Callback = print })
Main:AddDropdown({ Title = "Opções", Description = "Escolha uma", Options = { "A", "B", "C" }, Callback = print })
Main:AddKeybind({ Title = "Tecla", Description = "Clique e pressione uma tecla", Callback = print })
Main:AddParagraph({ Title = "Info", Description = "Feito com Gecko Lib." })
