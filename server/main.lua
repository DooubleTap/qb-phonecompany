local QBCore = exports['qb-core']:GetCoreObject()

-----------------------------------------------------------
-- Internal helpers
-----------------------------------------------------------

local function GetPlayer(src)
    return QBCore.Functions.GetPlayer(src)
end

local function IsEmployee(src)
    local ply = GetPlayer(src)
    return ply and ply.PlayerData.job.name == Config.JobName
end

local function GetGrade(src)
    local ply = GetPlayer(src)
    return ply and ply.PlayerData.job.grade.level or -1
end

local function CanDo(src, feature)
    return IsEmployee(src) and GetGrade(src) >= (Config.Grades[feature] or 99)
end

-- ox_inventory item check (phone item in hand / inventory)
local function HasPhone(src)
    local inv = exports.ox_inventory
    if not inv then return true end -- graceful fallback
    return (inv:Search(src, 'count', Config.PhoneItem) or 0) > 0
end

-----------------------------------------------------------
-- ACTIVATE PHONE
-----------------------------------------------------------

RegisterNetEvent('qb-phonecompany:server:activatePhone', function(data)
    local src = source
    if not CanDo(src, 'activate') then return end
    if not HasPhone(src) then
        TriggerClientEvent('qb-phonecompany:client:activationResult', src, false, '?')
        return
    end

    local phoneNumber = tostring(data.phoneNumber):gsub('%s', '')
    local targetSrc   = exports['lb-phone']:GetSourceFromNumber(phoneNumber)

    if not targetSrc then
        TriggerClientEvent('qb-phonecompany:client:activationResult', src, false, phoneNumber)
        return
    end

    if exports['lb-phone']:HasAirplaneMode(phoneNumber) then
        TriggerClientEvent('qb-phonecompany:client:activationResult', src, false, phoneNumber)
        return
    end

    if exports['lb-phone']:IsPhoneDead(phoneNumber) then
        TriggerClientEvent('qb-phonecompany:client:activationResult', src, false, phoneNumber)
        return
    end

    -- Employee info
    local empPly    = GetPlayer(src)
    local empNumber = exports['lb-phone']:GetEquippedPhoneNumber(src)
    local empFirst  = empPly.PlayerData.charinfo.firstname
    local empLast   = empPly.PlayerData.charinfo.lastname

    -- Add employee as contact on customer phone
    exports['lb-phone']:AddContact(phoneNumber, {
        number    = empNumber or '555-0000',
        firstname = empFirst .. ' (' .. Config.JobName .. ')',
        lastname  = empLast,
    })

    -- Welcome SMS
    if empNumber then
        local welcomeMsg = Locale('activate_welcome_sms', empFirst)
        exports['lb-phone']:SendMessage(empNumber, phoneNumber, welcomeMsg)
    end

    -- Activation fee
    if Config.ActivationFee and Config.ActivationFee > 0 then
        local targetPly = GetPlayer(targetSrc)
        if targetPly then
            local ok = targetPly.Functions.RemoveMoney('cash', Config.ActivationFee, 'phone-activation-fee')
            if ok then
                exports['lb-phone']:AddTransaction(phoneNumber, -Config.ActivationFee,
                    Locale('activate_fee_charged', Config.ActivationFee))
                if empNumber then
                    exports['lb-phone']:AddTransaction(empNumber, Config.ActivationFee,
                        'Activated: ' .. phoneNumber)
                end
            end
        end
    end

    LogAction(src, 'ACTIVATE',
        ('Phone: %s | Customer: %s %s'):format(phoneNumber, data.firstname, data.lastname or ''))

    TriggerClientEvent('qb-phonecompany:client:activationResult', src, true, phoneNumber)
end)

-----------------------------------------------------------
-- FACTORY RESET
-----------------------------------------------------------

RegisterNetEvent('qb-phonecompany:server:factoryReset', function(phoneNumber, reason)
    local src = source
    if not CanDo(src, 'repair') then return end

    phoneNumber = tostring(phoneNumber):gsub('%s', '')

    local settings = exports['lb-phone']:GetSettings(phoneNumber)
    if not settings then
        TriggerClientEvent('qb-phonecompany:client:resetResult', src, false, phoneNumber)
        return
    end

    exports['lb-phone']:FactoryReset(phoneNumber)

    -- Notify owner if online
    local targetSrc = exports['lb-phone']:GetSourceFromNumber(phoneNumber)
    if targetSrc then
        TriggerClientEvent('QBCore:Notify', targetSrc, Locale('reset_owner_notify'), 'error', 7000)
    end

    LogAction(src, 'FACTORY_RESET',
        ('Phone: %s | Reason: %s'):format(phoneNumber, reason or 'N/A'))

    TriggerClientEvent('qb-phonecompany:client:resetResult', src, true, phoneNumber)
end)

-----------------------------------------------------------
-- PIN / SECURITY RESET
-----------------------------------------------------------

RegisterNetEvent('qb-phonecompany:server:resetPin', function(phoneNumber)
    local src = source
    if not CanDo(src, 'pin_reset') then return end

    phoneNumber = tostring(phoneNumber):gsub('%s', '')

    local pin = exports['lb-phone']:GetPin(phoneNumber)
    if not pin then
        TriggerClientEvent('qb-phonecompany:client:pinResetResult', src, false, phoneNumber)
        return
    end

    exports['lb-phone']:ResetSecurity(phoneNumber)

    LogAction(src, 'PIN_RESET', ('Phone: %s'):format(phoneNumber))

    TriggerClientEvent('qb-phonecompany:client:pinResetResult', src, true, phoneNumber)
end)

