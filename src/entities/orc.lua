local Entity = require "src.entities.Entity"
local Orc = setmetatable({}, Entity)
Orc.__index = Orc

function Orc.new(spriteSheet, x, y)
    local self = setmetatable({}, Orc)

    Entity.init(self, spriteSheet, x, y)

    self:load()

    return self
end

function Orc:load()
    self.index = "OrcEntity"
    self:initializeAnimation()
end

function Orc:initializeAnimation()

    local row = 6
    local col = 8

    self.animation:initialize(self, self.sprite, row, col)
    self.animation:createAnimation("idle", 1, 7, 0.7)
    self.animation:createAnimation("run", 9, 17, 1)
    self.animation:createAnimation("simpleAattack", 16, 22, 0.7)
    self.animation:createAnimation("heavyAttack", 24, 30, 0.7)
    self.animation:createAnimation("hurt", 32, 36, 0.9)
    self.animation:createAnimation("death", 40, 44, 0.6)
    self.animation:play("run")

end

return Orc