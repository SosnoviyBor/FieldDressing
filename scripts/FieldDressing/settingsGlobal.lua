---@omw-context global
---@diagnostic disable: missing-fields
local I = require('openmw.interfaces')

I.Settings.registerGroup {
    key = 'SettingsFieldDressing_',
    page = 'FieldDressing',
    l10n = 'FieldDressing',
    name = '_groupName',
    permanentStorage = true,
    order = 1,
    settings = {
        -- {
        --     key = 'disobeyChance',
        --     name = 'disobeyChance_name',
        --     renderer = 'number',
        --     integer = false,
        --     default = 20,
        -- },
    }
}
