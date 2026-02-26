# qb-phonecompany

> A full-featured Phone Company job resource for **QBCore** servers using **lb-phone**, **ox_lib**, **ox_target** and **ox_inventory**.

---

## What Is This?

**qb-phonecompany** turns the classic roleplay concept of a phone store into a fully functional, grade-gated job on your QBCore server. Employees interact with customers' phones directly through **lb-phone's server-side exports**, meaning every action (activating a phone, wiping data, investigating accounts) has a real effect on the phone system — not just a cosmetic animation.

The resource is built entirely on the **ox stack** (ox_lib, ox_target, ox_inventory) for modern, clean UI and interaction, and ships with full **English and French localization** so it's ready to publish and share out of the box.

---

## How It Works — Feature by Feature

### ✅ Phone Activation  *(Grade 0+)*
A customer walks in wanting their new phone set up. The employee opens the activation dialog, enters the customer's phone number and name, and the script:
- Validates the phone is online, reachable, and not in airplane mode or dead
- Adds the employee as a saved contact on the **customer's phone** automatically
- Sends the customer a **welcome SMS** from the employee's own number
- Charges a configurable **activation fee** directly from the customer's cash and logs a wallet transaction on both phones

### 🔧 Factory Reset  *(Grade 1+)*
Used when a customer's phone is corrupted, stolen, or being resold. The employee enters the phone number and a reason, confirms via an alert dialog, and the script calls `lb-phone:FactoryReset` to **completely wipe the phone** — contacts, messages, app accounts, everything. The customer (if online) receives an in-game notification that their phone was reset by a technician.

### 🔑 Clear PIN / Security  *(Grade 1+)*
If a customer forgot their PIN, a Senior Technician can look up their phone number and call `lb-phone:ResetSecurity` to remove the lock. Quick, logged, and grade-gated so not every employee can do it.

### 🔍 Investigate Account  *(Grade 2+)*
Designed for roleplay investigation scenarios (or just internal management). An Investigator enters a phone number and selects a social media app (InstaPic, Birdy, Trendy, DarkChat, or Mail). The script uses `lb-phone:GetSocialMediaUsername` and `lb-phone:IsVerified` to return the account username and verified status, displayed in a clean ox_lib alert dialog.

### ✅ Toggle Verified Badge  *(Grade 2+)*
Investigators can grant or revoke the verified badge on **InstaPic, Birdy, and Trendy** accounts. They can look up the account by phone number (username resolved automatically) or enter a username directly. The picker shows the current verified state and disables the irrelevant button — you can't grant a badge that's already granted.

### 📢 Company Broadcast  *(Grade 3+)*
Managers can send a push notification to all currently online players through any configured app (e.g. Settings, Mail). Uses `lb-phone:NotifyEveryone` — the message shows up as a real phone notification for every player.

### 🚨 Emergency Alert  *(Grade 3+)*
A step above the regular broadcast. Uses `lb-phone:EmergencyNotification` on each online player to display the full **red emergency banner** on their phone screen. Managers can choose the alert icon (⚠️ Warning or 🚨 Danger), set a title and message.

---

## How Employees Access the Features

There are **three ways** to open the job menus, all showing only the options the employee's grade allows:

1. **ox_target** — Walk up to the laptop prop at the office and press the interaction key
2. **Radial Menu** — A "Phone Company" sub-menu appears in the `ox_lib` radial wheel automatically when the player is on duty
3. **Commands** — Every feature has its own chat command for quick access (see Commands section below)
4. **Keybind** — Default **F6** opens the full terminal, rebindable in GTA V key settings

---

## Dependencies

