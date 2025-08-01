local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local player = Players.LocalPlayer
local backpackLimit = 40 -- лимит сумки

-- Уведомление о запуске
StarterGui:SetCore("SendNotification", {
    Title = "MM2 Auto-Reset",
    Text = "Скрипт подключен и активирован!",
    Duration = 5
})

-- Цикл авто-ресета
while true do
    task.wait(0.5)
    local stats = player:FindFirstChild("Data")
    if stats and stats:FindFirstChild("Coins") then
        if stats.Coins.Value >= backpackLimit then
            if player.Character then
                player.Character:BreakJoints() -- ресет
            end
        end
    end
end
