---@omw-context player
local I = require("openmw.interfaces")

local deps = require("scripts.FieldDressing.utils.dependencies")

deps.checkAll("Field Dressing", {
    {
        plugin = "CharacterTraitsFramework.omwscripts",
        ---@diagnostic disable-next-line: undefined-field
        interface = I.CharacterTraits,
    },
    {
        plugin = "FollowerDetectionUtil.omwscripts",
        interface = true,
    }
})
