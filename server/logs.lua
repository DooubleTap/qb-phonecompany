-----------------------------------------------------------
-- Logging helper
-- Modes: 'print' | 'discord' | 'both'
-----------------------------------------------------------

---@param src number player source
---@param action string
---@param details string
function LogAction(src, action, details)
    local ply   = exports['qb-core']:GetCoreObject().Functions.GetPlayer(src)
    local name  = ply and (ply.PlayerData.charinfo.firstname .. ' ' .. ply.PlayerData.charinfo.lastname) or 'Unknown'
    local ids   = {}
    for i = 0, GetNumPlayerIdentifiers(src) - 1 do
        ids[#ids + 1] = GetPlayerIdentifier(src, i)
    end
    local idStr = table.concat(ids, ' | ')

    local line = ('[qb-phonecompany] [%s] [%s] %s | %s'):format(name, idStr, action, details)

    if Config.LogMode == 'print' or Config.LogMode == 'both' then
        print(line)
    end

    if (Config.LogMode == 'discord' or Config.LogMode == 'both') and Config.DiscordWebhook ~= '' then
        PerformHttpRequest(Config.DiscordWebhook, function() end, 'POST',
            json.encode({
                embeds = {{
                    title       = '📋 ' .. action,
                    description = ('**Player:** %s\n**IDs:** %s\n**Details:** %s'):format(name, idStr, details),
                    color       = Config.LogColor,
                    timestamp   = os.date('!%Y-%m-%dT%H:%M:%SZ'),
                }}
            }),
            { ['Content-Type'] = 'application/json' }
        )
    end
end
