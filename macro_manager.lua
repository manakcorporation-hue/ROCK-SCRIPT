
-- ROCK SYSTEM | MACRO MANAGER
-- Local UI action recorder for your own Roblox project

local MacroManager = {}

local macros = {}
local recording = false
local currentMacro = nil

function MacroManager.StartRecording(name)
    if recording then
        return false, "Запись уже идёт"
    end

    if typeof(name) ~= "string" or name == "" then
        return false, "Введите название макроса"
    end

    currentMacro = {
        name = name,
        actions = {}
    }

    recording = true
    return true, "Запись началась"
end

function MacroManager.RecordAction(actionName, data)
    if not recording then
        return false
    end

    table.insert(currentMacro.actions, {
        name = actionName,
        data = data
    })

    return true
end

function MacroManager.StopRecording()
    if not recording then
        return false, "Запись не запущена"
    end

    recording = false
    table.insert(macros, currentMacro)

    local savedName = currentMacro.name
    currentMacro = nil

    return true, "Сохранён макрос: " .. savedName
end

function MacroManager.GetMacros()
    return macros
end

function MacroManager.DeleteMacro(index)
    if macros[index] then
        table.remove(macros, index)
        return true
    end

    return false
end

function MacroManager.PlayMacro(index, repeatCount, callback)
    local macro = macros[index]

    if not macro then
        return false, "Макрос не найден"
    end

    repeatCount = math.clamp(
        tonumber(repeatCount) or 1,
        1,
        10000
    )

    if typeof(callback) ~= "function" then
        return false, "Не задан обработчик действий"
    end

    for _ = 1, repeatCount do
        for _, action in ipairs(macro.actions) do
            callback(action.name, action.data)
        end
    end

    return true, "Воспроизведение завершено"
end

function MacroManager.IsRecording()
    return recording
end

return MacroManager
