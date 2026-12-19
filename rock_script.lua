local URL = "https://raw.githubusercontent.com/manakcorporation-hue/ROCK-SCRIPT/main/"

local function loadModule(name)
    local success, result = pcall(function()
        local source = game:HttpGet(URL .. name .. ".lua")
        local module = loadstring(source)
        assert(module, "Не удалось загрузить модуль")
        return module()
    end)

    if not success then
        warn("ROCK SYSTEM ERROR:", result)
        return nil
    end

    return result
end

local KeySystem = loadModule("key_system")
local MacroManager = loadModule("macro_manager")

print("ROCK SYSTEM загружен!")
