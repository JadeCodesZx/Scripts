local p = game.Players.LocalPlayer
local rs = game:GetService("ReplicatedStorage")
local vu = game:GetService("VirtualUser")

p.Idled:Connect(function()
	vu:Button2Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
	task.wait(1)
	vu:Button2Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
end)

local g = Instance.new("ScreenGui", p:WaitForChild("PlayerGui"))
g.ResetOnSpawn = false

local b1 = Instance.new("TextButton")
b1.Size = UDim2.new(0, 160, 0, 50)
b1.Position = UDim2.new(0.5, -80, 0.4, 0)
b1.BackgroundColor3 = Color3.fromRGB(40, 40, 90)
b1.TextColor3 = Color3.fromRGB(255, 255, 255)
b1.Font = Enum.Font.SourceSansBold
b1.TextSize = 18
b1.Text = "AutoReb: OFF"
b1.Active = true
b1.Draggable = true
b1.Parent = g

local b2 = Instance.new("TextButton")
b2.Size = UDim2.new(0, 160, 0, 50)
b2.Position = UDim2.new(0.5, -80, 0.5, 60)
b2.BackgroundColor3 = Color3.fromRGB(90, 40, 40)
b2.TextColor3 = Color3.fromRGB(255, 255, 255)
b2.Font = Enum.Font.SourceSansBold
b2.TextSize = 18
b2.Text = "AutoTool: OFF"
b2.Active = true
b2.Draggable = true
b2.Parent = g

local r = false
b1.MouseButton1Click:Connect(function()
	r = not r
	b1.Text = "AutoReb: " .. (r and "ON" or "OFF")
	if r then
		task.spawn(function()
			while r do
				rs:WaitForChild("Events"):WaitForChild("RebirthsEvent"):FireServer()
				task.wait(0.01)
			end
		end)
	end
end)

local a = false
b2.MouseButton1Click:Connect(function()
	a = not a
	b2.Text = "AutoTool: " .. (a and "ON" or "OFF")
	if a then
		task.spawn(function()
			while a do
				local c = p.Character or p.CharacterAdded:Wait()
				local t = c:FindFirstChildOfClass("Tool")
				if not t then
					local bt = p.Backpack:FindFirstChildOfClass("Tool")
					if bt then
						bt.Parent = c
						t = bt
					end
				end
				if t then
					t:Activate()
				end
				task.wait(0.01)
			end
		end)
	end
end)
