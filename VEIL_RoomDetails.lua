-- VEIL v0.7 ROOM DETAILS

local world = workspace:WaitForChild("VEIL_WORLD")
local center = Vector3.new(0, 0, 300)

local old = world:FindFirstChild("VEIL_ROOM_DETAILS")
if old then
	old:Destroy()
end

local details = Instance.new("Folder")
details.Name = "VEIL_ROOM_DETAILS"
details.Parent = world

local function createPart(name, size, pos, color, material)
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.Position = pos
	p.Anchored = true
	p.Material = material or Enum.Material.SmoothPlastic
	p.Color = color
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Parent = details
	return p
end

local function candle(pos)
	local c = createPart(
		"VEIL_Candle",
		Vector3.new(0.5, 2, 0.5),
		pos,
		Color3.fromRGB(210, 190, 150),
		Enum.Material.SmoothPlastic
	)

	local light = Instance.new("PointLight")
	light.Color = Color3.fromRGB(255, 180, 110)
	light.Range = 10
	light.Brightness = 0.8
	light.Parent = c
end

local function rug(pos, size)
	local r = createPart(
		"VEIL_Rug",
		size,
		pos,
		Color3.fromRGB(65, 25, 55),
		Enum.Material.Fabric
	)
	r.CanCollide = false
end

local function painting(pos, rotation)
	local p = createPart(
		"VEIL_Painting",
		Vector3.new(8, 6, 0.5),
		pos,
		Color3.fromRGB(30, 25, 40),
		Enum.Material.Metal
	)
	p.Orientation = rotation
end

-- LIBRARY

rug(center + Vector3.new(-40, 2, -40), Vector3.new(16, 0.3, 12))

candle(center + Vector3.new(-40, 4, -40))

painting(
	center + Vector3.new(-40, 14, -58),
	Vector3.new(0, 0, 0)
)

-- STUDY

rug(center + Vector3.new(40, 2, -40), Vector3.new(16, 0.3, 12))

candle(center + Vector3.new(40, 4, -40))

painting(
	center + Vector3.new(40, 14, -58),
	Vector3.new(0, 0, 0)
)

-- DINING

rug(center + Vector3.new(-40, 2, 40), Vector3.new(24, 0.3, 16))

for _, pos in ipairs({
	Vector3.new(-46, 4, 36),
	Vector3.new(-34, 4, 36),
	Vector3.new(-46, 4, 44),
	Vector3.new(-34, 4, 44)
	}) do
	candle(center + pos)
end

-- ARCHIVE

rug(center + Vector3.new(40, 2, 40), Vector3.new(20, 0.3, 16))

candle(center + Vector3.new(40, 4, 40))
candle(center + Vector3.new(25, 4, 40))
candle(center + Vector3.new(55, 4, 40))

painting(
	center + Vector3.new(40, 14, 58),
	Vector3.new(0, 180, 0)
)

print("[VEIL] Room Details loaded")
