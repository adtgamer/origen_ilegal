Config.Debug = false -- Set to true if you want to see debug messages in the console

Config.Locales = 'en' -- Available: en, es | You can add your own locales in locales.lua

Config.webhookPhoto = 'YOUR_WEBHOOK_PHOTO' -- Webhook photo for the logs

Config.CustomNotify = false -- Set to true if you want to use your own notification system

Config.OrigenNotify = false -- Set to true if you want to use the origen notification system

Config.KeyMenu = 'F7' -- Key to open the menu

Config.OldOrigenInventory = false -- Set to true if you want to use the old origen inventory system

Config.EnableAutoMeCommands = true

Config.ESXMoneyAccount = 'money'

Config.Phone    = 'qs-smartphone-pro'
Config.Clothes  = '0r-clothing' -- ou 'qb-clothing', 'fivem-appearance'
Config.Fuel     = 'cdn-fuel'
Config.Inventory = 'qb-inventory'       -- ou 'qb-inventory', etc.
Config.CustomInventory = false -- Set to true if you want to use your own inventory system if false, it will use the default framework inventory
Config.CustomNotify = false -- Set to true if you want to use your own notification system if false, it will use the default framework notification
Config.CustomMarker = false -- Set to true if you want to use your own marker system if false, it will use the default framework marker
Config.ox_inventory_qb = false -- Set to true if you use new ox_inventory with qb-core

Config.StashesSetting = {
    ['safe'] = {
        slots = 12,
        weight = 100000
    },
    ['warehouse'] = {
        slots = 50,
        weight = 100000
    },
}

Config.GroupPermissions = {
    'god',
    'admin',
    'superadmin',
}

Config.AdminPanel = {
    command = 'ilegalpanel', -- Set the command to open the admin panel
    command_help = 'Open the admin panel (Only for staff members)', -- Set the help message for the command
}

Config.PermissionsCommand = {
    Setgang = 'mod',
    Removegang = 'mod',
    Givegang = 'admin',
    Setgangmember = 'mod',
    Addgangmember = 'mod',
}

Config.GarageSystem = {
    onlyOwnerGangGarage = false, -- Set to true if you want to allow only the owner vehicle to inser the vehicle in the garage, if false, all vehicles will be allowed
    esxMenuAlign = 'top-right', -- Set the position of the menu, available: top-left | top-right | bottom-left | bottom-right | center |
    oxMenu = { --! Comming soon, no available yet
        enable = false, -- Set to true if you want to use ox_lib for the garage menu (If your set true, you need uncoment the ox_lib in the fxmanifest.lua)
        menuPosition = 'top-right', -- Set the position of the menu, available: 'top-left' or 'top-right' or 'bottom-left' or 'bottom-right'
    },
    blockOtherPlayerVehicles = true, -- If it is in true, do not let vehicles from other players in the band's garage
    blackListVehicles = { -- Add the vehicles that you want to block in the garage
        'police',
        'ambulance',
    },
}