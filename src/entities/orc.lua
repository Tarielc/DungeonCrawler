local Entity = require "src.entities.Entity"
local StateMachine       = require "src.components.StateMachine"
local Orc = setmetatable({}, Entity)
Orc.__index = Orc

function Orc.new(scene, x, y, config, scale)
    local self = setmetatable({}, Orc)

    Entity.init(self, scene, x, y, config, scale)

    self.statemachine = StateMachine.new(self, config.statemachine, self.parentScene.player)
    
    self:load()

    return self
end

function Orc:load()
    
end

function Orc:update(dt)
    Entity.update(self, dt)
    if self.statemachine then
        self.statemachine:update(dt)
    end
end

return Orc
