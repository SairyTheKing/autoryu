local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Recovery2Anim = ReplicatedStorage
    :WaitForChild("Animations")
    :WaitForChild("Ryu")
    :WaitForChild("Recovery2")

local recoveryAnimId = Recovery2Anim.AnimationId

local RightActivated = ReplicatedStorage.Knit.Knit.Services.RyuService.RE.RightActivated

local function setupCharacter(character)
    local info = character:WaitForChild("Info")
    local humanoid = character:WaitForChild("Humanoid")
    local animator = humanoid:WaitForChild("Animator")

    info.ChildAdded:Connect(function(child)
        if child.Name == "Overheated" then
            spawn(function()
                while child.Parent ~= nil do
                    RightActivated:FireServer()
                    wait(0.05)
                end
            end)
        end
    end)

    if info:FindFirstChild("Overheated") then
        spawn(function()
            while info:FindFirstChild("Overheated") do
                RightActivated:FireServer()
                wait(0.05)
            end
        end)
    end

    animator.AnimationPlayed:Connect(function(track)
        if track.Animation and track.Animation.AnimationId == recoveryAnimId then
            track:Stop()
        end
    end)
end

local localPlayer = Players.LocalPlayer

if localPlayer.Character then
    setupCharacter(localPlayer.Character)
end

localPlayer.CharacterAdded:Connect(function(character)
    setupCharacter(character)
end)
