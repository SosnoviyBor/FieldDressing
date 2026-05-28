---@omw-context global
local I = require("openmw.interfaces")
local types = require("openmw.types")

local contentParser = require("scripts.FieldDressing.utils.contentParser")
local huntableCreatures = contentParser.parse()

-- block activation if the creature can be dissected
I.Activation.addHandlerForType(types.Creature, function(object, actor)
    return not huntableCreatures[object.recordId]
end)
