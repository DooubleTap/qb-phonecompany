-- Locale system
-- Usage: Locale('key') or Locale('key', arg1, arg2)
-- Falls back to the key itself if not found.

Locale = (function()
    local _strings = {}

    local function load(lang)
        -- Strings are populated by locales/<lang>.lua at startup
        if Locales and Locales[lang] then
            _strings = Locales[lang]
        end
    end

    -- Called once after Config is available
    CreateThread(function()
        Wait(0)
        load(Config.Locale or 'en')
    end)

    return function(key, ...)
        local str = _strings[key] or key
        if select('#', ...) > 0 then
            return str:format(...)
        end
        return str
    end
end)()
