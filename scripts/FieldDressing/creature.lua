---@omw-context local
local I = require("openmw.interfaces")
local self = require("openmw.self")

I.Combat.addOnHitHandler(function (attack)
    print(self.type.isDead(self))
end)