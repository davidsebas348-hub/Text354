-- =========================
-- TOGGLE AUTO TRAP
-- =========================

if _G.AutoTrapLoop then
	_G.AutoTrapLoop.Enabled = false
	_G.AutoTrapLoop = nil
	return
end

_G.AutoTrapLoop = {Enabled = true}

task.spawn(function()

	local ReplicatedStorage = game:GetService("ReplicatedStorage")
	local remote = ReplicatedStorage:WaitForChild("ActivateGear")

	while _G.AutoTrapLoop and _G.AutoTrapLoop.Enabled do
		task.wait(1)

		remote:FireServer("Trap")
	end

end)
