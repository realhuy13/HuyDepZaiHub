-- DORAEMON HUB | AUTO FARM
-- ServerScriptService

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local mobs = workspace:WaitForChild("Mobs")

local attackEvent = Instance.new("RemoteEvent")
attackEvent.Name = "DoraemonAttack"
attackEvent.Parent = ReplicatedStorage

local DAMAGE = 15
local RANGE = 12
local COOLDOWN = 0.6

local lastAttack = {}

attackEvent.OnServerEvent:Connect(function(player, target)
    if typeof(target) ~= "Instance" then return end
    if not target:IsDescendantOf(mobs) then return end

    local character = player.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = target:FindFirstChildOfClass("Humanoid")
    local mobRoot = target:FindFirstChild("HumanoidRootPart")

    if not root or not humanoid or not mobRoot then return end
    if humanoid.Health <= 0 then return end

    if (root.Position - mobRoot.Position).Magnitude > RANGE then
        return
    end

    local now = os.clock()
    if now - (lastAttack[player] or 0) < COOLDOWN then
        return
    end

    lastAttack[player] = now
    humanoid:TakeDamage(DAMAGE)
end)

Players.PlayerRemoving:Connect(function(player)
    lastAttack[player] = nil
end)