-----------------------------------------------------------
-- INVESTIGATE
-----------------------------------------------------------

RegisterNetEvent('qb-phonecompany:server:investigate', function(phoneNumber, app)
    local src = source
    if not CanDo(src, 'investigate') then return end

    phoneNumber = tostring(phoneNumber):gsub('%s', '')

    local username = exports['lb-phone']:GetSocialMediaUsername(phoneNumber, app)
    if not username then
        TriggerClientEvent('qb-phonecompany:client:investigationResult', src, nil)
        return
    end

    local verified = false
    for _, a in ipairs(Config.SocialApps) do
        if a.value == app and a.canVerify then
            verified = exports['lb-phone']:IsVerified(app, username)
            break
        end
    end

    LogAction(src, 'INVESTIGATE',
        ('Phone: %s | App: %s | Username: %s | Verified: %s'):format(
            phoneNumber, app, username, tostring(verified)))

    TriggerClientEvent('qb-phonecompany:client:investigationResult', src, {
        app      = app,
        number   = phoneNumber,
        username = username,
        verified = verified,
    })
end)

-----------------------------------------------------------
-- GET VERIFY INFO  (by phone number → client shows picker)
-----------------------------------------------------------

RegisterNetEvent('qb-phonecompany:server:getVerifyInfo', function(phoneNumber, app)
    local src = source
    if not CanDo(src, 'toggle_verified') then return end

    -- Check app supports verify
    local appSupported = false
    for _, a in ipairs(Config.SocialApps) do
        if a.value == app and a.canVerify then appSupported = true break end
    end
    if not appSupported then
        lib.notify(src, { title = Locale('menu_verify_header'), description = Locale('verify_no_app'), type = 'error' })
        return
    end

    phoneNumber = tostring(phoneNumber):gsub('%s', '')
    local username = exports['lb-phone']:GetSocialMediaUsername(phoneNumber, app)

    if not username then
        TriggerClientEvent('qb-phonecompany:client:showVerifyPicker', src, app, nil, false)
        return
    end

    local isVerified = exports['lb-phone']:IsVerified(app, username)
    TriggerClientEvent('qb-phonecompany:client:showVerifyPicker', src, app, username, isVerified)
end)

-- GET VERIFY INFO by username directly
RegisterNetEvent('qb-phonecompany:server:getVerifyInfoByUsername', function(username, app)
    local src = source
    if not CanDo(src, 'toggle_verified') then return end

    local appSupported = false
    for _, a in ipairs(Config.SocialApps) do
        if a.value == app and a.canVerify then appSupported = true break end
    end
    if not appSupported then return end

    local isVerified = exports['lb-phone']:IsVerified(app, username)
    TriggerClientEvent('qb-phonecompany:client:showVerifyPicker', src, app, username, isVerified)
end)

-----------------------------------------------------------
-- TOGGLE VERIFIED
-----------------------------------------------------------

RegisterNetEvent('qb-phonecompany:server:toggleVerified', function(app, username, grant)
    local src = source
    if not CanDo(src, 'toggle_verified') then return end

    -- Check account exists
    local currentState = exports['lb-phone']:IsVerified(app, username)

    -- If trying to grant but already verified, or revoke but not verified → skip
    if grant == currentState then
        TriggerClientEvent('qb-phonecompany:client:verifyResult', src, false, grant and 'grant' or 'revoke', username, app)
        return
    end

    local ok = exports['lb-phone']:ToggleVerified(app, username, grant)

    if ok then
        LogAction(src, grant and 'VERIFY_GRANT' or 'VERIFY_REVOKE',
            ('App: %s | Username: @%s'):format(app, username))
    end

    TriggerClientEvent('qb-phonecompany:client:verifyResult', src, ok, grant and 'grant' or 'revoke', username, app)
end)

-----------------------------------------------------------
-- BROADCAST
-----------------------------------------------------------

RegisterNetEvent('qb-phonecompany:server:sendBroadcast', function(data)
    local src = source

    local feature = data.emergency and 'emergency' or 'notify'
    if not CanDo(src, feature) then return end

    if not data or not data.title or data.title == '' then return end

    if data.emergency then
        -- Per-player emergency banners
        local players = QBCore.Functions.GetPlayers()
        for _, pSrc in ipairs(players) do
            exports['lb-phone']:EmergencyNotification(pSrc, {
                title   = data.title,
                content = data.content or '',
                icon    = data.icon or 'warning',
            })
        end
        LogAction(src, 'EMERGENCY_BROADCAST',
            ('Title: %s | Msg: %s'):format(data.title, data.content or ''))
        TriggerClientEvent('qb-phonecompany:client:notifyResult', src, true, true)
    else
        exports['lb-phone']:NotifyEveryone('online', {
            app     = data.app,
            title   = data.title,
            content = data.content or '',
        })
        LogAction(src, 'BROADCAST',
            ('App: %s | Title: %s | Msg: %s'):format(data.app, data.title, data.content or ''))
        TriggerClientEvent('qb-phonecompany:client:notifyResult', src, true, false)
    end
end)
