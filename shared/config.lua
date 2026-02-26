Config = {}

-----------------------------------------------------------
-- Framework / core identifiers
-----------------------------------------------------------
Config.JobName      = 'phonecompany'    -- QBCore job name
Config.PhoneItem    = 'phone'           -- ox_inventory item name for the phone

-----------------------------------------------------------
-- Grade thresholds  (minimum grade.level required)
-----------------------------------------------------------
Config.Grades = {
    activate        = 0,   -- Any employee
    repair          = 1,   -- Senior tech +
    pin_reset       = 1,   -- Senior tech +
    investigate     = 2,   -- Investigator +
    toggle_verified = 2,   -- Investigator +
    notify          = 3,   -- Manager +
    emergency       = 3,   -- Manager +
}

-----------------------------------------------------------
-- Work terminal location (vector4)
-----------------------------------------------------------
Config.WorkLocation = vector4(130.02, -1289.73, 29.27, 271.0)

-----------------------------------------------------------
-- Blip
-----------------------------------------------------------
Config.Blip = {
    sprite  = 521,
    color   = 3,
    scale   = 0.8,
}

-----------------------------------------------------------
-- ox_target interaction distance
-----------------------------------------------------------
Config.TargetDist = 2.0

-----------------------------------------------------------
-- Static prop spawned at the work terminal
-----------------------------------------------------------
Config.DeskProp = `prop_laptop_01a`

-----------------------------------------------------------
-- Activation fee charged to the customer (0 = free)
-----------------------------------------------------------
Config.ActivationFee = 150

-----------------------------------------------------------
-- Social media apps available for investigation / verify
-----------------------------------------------------------
Config.SocialApps = {
    { label = 'InstaPic',   value = 'instapic',  canVerify = true  },
    { label = 'Birdy',      value = 'birdy',     canVerify = true  },
    { label = 'Trendy',     value = 'trendy',    canVerify = true  },
    { label = 'DarkChat',   value = 'darkchat',  canVerify = false },
    { label = 'Mail',       value = 'mail',      canVerify = false },
}

-----------------------------------------------------------
-- Notification apps available for broadcasts
-----------------------------------------------------------
Config.NotifyApps = {
    { label = 'System (Settings)',  value = 'Settings'  },
    { label = 'Mail',               value = 'Mail'      },
}

-----------------------------------------------------------
-- Logging
-- 'print'   = server console only
-- 'discord' = webhook (fill Config.DiscordWebhook)
-- 'both'    = both
-----------------------------------------------------------
Config.LogMode        = 'print'
Config.DiscordWebhook = ''          -- Discord webhook URL if LogMode includes 'discord'
Config.LogColor       = 3447003     -- Embed colour (blue)

-----------------------------------------------------------
-- Locale  (file must exist in locales/<lang>.lua)
-----------------------------------------------------------
Config.Locale = 'fr'
