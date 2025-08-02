-- Auto Lock Base Script (loadstring-compatible)

if not getgenv().eqo_basePlot then
	warn("❌ No base found. Run the main hub script first.")
	return
end

local Players = game:GetService("Players")
local player = Players.LocalPlayer

local function walkTo(position)
	local char = player.Character
	if not char then return end
	local humanoid = char:FindFirstChildOfClass("Humanoid")
	if not humanoid then return end
	humanoid:MoveTo(position)
end

local base = getgenv().eqo_basePlot
local label = nil
for _, gui in pairs(base:GetDescendants()) do
	if gui:IsA("BillboardGui") and gui:FindFirstChild("RemainingTime") then
		label = gui.RemainingTime
		break
	end
end

if not label then
	warn("❌ No RemainingTime label found.")
	return
end

local running = true

local function step()
	while running do
		task.wait(0.5)
		local text = label.Text
		local number = tonumber(string.match(text, "%d+"))
		if number and number == 1 then
			local adornee = label.Parent and label.Parent:FindFirstAncestorWhichIsA("BasePart")
			if adornee then
				walkTo(adornee.Position + Vector3.new(0, 3, 0))
			end
		end
	end
end

-- Start the loop
local thread = task.spawn(step)

-- Store disconnect for stopping
getgenv().eqo_autolockDisconnect = function()
	running = false
	if thread then
		task.cancel(thread)
	end
end
