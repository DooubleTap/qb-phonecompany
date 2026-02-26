local QBCore = exports['qb-core']:GetCoreObject()

-----------------------------------------------------------
-- Internal helpers
-----------------------------------------------------------

local function GetJob()
    return QBCore.Functions.GetPlayerData().job or {}
end

local function IsEmployee()
    return GetJob().name == Config.JobName
end

local function GetGrade()
    local job = GetJob()
    return job.grade and job.grade.level or -1
end

---@param feature string key from Config.Grades
function CanDo(feature)
    return IsEmployee() and GetGrade() >= (Config.Grades[feature] or 99)
end

---@param key string locale key
---@param type? 'success'|'error'|'inform'|'warning'
function Notify(key, type, ...)
    local msg = Locale(key, ...)
    lib.notify({ title = Locale('menu_main_header'), description = msg, type = type or 'inform' })
end

-----------------------------------------------------------
-- Blip
-----------------------------------------------------------
CreateThread(function()
    local blip = AddBlipForCoord(Config.WorkLocation.x, Config.WorkLocation.y, Config.WorkLocation.z)
    SetBlipSprite(blip, Config.Blip.sprite)
    SetBlipColour(blip, Config.Blip.color)
    SetBlipScale(blip, Config.Blip.scale)
    SetBlipAsShortRange(blip, true)
    BeginTextCommandSetBlipName('STRING')
    AddTextComponentSubstringPlayerName(Locale('menu_main_header'))
    EndTextCommandSetBlipName(blip)
end)

-----------------------------------------------------------
-- Desk prop + ox_target zone
-----------------------------------------------------------
CreateThread(function()
    local model = Config.DeskProp
    RequestModel(model)
    while not HasModelLoaded(model) do Wait(100) end

    local obj = CreateObjectNoOffset(
        model,
        Config.WorkLocation.x,
        Config.WorkLocation.y,
        Config.WorkLocation.z - 1.0,
        false, false, false
    )
    SetEntityHeading(obj, Config.WorkLocation.w)
    FreezeEntityPosition(obj, true)
    SetEntityInvincible(obj, true)
    SetEntityCollision(obj, false, false)

    exports.ox_target:addLocalEntity(obj, {
        {
            name    = 'phonecompany_terminal',
            icon    = 'fas fa-mobile-alt',
            label   = Locale('radial_open_terminal'),
            distance = Config.TargetDist,
            onSelect = function()
                if not IsEmployee() then
                    Notify('not_employee', 'error')
                    return
                end
                TriggerEvent('qb-phonecompany:client:openMainMenu')
            end,
        },
    })
end)

-----------------------------------------------------------
-- Server → Client result events
-----------------------------------------------------------

RegisterNetEvent('qb-phonecompany:client:activationResult', function(ok, number)
    if ok then Notify('activate_success', 'success', number)
    else      Notify('activate_fail', 'error', number) end
end)

RegisterNetEvent('qb-phonecompany:client:resetResult', function(ok, number)
    if ok then Notify('reset_success', 'success', number)
    else      Notify('reset_fail', 'error', number) end
end)

RegisterNetEvent('qb-phonecompany:client:pinResetResult', function(ok, number)
    if ok then Notify('pin_reset_success', 'success', number)
    else      Notify('pin_reset_fail', 'error', number) end
end)

RegisterNetEvent('qb-phonecompany:client:investigationResult', function(data)
    if not data then
        lib.notify({ title = Locale('menu_investigate_header'), description = Locale('investigate_no_account', '?'), type = 'error' })
        return
    end

    -- Display result as an ox_lib alert dialog
    local verified = data.verified and Locale('investigate_yes') or Locale('investigate_no')
    local body = table.concat({
        ('**%s:** %s'):format(Locale('investigate_app'), data.app),
        ('**%s:** %s'):format(Locale('investigate_number'), data.number),
        ('**%s:** %s'):format(Locale('investigate_username'), data.username),
        ('**%s:** %s'):format(Locale('investigate_verified'), verified),
    }, '\n')

    lib.alertDialog({
        header  = Locale('investigate_result_header'),
        content = body,
        centered = true,
        cancel  = true,
    })
end)

RegisterNetEvent('qb-phonecompany:client:verifyResult', function(ok, action, username, app)
    if not ok then
        Notify('verify_fail', 'error', username)
        return
    end
    if action == 'grant' then
        Notify('verify_grant_success', 'success', username, app)
    else
        Notify('verify_revoke_success', 'success', username, app)
    end
end)

RegisterNetEvent('qb-phonecompany:client:notifyResult', function(ok, isEmergency)
    if ok then
        Notify(isEmergency and 'emergency_success' or 'notify_success', 'success')
    else
        Notify('notify_fail', 'error')
    end
end)
