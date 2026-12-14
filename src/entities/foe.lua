local Entity = require "src.entities.Entity"
local StateMachine       = require "src.components.StateMachine"
local Foe = setmetatable({}, Entity)
Foe.__index = Foe

function Foe.new(scene, x, y, config, scale)
    local self = setmetatable({}, Foe)

    Entity.init(self, scene, x, y, config, scale)

    self.statemachine = StateMachine.new(self, config.statemachine, self.parentScene.player)
    
    self:load()

    return self
end

function Foe:load()
    
end

function Foe:update(dt)
    Entity.update(self, dt)
    if self.statemachine then
        self.statemachine:update(dt)
    end
end

return Foe
