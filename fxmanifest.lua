fx_version 'cerulean'
game 'gta5'

author 'DooubleTap'
description 'Phone Company Job – lb-phone + ox stack'
version '1.1.0'
repository 'https://github.com/DooubleTap/qb-phonecompany'

shared_scripts {
    '@ox_lib/init.lua',
    'shared/config.lua',
    'shared/utils.lua',
}

client_scripts {
    'locales/*.lua',
    'client/main.lua',
    'client/menus.lua',
    'client/radial.lua',
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'locales/*.lua',
    'server/main.lua',
    'server/logs.lua',
}

lua54 'yes'
