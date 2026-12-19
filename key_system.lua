
-- ROCK SYSTEM | KEY SYSTEM
-- Module for your own Roblox Studio project

local KeySystem = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local REMOTE_NAME = "ValidateRockKey"

function KeySystem.Validate(key)
    if typeof(key) ~= "string" or key == "" then
        return false, "Введите ключ"
    end

    local remote = ReplicatedStorage:WaitForChild(
        REMOTE_NAME,
        10
    )

    if not remote then
        return false, "Сервер проверки недоступен"
    end

    local success, valid, message = pcall(function()
        return remote:InvokeServer(key)
    end)

    if not success then
        return false, "Ошибка соединения с сервером"
    end

    if valid then
        return true, message or "Ключ действителен"
    end

    return false, message or "Ключ недействителен"
end

return KeySystem
