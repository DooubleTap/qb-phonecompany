-----------------------------------------------------------
-- ox_lib Radial Menu integration
-- Adds a "Phone Company" sub-menu to the radial when on duty
-----------------------------------------------------------

local isOnDuty = false

local function UpdateRadial()
    -- Remove old entries first so we don't stack duplicates
    lib.removeRadialItem('phonecompany_menu')

    if not isOnDuty then return end

    local subItems = {}

    if CanDo('activate') then
        subItems[#subItems + 1] = {
            id      = 'pc_activate',
            label   = Locale('radial_quick_activate'),
            icon    = 'mobile-screen',
            onSelect = function()
                TriggerEvent('qb-phonecompany:client:openActivate')
            end,
        }
    end

    if CanDo('repair') or CanDo('pin_reset') then
        subItems[#subItems + 1] = {
            id      = 'pc_repair',
            label   = Locale('radial_quick_reset'),
            icon    = 'screwdriver-wrench',
            onSelect = function()
                TriggerEvent('qb-phonecompany:client:openRepair')
            end,
        }
    end

    if CanDo('investigate') then
        subItems[#subItems + 1] = {
            id      = 'pc_investigate',
            label   = Locale('radial_quick_investigate'),
            icon    = 'magnifying-glass',
            onSelect = function()
                TriggerEvent('qb-phonecompany:client:openInvestigate')
            end,
        }
    end

    if CanDo('toggle_verified') then
        subItems[#subItems + 1] = {
            id      = 'pc_verify',
            label   = Locale('menu_verify_label'),
            icon    = 'certificate',
            onSelect = function()
                TriggerEvent('qb-phonecompany:client:openVerify')
            end,
        }
    end

    if CanDo('notify') or CanDo('emergency') then
        subItems[#subItems + 1] = {
            id      = 'pc_notify',
            label   = Locale('menu_notify_label'),
            icon    = 'bell',
            onSelect = function()
                TriggerEvent('qb-phonecompany:client:openNotify')
            end,
        }
    end

    if #subItems == 0 then return end

    lib.addRadialItem({
        id       = 'phonecompany_menu',
        label    = Locale('menu_main_header'),
        icon     = 'mobile-screen',
        items    = subItems,
    })
end

-- Sync duty state from job change events
AddEventHandler('QBCore:Client:OnJobUpdate', function(job)
    isOnDuty = (job.name == Config.JobName and job.onDuty)
    UpdateRadial()
end)

AddEventHandler('QBCore:Client:OnPlayerLoaded', function()
    local job = QBCore.Functions.GetPlayerData().job or {}
    isOnDuty  = (job.name == Config.JobName and job.onDuty)
    UpdateRadial()
end)

-----------------------------------------------------------
-- Commands
-----------------------------------------------------------

-- /pcterminal  – open the main terminal menu
RegisterCommand('pcterminal', function()
    if not IsEmployee() then Notify('not_employee', 'error') return end
    TriggerEvent('qb-phonecompany:client:openMainMenu')
end, false)

-- /pcactivate  – quick activate
RegisterCommand('pcactivate', function()
    if not CanDo('activate') then Notify('no_permission', 'error') return end
    TriggerEvent('qb-phonecompany:client:openActivate')
end, false)

-- /pcreset     – quick repair menu
RegisterCommand('pcreset', function()
    if not CanDo('repair') and not CanDo('pin_reset') then Notify('no_permission', 'error') return end
    TriggerEvent('qb-phonecompany:client:openRepair')
end, false)

-- /pcinvestigate  – quick investigate
RegisterCommand('pcinvestigate', function()
    if not CanDo('investigate') then Notify('no_permission', 'error') return end
    TriggerEvent('qb-phonecompany:client:openInvestigate')
end, false)

-- /pcverify    – toggle verified
RegisterCommand('pcverify', function()
    if not CanDo('toggle_verified') then Notify('no_permission', 'error') return end
    TriggerEvent('qb-phonecompany:client:openVerify')
end, false)

-- /pcbroadcast  – send broadcast
RegisterCommand('pcbroadcast', function()
    if not CanDo('notify') then Notify('no_permission', 'error') return end
    TriggerEvent('qb-phonecompany:client:openNotify')
end, false)

-- /pcemergency  – emergency alert
RegisterCommand('pcemergency', function()
    if not CanDo('emergency') then Notify('no_permission', 'error') return end
    TriggerEvent('qb-phonecompany:client:openEmergency')
end, false)

-- /pcduty  – toggle duty (mirrors QBCore duty toggle)
RegisterCommand('pcduty', function()
    if not IsEmployee() then Notify('not_employee', 'error') return end
    TriggerServerEvent('QBCore:ToggleDuty')
end, false)

-----------------------------------------------------------
-- Key binding hint  (ox_lib)
-----------------------------------------------------------
lib.addKeybind({
    name        = 'phonecompany_terminal',
    description = Locale('radial_open_terminal'),
    defaultKey  = 'F6',
    defaultMapper = 'keyboard',
    onPressed   = function()
        if not IsEmployee() then return end
        TriggerEvent('qb-phonecompany:client:openMainMenu')
    end,
})
