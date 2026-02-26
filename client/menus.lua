-----------------------------------------------------------
-- Helpers
-----------------------------------------------------------

local function AppList(filterVerify)
    local list = {}
    for _, app in ipairs(Config.SocialApps) do
        if not filterVerify or app.canVerify then
            list[#list + 1] = { value = app.value, label = app.label }
        end
    end
    return list
end

---@param phoneNumber string
---@return boolean
local function ValidatePhoneInput(phoneNumber)
    if not phoneNumber or phoneNumber == '' then return false end
    return true
end

-----------------------------------------------------------
-- MAIN MENU
-----------------------------------------------------------

RegisterNetEvent('qb-phonecompany:client:openMainMenu', function()
    if not IsEmployee() then Notify('not_employee', 'error') return end

    local items = {}

    if CanDo('activate') then
        items[#items + 1] = {
            title    = Locale('menu_activate_label'),
            description = Locale('menu_activate_desc'),
            icon     = 'mobile-screen',
            event    = 'qb-phonecompany:client:openActivate',
        }
    end

    if CanDo('repair') or CanDo('pin_reset') then
        items[#items + 1] = {
            title    = Locale('menu_repair_label'),
            description = Locale('menu_repair_desc'),
            icon     = 'screwdriver-wrench',
            event    = 'qb-phonecompany:client:openRepair',
        }
    end

    if CanDo('investigate') then
        items[#items + 1] = {
            title    = Locale('menu_investigate_label'),
            description = Locale('menu_investigate_desc'),
            icon     = 'magnifying-glass',
            event    = 'qb-phonecompany:client:openInvestigate',
        }
    end

    if CanDo('toggle_verified') then
        items[#items + 1] = {
            title    = Locale('menu_verify_label'),
            description = Locale('menu_verify_desc'),
            icon     = 'certificate',
            event    = 'qb-phonecompany:client:openVerify',
        }
    end

    if CanDo('notify') then
        items[#items + 1] = {
            title    = Locale('menu_notify_label'),
            description = Locale('menu_notify_desc'),
            icon     = 'bell',
            event    = 'qb-phonecompany:client:openNotify',
        }
    end

    if CanDo('emergency') then
        items[#items + 1] = {
            title    = Locale('menu_emergency_label'),
            description = Locale('menu_emergency_desc'),
            icon     = 'triangle-exclamation',
            iconColor = '#e74c3c',
            event    = 'qb-phonecompany:client:openEmergency',
        }
    end

    lib.registerContext({
        id    = 'phonecompany_main',
        title = Locale('menu_main_header'),
        options = items,
    })
    lib.showContext('phonecompany_main')
end)

-----------------------------------------------------------
-- ACTIVATE PHONE
-----------------------------------------------------------

RegisterNetEvent('qb-phonecompany:client:openActivate', function()
    local input = lib.inputDialog(Locale('menu_activate_label'), {
        { type = 'input',  label = Locale('input_phone_number'),  placeholder = Locale('input_phone_placeholder'), required = true,  min = 3,  max = 20  },
        { type = 'input',  label = Locale('input_firstname'),     placeholder = 'John',                            required = true,  min = 2,  max = 32  },
        { type = 'input',  label = Locale('input_lastname'),      placeholder = 'Doe',                             required = false, min = 0,  max = 32  },
    })

    if not input then return end
    local phoneNumber = input[1]
    if not ValidatePhoneInput(phoneNumber) then Notify('invalid_number', 'error') return end

    TriggerServerEvent('qb-phonecompany:server:activatePhone', {
        phoneNumber = phoneNumber,
        firstname   = input[2],
        lastname    = input[3] or '',
    })
end)

-----------------------------------------------------------
-- REPAIR SUB-MENU
-----------------------------------------------------------

RegisterNetEvent('qb-phonecompany:client:openRepair', function()
    local items = {}

    if CanDo('repair') then
        items[#items + 1] = {
            title    = Locale('menu_factory_label'),
            description = Locale('menu_factory_desc'),
            icon     = 'trash-can',
            iconColor = '#e74c3c',
            event    = 'qb-phonecompany:client:doFactoryReset',
        }
    end

    if CanDo('pin_reset') then
        items[#items + 1] = {
            title    = Locale('menu_pin_label'),
            description = Locale('menu_pin_desc'),
            icon     = 'lock-open',
            event    = 'qb-phonecompany:client:doPinReset',
        }
    end

    items[#items + 1] = {
        title = Locale('back'),
        icon  = 'arrow-left',
        event = 'qb-phonecompany:client:openMainMenu',
    }

    lib.registerContext({
        id    = 'phonecompany_repair',
        title = Locale('menu_repair_header'),
        options = items,
    })
    lib.showContext('phonecompany_repair')
end)

-- Factory Reset
RegisterNetEvent('qb-phonecompany:client:doFactoryReset', function()
    local input = lib.inputDialog(Locale('menu_factory_label'), {
        { type = 'input', label = Locale('input_phone_number'),  placeholder = Locale('input_phone_placeholder'), required = true, min = 3, max = 20 },
        { type = 'input', label = Locale('input_reason'),        placeholder = Locale('input_reason_placeholder'), required = true, min = 3, max = 128 },
    })
    if not input then return end
    local phoneNumber = input[1]
    if not ValidatePhoneInput(phoneNumber) then Notify('invalid_number', 'error') return end

    -- Confirmation alert
    local confirmed = lib.alertDialog({
        header  = Locale('reset_confirm_header'),
        content = Locale('reset_confirm_desc', phoneNumber),
        centered = true,
        cancel  = true,
        labels  = { confirm = Locale('reset_confirm_btn', phoneNumber), cancel = Locale('cancel') },
    })

    if confirmed == 'confirm' then
        TriggerServerEvent('qb-phonecompany:server:factoryReset', phoneNumber, input[2])
    end
end)

-- PIN Reset
RegisterNetEvent('qb-phonecompany:client:doPinReset', function()
    local input = lib.inputDialog(Locale('menu_pin_label'), {
        { type = 'input', label = Locale('input_phone_number'), placeholder = Locale('input_phone_placeholder'), required = true, min = 3, max = 20 },
    })
    if not input then return end
    local phoneNumber = input[1]
    if not ValidatePhoneInput(phoneNumber) then Notify('invalid_number', 'error') return end

    TriggerServerEvent('qb-phonecompany:server:resetPin', phoneNumber)
end)

-----------------------------------------------------------
-- INVESTIGATE ACCOUNT
-----------------------------------------------------------

RegisterNetEvent('qb-phonecompany:client:openInvestigate', function()
    local input = lib.inputDialog(Locale('menu_investigate_label'), {
        { type = 'input',  label = Locale('input_phone_number'),  placeholder = Locale('input_phone_placeholder'), required = true, min = 3, max = 20 },
        { type = 'select', label = Locale('menu_app_select_header'), options = AppList(false), required = true },
    })
    if not input then return end
    local phoneNumber = input[1]
    if not ValidatePhoneInput(phoneNumber) then Notify('invalid_number', 'error') return end

    TriggerServerEvent('qb-phonecompany:server:investigate', phoneNumber, input[2])
end)

-----------------------------------------------------------
-- TOGGLE VERIFIED
-----------------------------------------------------------

RegisterNetEvent('qb-phonecompany:client:openVerify', function()
    lib.registerContext({
        id    = 'phonecompany_verify_method',
        title = Locale('menu_verify_header'),
        options = {
            {
                title       = Locale('verify_by_number_label'),
                description = Locale('verify_by_number_desc'),
                icon        = 'phone',
                event       = 'qb-phonecompany:client:verifyByNumber',
            },
            {
                title       = Locale('verify_by_username_label'),
                description = Locale('verify_by_username_desc'),
                icon        = 'at',
                event       = 'qb-phonecompany:client:verifyByUsername',
            },
            {
                title = Locale('back'),
                icon  = 'arrow-left',
                event = 'qb-phonecompany:client:openMainMenu',
            },
        },
    })
    lib.showContext('phonecompany_verify_method')
end)

-- Verify by phone number → server resolves username
RegisterNetEvent('qb-phonecompany:client:verifyByNumber', function()
    local input = lib.inputDialog(Locale('verify_by_number_label'), {
        { type = 'input',  label = Locale('input_phone_number'),       placeholder = Locale('input_phone_placeholder'), required = true, min = 3, max = 20 },
        { type = 'select', label = Locale('menu_app_select_header'),   options = AppList(true), required = true },
    })
    if not input then return end
    local phoneNumber = input[1]
    if not ValidatePhoneInput(phoneNumber) then Notify('invalid_number', 'error') return end

    -- Ask server for username, then show action picker
    TriggerServerEvent('qb-phonecompany:server:getVerifyInfo', phoneNumber, input[2])
end)

-- Server responds with username so we can show the grant/revoke picker
RegisterNetEvent('qb-phonecompany:client:showVerifyPicker', function(app, username, isVerified)
    if not username then
        lib.notify({ title = Locale('menu_verify_header'), description = Locale('verify_no_account', '?', app), type = 'error' })
        return
    end

    local statusLabel = isVerified and Locale('investigate_yes') or Locale('investigate_no')

    lib.registerContext({
        id    = 'phonecompany_verify_action',
        title = Locale('menu_verify_header') .. ' – @' .. username,
        options = {
            {
                title       = Locale('verify_grant_label'),
                description = Locale('verify_grant_desc'),
                icon        = 'certificate',
                iconColor   = '#27ae60',
                disabled    = isVerified,
                metadata    = { { label = Locale('investigate_verified'), value = statusLabel } },
                args        = { action = 'grant', app = app, username = username },
                event        = 'qb-phonecompany:client:doVerify',
            },
            {
                title       = Locale('verify_revoke_label'),
                description = Locale('verify_revoke_desc'),
                icon        = 'ban',
                iconColor   = '#e74c3c',
                disabled    = not isVerified,
                args        = { action = 'revoke', app = app, username = username },
                event        = 'qb-phonecompany:client:doVerify',
            },
            {
                title = Locale('back'),
                icon  = 'arrow-left',
                event = 'qb-phonecompany:client:openVerify',
            },
        },
    })
    lib.showContext('phonecompany_verify_action')
end)

-- Verify by typing username directly
RegisterNetEvent('qb-phonecompany:client:verifyByUsername', function()
    local input = lib.inputDialog(Locale('verify_by_username_label'), {
        { type = 'input',  label = Locale('input_username'),           placeholder = Locale('input_username_ph'),       required = true, min = 2, max = 32 },
        { type = 'select', label = Locale('menu_app_select_header'),   options = AppList(true), required = true },
    })
    if not input then return end

    TriggerServerEvent('qb-phonecompany:server:getVerifyInfoByUsername', input[1], input[2])
end)

-- Perform the actual verify toggle
RegisterNetEvent('qb-phonecompany:client:doVerify', function(args)
    TriggerServerEvent('qb-phonecompany:server:toggleVerified', args.app, args.username, args.action == 'grant')
end)

-----------------------------------------------------------
-- BROADCAST (standard)
-----------------------------------------------------------

RegisterNetEvent('qb-phonecompany:client:openNotify', function()
    local appOpts = {}
    for _, a in ipairs(Config.NotifyApps) do
        appOpts[#appOpts + 1] = { value = a.value, label = a.label }
    end

    local input = lib.inputDialog(Locale('menu_notify_label'), {
        { type = 'select', label = Locale('menu_app_select_header'),  options = appOpts,         required = true },
        { type = 'input',  label = Locale('input_title'),             placeholder = Locale('input_title_placeholder'), required = true, min = 2, max = 64 },
        { type = 'textarea', label = Locale('input_message'),         placeholder = Locale('input_message_placeholder'), required = true, min = 5, max = 256 },
    })
    if not input then return end

    TriggerServerEvent('qb-phonecompany:server:sendBroadcast', {
        app       = input[1],
        title     = input[2],
        content   = input[3],
        emergency = false,
    })
end)

-----------------------------------------------------------
-- EMERGENCY ALERT
-----------------------------------------------------------

RegisterNetEvent('qb-phonecompany:client:openEmergency', function()
    local input = lib.inputDialog(Locale('menu_emergency_label'), {
        { type = 'input',    label = Locale('input_title'),   placeholder = Locale('input_alert_title_ph'),   required = true, min = 2,  max = 64  },
        { type = 'textarea', label = Locale('input_message'), placeholder = Locale('input_alert_msg_ph'),     required = true, min = 5,  max = 256 },
        { type = 'select',   label = 'Icon', options = {
            { value = 'warning', label = '⚠️  Warning' },
            { value = 'danger',  label = '🚨 Danger'  },
        }, required = true },
    })
    if not input then return end

    TriggerServerEvent('qb-phonecompany:server:sendBroadcast', {
        app       = 'Emergency',
        title     = input[1],
        content   = input[2],
        icon      = input[3],
        emergency = true,
    })
end)
