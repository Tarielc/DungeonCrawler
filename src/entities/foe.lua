local Entity = require "src.entities.Entity"
local FoeStateMachine       = require "src.components.FoeStateMachine"
local Foe = setmetatable({}, Entity)
Foe.__index = Foe

function Foe.new(scene, x, y, config, scale, difficultyModifier)
    local self = setmetatable({}, Foe)

    self.difficultyModifier = difficultyModifier

    Entity.init(self, scene, x, y, config, scale)

    self.statemachine = FoeStateMachine.new(self, config.statemachine, self.parentScene.player)
    
    self:load()

    return self
end

function Foe:load()
    
end

function Foe:takeDamage(dmg)
    local damaged, lethal = Entity.takeDamage(self, dmg)
    if lethal then
        self.statemachine:enterDeath()
    elseif damaged then
        self.statemachine:enterHurt()
    end
    return damaged, lethal
end

-- function Foe:update(dt)
--     if self.statemachine then
--         self.statemachine:update(dt)
--     end
--     Entity.update(self, dt)
-- end

return Foe
