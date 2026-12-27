--[[ Gecko Hub | Blur
     Copyright (c) 2026 Nvrmorrow. All rights reserved. See LICENSE. ]]

local TweenService = game:GetService("TweenService")
local Lighting = game:GetService("Lighting")

local Blur = {}
Blur.__index = Blur

function Blur.new(size)
	local effect = Instance.new("BlurEffect")
	effect.Name = "GeckoHubBlur"
	effect.Size = 0
	effect.Parent = Lighting
	return setmetatable({ effect = effect, size = size or 12 }, Blur)
end

function Blur:SetEnabled(enabled)
	if self.effect then
		TweenService:Create(self.effect, TweenInfo.new(0.25), { Size = enabled and self.size or 0 }):Play()
	end
end

function Blur:Destroy()
	if self.effect then
		self.effect:Destroy()
		self.effect = nil
	end
end

return Blur
