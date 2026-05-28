---@omw-context local | global
local vfs = require("openmw.vfs")
local markup = require("openmw.markup")

local parser = {}

parser.parse = function()
    local totalContent = {}
    for fileName in vfs.pathsWithPrefix("scripts/FieldDressing/content") do
        if not fileName then goto continue end

        local file = vfs.open(fileName)
        local content = file:read()
        file:close()

        if not content then goto continue end

        local contentList = markup.decodeYaml(content)
        for _, entry in ipairs(contentList) do
            totalContent[entry.id] = entry.drops
        end

        ::continue::
    end
    return totalContent
end

return parser
