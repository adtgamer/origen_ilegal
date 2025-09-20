Config.Gangs = {}

Config.Gangs.MinPlySpray = 2 -- Mínimo de jugadores para poder capturar/borrar un territorio

Config.CustomGarageSystem = false -- If you enable this, you need to configure the custom/client.lua file

Config.MaxMembersGang = {
    enable = true, --? Enable or disable the limit of members in a gang
    max = 10,  --? Default maximum members in a gang
    commands = {
        ['setgangmember'] = 'setgangmember', --? Command to set the number of members in a gang
        ['addgangmember'] = 'addgangmember', --? Command to add a member to a gang
    }
}

Config.PayWithBlackMoney = { -- If you enable this, check that the functions in the custom/server.lua are correct with your black money system
    labs = false,
    upgrades = false,
    modules = false,
    spray = false,
}

Config.Gangs.Markers = {
    ["garage"] = {
        label = "Garage",
        radius = 2.5,
        useheading = true
    },
    ["gang_garage"] = {
        label = "Group Garage",
        radius = 2.5,
        useheading = true
    },
    ["stash"] = {
        label = "Warehouse",
        radius = 1.0,
    },
    ["clothing"] = {
        label = "Locker room",
        radius = 1.0,
    },
    ["stash_safe"] = {
        label = "Safe",
        radius = 1.0,
    },
    ["weed"] = {
        label = "Marijuana laboratory",
        radius = 1.0,
        pay = 100000,
        focus = true
    },
    ["meth"] = {
        label = "Meth Lab",
        radius = 1.0,
        pay = 100000,
        focus = true
    },
    ["coke"] = {
        label = "Cocaine laboratory",
        radius = 1.0,
        pay = 100000,
        focus = true
    },
    ["bunker"] = {
        label = "Weapons bunker",
        radius = 1.0,
        pay = 100000,
        focus = true
    }
}

Config.Gangs.TerritoryRadius = 75

Config.Gangs.TerritoryCaptureTime = 10000 -- Milisegundos

Config.Gangs.LevelFactor = 500

Config.Gangs.Activity = {
    -- DROGAS
    ["maria"] = {
        title = "Marijuana",
        levels = {
            "Beginner",
            "Rookie",
            "Intermediate",
            "Advanced",
            "Expert",
            "Teacher",
            "Legend"
        },
        category = "drugs",
        minlevel = {
            type = "maria",
            level = 6
        },
        xp = 50,
        order = 1
    },
    ["meta"] = {
        title = "Methamphetamine",
        levels = {
            "Beginner",
            "Rookie",
            "Intermediate",
            "Advanced",
            "Expert",
            "Teacher",
            "Legend"
        },
        category = "drugs",
        minlevel = {
            type = "maria",
            level = 6
        },
        xp = 50,
        order = 2
    },
    ["coca"] = {
        title = "Cocaine",
        levels = {
            "Beginner",
            "Rookie",
            "Intermediate",
            "Advanced",
            "Expert",
            "Teacher",
            "Legend"
        },
        category = "drugs",
        minlevel = {
            type = "meta",
            level = 6
        },
        xp = 50,
        order = 3
    },
    -- Armas
    ["weapons"] = {
        title = "Carrera armamentística",
        levels = {
            "Initiator",
            "Amateur",
            "Rookie",
            "Beginner",
            "Apprentice",
            "Student",
            "Intermediate",
            "Making progress",
            "Advanced",
            "Expert",
            "Teacher",
            "Virtuous",
            "Skilled",
            "Outstanding",
            "Outstanding",
            "Experienced",
            "Proficient",
            "Professional",
            "Accomplished",
            "Unmatched",
            "Legend",
            "Mythical",
            "Transcendent",
            "Supreme",
            "Elite",
            "Invincible",
            "Only",
            "Eminent",
            "Outstanding",
            "Outstanding",           
        },
        category = "weapons",
        description = "Craft weapons to improve your arms race",
        img = "./assets/imgLocales/80Lnv3V.png",
        minlevel = {
            type = "gang",
            level = 0
        },
        xp = 50,
        order = 16
    }
}

Config.GangMultifrec = {
    "Frequency 1",
    "Frequency 2",
    "Frequency 3",
    "Frequency 4",
    "Frequency 5",
    "Frequency 6",
    "Frequency 7",
    "Frequency 8",
    "Frequency 9",
    "Frequency 10"
}