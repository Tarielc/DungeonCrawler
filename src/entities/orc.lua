local Entity = require "src.entities.Entity"
local Orc = setmetatable({}, Entity)
Orc.__index = Orc

function Orc.new(scene, x, y, config, scale)
    local self = setmetatable({}, Orc)

    Entity.init(self, scene, x, y, config, scale)

    self:load()

    return self
end

function Orc:load()
    self.something = "no"
end

return Orc
