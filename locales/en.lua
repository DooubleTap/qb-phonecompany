Locales = Locales or {}
Locales['en'] = {
    -- ── General ──────────────────────────────────────────────────────────
    ['not_employee']            = 'You are not employed at the phone company.',
    ['no_permission']           = 'You do not have permission to do that.',
    ['action_success']          = 'Action completed successfully.',
    ['action_failed']           = 'Action failed. Please try again.',
    ['invalid_number']          = 'Invalid or unknown phone number.',
    ['phone_airplane_mode']     = 'That phone is currently in airplane mode.',
    ['phone_is_dead']           = 'That phone has no battery.',
    ['close']                   = 'Close',
    ['back']                    = '← Back',
    ['confirm']                 = 'Confirm',
    ['cancel']                  = 'Cancel',
    ['yes']                     = 'Yes',
    ['no']                      = 'No',

    -- ── Menu headers ─────────────────────────────────────────────────────
    ['menu_main_header']        = '📱 Phone Company Terminal',
    ['menu_main_sub']           = 'Select a service to perform',
    ['menu_repair_header']      = '🔧 Repair & Reset',
    ['menu_investigate_header'] = '🔍 Account Investigation',
    ['menu_verify_header']      = '✅ Manage Verified Status',
    ['menu_notify_header']      = '📢 Company Broadcast',
    ['menu_app_select_header']  = 'Select Application',

    -- ── Menu item labels ──────────────────────────────────────────────────
    ['menu_activate_label']     = '✅ Activate Phone',
    ['menu_activate_desc']      = 'Set up a new phone for a customer',
    ['menu_repair_label']       = '🔧 Repair / Reset',
    ['menu_repair_desc']        = 'Factory reset or clear the PIN on a phone',
    ['menu_factory_label']      = '🗑️  Factory Reset',
    ['menu_factory_desc']       = 'Wipe all data from a phone — cannot be undone',
    ['menu_pin_label']          = '🔑 Clear PIN / Security',
    ['menu_pin_desc']           = 'Remove the PIN lock from a phone',
    ['menu_investigate_label']  = '🔍 Investigate Account',
    ['menu_investigate_desc']   = 'Look up social media accounts by phone number',
    ['menu_verify_label']       = '✅ Toggle Verified Badge',
    ['menu_verify_desc']        = 'Grant or revoke verified status on a social app',
    ['menu_notify_label']       = '📢 Send Broadcast',
    ['menu_notify_desc']        = 'Send a push notification to all online players',
    ['menu_emergency_label']    = '🚨 Emergency Alert',
    ['menu_emergency_desc']     = 'Send an emergency alert banner to all online players',

    -- ── Input dialogs ─────────────────────────────────────────────────────
    ['input_phone_number']      = 'Phone Number',
    ['input_phone_placeholder'] = 'e.g. 555-1234',
    ['input_firstname']         = 'Customer First Name',
    ['input_lastname']          = 'Customer Last Name (optional)',
    ['input_reason']            = 'Reason (for logs)',
    ['input_reason_placeholder']= 'e.g. Damaged device',
    ['input_title']             = 'Notification Title',
    ['input_title_placeholder'] = 'e.g. Service Update',
    ['input_message']           = 'Message',
    ['input_message_placeholder']= 'e.g. Scheduled maintenance tonight at 3AM...',
    ['input_alert_title_ph']    = 'e.g. Network Outage',
    ['input_alert_msg_ph']      = 'e.g. We are experiencing issues in your area.',
    ['input_username']          = 'Username',
    ['input_username_ph']       = 'e.g. johndoe99',

    -- ── Activation ───────────────────────────────────────────────────────
    ['activate_success']        = 'Phone %s has been successfully activated!',
    ['activate_fail']           = 'Could not activate phone %s.',
    ['activate_fee_charged']    = '$%d activation fee charged.',
    ['activate_welcome_sms']    = 'Welcome! Your phone has been activated by %s at the Phone Company. Contact us if you need support. 📱',

    -- ── Factory Reset ─────────────────────────────────────────────────────
    ['reset_confirm_header']    = '⚠️  Confirm Factory Reset',
    ['reset_confirm_desc']      = 'This will WIPE all data on phone %s. This cannot be undone!',
    ['reset_confirm_btn']       = 'Yes – Reset %s',
    ['reset_success']           = 'Phone %s has been factory reset.',
    ['reset_fail']              = 'Failed to reset phone %s.',
    ['reset_owner_notify']      = 'Your phone has been factory reset by a technician.',

    -- ── PIN Reset ────────────────────────────────────────────────────────
    ['pin_reset_success']       = 'PIN cleared for phone %s.',
    ['pin_reset_fail']          = 'Failed to clear PIN for phone %s. No PIN may be set.',

    -- ── Investigation ─────────────────────────────────────────────────────
    ['investigate_result_header'] = '🔍 Investigation Result',
    ['investigate_app']         = 'App',
    ['investigate_number']      = 'Phone Number',
    ['investigate_username']    = 'Username',
    ['investigate_verified']    = 'Verified',
    ['investigate_no_account']  = 'No account found for that phone number on %s.',
    ['investigate_yes']         = 'Yes ✅',
    ['investigate_no']          = 'No ❌',

    -- ── Toggle Verified ───────────────────────────────────────────────────
    ['verify_by_number_label']  = 'By Phone Number',
    ['verify_by_number_desc']   = 'Look up the username automatically from a phone number',
    ['verify_by_username_label']= 'By Username',
    ['verify_by_username_desc'] = 'Enter the username directly',
    ['verify_grant_label']      = '✅ Grant Verified Badge',
    ['verify_grant_desc']       = 'Mark this account as verified',
    ['verify_revoke_label']     = '❌ Revoke Verified Badge',
    ['verify_revoke_desc']      = 'Remove the verified badge from this account',
    ['verify_already_verified'] = '%s (@%s) is already verified.',
    ['verify_not_verified']     = '%s (@%s) is not currently verified.',
    ['verify_grant_success']    = '✅ Verified badge granted to @%s on %s.',
    ['verify_revoke_success']   = '❌ Verified badge revoked from @%s on %s.',
    ['verify_fail']             = 'Failed to update verified status for @%s.',
    ['verify_no_app']           = 'That app does not support verified badges.',
    ['verify_no_account']       = 'No account found for @%s on %s.',

    -- ── Broadcast / Notify ────────────────────────────────────────────────
    ['notify_success']          = 'Broadcast sent to all online players.',
    ['notify_fail']             = 'Failed to send broadcast.',
    ['emergency_success']       = 'Emergency alert sent to all online players.',

    -- ── Radial menu ───────────────────────────────────────────────────────
    ['radial_open_terminal']    = 'Phone Terminal',
    ['radial_quick_activate']   = 'Quick Activate',
    ['radial_quick_reset']      = 'Quick Reset',
    ['radial_quick_investigate']= 'Quick Investigate',
    ['radial_duty']             = 'Toggle Duty',

    -- ── Misc ──────────────────────────────────────────────────────────────
    ['on_duty']                 = 'You are now on duty.',
    ['off_duty']                = 'You are now off duty.',
    ['no_phone_item']           = 'You need a phone to do that.',
}