| Resource | Version | Required |
|---|---|---|
| [qb-core](https://github.com/qbcore-framework/qb-core) | latest | ✅ |
| [lb-phone](https://lbphone.com) | latest | ✅ |
| [ox_lib](https://github.com/overextended/ox_lib) | ≥ 3.0 | ✅ |
| [ox_target](https://github.com/overextended/ox_target) | latest | ✅ |
| [ox_inventory](https://github.com/overextended/ox_inventory) | latest | ✅ |
| [oxmysql](https://github.com/overextended/oxmysql) | latest | ✅ |

---

## Installation

1. Drop `qb-phonecompany` into your `resources/` folder.
2. Add `ensure qb-phonecompany` to `server.cfg` **after** `qb-core`, `lb-phone`, `ox_lib`, `ox_target`, and `ox_inventory`.
3. Add the `phonecompany` job to your database or `qb-core/shared/jobs.lua`:
4. Install Morero's Digital Den (Free) from: https://forum.cfx.re/t/mlo-digital-den-map/5321588

```lua
['phonecompany'] = {
    label = 'Phone Company',
    defaultDuty = true,
    offDutyPay  = false,
    grades = {
        ['0'] = { name = 'Technician',         payment = 80  },
        ['1'] = { name = 'Senior Technician',   payment = 120 },
        ['2'] = { name = 'Investigator',        payment = 160 },
        ['3'] = { name = 'Manager',             payment = 220 },
    },
},
```

5. Set `Config.WorkLocation` in `shared/config.lua` to your desk prop position.
6. Restart the resource.

---

## Features

| Feature | Grade | Description |
|---|---|---|
| ✅ Activate Phone  | 0+ | Set up a phone, add employee contact, send welcome SMS, charge fee |
| 🔧 Factory Reset   | 1+ | Wipe all data from a phone (with confirmation dialog) |
| 🔑 Clear PIN       | 1+ | Remove security PIN from a phone |
| 🔍 Investigate     | 2+ | Look up social media username + verified status by phone number |
| ✅ Toggle Verified | 2+ | Grant or revoke verified badge on InstaPic / Birdy / Trendy |
| 📢 Broadcast       | 3+ | Send a notification to all online players |
| 🚨 Emergency Alert | 3+ | Send a full emergency banner to all online players |

---

## Access Methods

### ox_target
Click the laptop prop at `Config.WorkLocation`.

### Radial Menu
The resource adds a **Phone Company** sub-menu to `ox_lib`'s radial wheel automatically when the player is on duty. Only options available for the player's grade are shown.

### Commands
| Command | Grade | Description |
|---|---|---|
| `/pcterminal` | any employee | Open the full terminal menu |
| `/pcactivate` | 0+ | Quick activate dialog |
| `/pcreset` | 1+ | Quick repair/reset menu |
| `/pcinvestigate` | 2+ | Quick investigate dialog |
| `/pcverify` | 2+ | Toggle verified menu |
| `/pcbroadcast` | 3+ | Send broadcast |
| `/pcemergency` | 3+ | Send emergency alert |
| `/pcduty` | any employee | Toggle on/off duty |

### Keybind
Default: **F6** — opens the terminal menu when on duty. Rebindable in GTA V key settings.

---

## Configuration

```lua
Config.JobName        -- QBCore job name  (default: 'phonecompany')
Config.PhoneItem      -- ox_inventory item name for the phone
Config.Grades         -- Minimum grade.level per feature
Config.WorkLocation   -- vector4 of the desk prop
Config.ActivationFee  -- Cash charged on activation (0 = free)
Config.SocialApps     -- Apps shown in investigation / verify menus
Config.NotifyApps     -- Apps available for standard broadcast
Config.LogMode        -- 'print' | 'discord' | 'both'
Config.DiscordWebhook -- Discord webhook URL (when LogMode includes 'discord')
Config.Locale         -- Language: 'en' or 'fr' (or add your own)
```

---

## Localization

All strings live in `locales/en.lua` and `locales/fr.lua`.  
To add a new language:
1. Copy `locales/en.lua` to `locales/xx.lua`
2. Translate every value
3. Set `Config.Locale = 'xx'`

Pull requests for additional translations are welcome!

---

## Logging

All employee actions are logged with the player's name and identifiers.

- **Console only** (default): `Config.LogMode = 'print'`
- **Discord only**: `Config.LogMode = 'discord'` + fill in `Config.DiscordWebhook`
- **Both**: `Config.LogMode = 'both'`

---

## License

MIT — free to use, modify, and distribute.