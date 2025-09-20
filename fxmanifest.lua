fx_version "cerulean"

author 'OrigenNetwork'
game "gta5"
version '1.0.6'

shared_scripts {
    '@ox_lib/init.lua',
    "locales.lua",
    "init.lua",
    "radio/config.lua",
    "config/*.lua"
}

client_scripts {
    "client/functions.lua",
    "client/camera.lua",
    "client/gangs/*.lua",
    "client/labs/*.lua",
    "client/drugs/*.lua",
    "client/spray/*.lua",
    "custom/client.lua",
    "custom/client/**.lua",
    "radio/client/**/*.lua",
    "client/inventory.lua",
    "client/interaction.lua",
}

server_scripts {
    "@oxmysql/lib/MySQL.lua",
    "custom/server.lua",
    "custom/server/**.lua",
    "server/functions.lua",
    "server/camera.lua",
    "server/drugs/*.lua",
    "server/gangs/*.lua",
    "server/labs/*.lua",
    "server/spray/*.lua",
    "radio/server/**/*.lua",
    "server/inventory.lua",
}

files {
    "html/**/*",
}

ui_page "html/index.html"

-- Escrow
lua54 'yes'

dependencies {
    "oxmysql",
    "pma-voice"
}

escrow_ignore {
    "config/*.lua",
    "custom/*.lua",
    "custom/client/*.lua",
    "custom/server/*.lua",
    "radio/config.lua",
    'items.lua',
    'locales.lua',
}

dependency '/assetpacks'
dependency '/assetpacks'