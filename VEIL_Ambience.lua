-- VEIL v0.7 AMBIENCE

local Lighting = game:GetService("Lighting")

Lighting.ClockTime = 0
Lighting.Brightness = 0.8
Lighting.EnvironmentDiffuseScale = 0.3
Lighting.EnvironmentSpecularScale = 0.2

local color = Lighting:FindFirstChild("VEIL_Color")
if not color then
	color = Instance.new("ColorCorrectionEffect")
	color.Name = "VEIL_Color"
	color.Parent = Lighting
end

color.Brightness = -0.08
color.Contrast = 0.25
color.Saturation = -0.35
color.TintColor = Color3.fromRGB(185, 185, 210)

local blur = Lighting:FindFirstChild("VEIL_Blur")
if not blur then
	blur = Instance.new("BlurEffect")
	blur.Name = "VEIL_Blur"
	blur.Parent = Lighting
end

blur.Size = 2

local atmosphere = Lighting:FindFirstChildOfClass("Atmosphere")

if atmosphere then
	atmosphere.Density = 0.4
	atmosphere.Haze = 2.5
	atmosphere.Glare = 0
	atmosphere.Color = Color3.fromRGB(175, 175, 200)
	atmosphere.Decay = Color3.fromRGB(45, 45, 60)
end

-- Add ambience sound container
local ambience = workspace:FindFirstChild("VEIL_AmbienceSound")

if not ambience then
	ambience = Instance.new("Sound")
	ambience.Name = "VEIL_AmbienceSound"
	ambience.Looped = true
	ambience.Volume = 0.15
	ambience.Parent = workspace
end

-- Replace this with an audio asset you own or have permission to use.
ambience.SoundId = ""

if ambience.SoundId ~= "" then
	ambience:Play()
end

print("VEIL Ambience Loaded")
